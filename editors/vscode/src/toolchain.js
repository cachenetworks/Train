// Finds the installed Train toolchain and runs its programs. Nothing here uses
// a shell: every program is an absolute path and every argument a list item.
"use strict";

const childProcess = require("child_process");
const fs = require("fs");
const os = require("os");
const path = require("path");

const onWindows = process.platform === "win32";
const MAX_OUTPUT = 32 * 1024 * 1024;

function isProgram(file) {
  try {
    if (!fs.statSync(file).isFile()) return false;
    fs.accessSync(file, fs.constants.X_OK);
    return true;
  } catch {
    return false;
  }
}

/// The tools of the installation at `base`: its `bin` folder, the folder above
/// it, or the `train` program itself. On Windows the launchers in `bin` are
/// `.cmd` files, which cannot start without a shell, so the programs behind
/// them are used.
function toolsIn(base, windows = onWindows) {
  let dir = base;
  try {
    if (fs.statSync(base).isFile()) dir = path.dirname(base);
  } catch {
    return undefined;
  }
  const selfhost = ["toolchains", "selfhost", "bin"];
  const bins = windows
    ? [dir, path.join(dir, "bin"), path.join(dir, ...selfhost), path.join(dir, "..", ...selfhost)]
    : [dir, path.join(dir, "bin")];
  for (const bin of bins) {
    const train = path.join(bin, windows ? "train.exe" : "train");
    if (!isProgram(train)) continue;
    // `train` may be a link into the installation.
    const places = [bin, path.dirname(fs.realpathSync(train))];
    const find = (...names) =>
      names.flatMap((n) => places.map((p) => path.join(p, windows ? `${n}.exe` : n))).find(isProgram);
    return { train, server: find("trainlsp", "signal"), lint: find("trainlint") };
  }
  return undefined;
}

/// The toolchain for the setting `train.path`, else the one on PATH, else the
/// one where the installers put it: an editor started from the desktop often
/// has a PATH without `~/.train/bin`. A setting that finds nothing is not
/// replaced by another toolchain.
function locate(setting, env = process.env, home = os.homedir(), windows = onWindows) {
  if (setting) {
    const named = setting.replace(/^~(?=$|[\\/])/, () => home);
    return path.isAbsolute(named) ? toolsIn(named, windows) : undefined;
  }
  for (const dir of (env.PATH || env.Path || "").split(path.delimiter)) {
    // A relative entry would look in the open folder.
    if (!path.isAbsolute(dir)) continue;
    const found = fs.existsSync(path.join(dir, windows ? "train.cmd" : "train")) || fs.existsSync(path.join(dir, "train.exe"));
    const tools = found && toolsIn(dir, windows);
    // Another program may be called `train`: ours has a language server beside it.
    if (tools && tools.server) return tools;
  }
  return toolsIn(env.TRAIN_HOME && path.isAbsolute(env.TRAIN_HOME) ? env.TRAIN_HOME : path.join(home, ".train"), windows);
}

/// Ends a process started by `run` and everything it started.
function killTree(child) {
  if (child.exitCode !== null || child.pid === undefined) return;
  if (onWindows) {
    const taskkill = path.join(process.env.SystemRoot || "C:\\Windows", "System32", "taskkill.exe");
    childProcess.spawn(taskkill, ["/pid", String(child.pid), "/t", "/f"], { windowsHide: true }).on("error", () => child.kill());
    return;
  }
  try {
    process.kill(-child.pid, "SIGKILL");
  } catch {
    child.kill("SIGKILL");
  }
}

/// Runs `program` and resolves with its status and output; it never rejects.
/// `token` is a VS Code cancellation token, `env` what to add to the environment.
function run(program, args, { cwd, env, token, timeout, onStdout, onStderr } = {}) {
  return new Promise((resolve) => {
    const out = { code: null, stdout: "", stderr: "", error: undefined, cancelled: false };
    if (token && token.isCancellationRequested) {
      resolve({ ...out, cancelled: true });
      return;
    }
    const child = childProcess.spawn(program, args, {
      cwd,
      env: { ...process.env, NO_COLOR: "1", ...env },
      shell: false,
      windowsHide: true,
      // A process group of its own, so that `killTree` reaches its children.
      detached: !onWindows,
      stdio: ["ignore", "pipe", "pipe"],
    });
    const stop = (why) => {
      out.error = out.error || why;
      killTree(child);
    };
    const timer = timeout && setTimeout(() => stop(new Error(`no answer within ${timeout / 1000} s`)), timeout);
    const listener = token && token.onCancellationRequested(() => {
      out.cancelled = true;
      killTree(child);
    });
    let size = 0;
    const collect = (name, tell) => {
      child[name].setEncoding("utf8");
      child[name].on("data", (text) => {
        size += text.length;
        if (size > MAX_OUTPUT) return stop(new Error("too much output"));
        out[name] += text;
        if (tell) tell(text);
      });
    };
    collect("stdout", onStdout);
    collect("stderr", onStderr);
    const finish = (code) => {
      clearTimeout(timer);
      if (listener) listener.dispose();
      resolve({ ...out, code });
    };
    child.on("error", (error) => {
      out.error = error;
      finish(null);
    });
    child.on("close", finish);
  });
}

/// `2.5.13` of `train version`, or undefined when it is not Train.
async function version(train) {
  const { stdout } = await run(train, ["version"], { timeout: 10000, cwd: os.homedir() });
  const found = /^train (\d+\.\d+\.\d+[\w.+-]*)\s*$/m.exec(stdout);
  return found ? found[1] : undefined;
}

/// The nearest folder at or above `file` with a `manifest.freight`, as `train` looks for it.
function findProject(file) {
  let dir = path.dirname(file);
  for (;;) {
    if (fs.existsSync(path.join(dir, "manifest.freight"))) return dir;
    const up = path.dirname(dir);
    if (up === dir) return undefined;
    dir = up;
  }
}

module.exports = { findProject, locate, run, toolsIn, version };
