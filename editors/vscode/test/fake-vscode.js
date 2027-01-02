// A small stand-in for the `vscode` module: enough of it for the tests to run
// the extension in plain Node. `require` of this file puts it in place.
"use strict";

const fs = require("fs");
const Module = require("module");
const path = require("path");
const { fileURLToPath, pathToFileURL } = require("url");

class Position {
  constructor(line, character) {
    Object.assign(this, { line, character });
  }
}
class Range {
  constructor(a, b, c, d) {
    [this.start, this.end] = a instanceof Position ? [a, b] : [new Position(a, b), new Position(c, d)];
  }
  intersection(other) {
    const before = (x, y) => x.line < y.line || (x.line === y.line && x.character < y.character);
    return before(this.end, other.start) || before(other.end, this.start) ? undefined : this;
  }
}
class Uri {
  constructor(text) {
    this.text = text;
    this.scheme = text.split(":")[0];
  }
  static file(file) {
    return new Uri(pathToFileURL(file).href);
  }
  static parse(text) {
    return new Uri(text);
  }
  static joinPath(base, ...parts) {
    return Uri.file(path.join(base.fsPath, ...parts));
  }
  get fsPath() {
    return fileURLToPath(this.text);
  }
  toString() {
    return this.text;
  }
}
class Diagnostic {
  constructor(range, message, severity) {
    Object.assign(this, { range, message, severity });
  }
}
class WorkspaceEdit {
  constructor() {
    this.changes = [];
  }
  replace(uri, range, text) {
    this.changes.push({ uri, range, text });
  }
}
class MarkdownString {
  constructor(value = "") {
    this.value = value;
  }
  appendMarkdown(text) {
    this.value += text;
    return this;
  }
  appendText(text) {
    this.value += text.replace(/[\\`*_{}[\]()#+\-!~<>]/g, "\\$&");
    return this;
  }
}

/// A document with the methods the extension uses.
function textDocument(file, languageId, text = fs.readFileSync(file, "utf8")) {
  return {
    uri: Uri.file(file), fileName: file, languageId, version: 1, text,
    getText(range) {
      return range ? this.text.slice(this.offsetAt(range.start), this.offsetAt(range.end)) : this.text;
    },
    offsetAt(p) {
      return this.text.split("\n").slice(0, p.line).reduce((n, l) => n + l.length + 1, 0) + p.character;
    },
    positionAt(offset) {
      const lines = this.text.slice(0, offset).split("\n");
      return new Position(lines.length - 1, lines[lines.length - 1].length);
    },
    getWordRangeAtPosition(p, pattern) {
      const at = this.offsetAt(p);
      for (const m of this.text.matchAll(new RegExp(pattern.source, "g"))) {
        if (m.index <= at && at <= m.index + m[0].length) return new Range(this.positionAt(m.index), this.positionAt(m.index + m[0].length));
      }
      return undefined;
    },
    save() {
      fs.writeFileSync(file, this.text);
      return Promise.resolve(true);
    },
  };
}

class Collection extends Map {
  set(uri, list) {
    if (Array.isArray(uri)) uri.forEach(([u, l]) => super.set(String(u), l));
    else super.set(String(uri), list);
    return this;
  }
  delete(uri) {
    return super.delete(String(uri));
  }
  dispose() {}
}

const seen = { commands: {}, collections: {}, errors: [], infos: [], warnings: [], executed: [], tasks: [], status: undefined, providers: {} };
const settings = {};
const answers = { info: undefined, error: undefined, warning: undefined, pick: undefined, files: [], extensions: [] };
const event = () => ({ dispose() {} });
const register = (name) => (...args) => {
  (seen.providers[name] = seen.providers[name] || []).push(args);
  return { dispose() {} };
};
const say = (list, answer) => (text) => {
  list.push(text);
  return Promise.resolve(answers[answer]);
};

const vscode = {
  Position, Range, Uri, Diagnostic, WorkspaceEdit, MarkdownString,
  Location: class { constructor(uri, range) { Object.assign(this, { uri, range }); } },
  TestMessage: class { constructor(message) { this.message = message; } },
  Hover: class { constructor(contents, range) { Object.assign(this, { contents, range }); } },
  CodeLens: class { constructor(range, command) { Object.assign(this, { range, command }); } },
  CodeAction: class { constructor(title, kind) { Object.assign(this, { title, kind }); } },
  CompletionItem: class { constructor(label, kind) { Object.assign(this, { label, kind }); } },
  CompletionList: class { constructor(items, isIncomplete) { Object.assign(this, { items, isIncomplete }); } },
  SnippetString: class { constructor(value) { this.value = value; } },
  ThemeColor: class { constructor(id) { this.id = id; } },
  ProcessExecution: class { constructor(process, args, options) { Object.assign(this, { process, args, options }); } },
  Task: class { constructor(definition, scope, name, source, execution, problemMatchers) { Object.assign(this, { definition, scope, name, source, execution, problemMatchers }); } },
  TaskScope: { Workspace: 2 }, TaskGroup: { Build: "build", Test: "test", Clean: "clean" },
  DiagnosticSeverity: { Error: 0, Warning: 1 }, DiagnosticTag: { Unnecessary: 1 },
  CodeActionKind: { QuickFix: "quickfix" }, CompletionItemKind: { Property: 9, Module: 8, Value: 11 },
  StatusBarAlignment: { Right: 2 }, ProgressLocation: { Window: 10, Notification: 15 },
  ConfigurationTarget: { Global: 1, WorkspaceFolder: 3 }, TestRunProfileKind: { Run: 1 }, DebugConfigurationProviderTriggerKind: { Dynamic: 2 },
  env: { openExternal: (uri) => seen.executed.push(["open", String(uri)]) },
  extensions: { getExtension: (id) => (answers.extensions.includes(id) ? {} : undefined) },
  commands: {
    registerCommand: (name, run) => ((seen.commands[name] = run), { dispose() {} }),
    executeCommand: (...args) => (seen.executed.push(args), Promise.resolve()),
  },
  tasks: { registerTaskProvider: register("task"), executeTask: (task) => (seen.tasks.push(task), Promise.resolve()) },
  debug: { registerDebugConfigurationProvider: register("debug"), startDebugging: () => Promise.resolve(true) },
  languages: {
    createDiagnosticCollection: (name) => (seen.collections[name] = new Collection()),
    match: (selector, document) => [].concat(selector).some((s) => s.language === document.languageId),
    registerCodeActionsProvider: register("action"), registerCodeLensProvider: register("lens"),
    registerCompletionItemProvider: register("completion"), registerHoverProvider: register("hover"),
  },
  tests: {
    createTestController: () => {
      const collection = () => {
        const items = new Map();
        return {
          get size() { return items.size; },
          get: (id) => items.get(id), add: (i) => items.set(i.id, i), delete: (id) => items.delete(id),
          forEach: (f) => items.forEach((i) => f(i)), [Symbol.iterator]: () => items[Symbol.iterator](),
          replace(list, parent) { items.clear(); list.forEach((i) => items.set(i.id, i)); void parent; },
        };
      };
      return (seen.controller = {
        items: collection(),
        createTestItem(id, label, uri) {
          const item = { id, label, uri, children: collection() };
          const replace = item.children.replace;
          item.children.replace = (list) => (list.forEach((c) => (c.parent = item)), replace(list));
          return item;
        },
        createRunProfile: (...args) => (seen.profile = args),
        createTestRun: () => (seen.testRun = {
          log: [], output: "", ended: false,
          started(i) { this.log.push(["started", i.label]); }, passed(i) { this.log.push(["passed", i.label]); },
          skipped(i) { this.log.push(["skipped", i.label]); }, failed(i, m) { this.log.push(["failed", i.label, m]); },
          errored(i, m) { this.log.push(["errored", i.label, m]); }, appendOutput(t) { this.output += t; }, end() { this.ended = true; },
        }),
        dispose() {},
      });
    },
  },
  window: {
    activeTextEditor: undefined,
    createOutputChannel: () => ({ text: "", appendLine(t) { this.text += `${t}\n`; }, show() {}, dispose() {} }),
    createStatusBarItem: () => (seen.status = { show() {}, dispose() {} }),
    showErrorMessage: say(seen.errors, "error"), showInformationMessage: say(seen.infos, "info"), showWarningMessage: say(seen.warnings, "warning"),
    setStatusBarMessage: () => {}, showTextDocument: () => Promise.resolve(),
    showQuickPick: (items) => Promise.resolve(answers.pick && answers.pick(items)),
    withProgress: (_, work) => work({}, undefined), onDidChangeWindowState: event,
  },
  workspace: {
    isTrusted: true, textDocuments: [], folders: [],
    getConfiguration: (section) => ({ get: (name, otherwise) => (`${section}.${name}` in settings ? settings[`${section}.${name}`] : otherwise) }),
    getWorkspaceFolder(uri) {
      const found = this.folders.find((f) => !path.relative(f, uri.fsPath).startsWith(".."));
      return found && { uri: Uri.file(found), name: path.basename(found) };
    },
    asRelativePath: (uri) => path.basename(uri.fsPath),
    findFiles: (pattern) => Promise.resolve(answers.files.filter((f) => f.endsWith(pattern.endsWith(".ticket") ? ".ticket" : "manifest.freight")).map(Uri.file)),
    fs: { readFile: (uri) => fs.promises.readFile(uri.fsPath) },
    openTextDocument: (uri) => Promise.resolve(textDocument(uri.fsPath, "freight")),
    async applyEdit(edit) {
      // Later places first, so that the earlier ones stay right.
      const byFile = new Map();
      for (const c of edit.changes) byFile.set(c.uri.fsPath, [...(byFile.get(c.uri.fsPath) || []), c]);
      seen.applied = new Map();
      for (const [file, changes] of byFile) {
        const d = textDocument(file, "");
        const places = changes.map((c) => [d.offsetAt(c.range.start), d.offsetAt(c.range.end), c.text]).sort((a, b) => b[0] - a[0]);
        seen.applied.set(file, places.reduce((text, [from, to, by]) => text.slice(0, from) + by + text.slice(to), d.text));
      }
      return true;
    },
    saveAll: () => Promise.resolve(true),
    createFileSystemWatcher: () => ({ onDidCreate: event, onDidChange: event, onDidDelete: event, dispose() {} }),
    onDidOpenTextDocument: register("open"), onDidSaveTextDocument: register("save"), onDidChangeTextDocument: register("change"),
    onDidCloseTextDocument: register("close"), onDidChangeConfiguration: event, onDidGrantWorkspaceTrust: event,
  },
};

const clients = [];
class LanguageClient {
  constructor(...args) {
    this.args = args;
    clients.push(this);
  }
  start() {
    this.running = true;
    return Promise.resolve();
  }
  stop() {
    return this.dispose();
  }
  dispose() {
    this.running = false;
    return Promise.resolve();
  }
}
const load = Module._load;
Module._load = function (request, ...rest) {
  if (request === "vscode") return vscode;
  if (request === "vscode-languageclient/node") return { LanguageClient };
  return load.call(this, request, ...rest);
};

module.exports = { answers, clients, seen, settings, textDocument, vscode };
