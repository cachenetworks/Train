// Runs inside VS Code (see run.js).
"use strict";

const assert = require("assert");
const path = require("path");
const vscode = require("vscode");

exports.run = async () => {
  const folder = vscode.workspace.workspaceFolders[0].uri;
  const extension = vscode.extensions.getExtension("cachenetworks.train-language");
  const language = async (name) => (await vscode.workspace.openTextDocument(vscode.Uri.joinPath(folder, name))).languageId;
  assert.strictEqual(await language("src/main.train"), "train");
  assert.strictEqual(await language("src/fares.carriage"), "train-carriage");
  assert.strictEqual(await language("tests/fares.ticket"), "train-ticket");
  assert.strictEqual(await language("manifest.freight"), "freight");
  await extension.activate();

  const commands = await vscode.commands.getCommands(true);
  for (const { command } of extension.packageJSON.contributes.commands) assert.ok(commands.includes(command), command);

  const main = vscode.Uri.joinPath(folder, "src/main.train");
  await vscode.window.showTextDocument(main);
  const lenses = await vscode.commands.executeCommand("vscode.executeCodeLensProvider", main);
  assert.deepStrictEqual(lenses.map((l) => l.command.command), ["train.runProject", "train.debug"]);

  const manifest = await vscode.workspace.openTextDocument(vscode.Uri.joinPath(folder, "manifest.freight"));
  const offered = await vscode.commands.executeCommand("vscode.executeCompletionItemProvider", manifest.uri, new vscode.Position(2, 22));
  assert.ok(offered.items.some((i) => i.label === "license"));

  // With a toolchain on PATH, its tasks are there and the program builds.
  const tasks = await vscode.tasks.fetchTasks({ type: "train" });
  if (!process.env.TRAIN_TEST_TOOLCHAIN) return;
  const build = tasks.find((t) => t.name === "assemble");
  const ended = new Promise((resolve) => vscode.tasks.onDidEndTaskProcess((e) => e.execution.task.name === "assemble" && resolve(e.exitCode)));
  await vscode.tasks.executeTask(build);
  assert.strictEqual(await ended, 0);
  await vscode.workspace.fs.stat(vscode.Uri.file(path.join(folder.fsPath, "build", "debug", process.platform === "win32" ? "demo.exe" : "demo")));
};
