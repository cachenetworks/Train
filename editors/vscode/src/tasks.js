// `train` commands as tasks. They run as a process with a list of arguments,
// without a shell.
"use strict";

const path = require("path");
const vscode = require("vscode");

/// The commands offered for every project.
const OFFERED = [
  { command: "assemble", group: "Build" },
  { command: "assemble", args: ["--release"], group: "Build" },
  { command: "depart" },
  { command: "inspect", group: "Build" },
  { command: "test", group: "Test" },
  { command: "lint" },
  { command: "repair" },
  { command: "fmt" },
  { command: "doc" },
  { command: "clean", group: "Clean" },
];

/// The task for `definition`, or undefined when its folder cannot be told.
function toTask(train, definition, scope, group) {
  const folder = scope && scope.uri ? scope.uri.fsPath : undefined;
  const cwd = definition.cwd ? path.resolve(folder || "", definition.cwd) : folder;
  if (!cwd || typeof definition.command !== "string") return undefined;
  const args = [definition.command, ...(definition.args || []).map(String)];
  // `train` prints paths below the project as `./src/…`, and a matcher can only
  // look for those from the workspace folder.
  const atRoot = folder && path.relative(folder, cwd) === "";
  const matchers = atRoot || path.isAbsolute(args[1] || "") ? ["$train", "$train-caution", "$train-panic"] : ["$train-panic"];
  const where = atRoot || !folder ? "" : ` (${path.relative(folder, cwd)})`;
  const task = new vscode.Task(
    definition,
    scope || vscode.TaskScope.Workspace,
    args.join(" ") + where,
    "train",
    new vscode.ProcessExecution(train, args, { cwd }),
    matchers
  );
  if (group) task.group = vscode.TaskGroup[group];
  task.presentationOptions = { clear: true };
  return task;
}

function provider(app) {
  return {
    async provideTasks() {
      const tools = app.tools();
      if (!tools) return [];
      const manifests = await vscode.workspace.findFiles("**/manifest.freight", "**/{node_modules,build}/**", 50);
      return manifests.flatMap((uri) => {
        const scope = vscode.workspace.getWorkspaceFolder(uri);
        if (!scope) return [];
        const cwd = path.relative(scope.uri.fsPath, path.dirname(uri.fsPath)).split(path.sep).join("/");
        return OFFERED.map(({ command, args, group }) =>
          toTask(tools.train, { type: "train", command, ...(args && { args }), ...(cwd && { cwd }) }, scope, group)
        );
      });
    },
    resolveTask(task) {
      const tools = app.requireTools();
      return tools && toTask(tools.train, task.definition, task.scope);
    },
  };
}

module.exports = { OFFERED, provider, toTask };
