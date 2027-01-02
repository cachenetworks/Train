// Reads `manifest.freight` with the grammar of selfhost/src/manifest.carriage,
// keeping the place of every part. No `vscode` in here.
"use strict";

/// The keys of a manifest. `rule` says what is wrong with a value, if anything;
/// the limits are the ones the Depot applies (docs/FREIGHT.md).
const oneLine = (max) => (v) => (v.length > max ? `the Depot accepts at most ${max} characters` : undefined);
const address = (v) =>
  !/^https?:\/\/\S+$/.test(v) ? "the Depot expects an address that starts with http:// or https://" : oneLine(200)(v);

const FIELDS = {
  name: { doc: "The package's name: letters, digits, `-` and `_`. Required.", value: "my-package" },
  version: {
    doc: "The package's version, as `major.minor.patch`. Required.",
    value: "0.1.0",
    rule: (v) => (/^(0|[1-9]\d*)(\.(0|[1-9]\d*)){2}$/.test(v) ? undefined : "the Depot expects a version such as 1.2.3"),
  },
  edition: { doc: "The edition of the language. `2026` is the present one.", value: "2026" },
  description: { doc: "One line about the package, at most 200 characters. Shown in the Depot.", value: "", rule: oneLine(200) },
  license: { doc: "A short licence name such as `MIT`, at most 64 characters.", value: "MIT", rule: oneLine(64) },
  repository: { doc: "The `https://` address of the source code. Shown in the Depot.", value: "https://", rule: address },
  homepage: { doc: "The `https://` address of the project's website. Shown in the Depot.", value: "https://", rule: address },
  keywords: {
    doc: "At most 8 words for the Depot's search, separated by commas; each has 1 to 24 lowercase letters, digits or `-`.",
    value: "",
    rule: (v) => {
      const words = v.split(",").map((w) => w.trim());
      if (words.length > 8) return "the Depot accepts at most 8 keywords";
      return words.every((w) => /^[a-z0-9-]{1,24}$/.test(w)) ? undefined : "each keyword has 1 to 24 lowercase letters, digits or `-`";
    },
  },
};
const TABLES = {
  dependencies: 'The packages this project uses: `name: "^1.2.0"` from the Depot, or `name { path: "../name" }` from your disk.',
  native: 'What to link besides Train code: `name: "lib:z"` for a system library, or the path of an object file.',
};
const DEPENDENCY_FIELDS = {
  path: { doc: "The folder of the package, relative to this file.", value: "../" },
  version: { doc: "The versions that are accepted: `1.2.3` exactly, or `^1.2.0` for that one and compatible newer ones.", value: "^" },
};

const PACKAGE_NAME = /^[A-Za-z0-9][A-Za-z0-9_-]{0,63}$/;
const VERSION = /^(0|[1-9]\d{0,8})\.(0|[1-9]\d{0,8})\.(0|[1-9]\d{0,8})$/;

