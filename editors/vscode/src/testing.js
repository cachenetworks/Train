// The Testing view: finds the tests in `.ticket` files and runs them with
// `train test`.
"use strict";

const path = require("path");
const vscode = require("vscode");
const { findTests, panicPlace, testResults } = require("./parse");
const { fromJson, read, toRange } = require("./problems");
const { findProject, run } = require("./toolchain");

/// The project of a ticket that `train test` runs: one below its `tests` folder.
function ticketOf(uri) {
  const root = findProject(uri.fsPath);
  if (!root) return undefined;
  const id = path.relative(root, uri.fsPath).split(path.sep).join("/");
  return id.startsWith("tests/") ? { root, id } : undefined;
}

/// What to run, by project: the ids `train` uses, `tests/x.ticket::test_name`,
/// each with its item, and the filters that select them.
function plan(items, excluded = []) {
  const projects = new Map();
  const skip = new Set(excluded);
  const at = (item) => {
    const ticket = ticketOf(item.uri);
    if (!ticket) return undefined;
    if (!projects.has(ticket.root)) projects.set(ticket.root, { cases: new Map(), files: new Map(), filters: new Set() });
    const project = projects.get(ticket.root);
    project.files.set(ticket.id, item.parent || item);
    return { project, id: ticket.id };
  };
  const addTest = (item) => {
    const place = !skip.has(item) && at(item);
    if (!place) return;
    const id = `${place.id}::${item.label}`;
    place.project.cases.set(id, item);
    place.project.filters.add(id);
  };
  for (const item of items) {
    if (skip.has(item)) continue;
    if (item.parent) {
      addTest(item);
      continue;
    }
    const children = [...item.children].map(([, child]) => child);
    if (children.some((child) => skip.has(child))) children.forEach(addTest);
    else {
      const place = at(item);
      if (!place) continue;
      // The file's own id selects all its tests. Without `test_` functions the
      // file itself is the test.
      if (children.length === 0) place.project.cases.set(place.id, item);
      for (const child of children) place.project.cases.set(`${place.id}::${child.label}`, child);
      for (const child of children) place.project.filters.delete(`${place.id}::${child.label}`);
      place.project.filters.add(place.id);
    }
  }
  return projects;
}

/// Tells `testRun` about the output of `train test` as it arrives, and about
/// the tests it says nothing of when it has ended.
class Report {
  constructor(testRun, project, root) {
    this.run = testRun;
    this.project = project;
    this.root = root;
    this.waiting = new Map(project.cases);
    this.rest = "";
  }

  stdout(text) {
    const whole = this.rest + text;
    const cut = whole.lastIndexOf("\n") + 1;
    this.rest = whole.slice(cut);
    for (const result of testResults(whole.slice(0, cut))) this.result(result);
  }

  result({ ticket, status, reason }) {
    this.run.appendOutput(`${status === "passed" ? "passed" : "FAILED"}  ${ticket}\r\n`);
    // A ticket that does not compile is reported as one file: `end` does that.
    const item = this.waiting.get(ticket);
    if (!item || reason === "did not compile") return;
    this.waiting.delete(ticket);
    if (status === "passed") {
      this.run.passed(item);
      return;
    }
    const why = String(reason);
    this.run.appendOutput(`${why.replace(/\r?\n/g, "\r\n")}\r\n`, undefined, item);
    const message = new vscode.TestMessage(why.replace(/^exited with \d+\n(?:train: )?/, ""));
    const place = panicPlace(why);
    if (place) {
      const file = path.resolve(this.root, place.file);
      message.location = new vscode.Location(vscode.Uri.file(file), toRange(read(file).split("\n"), place));
    } else if (item.range) message.location = new vscode.Location(item.uri, item.range);
    this.run.failed(item, message);
  }

