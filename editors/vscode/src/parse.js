// Reads Train source and the output of the Train tools. No `vscode` in here, so
// that the tests can call it directly.
"use strict";

/// `text` with comments, strings and characters replaced by blanks. Offsets and
/// line ends stay as they are.
function blank(text) {
  const token = /\/\/[^\n]*|\/\*|"(?:\\[^]|[^"\\])*(?:"|$)|'(?:\\u\{[^}'\n]*\}|\\.|[^'\\\n])'/gu;
  const hide = (s) => s.replace(/[^\r\n]/g, " ");
  let out = "";
  let at = 0;
  const shebang = /^#![^\n]*/.exec(text);
  if (shebang) {
    out = hide(shebang[0]);
    at = out.length;
  }
  token.lastIndex = at;
  for (let m; (m = token.exec(text)); ) {
    let end = token.lastIndex;
    if (m[0] === "/*") {
      // Block comments nest.
      const edge = /\/\*|\*\//g;
      edge.lastIndex = end;
      let depth = 1;
      end = text.length;
      for (let e; depth > 0 && (e = edge.exec(text)); ) {
        depth += e[0] === "/*" ? 1 : -1;
        if (depth === 0) end = edge.lastIndex;
      }
    }
    out += text.slice(at, m.index) + hide(text.slice(m.index, end));
    at = end;
    token.lastIndex = end;
  }
  return out + text.slice(at);
}

/// The items of a source file outside every block, and where each block ends.
function outline(text) {
  const code = blank(text);
  let top = "";
  let depth = 0;
  let open = 0;
  const ends = new Map();
  for (let i = 0; i < code.length; i++) {
    const c = code[i];
    if (c === "}" && depth > 0) {
      depth -= 1;
      if (depth === 0) ends.set(open, i + 1);
      top += " ";
    } else if (c === "{") {
      if (depth === 0) open = i;
      top += depth === 0 ? c : " ";
      depth += 1;
    } else {
      top += depth === 0 ? c : " ";
    }
  }
  return { top, end: (at) => ends.get(at) || text.length };
}

/// The functions `train test` runs on their own: free, called `test_…`, without
/// parameters, result or type parameters, and neither `unsafe` nor `async`.
function findTests(text) {
  const { top, end } = outline(text);
  const found = [];
  const pattern =
    /(?:\b(unsafe|async)\s+)?(?:\b(?:fn|function|def|func)\s+(test_\w+)|\b(test_\w+)\s*::\s*proc)\s*\(\s*\)\s*(?=\{)/g;
  for (let m; (m = pattern.exec(top)); ) {
    if (m[1]) continue;
    const name = m[2] || m[3];
    found.push({ name, start: m.index + m[0].indexOf(name), end: end(pattern.lastIndex) });
  }
  return found;
}

/// Where the `depart` block starts, or -1.
function findDepart(text) {
  return outline(text).top.search(/\bdepart\s*\{/);
}

/// The JSON objects among the lines of `text`.
function jsonLines(text) {
  const found = [];
  for (const line of text.split("\n")) {
    if (!line.startsWith("{")) continue;
    try {
      found.push(JSON.parse(line));
    } catch {
      // Not ours: a program may print anything.
    }
  }
  return found;
}

/// The diagnostics in `--message-format json` output, each once (`train test`
/// reports a broken ticket twice).
function diagnostics(text) {
  const seen = new Set();
  return jsonLines(text).filter((d) => {
    if (typeof d.message !== "string" || typeof d.file !== "string" || !Number.isInteger(d.line)) return false;
    const key = JSON.stringify([d.code, d.file, d.span, d.message]);
    return !seen.has(key) && seen.add(key);
  });
}

/// The results in the output of `train test --message-format json`.
function testResults(text) {
  return jsonLines(text).filter((r) => typeof r.ticket === "string" && typeof r.status === "string");
}

/// Where a panic happened: `train: panic: assertion failed at FILE:LINE:COL`.
function panicPlace(text) {
  const m = /panic: [^\n]*? at (.+):(\d+):(\d+)[ \t\r]*$/m.exec(text);
  return m ? { file: m[1], line: Number(m[2]), column: Number(m[3]) } : undefined;
}

/// The 0-based position of a 1-based line and column counted in characters, as
/// the tools print them. VS Code counts UTF-16 units.
function toPosition(lines, line, column) {
  const text = lines[line - 1] || "";
  return { line: Math.max(0, line - 1), character: [...text].slice(0, Math.max(0, column - 1)).join("").length };
}

/// The warnings `trainlint` prints, with byte offsets into the file.
function lintWarnings(text) {
  const plain = (s) => s.replace(/\\([nrt\\])/g, (_, c) => ({ n: "\n", r: "\r", t: "\t", "\\": "\\" })[c]);
  const found = [];
  for (const line of text.split(/\r?\n/)) {
    const last = found[found.length - 1];
    let m;
    if ((m = /^warning\[(L\d{4})\]: (.*)$/.exec(line))) found.push({ code: m[1], message: plain(m[2]) });
    else if (!last) continue;
    else if ((m = /^ {2}--> .*:\d+:\d+ \((\d+)\.\.(\d+)\)$/.exec(line))) Object.assign(last, { start: Number(m[1]), end: Number(m[2]) });
    else if ((m = /^ {2}= help: (.*)$/.exec(line))) last.help = plain(m[1]);
    else if ((m = /^ {2}= fix: (\d+)\.\.(\d+) => "(.*)"$/.exec(line))) last.fix = { start: Number(m[1]), end: Number(m[2]), text: plain(m[3]) };
  }
  return found.filter((w) => w.end !== undefined);
}

module.exports = { blank, diagnostics, findDepart, findTests, lintWarnings, panicPlace, testResults, toPosition };
