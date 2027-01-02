// Conductor: builds the project with debug information and hands the program to
// the debugger extension that is installed: C/C++ (cppvsdbg) on Windows,
// CodeLLDB, or C/C++ with gdb or lldb (cppdbg).
"use strict";

const fs = require("fs");
const path = require("path");
const vscode = require("vscode");
const { parse } = require("./freight");
const { fromJson, publish } = require("./problems");
const { findProject, run } = require("./toolchain");

const DEFAULTS = { type: "train", request: "launch", name: "Debug Train project" };

/// The program `train assemble` builds for the project at `root`.
function programOf(root, windows = process.platform === "win32") {
  const entry = parse(fs.readFileSync(path.join(root, "manifest.freight"), "utf8")).entries.find((e) => e.keys.join(".") === "name");
  // `train` refuses other names, so this cannot leave the folder.
  const name = entry && entry.value && /^[A-Za-z0-9_-]+$/.test(entry.value.text) ? entry.value.text : undefined;
  return name && path.join(root, "build", "debug", windows ? `${name}.exe` : name);
}

/// The configuration for the debugger that is installed, or undefined.
function native(base, has, platform = process.platform) {
  const cpp = has("ms-vscode.cpptools");
  if (platform === "win32" && cpp) return { ...base, type: "cppvsdbg" };
  if (has("vadimcn.vscode-lldb")) return { ...base, type: "lldb" };
  if (cpp) return { ...base, type: "cppdbg", MIMode: platform === "darwin" ? "lldb" : "gdb" };
  return undefined;
}

function conductor(app) {
  return {
    provideDebugConfigurations(folder) {
      return [{ ...DEFAULTS, cwd: folder ? "${workspaceFolder}" : undefined }];
    },
    async resolveDebugConfiguration(folder, config, token) {
      const tools = app.trusted() && app.requireTools();
      if (!tools) return undefined;
      // F5 without a launch.json gives an empty configuration.
      const active = vscode.window.activeTextEditor;
      const near = !config.cwd && active && active.document.uri.scheme === "file" && findProject(active.document.uri.fsPath);
      const named = (config.cwd || near || "${workspaceFolder}").replace(/\$\{workspaceFolder\}/g, () => (folder ? folder.uri.fsPath : ""));
      const cwd = path.isAbsolute(named) && findProject(path.join(named, "manifest.freight"));
      if (!cwd) {
        vscode.window.showErrorMessage("Open a Train project (a folder with `manifest.freight`) to debug it.");
        return undefined;
      }
      const program = programOf(cwd);
      const base = { name: config.name || DEFAULTS.name, request: "launch", program, args: config.args || [], cwd };
      const target = native(base, (id) => Boolean(vscode.extensions.getExtension(id)));
      if (!target) {
        const choice = await vscode.window.showErrorMessage("Debugging Train needs the CodeLLDB or the C/C++ extension.", "Find CodeLLDB");
        if (choice) vscode.commands.executeCommand("workbench.extensions.search", "vadimcn.vscode-lldb");
        return undefined;
      }
      await vscode.workspace.saveAll(false);
      const args = ["assemble", "--message-format", "json"];
      app.log(`${cwd}: train ${args.join(" ")}`);
      const build = await vscode.window.withProgress(
        { location: vscode.ProgressLocation.Notification, title: "Building the Train project…", cancellable: true },
        // Only clang writes debug information.
        (_, cancel) => run(config.train || tools.train, args, { cwd, env: { TRAIN_BACKEND: "clang" }, token: cancel })
      );
      if (build.cancelled || (token && token.isCancellationRequested)) return undefined;
      publish(app.problems, fromJson(build.stderr, cwd));
      if (build.code !== 0 || !program || !fs.existsSync(program)) {
        app.failed("train assemble failed", build);
        return undefined;
      }
      return target;
    },
  };
}

/// Adds a configuration for the project to the folder's launch.json and shows it.
async function createLaunchConfiguration(root) {
  const folder = vscode.workspace.getWorkspaceFolder(vscode.Uri.file(root));
  if (!folder) {
    vscode.window.showErrorMessage("Open the project's folder first: launch.json is kept in it.");
    return;
  }
  const below = path.relative(folder.uri.fsPath, root).split(path.sep).join("/");
  const cwd = below ? `\${workspaceFolder}/${below}` : "${workspaceFolder}";
  const launch = vscode.workspace.getConfiguration("launch", folder.uri);
  const set = launch.inspect("configurations") || {};
  const own = set.workspaceFolderValue || set.workspaceValue || [];
  if (!own.some((c) => c.type === "train" && c.cwd === cwd)) {
    if (!launch.get("version")) await launch.update("version", "0.2.0", vscode.ConfigurationTarget.WorkspaceFolder);
    const name = below ? `${DEFAULTS.name} (${below})` : DEFAULTS.name;
    await launch.update("configurations", [...own, { ...DEFAULTS, name, cwd, args: [] }], vscode.ConfigurationTarget.WorkspaceFolder);
  }
  await vscode.window.showTextDocument(vscode.Uri.joinPath(folder.uri, ".vscode", "launch.json"));
}

module.exports = { conductor, createLaunchConfiguration, native, programOf };
