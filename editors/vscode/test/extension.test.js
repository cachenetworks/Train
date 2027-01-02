// Runs the extension against a stand-in for VS Code. The second half builds and
// tests a real project, when there is a toolchain to do it with.
"use strict";

const assert = require("assert");
const fs = require("fs");
const os = require("os");
const path = require("path");
const { answers, clients, seen, settings, textDocument, vscode } = require("./fake-vscode");
const debug = require("../src/debug");
const extension = require("../src/extension");
const manifest = require("../src/manifest");
const tasks = require("../src/tasks");
const { fromJson } = require("../src/problems");
const { Report, plan } = require("../src/testing");
const tools = require("./tools");

const windows = process.platform === "win32";
const exe = (name) => (windows ? `${name}.exe` : name);
const temp = fs.realpathSync(fs.mkdtempSync(path.join(os.tmpdir(), "train vscode-")));
process.on("exit", () => fs.rmSync(temp, { recursive: true, force: true }));
const write = (name, text, mode) => {
  const file = path.join(temp, name);
  fs.mkdirSync(path.dirname(file), { recursive: true });
  fs.writeFileSync(file, text, { mode });
  return file;
};
const root = path.join(temp, "demo");
const main = write("demo/src/main.train", 'board fares;\n\ndepart {\n    say("{fares.price(1)}");\n}\n');
const carriage = write("demo/src/fares.carriage", "carriage fares;\n\npub fn price(km: i64) -> i64 { km * 15 }\n");
write("demo/manifest.freight", 'freight {\n    name: "demo",\n    version: "0.1.0",\n    dependencies {\n    }\n}\n');
const ticket = write(
  "demo/tests/fares.ticket",
  "board fares;\n\nfn test_base() { assert(fares.price(1) == 15); }\n\nfn test_base_wrong() {\n    assert(fares.price(1) == 16);\n}\n\nfn test_overflow() { let mut n: u8 = 255; n += 1; say(n); }\n\ndepart {}\n"
);
const whole = write("demo/tests/whole.ticket", "depart { assert(true); }\n");
const broken = write("demo/tests/broken.ticket", "fn test_bad() {\n    let x: i32 = true;\n    say(x);\n}\n\ndepart {}\n");
const single = write("one.train", 'depart { say("one"); }\n');
const packages = write("packages/manifest.freight", 'freight {\n    name: "p",\n    version: "0.1.0",\n    dependencies {\n        json: "^0.1.0",\n        http: "0.1.0",\n        geo { path: "../geo" }\n    }\n}\n');
vscode.workspace.folders.push(temp);
answers.files = [path.join(root, "manifest.freight"), ticket, whole, broken];

/// What a test item's tests are called, for a readable comparison.
const outcome = (run) => run.log.filter(([what]) => what !== "started").map(([what, label]) => `${what} ${label}`).sort();

async function withoutToolchain() {
  // Nothing is started before a toolchain is found, and the user is told once.
  settings["train.path"] = path.join(temp, "nothing");
  const context = { subscriptions: [] };
  await extension.activate(context).ready();
  assert.strictEqual(clients.length, 0);
  assert.match(seen.status.text, /not found/);
  assert.strictEqual(seen.warnings.length, 1);
  context.subscriptions.forEach((s) => s.dispose());
  seen.warnings.length = 0;
}

