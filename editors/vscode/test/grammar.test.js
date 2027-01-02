// Tokenizes Train snippets with the real TextMate engine used by VS Code and
// checks the scopes of selected tokens. Run with `npm test`.
"use strict";

const fs = require("fs");
const path = require("path");
const assert = require("assert");
const oniguruma = require("vscode-oniguruma");
const vsctm = require("vscode-textmate");

const { blank } = require("../src/parse");

const root = path.join(__dirname, "..");
const scopes = JSON.parse(fs.readFileSync(path.join(root, "package.json"), "utf8")).contributes.grammars;
const wasm = fs.readFileSync(path.join(root, "node_modules/vscode-oniguruma/release/onig.wasm")).buffer;

async function grammar() {
  await oniguruma.loadWASM(wasm);
  const registry = new vsctm.Registry({
    onigLib: Promise.resolve({
      createOnigScanner: (p) => new oniguruma.OnigScanner(p),
      createOnigString: (s) => new oniguruma.OnigString(s),
    }),
    loadGrammar: async (scope) => {
      const file = path.join(root, scopes.find((g) => g.scopeName === scope).path);
      return vsctm.parseRawGrammar(fs.readFileSync(file, "utf8"), file);
    },
  });
  return (scope) => registry.loadGrammar(scope);
}

/// Innermost scope of the first token whose text is `text` on `line`.
function scopeOf(g, line, text) {
  const { tokens } = g.tokenizeLine(line, vsctm.INITIAL);
  for (const t of tokens) {
    if (line.slice(t.startIndex, t.endIndex) === text) {
      return t.scopes[t.scopes.length - 1];
    }
  }
  throw new Error(`no token \`${text}\` in: ${line}`);
}

/// Every keyword the lexer knows must be highlighted.
function lexerKeywords() {
  const src = fs.readFileSync(path.join(root, "../../crates/train-lexer/src/lib.rs"), "utf8");
  return [...src.matchAll(/"([a-z_]+)" => Kw::/g)].map((m) => m[1]);
}

/// Every source file below `dir`.
function sources(dir) {
  return fs.readdirSync(dir, { withFileTypes: true, recursive: true })
    .filter((e) => e.isFile() && /\.(train|carriage|ticket)$/.test(e.name))
    .map((e) => path.join(e.parentPath || e.path, e.name))
    .filter((file) => !file.includes(`${path.sep}build${path.sep}`));
}

/// Reads a whole file with the grammar and compares it with `blank`, which finds
/// strings and comments on its own: both must see the same code, and every
/// keyword and number in it must be coloured.
function checkFile(g, file, keywords) {
  const text = fs.readFileSync(file, "utf8").replace(/\r/g, "");
  const code = blank(text).split("\n");
  let state = vsctm.INITIAL;
  text.split("\n").forEach((line, n) => {
    const { tokens, ruleStack } = g.tokenizeLine(line, state);
    state = ruleStack;
    for (const t of tokens) {
      const end = Math.min(t.endIndex, line.length);
      const hidden = !code[n].slice(t.startIndex, end).trim();
      const literal = t.scopes.some((s) => /^(string|comment)\./.test(s));
      const word = line.slice(t.startIndex, end);
      const where = `${path.basename(file)}:${n + 1}: \`${word}\` is ${t.scopes.join(" ")}`;
      if (word.trim()) assert.strictEqual(literal, hidden, where);
      const inner = t.scopes[t.scopes.length - 1];
      if (!literal && keywords.has(word)) assert.match(inner, /^(keyword|constant\.language)/, where);
      if (!literal && /^\d/.test(word)) assert.match(inner, /^constant\.numeric/, where);
    }
  });
  // Nothing is left open at the end.
  assert.strictEqual(state.depth, 1, `${file} ends inside ${state}`);
}

