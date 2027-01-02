// What package.json promises: the files are there, the three kinds of source
// file are treated alike, nothing of an untrusted folder chooses a program, and
// the problem matchers fit what `train` prints.
"use strict";

const assert = require("assert");
const fs = require("fs");
const path = require("path");

const root = path.join(__dirname, "..");
const read = (file) => fs.readFileSync(path.join(root, file), "utf8");
const pkg = JSON.parse(read("package.json"));
const { contributes } = pkg;

// ---- files ----
const named = new Set([pkg.icon, pkg.main, "README.md", "CHANGELOG.md", "LICENSE"]);
const collect = (value, key) => {
  if (typeof value === "string") {
    if (value.startsWith("./") || ["path", "markdown", "configuration"].includes(key)) named.add(value);
  } else if (value && typeof value === "object" && key !== "problemMatchers") Object.entries(value).forEach(([k, v]) => collect(v, k));
};
collect({ ...contributes, configuration: undefined });
for (const file of named) assert.ok(fs.statSync(path.join(root, file)).isFile(), file);
assert.ok(named.size > 25, `only ${named.size} files are named`);
for (const file of named) if (/\.(json|code-snippets)$/.test(file)) JSON.parse(read(file));
const png = fs.readFileSync(path.join(root, pkg.icon));
assert.ok(png.readUInt32BE(16) >= 128 && png.readUInt32BE(20) >= 128, "the icon is at least 128 pixels wide and high");
for (const file of ["README.md", "CHANGELOG.md", ...fs.readdirSync(path.join(root, "media")).map((f) => `media/${f}`)]) {
  // vsce refuses pictures that are not served over https.
  for (const [, target] of read(file).matchAll(/!\[[^\]]*\]\(([^)]*)\)/g)) assert.match(target, /^https:/, file);
}
assert.ok(read("CHANGELOG.md").includes(`## ${pkg.version}`));

// ---- icons ----
const theme = JSON.parse(read(contributes.iconThemes[0].path));
const icons = fs.readdirSync(path.join(root, "icons")).filter((f) => f.endsWith(".svg"));
for (const file of icons) {
  const svg = read(`icons/${file}`);
  // Only what a flat drawing needs: no scripts, styles, links or entities.
  assert.match(svg, /^<svg xmlns="http:\/\/www\.w3\.org\/2000\/svg" width="16" height="16" viewBox="0 0 16 16" fill="#[0-9a-f]{6}" fill-rule="evenodd">(<path d="[\d\sA-Za-z.,-]+"\/>)+<\/svg>\n$/, file);
}
const defined = Object.entries(theme.iconDefinitions);
for (const [name, { iconPath }] of defined) assert.ok(icons.includes(iconPath.replace("./", "")), name);
assert.strictEqual(defined.length, icons.length);
const used = (value) => (typeof value === "string" ? [value] : Object.values(value).flatMap(used));
for (const part of [theme, theme.light, theme.highContrast]) {
  const { iconDefinitions, light, highContrast, hidesExplorerArrows, showLanguageModeIcons, ...rest } = part;
  for (const name of used(rest)) assert.ok(theme.iconDefinitions[name], name);
  for (const { id } of contributes.languages) assert.ok(part.languageIds[id], id);
}