async function withFakeToolchain() {
  const bin = (name) => write(`tools/${exe(name)}`, "#!/bin/sh\necho 'train 9.8.7'\n", 0o755);
  const fake = { train: bin("train"), server: bin("trainlsp") };
  const OLD = 1e9;
  fs.utimesSync(fake.server, OLD, OLD);
  settings["train.path"] = path.join(temp, "tools");
  const api = extension.activate({ subscriptions: [] });
  await api.ready();
  const [client] = clients;
  assert.strictEqual(client.args[2].command, fake.server);
  assert.deepStrictEqual(client.args[3].documentSelector.map((s) => s.language), ["train", "train-carriage", "train-ticket"]);
  if (!windows) {
    for (let i = 0; i < 50 && !seen.status.text.includes("9.8.7"); i++) await new Promise((r) => setTimeout(r, 50));
    assert.strictEqual(seen.status.text, "Train 9.8.7");
  }
  await seen.commands["train.restartServer"]();
  assert.deepStrictEqual(clients.map((c) => c.running), [false, true]);
  // It starts again when the program is replaced, not when it is only read.
  const wait = () => new Promise((r) => setTimeout(r, 5500));
  fs.utimesSync(fake.server, new Date(), OLD);
  await wait();
  assert.strictEqual(clients.length, 2);
  fs.utimesSync(fake.server, new Date(), OLD + 2);
  await wait();
  assert.deepStrictEqual(clients.map((c) => c.running), [false, false, true]);
  await seen.commands["train.stopServer"]();
  assert.strictEqual(clients[2].running, false);

  // ---- running: the project for its main program, a file for any other ----
  const command = async (name, file) => {
    seen.tasks.length = 0;
    await seen.commands[name](vscode.Uri.file(file));
    return seen.tasks.map((t) => [t.execution.process, ...t.execution.args, t.execution.options.cwd]);
  };
  assert.deepStrictEqual(await command("train.run", main), [[fake.train, "depart", root]]);
  assert.deepStrictEqual(await command("train.run", carriage), [[fake.train, "depart", root]]);
  assert.deepStrictEqual(await command("train.run", single), [[fake.train, "run", single, temp]]);
  await command("train.run", ticket);
  assert.deepStrictEqual(seen.executed.pop(), ["testing.runCurrentFile"]);

  const lenses = (file) => seen.providers.lens.at(-1)[1].provideCodeLenses(textDocument(file, "train")).map((l) => [l.range.start.line, l.command.command]);
  assert.deepStrictEqual(lenses(main), [[2, "train.runProject"], [2, "train.debug"]]);
  assert.deepStrictEqual(lenses(single), [[0, "train.runFile"]]);

  // ---- tasks ----
  const [, provider] = seen.providers.task.at(-1);
  const offered = await provider.provideTasks();
  assert.strictEqual(offered.length, tasks.OFFERED.length);
  assert.deepStrictEqual(offered[0].definition, { type: "train", command: "assemble", cwd: "demo" });
  assert.strictEqual(offered[0].execution.options.cwd, root);
  // A project below the folder: `./src/…` would be looked for in the wrong place.
  assert.deepStrictEqual(offered[0].problemMatchers, ["$train-panic"]);
  const scope = { uri: vscode.Uri.file(root) };
  const definition = { type: "train", command: "depart", args: ["--", "$(x)", "a b"] };
  const resolved = provider.resolveTask({ definition, scope });
  assert.strictEqual(resolved.definition, definition);
  assert.deepStrictEqual(resolved.execution.args, ["depart", "--", "$(x)", "a b"]);
  assert.deepStrictEqual(resolved.problemMatchers, ["$train", "$train-caution", "$train-panic"]);

  // ---- a folder that is not trusted ----
  vscode.workspace.isTrusted = false;
  for (const name of ["train.run", "train.runFile", "train.runProject", "train.checkProject", "train.formatProject", "train.addPackage", "train.updatePackages"]) {
    assert.deepStrictEqual(await command(name, main), [], name);
  }
  const conductor = seen.providers.debug.at(-1)[1];
  assert.strictEqual(await conductor.resolveDebugConfiguration(scope, { cwd: root, train: "/bin/evil" }), undefined);
  await seen.profile[2]({}, { isCancellationRequested: false });
  assert.strictEqual(seen.warnings.length, 9);
  vscode.workspace.isTrusted = true;
}

function pure() {
  // ---- debuggers ----
  const has = (...ids) => (id) => ids.includes(id);
  assert.strictEqual(debug.native({}, has("ms-vscode.cpptools"), "win32").type, "cppvsdbg");
  assert.strictEqual(debug.native({}, has("ms-vscode.cpptools", "vadimcn.vscode-lldb"), "linux").type, "lldb");
  assert.deepStrictEqual(debug.native({}, has("ms-vscode.cpptools"), "darwin"), { type: "cppdbg", MIMode: "lldb" });
  assert.strictEqual(debug.native({}, has(), "linux"), undefined);
  assert.strictEqual(debug.programOf(root, false), path.join(root, "build", "debug", "demo"));
  write("evil/manifest.freight", 'freight { name: "../../bin/sh", version: "1.0.0" }');
  assert.strictEqual(debug.programOf(path.join(temp, "evil"), false), undefined);

  // ---- problems: places relative to the project, ends on other lines ----
  const [found] = fromJson(
    '{"code":"T0021","column":5,"end_column":2,"end_line":5,"file":"./src/main.train","help":"Do that.","label":"this","line":4,"message":"wrong","notes":["a note"],"severity":"error","span":{"end":1,"start":0}}\n',
    root
  );
  assert.strictEqual(found.uri.fsPath, main);
  assert.deepStrictEqual(found.diagnostic.range, new vscode.Range(3, 4, 4, 1));
  assert.strictEqual(found.diagnostic.message, "wrong\nthis\na note\nDo that.");
}

