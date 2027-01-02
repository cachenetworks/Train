// Fills in every snippet and has the compiler check the result.
"use strict";

const assert = require("assert");
const fs = require("fs");
const os = require("os");
const path = require("path");
const { run } = require("../src/toolchain");
const tools = require("./tools");

const read = (name) => Object.entries(JSON.parse(fs.readFileSync(path.join(__dirname, "../snippets", name), "utf8")));

/// The text a snippet inserts when nothing is typed: every placeholder's default.
function fill(body) {
  let text = body.join("\n");
  const defaults = new Map();
  for (let old; old !== text; ) {
    old = text;
    text = text.replace(/\$\{(?:(\d+)|\w+):([^${}]*)\}/g, (_, n, value) => {
      if (n && !defaults.has(n)) defaults.set(n, value);
      return value;
    });
  }
  text = text.replace(/\$(\d)/g, (_, n) => defaults.get(n) || "");
  assert.ok(!text.includes("$"), text);
  return text;
}

// Snippets that are whole items; the others are statements, with what they use.
const ITEMS = ["fn", "fnv", "struct", "structi", "enum", "fnr", "async", "extern"];
const USES = {
  sayv: "let value = 1;", fore: "let items = [1, 2];",
  matchr: "let result: Result<i64, String> = Result.Ok(1);", matcho: "let option: Option<i64> = Option.Some(1);",
};

async function check(files) {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "train-snippets-"));
  try {
    fs.mkdirSync(path.join(dir, "src"));
    fs.writeFileSync(path.join(dir, "manifest.freight"), 'freight { name: "snippets", version: "0.1.0" }');
    for (const [name, text] of Object.entries(files)) fs.writeFileSync(path.join(dir, "src", name), text);
    const done = await run(tools.train, ["inspect", "--professional"], { cwd: dir });
    assert.strictEqual(done.code, 0, `${done.stderr}\n${files["main.train"]}`);
  } finally {
    fs.rmSync(dir, { recursive: true, force: true });
  }
}

(async () => {
  const snippets = read("train.code-snippets");
  let program = "board railway.text;\nasync fn workers(n: i64) -> i64 { n }\n";
  const extra = {};
  snippets.forEach(([, { prefix, body }], i) => {
    const text = fill(body);
    // Two snippets may use the same name for what they declare.
    const own = text.replace(/\b(name|Name|Counter)\b/g, `$1${i}`);
    if (prefix === "board") program = text + program.slice(program.indexOf("\n"));
    else if (prefix === "carriage") extra["name.carriage"] = text;
    else if (prefix === "depart") extra.depart = text;
    else if (ITEMS.includes(prefix)) program += `${own}\n`;
    else program += `fn use_${i}() {\n${USES[prefix] || ""}\n${text.replace(/\bwork\b/g, "workers")}\n}\n`;
  });
  const { depart, ...modules } = extra;
  assert.ok(depart);
  const tickets = Object.fromEntries(read("ticket.code-snippets").map(([, s]) => [[].concat(s.prefix)[0], fill(s.body)]));
  const ticket = `${tickets.ticket.replace("board module;", "board name;")}\n${tickets.test.replace("test_name", "test_other")}\nfn use_assert() { ${tickets.assert} }\n`;
  if (!tools) return console.log("snippets: filled in; compiling skipped (no toolchain)");
  await check({ ...modules, "main.train": `${program}${depart}\n` });
  await check({ ...modules, "main.train": ticket });
  console.log(`snippets: ${snippets.length + Object.keys(tickets).length} compiled`);
})().catch((error) => {
  console.error(error);
  process.exit(1);
});
