// Problems from the command-line tools, shown where the source is: the errors
// of `train … --message-format json`, and the warnings of `trainlint`.
"use strict";

const fs = require("fs");
const path = require("path");
const vscode = require("vscode");
const { diagnostics, lintWarnings, toPosition } = require("./parse");
const { findProject, run } = require("./toolchain");

const CODES = "https://github.com/cachenetworks/Train/blob/main/docs/diagnostics/CODES.md";

/// The file's text, or an empty one. Opening it as a document would start an
/// analysis in the language server.
function read(file) {
  try {
    return fs.readFileSync(file, "utf8");
  } catch {
    return "";
  }
}

function toRange(lines, from, to) {
  const start = toPosition(lines, from.line, from.column);
  const end = to ? toPosition(lines, to.line, to.column) : { line: start.line, character: start.character + 1 };
  return new vscode.Range(start.line, start.character, end.line, end.character);
}

/// The `{ uri, diagnostic }` pairs in the JSON output of a `train` command that
/// ran for the project at `root`.
function fromJson(text, root) {
  const files = new Map();
  return diagnostics(text).map((d) => {
    const file = path.resolve(root, d.file);
    if (!files.has(file)) files.set(file, read(file).split("\n"));
    const range = toRange(files.get(file), d, { line: d.end_line, column: d.end_column });
    const more = [d.label, ...(Array.isArray(d.notes) ? d.notes : []), d.help].filter((s) => typeof s === "string" && s);
    const severity = d.severity === "warning" ? vscode.DiagnosticSeverity.Warning : vscode.DiagnosticSeverity.Error;
    const diagnostic = new vscode.Diagnostic(range, [d.message, ...more].join("\n"), severity);
    diagnostic.source = "train";
    diagnostic.code = { value: String(d.code), target: vscode.Uri.parse(CODES) };
    return { uri: vscode.Uri.file(file), diagnostic };
  });
}

/// Replaces what `collection` shows by `found`.
function publish(collection, found) {
  const byFile = new Map();
  for (const { uri, diagnostic } of found) {
    const key = uri.toString();
    if (!byFile.has(key)) byFile.set(key, [uri, []]);
    byFile.get(key)[1].push(diagnostic);
  }
  collection.clear();
  collection.set([...byFile.values()]);
}

/// Type-checks every ticket of a project and runs none: no test has `:::` in its
/// name. `--locked` leaves `freight.lock` alone.
function checkTickets(train, root, token) {
  return run(train, ["test", "--locked", "--message-format", "json", ":::"], { cwd: root, token });
}

/// Shows the errors of tickets when one is opened or saved. The language server
/// reads a project from `src/main.train`, which no ticket is part of.
function tickets(app) {
  const collection = vscode.languages.createDiagnosticCollection("train-tickets");
  const shown = new Map();
  const busy = new Map();
  const check = async (root) => {
    // While one check runs, any number of saves ask for one more.
    if (busy.has(root)) return busy.set(root, true);
    busy.set(root, false);
    const done = await checkTickets(app.tools().train, root);
    const again = busy.get(root);
    busy.delete(root);
    if (again) return check(root);
    shown.set(root, fromJson(done.stderr, root).filter((p) => p.uri.fsPath.endsWith(".ticket")));
    publish(collection, [...shown.values()].flat());
  };
  const inspect = (document) => {
    if (document.languageId !== "train-ticket" || document.uri.scheme !== "file") return undefined;
    const wanted = vscode.workspace.getConfiguration("train.test", document.uri).get("checkOnSave", true);
    const root = findProject(document.uri.fsPath);
    return wanted && root && app.tools() && vscode.workspace.isTrusted ? check(root) : undefined;
  };
  app.subscribe(collection, vscode.workspace.onDidOpenTextDocument(inspect), vscode.workspace.onDidSaveTextDocument(inspect));
  return () => vscode.workspace.textDocuments.forEach(inspect);
}

/// Runs `trainlint` on files that are opened or saved and offers its fixes. It
/// reads the file on disk, so a changed document has no warnings until it is saved.
function lint(app, selector) {
  const collection = vscode.languages.createDiagnosticCollection("train-lint");
  const fixes = new Map();
  const forget = (uri) => {
    collection.delete(uri);
    fixes.delete(uri.toString());
  };
  const inspect = async (document) => {
    if (document.uri.scheme !== "file" || !vscode.languages.match(selector, document)) return;
    const tools = app.tools();
    const wanted = vscode.workspace.getConfiguration("train.lint", document.uri).get("enabled", true);
    if (!tools || !tools.lint || !wanted) return forget(document.uri);
    const { version } = document;
    const done = await run(tools.lint, ["--quiet", document.uri.fsPath], { timeout: 10000, cwd: path.dirname(document.uri.fsPath) });
    let bytes;
    try {
      bytes = await fs.promises.readFile(document.uri.fsPath);
    } catch {
      return;
    }
    if (document.isClosed || document.version !== version || bytes.toString("utf8") !== document.getText()) return;
    const range = (w) => {
      const [start, end] = [w.start, w.end].map((at) => document.positionAt(bytes.subarray(0, at).toString("utf8").length));
      return new vscode.Range(start, end);
    };
    const offers = [];
    const shown = lintWarnings(done.stdout).slice(0, 500).map((w) => {
      const d = new vscode.Diagnostic(range(w), w.message, vscode.DiagnosticSeverity.Warning);
      d.source = "trainlint";
      d.code = { value: w.code, target: vscode.Uri.parse(CODES) };
      if (w.code === "L0001") d.tags = [vscode.DiagnosticTag.Unnecessary];
      if (w.fix) offers.push({ diagnostic: d, title: w.help || w.message, range: range(w.fix), text: w.fix.text });
      return d;
    });
    collection.set(document.uri, shown);
    fixes.set(document.uri.toString(), offers);
  };
  const actions = {
    provideCodeActions(document, range) {
      return (fixes.get(document.uri.toString()) || [])
        .filter((f) => f.diagnostic.range.intersection(range))
        .map((f) => {
          const title = f.title[0].toUpperCase() + f.title.slice(1);
          const action = new vscode.CodeAction(title, vscode.CodeActionKind.QuickFix);
          action.diagnostics = [f.diagnostic];
          action.edit = new vscode.WorkspaceEdit();
          action.edit.replace(document.uri, f.range, f.text);
          return action;
        });
    },
  };
  app.subscribe(
    collection,
    vscode.workspace.onDidOpenTextDocument(inspect),
    vscode.workspace.onDidSaveTextDocument(inspect),
    vscode.workspace.onDidChangeTextDocument((e) => e.contentChanges.length && forget(e.document.uri)),
    vscode.workspace.onDidCloseTextDocument((d) => forget(d.uri)),
    vscode.languages.registerCodeActionsProvider(selector, actions, {
      providedCodeActionKinds: [vscode.CodeActionKind.QuickFix],
    })
  );
  return () => vscode.workspace.textDocuments.forEach(inspect);
}

module.exports = { checkTickets, fromJson, lint, publish, read, tickets, toRange };