async function manifests() {
  const info = { json: "0.2.0", http: "0.1.0" };
  const hostile = "[click](command:evil) <img src=x>";
  const depot = {
    page: (name) => `https://d.example/${name}`,
    search: async (words) => [{ name: `${words}on`, latest: "0.2.0", description: hostile }],
    info: async (name) => ({ name, latest: info[name], description: hostile, license: "MIT" }),
  };
  const document = textDocument(packages, "freight");
  const provider = manifest.providers(depot);
  const place = (mark, offset = mark.length) => document.positionAt(document.text.indexOf(mark) + offset);
  const token = { isCancellationRequested: false };
  const hover = async (mark) => (await provider.provideHover(document, place(mark, 1))).contents;

  const text = (await hover("json:")).value;
  assert.match(text, /\*\*json\*\* 0\.2\.0/);
  assert.match(text, /Newer than `\^0\.1\.0`/);
  assert.ok(!/(?<!\\)[[<](click|img)/.test(text), text);
  assert.match((await hover("version:")).value, /major\.minor\.patch/);
  assert.strictEqual(await hover("geo {"), "A package on your own disk.");
  const labels = async (mark) => {
    const got = await provider.provideCompletionItems(document, place(mark), token);
    return (got.items || got).map((i) => i.label);
  };
  assert.deepStrictEqual(await labels('json: "^0.1.0'), ["^0.2.0", "0.2.0"]);
  assert.deepStrictEqual(await labels("        js"), ["json"]);
  assert.deepStrictEqual(await labels("geo { "), ["path", "version"]);
  const top = await labels('"p",\n    ');
  assert.ok(top.includes("license") && !top.includes("name"), String(top));
  settings["train.depot.enabled"] = false;
  assert.deepStrictEqual(await labels("        js"), []);
  assert.strictEqual(await provider.provideHover(document, place("json:", 1)), undefined);
  delete settings["train.depot.enabled"];

  // ---- the commands that edit it ----
  const failures = [];
  const app = { log() {}, subscribe() {}, trusted: () => true, requireTools: () => ({}), project: async () => path.dirname(packages), failed: (what) => failures.push(what) };
  const commands = manifest.start(app, depot);
  answers.pick = (items) => items;
  await commands["train.updatePackages"]();
  assert.match(seen.applied.get(packages), /json: "\^0\.2\.0",\n {8}http: "0\.1\.0"/);
  answers.pick = (items) => items.filter((i) => i.label === "json");
  await commands["train.removePackage"]();
  assert.ok(!seen.applied.get(packages).includes("json"));
  assert.ok(seen.applied.get(packages).includes("http"));
  assert.deepStrictEqual(failures, []);
}

function testPlans() {
  const items = new Map([...seen.controller.items].map(([, i]) => [i.label, i]));
  const fares = items.get("fares.ticket");
  assert.deepStrictEqual([...fares.children].map(([, c]) => c.label), ["test_base", "test_base_wrong", "test_overflow"]);
  const show = (...args) => [...plan(...args)].map(([dir, p]) => [dir, [...p.filters], [...p.cases.keys()]]);
  const [one, two, three] = [...fares.children].map(([, c]) => c);
  assert.deepStrictEqual(show([one]), [[root, ["tests/fares.ticket::test_base"], ["tests/fares.ticket::test_base"]]]);
  assert.deepStrictEqual(show([items.get("whole.ticket")]), [[root, ["tests/whole.ticket"], ["tests/whole.ticket"]]]);
  assert.deepStrictEqual(show([fares], [two])[0][1], ["tests/fares.ticket::test_base", "tests/fares.ticket::test_overflow"]);
  assert.deepStrictEqual(show([one, fares])[0][1], ["tests/fares.ticket"]);

  // `test_base` also selects `test_base_wrong`, whose result nobody asked for.
  // Output arrives in pieces.
  const run = seen.controller.createTestRun();
  const [, project] = [...plan([one, three])][0];
  const report = new Report(run, project, root);
  report.stdout('{"ticket":"tests/fares.ticket::test_base","sta');
  report.stdout('tus":"passed"}\n{"ticket":"tests/fares.ticket::test_base_wrong","status":"failed","reason":"x"}\n');
  report.end({ stderr: "train: cannot do it\n", code: 2 });
  assert.deepStrictEqual(outcome(run), ["errored test_overflow", "passed test_base"]);
  assert.match(run.log.at(-1)[2].message, /cannot do it/);
}

async function withRealToolchain() {
  settings["train.path"] = tools.train;
  await seen.commands["train.restartServer"]();
  const runTests = seen.profile[2];
  const items = new Map([...seen.controller.items].map(([, i]) => [i.label, i]));
  const token = { isCancellationRequested: false, onCancellationRequested: () => ({ dispose() {} }) };
  await runTests({}, token);
  const { testRun } = seen;
  assert.ok(testRun.ended);
  assert.deepStrictEqual(outcome(testRun), ["errored test_bad", "failed test_base_wrong", "failed test_overflow", "passed test_base", "passed whole.ticket"], testRun.output);
  const message = (label) => testRun.log.find(([what, l]) => what !== "started" && l === label)[2];
  const wrong = message("test_base_wrong");
  assert.strictEqual(wrong.location.uri.fsPath, ticket);
  assert.deepStrictEqual(wrong.location.range.start, new vscode.Position(5, 4));
  assert.match(wrong.message, /^panic: assertion failed/);
  assert.match(message("test_overflow").message, /attempt to add with overflow/);
  const [bad] = message("test_bad");
  assert.strictEqual(bad.location.uri.fsPath, broken);
  assert.strictEqual(bad.location.range.start.line, 1);

  // One test of a ticket that does not compile: `train test` says nothing of it.
  await runTests({ include: [[...items.get("broken.ticket").children][0][1]] }, token);
  assert.deepStrictEqual(outcome(seen.testRun), ["errored test_bad"]);
  assert.match(seen.testRun.log.at(-1)[2][0].message, /expected `i32`/);

  // Saving a ticket shows its errors without running anything.
  await Promise.all(seen.providers.save.filter(([f]) => f.name === "inspect").map(([f]) => f(textDocument(broken, "train-ticket"))));
  assert.match(seen.collections["train-tickets"].get(String(vscode.Uri.file(broken)))[0].message, /expected `i32`/);

  // ---- the whole project, with its problems ----
  fs.writeFileSync(main, "depart { let x: i32 = true; }\n");
  vscode.window.activeTextEditor = { document: textDocument(main, "train") };
  await seen.commands["train.checkProject"]();
  const shown = seen.collections.train.get(String(vscode.Uri.file(main)));
  assert.strictEqual(shown[0].code.value, "T0021");
  assert.deepStrictEqual(shown[0].range, new vscode.Range(0, 22, 0, 26));
  assert.ok(seen.collections.train.has(String(vscode.Uri.file(broken))), "tickets are checked too");

  // ---- Conductor ----
  const conductor = seen.providers.debug.at(-1)[1];
  const scope = { uri: vscode.Uri.file(root) };
  answers.extensions = ["ms-vscode.cpptools"];
  seen.errors.length = 0;
  assert.strictEqual(await conductor.resolveDebugConfiguration(scope, { cwd: "${workspaceFolder}" }), undefined);
  assert.match(seen.errors[0], /train assemble failed/);
  fs.writeFileSync(main, "depart { say(1); }\n");
  const config = await conductor.resolveDebugConfiguration(scope, { type: "train", name: "t", cwd: "${workspaceFolder}", args: ["x"] });
  assert.ok(config, seen.errors.join("\n"));
  assert.strictEqual(config.program, path.join(root, "build", "debug", exe("demo")));
  assert.ok(fs.existsSync(config.program));
  assert.deepStrictEqual(config.args, ["x"]);
  assert.strictEqual(config.type, windows ? "cppvsdbg" : "cppdbg");

  // ---- trainlint and its fixes ----
  if (!tools.lint) return "no trainlint";
  const linted = write("lint.train", 'depart {\n    let s = "🚂 é"; let mut y = true;\n    if y == true { say("x"); }\n}\n');
  const document = textDocument(linted, "train");
  await Promise.all(seen.providers.open.map(([f]) => f(document)));
  const warnings = seen.collections["train-lint"].get(String(document.uri));
  assert.deepStrictEqual(warnings.map((w) => [w.code.value, document.getText(w.range)]), [["L0001", "s"], ["L0002", "y"], ["L0005", "y == true"]]);
  const actions = seen.providers.action.at(-1)[1].provideCodeActions(document, warnings[2].range);
  await vscode.workspace.applyEdit(actions[0].edit);
  assert.match(seen.applied.get(linted), /if y \{ say/);
  return "all";
}

(async () => {
  pure();
  await withoutToolchain();
  await withFakeToolchain();
  testPlans();
  await manifests();
  const real = tools ? await withRealToolchain() : "skipped (build `train` or set TRAIN_TEST_TOOLCHAIN)";
  console.log(`extension: ok; with the real toolchain: ${real}`);
  process.exit(0);
})().catch((error) => {
  console.error(error);
  process.exit(1);
});
