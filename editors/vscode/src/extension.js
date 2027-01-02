// Train for VS Code: starts the language server and connects the editor to the
// `train` command.
"use strict";

const fs = require("fs");
const os = require("os");
const path = require("path");
const vscode = require("vscode");
const { LanguageClient } = require("vscode-languageclient/node");
const debug = require("./debug");
const manifest = require("./manifest");
const problems = require("./problems");
const tasks = require("./tasks");
const testing = require("./testing");
const { findDepart } = require("./parse");
const { findProject, locate, run, version } = require("./toolchain");

/// Every kind of source file has its own language, so that it can have its own
/// icon. They are one language in everything else.
const SOURCES = ["train", "train-carriage", "train-ticket"].map((language) => ({ scheme: "file", language }));
const INSTALL = "https://trainlang.xyz/docs/guide/getting-started.html";
const DOCS = "https://trainlang.xyz/docs/";

let client;

function activate(context) {
  const output = vscode.window.createOutputChannel("Train");
  const status = vscode.window.createStatusBarItem("train.version", vscode.StatusBarAlignment.Right, 10);
  status.name = "Train";
  const collection = vscode.languages.createDiagnosticCollection("train");
  const subscribe = (...things) => context.subscriptions.push(...things);
  subscribe(output, status, collection);

  let tools;
  let watched;
  let asked = false;
  // Starting and stopping the server one after the other.
  let queue = Promise.resolve();

  const log = (text) => output.appendLine(text);
  const openLink = (url) => vscode.env.openExternal(vscode.Uri.parse(url));

  const missing = async () => {
    const choice = await vscode.window.showWarningMessage(
      "The Train toolchain was not found. Install it, or choose the folder it is in.",
      "How to install",
      "Choose folder…"
    );
    if (choice === "How to install") openLink(INSTALL);
    if (choice === "Choose folder…") {
      const [folder] = (await vscode.window.showOpenDialog({ canSelectFolders: true, canSelectFiles: false, openLabel: "Use this toolchain" })) || [];
      if (folder) await vscode.workspace.getConfiguration("train").update("path", folder.fsPath, vscode.ConfigurationTarget.Global);
    }
  };

  const app = {
    log,
    subscribe,
    problems: collection,
    tools: () => tools,
    requireTools() {
      if (!tools) missing();
      return tools;
    },
    /// Nothing of a folder that is not trusted is built or run.
    trusted() {
      if (vscode.workspace.isTrusted) return true;
      vscode.window.showWarningMessage("Trust this folder first: building and running its code can do anything you can.", "Manage trust").then((choice) => {
        if (choice) vscode.commands.executeCommand("workbench.trust.manage");
      });
      return false;
    },
    failed(what, done) {
      const text = (done.error ? done.error.message : done.stderr || done.stdout).trim();
      log(`${what}\n${text}`);
      // Errors in the source are in the Problems view.
      const first = text.split("\n").find((l) => l && !l.startsWith("{"));
      vscode.window.showErrorMessage(first ? `${what}: ${first.slice(0, 300)}` : `${what}: see the Problems view.`, "Show output").then((choice) => choice && output.show());
    },
    /// The project of the active file, else the only one that is open, else the one chosen.
    async project() {
      const editor = vscode.window.activeTextEditor;
      const near = editor && editor.document.uri.scheme === "file" && findProject(editor.document.uri.fsPath);
      if (near) return near;
      const found = await vscode.workspace.findFiles("**/manifest.freight", "**/{node_modules,build}/**", 50);
      const roots = found.map((uri) => path.dirname(uri.fsPath)).sort();
      if (!roots.length) vscode.window.showErrorMessage("No Train project is open: there is no `manifest.freight`.");
      if (roots.length < 2) return roots[0];
      return vscode.window.showQuickPick(roots, { title: "Which project?" });
    },
  };

  // ---- the toolchain and the language server ----

  const stop = async () => {
    const old = client;
    client = undefined;
    if (old) await old.dispose().catch((error) => log(`Stopping the language server: ${error.message}`));
  };
  const serverProgram = () => {
    // `signal` was the default of this older setting.
    const older = vscode.workspace.getConfiguration("train.signal").get("path", "");
    return path.isAbsolute(older) ? older : tools && tools.server;
  };
  const launch = async () => {
    await stop();
    if (watched) fs.unwatchFile(watched, updated);
    tools = locate(vscode.workspace.getConfiguration("train").get("path", "").trim());
    vscode.commands.executeCommand("setContext", "train.toolchainFound", Boolean(tools));
    showStatus();
    const server = serverProgram();
    // An update replaces the program; a look every few seconds is enough.
    watched = server || (tools && tools.train);
    if (watched) fs.watchFile(watched, { interval: 5000, persistent: false }, updated);
    if (!tools && !asked) {
      asked = true;
      missing();
    }
    lint();
    checkTickets();
    if (!server || !vscode.workspace.getConfiguration("train.signal").get("enabled", true)) return;
    log(`Language server: ${server}`);
    client = new LanguageClient(
      "train.signal",
      "Train language server",
      { command: server, args: [], options: { cwd: os.homedir() } },
      { documentSelector: SOURCES, outputChannel: output }
    );
    await client.start().catch((error) => {
      log(`The language server did not start: ${error.message}`);
      vscode.window.showErrorMessage(`The Train language server did not start: ${error.message}`, "Show output").then((choice) => choice && output.show());
    });
  };
  const restart = () => (queue = queue.then(launch, launch));
  const updated = (now, before) => {
    // Starting the program is a change too: the time it was last read.
    if (now.mtimeMs === 0 || now.mtimeMs === before.mtimeMs) return;
    log("The toolchain has changed: starting its language server again.");
    restart();
  };
  const showStatus = async () => {
    const shown = tools;
    status.backgroundColor = shown ? undefined : new vscode.ThemeColor("statusBarItem.warningBackground");
    status.command = shown ? "train.showOutput" : "train.installGuide";
    status.text = shown ? "Train" : "$(warning) Train not found";
    status.tooltip = shown ? shown.train : "How to install Train";
    status.show();
    const found = shown && (await version(shown.train));
    if (!shown || tools !== shown) return;
    status.text = found ? `Train ${found}` : "$(warning) Train";
    status.tooltip = found ? `${shown.train}\nClick for the output` : `${shown.train} does not answer like a Train toolchain`;
  };
  const lint = problems.lint(app, SOURCES);
  const checkTickets = problems.tickets(app);

  // ---- running ----

  const execute = (definition, file) => {
    const scope = vscode.workspace.getWorkspaceFolder(vscode.Uri.file(file));
    const task = tasks.toTask(tools.train, definition, scope);
    return vscode.tasks.executeTask(task);
  };
  /// Saves the file to run and resolves with its path.
  const savedFile = async (uri) => {
    const editor = vscode.window.activeTextEditor;
    const document = uri ? await vscode.workspace.openTextDocument(uri) : editor && editor.document;
    if (!document) return undefined;
    if (document.isUntitled) {
      vscode.window.showInformationMessage("Save the file first.");
      return undefined;
    }
    await vscode.workspace.saveAll(false);
    return document.uri.scheme === "file" ? document.uri.fsPath : undefined;
  };
  const runFile = async (uri) => {
    const file = app.trusted() && app.requireTools() && (await savedFile(uri));
    if (!file) return;
    if (!file.endsWith(".train")) return vscode.window.showErrorMessage("Only a `.train` file can run on its own.");
    return execute({ type: "train", command: "run", args: [file], cwd: path.dirname(file) }, file);
  };
  const runProject = async (uri) => {
    const file = app.trusted() && app.requireTools() && (await savedFile(uri));
    const root = file && findProject(file);
    if (!root) return file ? runFile(uri) : undefined;
    return execute({ type: "train", command: "depart", cwd: root }, file);
  };
  /// The button above the editor: the project for its main program and modules,
  /// the tests of a ticket, and the file itself for any other program.
  const runCurrent = async (uri) => {
    const editor = vscode.window.activeTextEditor;
    const target = uri instanceof vscode.Uri ? uri : editor && editor.document.uri;
    if (!target) return;
    if (target.fsPath.endsWith(".ticket")) {
      await vscode.window.showTextDocument(target);
      return vscode.commands.executeCommand("testing.runCurrentFile");
    }
    const root = findProject(target.fsPath);
    const main = root && path.join(root, "src", "main.train");
    return target.fsPath.endsWith(".train") && target.fsPath !== main ? runFile(target) : runProject(target);
  };
  const inspect = async (command, title) => {
    const usable = app.trusted() && app.requireTools();
    const root = usable && (await app.project());
    if (!root) return;
    await vscode.workspace.saveAll(false);
    log(`${root}: train ${command}`);
    const done = await vscode.window.withProgress({ location: vscode.ProgressLocation.Notification, title, cancellable: true }, (_, token) =>
      run(usable.train, [command, "--message-format", "json"], { cwd: root, token }).then(async (first) => {
        // `inspect` leaves the tickets out.
        if (command !== "inspect" || first.cancelled || !fs.existsSync(path.join(root, "tests"))) return first;
        const second = await problems.checkTickets(usable.train, root, token);
        return { ...second, code: first.code || second.code, stderr: `${first.stderr}\n${second.stderr}` };
      })
    );
    if (done.cancelled) return;
    const found = problems.fromJson(done.stderr, root);
    problems.publish(collection, found);
    if (found.length) vscode.commands.executeCommand("workbench.actions.view.problems");
    else if (done.code !== 0) app.failed(`train ${command} failed`, done);
    else vscode.window.showInformationMessage("No problems found.");
  };

  // ---- commands ----

  const newProject = async () => {
    const usable = app.requireTools();
    if (!usable) return;
    const [parent] = (await vscode.window.showOpenDialog({ canSelectFolders: true, canSelectFiles: false, openLabel: "Create the project here", title: "Where should the project's folder go?" })) || [];
    if (!parent) return;
    const name = await vscode.window.showInputBox({
      title: "Name of the project",
      prompt: `A folder with this name is made in ${parent.fsPath}`,
      validateInput: (text) => (/^[A-Za-z0-9_][A-Za-z0-9_-]{0,63}$/.test(text) ? undefined : "Use letters, digits, - and _"),
    });
    if (!name) return;
    const done = await run(usable.train, ["new", name], { cwd: parent.fsPath, timeout: 30000 });
    if (done.code !== 0) return app.failed("Could not create the project", done);
    const folder = vscode.Uri.joinPath(parent, name);
    const choice = await vscode.window.showInformationMessage(`Created ${name}.`, "Open", "Open in new window");
    if (choice) await vscode.commands.executeCommand("vscode.openFolder", folder, { forceNewWindow: choice !== "Open" });
  };
  const format = async () => {
    const usable = app.trusted() && app.requireTools();
    const root = usable && (await app.project());
    if (!root) return;
    await vscode.workspace.saveAll(false);
    const done = await run(usable.train, ["fmt"], { cwd: root, timeout: 120000 });
    if (done.code !== 0) return app.failed("train fmt failed", done);
    log(done.stderr.trim());
    vscode.window.setStatusBarMessage("Train: the project is formatted", 4000);
  };
  const commands = {
    "train.run": runCurrent,
    "train.runFile": runFile,
    "train.runProject": runProject,
    "train.debug": async (uri) => {
      const editor = vscode.window.activeTextEditor;
      const target = uri instanceof vscode.Uri ? uri : editor && editor.document.uri;
      const root = target ? findProject(target.fsPath) : await app.project();
      const folder = root && vscode.workspace.getWorkspaceFolder(vscode.Uri.file(root));
      if (!root) vscode.window.showErrorMessage("Only a project can be debugged: there is no `manifest.freight` above this file.");
      else await vscode.debug.startDebugging(folder, { type: "train", request: "launch", name: "Debug Train project", cwd: root });
    },
    "train.checkProject": () => inspect("inspect", "Checking the Train project…"),
    "train.lintProject": () => inspect("lint", "Looking for warnings in the Train project…"),
    "train.formatProject": format,
    "train.newProject": newProject,
    "train.createLaunchConfiguration": async () => {
      const root = await app.project();
      if (root) await debug.createLaunchConfiguration(root);
    },
    "train.openDocs": () => openLink(DOCS),
    "train.installGuide": () => openLink(INSTALL),
    "train.showOutput": () => output.show(),
    "train.restartServer": restart,
    "train.stopServer": () => (queue = queue.then(stop, stop)),
    ...manifest.start(app),
  };
  for (const [name, command] of Object.entries(commands)) {
    subscribe(
      vscode.commands.registerCommand(name, async (...args) => {
        try {
          return await command(...args);
        } catch (error) {
          app.failed(name, { error });
        }
      })
    );
  }

  // ---- above `depart` ----

  const lenses = {
    provideCodeLenses(document) {
      if (!vscode.workspace.getConfiguration("train.codeLens", document.uri).get("enabled", true)) return [];
      const at = findDepart(document.getText());
      if (at < 0) return [];
      const position = document.positionAt(at);
      const range = new vscode.Range(position, position);
      const lens = (title, command) => new vscode.CodeLens(range, { title, command, arguments: [document.uri] });
      const root = findProject(document.uri.fsPath);
      const main = root && document.uri.fsPath === path.join(root, "src", "main.train");
      // Conductor debugs projects; a single file can only run.
      return main ? [lens("$(play) Run", "train.runProject"), lens("$(debug-alt) Debug", "train.debug")] : [lens("$(play) Run", "train.runFile")];
    },
  };

  const conductor = debug.conductor(app);
  subscribe(
    vscode.languages.registerCodeLensProvider(SOURCES[0], lenses),
    vscode.tasks.registerTaskProvider("train", tasks.provider(app)),
    vscode.debug.registerDebugConfigurationProvider("train", conductor),
    vscode.debug.registerDebugConfigurationProvider("train", conductor, vscode.DebugConfigurationProviderTriggerKind.Dynamic),
    vscode.workspace.onDidGrantWorkspaceTrust(restart),
    vscode.workspace.onDidChangeConfiguration((e) => {
      if (["train.path", "train.signal.path", "train.signal.enabled"].some((name) => e.affectsConfiguration(name))) restart();
      else if (e.affectsConfiguration("train.lint")) lint();
    }),
    // The toolchain may have been installed while another window was in front.
    vscode.window.onDidChangeWindowState((state) => state.focused && !tools && locate(vscode.workspace.getConfiguration("train").get("path", "").trim()) && restart()),
    { dispose: () => watched && fs.unwatchFile(watched, updated) }
  );
  testing.start(app);
  // Not awaited: the commands work while the server starts.
  restart();
  return { ready: () => queue };
}

function deactivate() {
  return client ? client.stop() : undefined;
}

module.exports = { activate, deactivate, SOURCES };