function tokenize(text) {
  const tokens = [];
  let error;
  const pattern = /\s+|\/\/[^\n]*|([{}:,])|"((?:\\.|[^"\\\n])*)"|([A-Za-z0-9_-]+)|[^]/guy;
  for (let m; !error && (m = pattern.exec(text)); ) {
    const start = m.index;
    const end = pattern.lastIndex;
    if (m[1]) tokens.push({ kind: m[1], text: m[1], start, end });
    else if (m[2] !== undefined) {
      if (/\\[^"\\]/.test(m[2].replace(/\\[\\"]/g, ""))) error = { message: 'unsupported escape in string: only `\\"` and `\\\\`', start, end };
      tokens.push({ kind: "string", text: m[2].replace(/\\(["\\])/g, "$1"), start, end });
    } else if (m[3]) tokens.push({ kind: "name", text: m[3], start, end });
    else if (!/^(\s|\/\/)/.test(m[0])) {
      error = { message: m[0] === '"' ? "unterminated string" : `unexpected character \`${m[0]}\``, start, end };
    }
  }
  return { tokens, error };
}

/// The entries of a manifest and its first syntax error. An entry has the names
/// of its tables and itself (`keys`), the key's place, and a value or none.
function parse(text) {
  const lexed = tokenize(text);
  const { tokens } = lexed;
  const entries = [];
  let pos = 0;
  let error = lexed.error;
  const last = tokens[tokens.length - 1] || { start: 0, end: 0 };
  const fail = (message, token = tokens[pos] || last) => {
    // A broken token is the cause of what the parser misses after it.
    if (!error) error = { message, start: token.start, end: token.end };
    return false;
  };
  const table = (keys) => {
    if (keys.length > 4) return fail("tables are nested too deeply");
    if (!tokens[pos] || tokens[pos].kind !== "{") return fail("expected `{`");
    pos += 1;
    for (;;) {
      const key = tokens[pos];
      if (!key) return fail("expected a key or `}`");
      if (key.kind === "}") {
        pos += 1;
        return true;
      }
      if (key.kind !== "name") return fail("expected a key or `}`");
      pos += 1;
      const entry = { keys: [...keys, key.text], key, value: undefined, start: key.start, end: key.end };
      const next = tokens[pos];
      if (next && next.kind === "{") {
        entries.push(entry);
        if (!table(entry.keys)) return false;
      } else if (next && next.kind === ":") {
        pos += 1;
        if (!tokens[pos] || tokens[pos].kind !== "string") return fail(`expected a string value for \`${entry.keys.join(".")}\``);
        entry.value = tokens[pos];
        entries.push(entry);
        pos += 1;
      } else return fail(`expected \`:\` or \`{\` after \`${key.text}\``, key);
      if (tokens[pos] && tokens[pos].kind === ",") pos += 1;
      entry.end = tokens[pos - 1].end;
    }
  };
  if (!tokens[0] || tokens[0].text !== "freight") fail("a manifest starts with `freight {`", tokens[0]);
  else {
    pos = 1;
    if (table([]) && pos < tokens.length) fail("unexpected content after the closing `}`");
  }
  return { entries, error };
}

/// The packages in `dependencies`: where each stands, and its version and path.
function dependencies(text) {
  const found = new Map();
  for (const e of parse(text).entries) {
    if (e.keys[0] !== "dependencies" || e.keys.length < 2) continue;
    const name = e.keys[1];
    if (!found.has(name)) found.set(name, { name, key: e.key, start: e.start, end: e.end });
    const dep = found.get(name);
    if (e.value) dep[e.keys[2] || "version"] = e.value;
  }
  return [...found.values()];
}

/// What is wrong with a manifest. Errors are what `train` refuses, warnings what
/// the Depot refuses when the package is published.
function check(text) {
  const { entries, error } = parse(text);
  const problems = [];
  const add = (place, message, warning = false) => problems.push({ message, start: place.start, end: place.end, warning });
  if (error) add(error, error.message);
  const seen = new Set();
  for (const { keys, key, value } of entries) {
    const full = keys.join(".");
    if (value && seen.has(full)) add(key, `duplicate key \`${full}\``);
    if (value) seen.add(full);
    if (keys[0] === "dependencies") {
      if (!value) {
        if (keys.length > 2) add(key, `unknown dependency key \`${full}\`: use \`path\` or \`version\``);
        continue;
      }
      if (keys.length === 1) add(key, "`dependencies` is a table: write `dependencies { }`");
      else if (keys.length > 3 || (keys.length === 3 && !DEPENDENCY_FIELDS[keys[2]])) {
        add(key, `unknown dependency key \`${full}\`: use \`path\` or \`version\``);
      } else if (keys[2] !== "path" && !/^(\^|=*)\d+(\.\d+){0,2}$/.test(value.text)) {
        add(value, `\`${value.text}\` is not a version: write 1.2.3 or ^1.2.3`);
      }
    } else if (keys[0] === "native") {
      if (value && (keys.length !== 2 || !value.text)) add(key, `invalid native input \`${full}\`: expected a nonempty file path`);
    } else if (keys.length > 1 || !Object.hasOwn(FIELDS, keys[0])) {
      // An empty table of any name is accepted by `train`.
      if (value) add(key, `unknown manifest key \`${full}\``);
    } else if (!value) {
      continue;
    } else if (full === "name" && !/^[A-Za-z0-9_-]+$/.test(value.text)) {
      add(value, `invalid package name \`${value.text}\`: use letters, digits, \`-\` and \`_\``);
    } else if (FIELDS[full].rule) {
      const wrong = FIELDS[full].rule(value.text);
      if (wrong) add(value, wrong, true);
    }
  }
  if (!error) {
    for (const name of ["name", "version"]) if (!seen.has(name)) add({ start: 0, end: 7 }, `the manifest is missing \`${name}\``);
  }
  return problems;
}

/// What is being written at `offset`: the tables around it, and for a value the
/// key it belongs to. `undefined` in a comment.
function contextAt(text, offset) {
  const before = text.slice(0, offset);
  const line = before.slice(before.lastIndexOf("\n") + 1);
  if (/^(?:[^"/]|"(?:\\.|[^"\\])*"|\/(?!\/))*\/\//.test(line)) return undefined;
  const open = /^(?:[^"]|"(?:\\.|[^"\\])*")*?([A-Za-z0-9_-]+)\s*:\s*"((?:\\.|[^"\\])*)$/.exec(line);
  const { tokens } = tokenize(open ? before.slice(0, offset - open[2].length - 1) : before);
  const tables = [];
  tokens.forEach((t, i) => {
    if (t.kind === "{") tables.push(tokens[i - 1] ? tokens[i - 1].text : "");
    if (t.kind === "}") tables.pop();
  });
  if (tables[0] !== "freight") return { tables: undefined };
  return { tables: tables.slice(1), key: open ? open[1] : undefined, typed: open ? open[2] : undefined };
}

/// -1, 0 or 1 for two `major.minor.patch` versions.
function compareVersions(a, b) {
  const [x, y] = [a, b].map((v) => v.split(".").map(Number));
  for (let i = 0; i < 3; i++) if (x[i] !== y[i]) return x[i] < y[i] ? -1 : 1;
  return 0;
}

/// The requirement that replaces `requirement` when `latest` is published, in
/// the same style, or undefined when it is not older.
function raise(requirement, latest) {
  const m = /^(\^|=*)(\d+(?:\.\d+){0,2})$/.exec(requirement);
  if (!m || !VERSION.test(latest)) return undefined;
  const full = [...m[2].split("."), "0", "0"].slice(0, 3).join(".");
  return compareVersions(full, latest) < 0 ? m[1] + latest : undefined;
}

/// The range to delete for a dependency: its whole lines when it has them alone.
function removal(text, dep) {
  let { start, end } = dep;
  const from = text.lastIndexOf("\n", start - 1) + 1;
  const to = text.indexOf("\n", end);
  const tail = text.slice(end, to < 0 ? text.length : to);
  if (!text.slice(from, start).trim() && /^\s*(\/\/.*)?$/.test(tail)) {
    start = from;
    end = to < 0 ? text.length : to + 1;
  }
  return { start, end };
}

module.exports = {
  DEPENDENCY_FIELDS, FIELDS, PACKAGE_NAME, TABLES, VERSION,
  check, compareVersions, contextAt, dependencies, parse, raise, removal,
};