(async () => {
  const load = await grammar();
  const g = await load("source.train");
  const checks = [
    ["fn area(s: i64) -> i64 { s * s }", "area", "entity.name.function.train"],
    ["fn area(s: i64) -> i64 { s * s }", "i64", "support.type.primitive.train"],
    ["let v: Vec<i64> = Vec.new();", "Vec", "support.type.builtin.train"],
    ["struct Wagon { load: u64 }", "Wagon", "entity.name.type.train"],
    ["board railway.math;", "railway.math", "entity.name.namespace.train"],
    ["say(\"n = {n + 1}\");", "say", "support.function.builtin.train"],
    ["say(\"n = {n + 1}\");", "+", "keyword.operator.arithmetic.train"],
    ["let c = '\\n';", "'\\n'", "string.quoted.single.train"],
    ["let x = 1_000 + 2.5e3; // note", "1_000", "constant.numeric.integer.train"],
    ["let x = 1_000 + 2.5e3; // note", "2.5e3", "constant.numeric.float.train"],
    ["#!/usr/bin/env train", "#!/usr/bin/env train", "comment.line.shebang.train"],
    ["let x = 1; // note", "// note", "comment.line.double-slash.train"],
    ["/// Docs.", "/// Docs.", "comment.line.documentation.train"],
    ["unsafe extern \"C\" fn abs(x: i32) -> i32;", "extern", "keyword.other.contextual.train"],
    ["signal messages: i64;", "signal", "keyword.other.contextual.train"],
    ["let f = move |x| x;", "move", "keyword.other.contextual.train"],
    ["/* a /* nested */ b */ let", "let", "keyword.other.train"],
    ["say(\"{{\");", "{{", "constant.character.escape.train"],
    ["say(\"a }} b\");", "}}", "constant.character.escape.train"],
    ["say(\"\\{\");", "\\{", "constant.character.escape.train"],
    ["say(\"{{{n}}}\");", "n", "meta.interpolation.train"],
    ["say(\"{n}\");", ");", "source.train"],
    // A hole that is being typed ends with its string.
    ["say(\"{n\"); let y = 1;", "let", "keyword.other.train"],
    ["let x = 2e10;", "2e10", "constant.numeric.float.train"],
    ["for i in 0..10 {", "10", "constant.numeric.integer.train"],
    ["async fn work(n: i64) -> i64 { n }", "work", "entity.name.function.train"],
    ["let t = spawn work(1);", "spawn", "keyword.control.train"],
    ["cancel t;", "cancel", "keyword.control.train"],
    ["let cancel = 1;", " cancel ", "source.train"],
    ["emit progress(1);", "emit", "keyword.control.train"],
    ["let n = listen progress();", "listen", "keyword.control.train"],
    ["let n = half(x) or_return;", "or_return", "keyword.control.train"],
    ["extern \"C\" union Value { a: i32 }", "union", "keyword.other.train"],
    ["let p: Ptr<u8> = q;", "Ptr", "support.type.builtin.train"],
    ["unsafe(\"why\") { f(); }", "unsafe", "keyword.other.train"],
    ["twice :: proc(n: i64) -> i64 { n }", "twice", "entity.name.function.train"],
  ];
  for (const [line, text, scope] of checks) {
    assert.strictEqual(scopeOf(g, line, text), scope, `${text} in ${line}`);
  }
  for (const kw of lexerKeywords()) {
    const scope = scopeOf(g, `${kw} `, kw);
    assert.ok(/^(keyword|constant\.language)/.test(scope), `keyword \`${kw}\` is ${scope}`);
  }
  const files = ["examples", "railway", "core", "selfhost/src"].flatMap((dir) => sources(path.join(root, "../..", dir)));
  assert.ok(files.length > 20, "the examples were not found");
  for (const file of files) checkFile(g, file, new Set(lexerKeywords()));

  const freight = await load("source.freight");
  for (const [line, text, scope] of [
    ["freight {", "freight", "keyword.other.freight"],
    ["    name: \"app\", // my app", "name", "support.type.property-name.freight"],
    ["    name: \"app\", // my app", "// my app", "comment.line.double-slash.freight"],
    ["    dependencies {", "dependencies", "entity.name.section.freight"],
    ["    json: \"^0.1.1\",", "json", "variable.other.property.freight"],
    ["    json: \"^0.1.1\",", "^0.1.1", "constant.numeric.version.freight"],
    ["    homepage: \"https://example.org\"", "https://example.org", "string.quoted.double.freight"],
  ]) assert.strictEqual(scopeOf(freight, line, text), scope, `${text} in ${line}`);
  const lock = await load("source.freight-lock");
  for (const [line, text, scope] of [
    ["# Generated by `train`.", "# Generated by `train`.", "comment.line.number-sign.freight-lock"],
    ["[[package]]", "package", "entity.name.section.freight-lock"],
    ["version = \"1.4.0\"", "version", "support.type.property-name.freight-lock"],
  ]) assert.strictEqual(scopeOf(lock, line, text), scope, `${text} in ${line}`);
  console.log(`grammar: ${checks.length} scope checks, ${lexerKeywords().length} keywords and ${files.length} files passed`);
})().catch((e) => {
  console.error(e.message);
  process.exit(1);
});
