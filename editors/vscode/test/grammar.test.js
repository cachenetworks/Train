// Tokenizes Train snippets with the real TextMate engine used by VS Code and
// checks the scopes of selected tokens. Run with `npm test`.
"use strict";

const fs = require("fs");
const path = require("path");
const assert = require("assert");
const oniguruma = require("vscode-oniguruma");
const vsctm = require("vscode-textmate");

const root = path.join(__dirname, "..");
const wasm = fs.readFileSync(path.join(root, "node_modules/vscode-oniguruma/release/onig.wasm")).buffer;

async function grammar() {
  await oniguruma.loadWASM(wasm);
  const registry = new vsctm.Registry({
    onigLib: Promise.resolve({
      createOnigScanner: (p) => new oniguruma.OnigScanner(p),
      createOnigString: (s) => new oniguruma.OnigString(s),
    }),
    loadGrammar: async () => {
      const file = path.join(root, "syntaxes/train.tmLanguage.json");
      return vsctm.parseRawGrammar(fs.readFileSync(file, "utf8"), file);
    },
  });
  return registry.loadGrammar("source.train");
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

(async () => {
  const g = await grammar();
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
  ];
  for (const [line, text, scope] of checks) {
    assert.strictEqual(scopeOf(g, line, text), scope, `${text} in ${line}`);
  }
  for (const kw of lexerKeywords()) {
    const scope = scopeOf(g, `${kw} `, kw);
    assert.ok(/^(keyword|constant\.language)/.test(scope), `keyword \`${kw}\` is ${scope}`);
  }
  console.log(`grammar: ${checks.length} scope checks and ${lexerKeywords().length} keywords passed`);
})().catch((e) => {
  console.error(e.message);
  process.exit(1);
});
