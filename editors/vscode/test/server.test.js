// Talks to the real language server as the extension does: every kind of source
// file under its own language id, and the features the README names.
"use strict";

const assert = require("assert");
const childProcess = require("child_process");
const fs = require("fs");
const os = require("os");
const path = require("path");
const { pathToFileURL } = require("url");
const rpc = require("vscode-jsonrpc/node");
const tools = require("./tools");

if (!tools || !tools.server) {
  console.log("server: skipped (no language server beside `train`)");
  process.exit(0);
}

const root = fs.mkdtempSync(path.join(os.tmpdir(), "train-server-"));
const files = {
  "src/main.train": ["train", "board fares;\n\ndepart {\n    let cost = fares.price(2);\n    say(cost);\n}\n"],
  "src/fares.carriage": ["train-carriage", "carriage fares;\n\n/// The price.\npub fn price(km: i64) -> i64 { km*15 }\n"],
  "tests/fares.ticket": ["train-ticket", "board fares;\n\nfn test_base() {assert(fares.price(1) == 15);}\n\ndepart {}\n"],
};
fs.writeFileSync(path.join(root, "manifest.freight"), 'freight { name: "demo", version: "0.1.0" }');
const uri = (name) => pathToFileURL(path.join(root, name)).href;
for (const [name, [, text]] of Object.entries(files)) {
  fs.mkdirSync(path.dirname(path.join(root, name)), { recursive: true });
  fs.writeFileSync(path.join(root, name), text);
}

const child = childProcess.spawn(tools.server, [], { stdio: ["pipe", "pipe", "inherit"] });
const limit = setTimeout(() => (child.kill(), assert.fail("the server did not answer in time")), 60000);
(async () => {
  const server = rpc.createMessageConnection(new rpc.StreamMessageReader(child.stdout), new rpc.StreamMessageWriter(child.stdin));
  const problems = new Map();
  let heard;
  server.onNotification("textDocument/publishDiagnostics", (p) => {
    problems.set(p.uri, p.diagnostics);
    if (heard) heard();
  });
  server.onRequest("client/registerCapability", () => null);
  server.listen();
  const ask = (method, name, more) => server.sendRequest(`textDocument/${method}`, { textDocument: { uri: uri(name) }, ...more });
  const at = (name, mark, offset = 1) => {
    const before = files[name][1].slice(0, files[name][1].indexOf(mark) + offset).split("\n");
    return { position: { line: before.length - 1, character: before.at(-1).length } };
  };

  const { capabilities, serverInfo } = await server.sendRequest("initialize", { processId: process.pid, rootUri: null, capabilities: { workspace: { didChangeWatchedFiles: { dynamicRegistration: true } } } });
  server.sendNotification("initialized", {});
  for (const name of ["hover", "definition", "documentSymbol", "documentFormatting", "references", "documentHighlight", "rename", "completion", "signatureHelp", "semanticTokens", "workspaceSymbol"]) {
    assert.ok(capabilities[`${name}Provider`], `${name} is not offered`);
  }
  for (const [name, [languageId, text]] of Object.entries(files)) {
    server.sendNotification("textDocument/didOpen", { textDocument: { uri: uri(name), languageId, version: 1, text } });
  }
  // trainlsp 2.5.13 reads a project from src/main.train, so it says nothing
  // about tickets: `tickets` in src/problems.js does.
  const until = async (ready) => {
    while (!ready()) await new Promise((r) => (heard = r));
  };
  await until(() => problems.has(uri("src/main.train")) && problems.has(uri("src/fares.carriage")));
  const broken = files["src/fares.carriage"][1].replace("km*15", "true");
  const change = (version, text) => server.sendNotification("textDocument/didChange", { textDocument: { uri: uri("src/fares.carriage"), version }, contentChanges: [{ text }] });
  change(2, broken);
  await until(() => problems.get(uri("src/fares.carriage")).length);
  assert.strictEqual(problems.get(uri("src/fares.carriage"))[0].code, "T0021");
  change(3, files["src/fares.carriage"][1]);
  await until(() => !problems.get(uri("src/fares.carriage")).length);

  assert.match(JSON.stringify(await ask("hover", "src/main.train", at("src/main.train", "(cost)", 2))), /i64/);
  const target = [await ask("definition", "src/main.train", at("src/main.train", "price"))].flat()[0];
  assert.strictEqual(target.uri, uri("src/fares.carriage"));
  const offered = await ask("completion", "src/main.train", at("src/main.train", "fares.price", 6));
  assert.ok((offered.items || offered).some((i) => i.label === "price"));
  const [edit] = await ask("formatting", "src/fares.carriage", { options: { tabSize: 4, insertSpaces: true } });
  assert.ok(edit.newText.includes("km * 15"));
  const [inTicket] = await ask("formatting", "tests/fares.ticket", { options: { tabSize: 4, insertSpaces: true } });
  assert.ok(inTicket.newText.includes("{ assert("));
  await server.sendRequest("shutdown");
  server.sendNotification("exit");
  console.log(`server: ok with ${serverInfo.name} ${serverInfo.version}`);
})()
  .catch((error) => {
    console.error(error);
    process.exitCode = 1;
  })
  .finally(() => {
    clearTimeout(limit);
    child.kill();
    fs.rmSync(root, { recursive: true, force: true });
  });
