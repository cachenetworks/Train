// Reading Train source and the output of the tools. The texts below are what
// Train 2.5.13 printed.
"use strict";

const assert = require("assert");
const parse = require("../src/parse");

// ---- source ----
for (const [text, code] of [
  ['a // b\nc', "a     \nc"],
  ['a "b{c}\\" d" e', "a            e"],
  ["a '\"' b '\\u{1F682}' c", "a     b             c"],
  ["a /* b /* c */ d */ e", "a                   e"],
  ['a "open\nend', "a      \n   "],
]) assert.strictEqual(parse.blank(text), code);
const ticket = `// fn test_comment() {
board fares;
fn test_one() { say("}{ fn test_text() {"); if true { } }
pub fn test_two() {
}
unsafe fn test_unsafe() {}
async fn test_async() {}
fn test_argument(n: i64) {}
fn test_result() -> i64 { 1 }
fn test_generic<T>() {}
fn test_() {}
fn helper() { }
test_compact :: proc() {}
impl Thing { fn test_method() {} }
/* fn test_hidden() {} */
depart {}
`;
const tests = parse.findTests(ticket);
assert.deepStrictEqual(tests.map((t) => t.name), ["test_one", "test_two", "test_compact"]);
assert.ok(ticket.slice(tests[0].start, tests[0].end).endsWith("{ } }"));
assert.strictEqual(ticket.slice(parse.findDepart(ticket)), "depart {}\n");
assert.strictEqual(parse.findDepart('#!/usr/bin/env depart {\nfn f() { say("depart {"); }'), -1);

// ---- train test --message-format json ----
const results = parse.testResults(`{"ticket":"tests/fares.ticket::test_base","status":"passed"}
{"ticket":"tests/fares.ticket::test_wrong","status":"failed","reason":"exited with 101\\ntrain: panic: assertion failed at /home/a b/demo/tests/fares.ticket:12:5"}
{"ticket":"tests/fares.ticket::test_overflow","status":"failed","reason":"exited with 101\\ntrain: panic: attempt to add with overflow"}
{broken
`);
assert.deepStrictEqual(results.map((r) => r.status), ["passed", "failed", "failed"]);
assert.deepStrictEqual(parse.panicPlace(results[1].reason), { file: "/home/a b/demo/tests/fares.ticket", line: 12, column: 5 });
assert.strictEqual(parse.panicPlace(results[2].reason), undefined);
assert.deepStrictEqual(parse.panicPlace("train: panic: assertion failed at C:/x/y.ticket:3:4\r\n"), { file: "C:/x/y.ticket", line: 3, column: 4 });

const one = '{"code":"T0021","column":18,"end_column":6,"end_line":11,"file":"./src/main.train","help":null,"label":"this is `i64`","line":9,"message":"type mismatch: expected `i32`, found `i64`","notes":["Train never converts between integer types implicitly"],"severity":"error","span":{"end":117,"start":97}}';
assert.strictEqual(parse.diagnostics(`${one}\n${one}\nsomething else\n{"message":1}`).length, 1);

// Columns count characters; the editor counts UTF-16 units.
assert.deepStrictEqual(parse.toPosition(["", "🚂🚂 x"], 2, 4), { line: 1, character: 5 });
assert.deepStrictEqual(parse.toPosition([], 9, 9), { line: 8, character: 0 });

// ---- trainlint ----
const warnings = parse.lintWarnings(`warning[L0003]: function \`Bad\` should be snake_case
  --> src/main.train:3:4 (17..20)
  = help: rename it to \`bad\`
warning[L0001]: variable \`unused\` is never used
  --> C:\\\\a b\\\\main.train:6:13 (64..70)
  = help: remove it, or rename it to \`_unused\` to keep it on purpose
  = fix: 64..70 => "_unused"
warning[L0002]: variable \`unused\` is declared \`mut\` but never changed
  --> src/main.train:6:13 (64..70)
  = help: remove \`mut\`
  = fix: 60..64 => ""
error: x: cannot read the file
`);
assert.deepStrictEqual(warnings.map((w) => [w.code, w.start, w.end, w.fix]), [
  ["L0003", 17, 20, undefined],
  ["L0001", 64, 70, { start: 64, end: 70, text: "_unused" }],
  ["L0002", 64, 70, { start: 60, end: 64, text: "" }],
]);
console.log("parse: ok");
