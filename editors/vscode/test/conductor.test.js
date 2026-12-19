// Runs the Conductor debug-configuration provider against a real project with
// the `train` binary from `cargo build`, using a stub of the `vscode` module.
"use strict";

const assert = require("assert");
const fs = require("fs");
const os = require("os");
const path = require("path");
const Module = require("module");

const exe = process.platform === "win32" ? "train.exe" : "train";
const train = path.join(__dirname, "../../../target/debug", exe);
if (!fs.existsSync(train)) {
  console.log(`conductor: skipped (build ${train} with \`cargo build -p train-cli\` first)`);
  process.exit(0);
}

let provider;
const errors = [];
const stub = {
  workspace: { getConfiguration: () => ({ get: () => false }) },
  window: { showErrorMessage: (m) => errors.push(m) },
  extensions: { getExtension: () => undefined },
  commands: { registerCommand: () => ({}) },
  debug: { registerDebugConfigurationProvider: (_, p) => ((provider = p), {}) },
};
const load = Module._load;
Module._load = function (request, ...rest) {
  if (request === "vscode") return stub;
  if (request === "vscode-languageclient/node") return { LanguageClient: class {} };
  return load.call(this, request, ...rest);
};

const ext = require("../extension.js");
ext.activate({ subscriptions: [] });

const dir = fs.mkdtempSync(path.join(os.tmpdir(), "conductor-"));
fs.mkdirSync(path.join(dir, "src"));
fs.writeFileSync(path.join(dir, "manifest.freight"), 'freight { name: "dbg", version: "0.1.0" }');
fs.writeFileSync(path.join(dir, "src/main.train"), "depart {\n    say(1);\n}\n");

const config = provider.resolveDebugConfiguration(undefined, { type: "train", name: "t", cwd: dir, train, args: ["x"] });
assert.deepStrictEqual(errors, []);
const program = path.join(dir, "build", "debug", process.platform === "win32" ? "dbg.exe" : "dbg");
assert.strictEqual(config.program, program);
assert.ok(fs.existsSync(program), "train assemble produced the program");
assert.deepStrictEqual(config.args, ["x"]);
assert.strictEqual(config.type, process.platform === "win32" ? "cppvsdbg" : "cppdbg");

fs.writeFileSync(path.join(dir, "src/main.train"), "depart { let x: i32 = true; }\n");
assert.strictEqual(provider.resolveDebugConfiguration(undefined, { cwd: dir, train }), undefined);
assert.ok(errors[0].startsWith("train assemble failed"), errors[0]);

fs.rmSync(dir, { recursive: true, force: true });
console.log("conductor: debug configuration resolved and build errors reported");
