// Train for VS Code: starts the Signal language server for Train files.
"use strict";

const vscode = require("vscode");
const { LanguageClient } = require("vscode-languageclient/node");
const { serverCommand } = require("./server");

let client;

function start(context) {
  const config = vscode.workspace.getConfiguration("train.signal");
  if (!config.get("enabled", true)) {
    return;
  }
  const command = serverCommand(config.get("path", "signal"));
  client = new LanguageClient(
    "train-signal",
    "Train (Signal)",
    { command, args: [] },
    { documentSelector: [{ scheme: "file", language: "train" }] }
  );
  client.start().catch((err) => {
    vscode.window.showErrorMessage(
      `Could not start the Signal language server (${command}): ${err.message}. ` +
        "Install the Train toolchain (https://trainlang.xyz) or set `train.signal.path`."
    );
  });
  context.subscriptions.push({ dispose: () => client && client.stop() });
}

/// Conductor: build the project with `train assemble` (debug profile, which
/// carries debug information), then hand the executable to the platform's
/// native debugger extension: C/C++ (cppvsdbg) on Windows, CodeLLDB if
/// installed, otherwise C/C++ (cppdbg with gdb or lldb).
const conductor = {
  resolveDebugConfiguration(folder, config) {
    const cwd = config.cwd || (folder && folder.uri.fsPath);
    if (!cwd) {
      vscode.window.showErrorMessage("Open a Train project folder to debug it.");
      return undefined;
    }
    const train = config.train || "train";
    const build = require("child_process").spawnSync(train, ["assemble", "--quiet"], { cwd, encoding: "utf8" });
    if (build.error || build.status !== 0) {
      const why = build.error ? build.error.message : build.stderr;
      vscode.window.showErrorMessage(`train assemble failed: ${why}`);
      return undefined;
    }
    const path = require("path");
    const fs = require("fs");
    const manifest = fs.readFileSync(path.join(cwd, "manifest.freight"), "utf8");
    const name = (manifest.match(/name\s*:\s*"([^"]+)"/) || [])[1] || "main";
    const program = path.join(cwd, "build", "debug", process.platform === "win32" ? `${name}.exe` : name);
    const base = { name: config.name || "Train", request: "launch", program, args: config.args || [], cwd };
    if (process.platform === "win32") {
      return { ...base, type: "cppvsdbg" };
    }
    if (vscode.extensions.getExtension("vadimcn.vscode-lldb")) {
      return { ...base, type: "lldb" };
    }
    return { ...base, type: "cppdbg", MIMode: process.platform === "darwin" ? "lldb" : "gdb" };
  },
};

function activate(context) {
  start(context);
  context.subscriptions.push(vscode.debug.registerDebugConfigurationProvider("train", conductor));
  context.subscriptions.push(
    vscode.commands.registerCommand("train.restartServer", async () => {
      if (client) {
        await client.stop();
        client = undefined;
      }
      start(context);
    })
  );
}

function deactivate() {
  return client ? client.stop() : undefined;
}

module.exports = { activate, deactivate };
