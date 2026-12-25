// Which language server the extension starts.
"use strict";

const assert = require("assert");
const fs = require("fs");
const os = require("os");
const path = require("path");
const { serverCommand } = require("../server");

const windows = process.platform === "win32";
const home = fs.mkdtempSync(path.join(os.tmpdir(), "train-vscode-"));
const touch = (...parts) => {
  const file = path.join(home, ...parts);
  fs.mkdirSync(path.dirname(file), { recursive: true });
  fs.writeFileSync(file, "");
  return file;
};

try {
  const empty = { PATH: path.join(home, "nothing") };
  // Nothing installed: the plain name, so that the error names it.
  assert.strictEqual(serverCommand("signal", empty, home), "signal");
  // A setting is never replaced.
  assert.strictEqual(serverCommand("/opt/signal", empty, home), "/opt/signal");
  // Installed, but not on PATH.
  const installed = windows
    ? touch(".train", "toolchains", "selfhost", "bin", "trainlsp.exe")
    : touch(".train", "bin", "signal");
  assert.strictEqual(serverCommand("signal", empty, home), installed);
  assert.strictEqual(serverCommand(undefined, empty, home), installed);
  // TRAIN_HOME moves the installation.
  const moved = { PATH: "", TRAIN_HOME: path.join(home, "elsewhere") };
  assert.strictEqual(serverCommand("signal", moved, home), "signal");
  // PATH comes first.
  touch("bin", windows ? "signal.exe" : "signal");
  assert.strictEqual(serverCommand("signal", { PATH: path.join(home, "bin") }, home), "signal");

  // Everything package.json names is there and in the package.
  const root = path.join(__dirname, "..");
  const pkg = JSON.parse(fs.readFileSync(path.join(root, "package.json"), "utf8"));
  for (const file of [pkg.icon, pkg.main, "server.js", "README.md", "CHANGELOG.md", "LICENSE"]) {
    assert.ok(fs.existsSync(path.join(root, file)), `${file} is missing`);
  }
  // Settings that name a program must not be taken from an untrusted folder.
  const settings = pkg.contributes.configuration.properties;
  for (const name of Object.keys(settings).filter((n) => n.endsWith(".path"))) {
    assert.strictEqual(settings[name].scope, "machine-overridable", name);
    assert.ok(pkg.capabilities.untrustedWorkspaces.restrictedConfigurations.includes(name), name);
  }
} finally {
  fs.rmSync(home, { recursive: true, force: true });
}
console.log("server: ok");
