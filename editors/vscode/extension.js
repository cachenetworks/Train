// Train for VS Code: starts the Signal language server for Train files.
"use strict";

const vscode = require("vscode");
const { LanguageClient } = require("vscode-languageclient/node");

let client;

function start(context) {
  const config = vscode.workspace.getConfiguration("train.signal");
  if (!config.get("enabled", true)) {
    return;
  }
  const command = config.get("path", "signal");
  client = new LanguageClient(
    "train-signal",
    "Train (Signal)",
    { command, args: [] },
    { documentSelector: [{ scheme: "file", language: "train" }] }
  );
  client.start().catch((err) => {
    vscode.window.showErrorMessage(
      `Could not start the Signal language server (${command}): ${err.message}. ` +
        "Install it with `cargo install --path crates/train-lsp` or set `train.signal.path`."
    );
  });
  context.subscriptions.push({ dispose: () => client && client.stop() });
}

function activate(context) {
  start(context);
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