  end({ stderr, cancelled, error, code }) {
    this.stdout("\n");
    const problems = fromJson(stderr, this.root);
    const plain = stderr.split("\n").filter((l) => l && !l.startsWith("{")).join("\n");
    if (plain) this.run.appendOutput(`${plain.replace(/\r?\n/g, "\r\n")}\r\n`);
    for (const [, item] of this.waiting) {
      if (cancelled) {
        this.run.skipped(item);
        continue;
      }
      // Problems in the ticket itself, else those of what it boards.
      const own = problems.filter((p) => p.uri.toString() === item.uri.toString());
      const shown = own.length ? own : problems;
      const messages = shown.map(({ uri, diagnostic }) => {
        const message = new vscode.TestMessage(diagnostic.message);
        message.location = new vscode.Location(uri, diagnostic.range);
        return message;
      });
      const why = error ? error.message : plain || `train test reported nothing about this test (exit status ${code})`;
      this.run.errored(item, messages.length ? messages : new vscode.TestMessage(why));
    }
  }
}

function start(app) {
  const controller = vscode.tests.createTestController("train", "Train Tests");
  app.subscribe(controller);

  const update = (uri, text) => {
    if (!ticketOf(uri)) return controller.items.delete(uri.toString());
    let file = controller.items.get(uri.toString());
    if (!file) {
      file = controller.createTestItem(uri.toString(), vscode.workspace.asRelativePath(uri), uri);
      controller.items.add(file);
    }
    const starts = [0];
    for (let i = text.indexOf("\n"); i >= 0; i = text.indexOf("\n", i + 1)) starts.push(i + 1);
    const position = (offset) => {
      let line = starts.findIndex((s) => s > offset);
      line = (line < 0 ? starts.length : line) - 1;
      return new vscode.Position(line, offset - starts[line]);
    };
    file.children.replace(
      findTests(text).map((t) => {
        const item = controller.createTestItem(`${uri}::${t.name}`, t.name, uri);
        item.range = new vscode.Range(position(t.start), position(t.end));
        return item;
      })
    );
    // A file without tests of its own is run as one test, from its first line.
    file.range = file.children.size ? undefined : new vscode.Range(0, 0, 0, 0);
  };
  const load = async (uri) => {
    try {
      update(uri, Buffer.from(await vscode.workspace.fs.readFile(uri)).toString("utf8"));
    } catch {
      controller.items.delete(uri.toString());
    }
  };
  const discover = async () => {
    const found = await vscode.workspace.findFiles("**/tests/**/*.ticket", "**/{node_modules,build}/**", 2000);
    const known = new Set(found.map(String));
    controller.items.forEach((item) => known.has(item.id) || controller.items.delete(item.id));
    await Promise.all(found.map(load));
  };
  const ofDocument = (d) => d.uri.scheme === "file" && d.fileName.endsWith(".ticket") && update(d.uri, d.getText());
  const watcher = vscode.workspace.createFileSystemWatcher("**/*.ticket");
  app.subscribe(
    watcher,
    watcher.onDidCreate(load),
    watcher.onDidChange(load),
    watcher.onDidDelete((uri) => controller.items.delete(uri.toString())),
    vscode.workspace.onDidOpenTextDocument(ofDocument),
    vscode.workspace.onDidChangeTextDocument((e) => ofDocument(e.document))
  );
  controller.refreshHandler = discover;
  controller.resolveHandler = (item) => (item ? undefined : discover());
  const ready = discover();

  const runTests = async (request, token) => {
    const tools = app.trusted() && app.requireTools();
    if (!tools) return;
    await vscode.workspace.saveAll(false);
    const testRun = controller.createTestRun(request);
    const all = [...controller.items].map(([, item]) => item);
    try {
      for (const [root, project] of plan(request.include || all, request.exclude)) {
        if (token.isCancellationRequested) break;
        for (const [, item] of project.cases) testRun.started(item);
        const report = new Report(testRun, project, root);
        const extra = vscode.workspace.getConfiguration("train.test", vscode.Uri.file(root)).get("args", []);
        const everything = !request.include && !(request.exclude && request.exclude.length);
        const args = ["test", ...extra, "--message-format", "json", ...(everything ? [] : project.filters)];
        app.log(`${root}: train ${args.join(" ")}`);
        report.end(await run(tools.train, args, { cwd: root, token, onStdout: (text) => report.stdout(text) }));
      }
    } finally {
      testRun.end();
    }
  };
  controller.createRunProfile("Run", vscode.TestRunProfileKind.Run, runTests, true);
  return { controller, ready };
}

module.exports = { Report, plan, start, ticketOf };