// ---- the kinds of source file ----
const SOURCES = ["train", "train-carriage", "train-ticket"];
assert.deepStrictEqual(contributes.languages.slice(0, 3).map((l) => [l.id, l.extensions[0]]), [["train", ".train"], ["train-carriage", ".carriage"], ["train-ticket", ".ticket"]]);
assert.strictEqual(new Set(contributes.languages.map((l) => l.icon.light)).size, 5);
const withLanguage = (list, scope) => SOURCES.every((s) => list.some((x) => x.language === s && (!scope || x.scopeName === scope)));
assert.ok(withLanguage(contributes.grammars, "source.train"));
assert.ok(withLanguage(contributes.breakpoints));
assert.ok(withLanguage(contributes.snippets));
assert.deepStrictEqual(contributes.debuggers[0].languages, SOURCES);
assert.ok(SOURCES.every((s) => Object.keys(contributes.configurationDefaults)[0].includes(`[${s}]`)));
const condition = contributes.menus["editor/title/run"][0].when;
const pattern = new RegExp(/\/(.*)\//.exec(condition)[1]);
assert.ok([...SOURCES, "freight"].every((s) => pattern.test(s) === (s !== "freight")));

// ---- commands ----
const source = fs.readdirSync(path.join(root, "src")).map((f) => read(`src/${f}`)).join("\n");
const declared = contributes.commands.map((c) => c.command);
for (const name of declared) assert.ok(source.includes(`"${name}"`), `${name} is not implemented`);
for (const [, name] of source.matchAll(/^ {4}"(train\.\w+)":/gm)) assert.ok(declared.includes(name), `${name} is not declared`);
for (const list of Object.values(contributes.menus)) for (const { command } of list) assert.ok(declared.includes(command), command);
for (const { icon } of contributes.commands) assert.match(icon, /^\$\([a-z-]+\)$/);

// ---- settings and trust ----
const settings = contributes.configuration.properties;
const readme = read("README.md");
const { restrictedConfigurations } = pkg.capabilities.untrustedWorkspaces;
for (const [name, setting] of Object.entries(settings)) {
  assert.ok(setting.markdownDeprecationMessage || readme.includes(`\`${name}\``), `${name} is not in the README`);
  if (!/\.(path|args)$/.test(name)) continue;
  assert.ok(restrictedConfigurations.includes(name), name);
  if (name.endsWith(".path")) assert.strictEqual(setting.scope, "machine-overridable", name);
}
// A folder cannot turn the network on again for somebody who turned it off.
assert.strictEqual(settings["train.depot.enabled"].scope, "application");
// Nothing goes through a shell.
assert.ok(!/ShellExecution|shell: true|(?<!\.)\bexec(Sync)?\(|sendText/.test(source));

// ---- language configuration ----
const language = JSON.parse(read("language-configuration.json"));
const more = new RegExp(language.indentationRules.increaseIndentPattern);
for (const line of ["depart {", '    say("{x}"); if y {', "call(", "depart { // start", 'if s == "//" {', "let v = ["]) assert.ok(more.test(line), line);
for (const line of ["// depart {", 'say("{");', "fn f() { 1 }", "let x = 1; // {", "}"]) assert.ok(!more.test(line), line);
assert.deepStrictEqual("let train_no2 = 1_000.5;".match(new RegExp(language.wordPattern, "g")), ["let", "train_no2", "1_000.5"]);

// ---- problem matchers, with what Train 2.5.13 printed ----
const matchers = Object.fromEntries(contributes.problemMatchers.map((m) => [m.name, [].concat(m.pattern)]));
function match(name, text) {
  const patterns = matchers[name];
  const lines = text.split("\n");
  const found = [];
  for (let i = 0; i + patterns.length <= lines.length; i++) {
    const hits = patterns.map((p, k) => [p, new RegExp(p.regexp).exec(lines[i + k])]);
    if (hits.some(([, hit]) => !hit)) continue;
    const one = {};
    for (const [p, hit] of hits) for (const key of ["file", "line", "column", "code", "message"]) if (p[key]) one[key] = hit[p[key]];
    found.push(one);
  }
  return found;
}
const themed = `TRAIN COMPILER — LOCOMOTIVE v2.5.13

[OK] Starting locomotive
DERAILED [T0021]: type mismatch: expected \`i32\`, found \`i64\`
  --> ./src/main.train:9:18
 7 | depart {
 8 |     let mut unused = 1;
 9 |     let y: i32 = Bad(
   |                  ^^^^
   |                  this is \`i64\`
   = note: Train never converts between integer types implicitly

DERAILED [T0022]: cannot assign twice to immutable variable \`z\`
   --> /home/a b/src/main.train:113:5
111 |     );

Departure cancelled.
2 errors, 0 warnings.`;
const errors = [
  { code: "T0021", message: "type mismatch: expected `i32`, found `i64`", file: "./src/main.train", line: "9", column: "18" },
  { code: "T0022", message: "cannot assign twice to immutable variable `z`", file: "/home/a b/src/main.train", line: "113", column: "5" },
];
assert.deepStrictEqual(match("train", themed), errors);
assert.deepStrictEqual(match("train", themed.replace(/DERAILED/g, "error")), errors);
assert.deepStrictEqual(match("train-caution", themed), []);
const caution = "CAUTION [L0001]: variable `unused` is never used\n  --> ./src/main.train:6:13\n 6 |     let mut unused = 1;";
for (const text of [caution, caution.replace("CAUTION", "warning")]) {
  assert.deepStrictEqual(match("train-caution", text), [{ code: "L0001", message: "variable `unused` is never used", file: "./src/main.train", line: "6", column: "13" }]);
}
assert.deepStrictEqual(match("train-panic", "train: panic: assertion failed at /home/a/demo/tests/fares.ticket:12:5\ntrain: panic: attempt to add with overflow"), [
  { message: "assertion failed", file: "/home/a/demo/tests/fares.ticket", line: "12", column: "5" },
]);
console.log(`package: ok (${named.size} files, ${icons.length} icons)`);
