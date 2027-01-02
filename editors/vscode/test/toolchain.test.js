// Finding the installed toolchain, and running programs without a shell.
"use strict";

const assert = require("assert");
const fs = require("fs");
const os = require("os");
const path = require("path");
const { findProject, locate, run, toolsIn, version } = require("../src/toolchain");

const windows = process.platform === "win32";
const temp = fs.realpathSync(fs.mkdtempSync(path.join(os.tmpdir(), "train-vscode-")));
const touch = (...parts) => {
  const file = path.join(temp, ...parts);
  fs.mkdirSync(path.dirname(file), { recursive: true });
  fs.writeFileSync(file, "", { mode: 0o755 });
  return file;
};

(async () => {
  // ---- Linux and macOS: launchers in bin ----
  if (!windows) {
    const home = path.join(temp, "home");
    const none = { PATH: path.join(temp, "nothing") };
    assert.strictEqual(locate("", none, home), undefined);
    const tools = { train: touch("home", ".train", "bin", "train"), server: touch("home", ".train", "bin", "trainlsp"), lint: touch("home", ".train", "bin", "trainlint") };
    assert.deepStrictEqual(locate("", none, home), tools);
    // The setting may name the folder, its bin, the program, or start with `~`.
    for (const named of [path.join(home, ".train"), path.join(home, ".train", "bin"), tools.train, "~/.train"]) {
      assert.deepStrictEqual(locate(named, none, home), tools, named);
    }
    // A setting that finds nothing, or a relative one, is not replaced.
    assert.strictEqual(locate(path.join(temp, "elsewhere"), none, home), undefined);
    assert.strictEqual(locate("bin", none, home), undefined);
    // TRAIN_HOME moves the installation.
    assert.strictEqual(locate("", { ...none, TRAIN_HOME: path.join(temp, "moved") }, home), undefined);
    // PATH comes first, but not another program that is called `train`, and not a relative folder.
    const other = path.dirname(touch("other", "train"));
    assert.deepStrictEqual(locate("", { PATH: other }, home), tools);
    assert.deepStrictEqual(locate("", { PATH: `.${path.delimiter}bin` }, home), tools);
    touch("first", "train");
    const signal = touch("first", "signal");
    assert.strictEqual(locate("", { PATH: path.dirname(signal) }, home).server, signal);
    // A link into the installation.
    fs.mkdirSync(path.join(temp, "links"));
    fs.symlinkSync(tools.train, path.join(temp, "links", "train"));
    assert.strictEqual(locate("", { PATH: path.join(temp, "links") }, home).server, tools.server);
    // A file that cannot run is not a toolchain.
    fs.chmodSync(path.join(other, "train"), 0o644);
    assert.strictEqual(toolsIn(other), undefined);
  }

  // ---- Windows: the programs behind the .cmd launchers ----
  const programs = ["train", "trainlsp", "trainlint"].map((n) => touch("win", "toolchains", "selfhost", "bin", `${n}.exe`));
  touch("win", "bin", "train.cmd");
  const [train, server, lint] = programs;
  const env = { Path: path.join(temp, "win", "bin") };
  assert.deepStrictEqual(locate("", env, temp, true), { train, server, lint });
  assert.deepStrictEqual(locate(path.join(temp, "win"), {}, temp, true), { train, server, lint });

  // ---- projects ----
  touch("app", "manifest.freight");
  assert.strictEqual(findProject(path.join(temp, "app", "src", "main.train")), path.join(temp, "app"));
  assert.strictEqual(findProject(path.join(temp, "main.train")), undefined);

  // ---- running ----
  const node = process.execPath;
  // No shell sees the arguments.
  const hostile = ["$(touch x)", "`id`", "a b", '"; rm -rf "', "%PATH%", "&& echo", "*"];
  const echo = await run(node, ["-e", "console.log(JSON.stringify(process.argv.slice(1)))", "--", ...hostile]);
  assert.deepStrictEqual(JSON.parse(echo.stdout), hostile);
  assert.strictEqual(echo.code, 0);
  assert.match((await run(path.join(temp, "no such"), [])).error.message, /ENOENT/);
  assert.match((await run(node, ["-e", "setInterval(() => {}, 1000)"], { timeout: 200 })).error.message, /within 0.2 s/);
  // Cancelling also ends what the program started.
  const child = `const c = require("child_process").spawn(process.execPath, ["-e", "setInterval(() => {}, 1000)"]); console.log(c.pid); setInterval(() => {}, 1000)`;
  let cancel;
  const token = { isCancellationRequested: false, onCancellationRequested: (f) => ((cancel = f), { dispose() {} }) };
  let grandchild;
  const stopped = await run(node, ["-e", child], { token, onStdout: (text) => { grandchild = Number(text); cancel(); } });
  assert.strictEqual(stopped.cancelled, true);
  await new Promise((r) => setTimeout(r, 300));
  assert.throws(() => process.kill(grandchild, 0), /ESRCH/);
  assert.strictEqual(await version(node), undefined);
})()
  .then(() => console.log("toolchain: ok"))
  .catch((error) => {
    console.error(error);
    process.exitCode = 1;
  })
  .finally(() => fs.rmSync(temp, { recursive: true, force: true }));
