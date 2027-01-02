// Reading manifests, and the Depot's answers.
"use strict";

const assert = require("assert");
const fs = require("fs");
const http = require("http");
const path = require("path");
const freight = require("../src/freight");
const { Depot, getJson, registry } = require("../src/depot");

const app = `// The app.
freight {
    name: "app",
    version: "0.1.0",
    edition: "2026",

    dependencies {
        json: "^0.1.0", // a comment
        geo { path: "../geo", version: "^1.2" }
        http: "0.1.0", bytes: "^0.1"
    }
    native { z: "lib:z" }
}
`;
const text = (place) => app.slice(place.start, place.end);

// ---- problems ----
assert.deepStrictEqual(freight.check(app), []);
const wrong = (source) => freight.check(source).map((p) => `${p.warning ? "warning: " : ""}${p.message} [${source.slice(p.start, p.end)}]`);
const inside = (body) => `freight { name: "a", version: "1.0.0", ${body} }`;
for (const [source, ...expected] of [
  ["", "a manifest starts with `freight {` []"],
  ["train { }", "a manifest starts with `freight {` [train]"],
  ["freight { }", "the manifest is missing `name` [freight]", "the manifest is missing `version` [freight]"],
  [inside('bogus: "x"'), "unknown manifest key `bogus` [bogus]"],
  [inside('constructor: "x"'), "unknown manifest key `constructor` [constructor]"],
  [inside('name: "b"'), "duplicate key `name` [name]"],
  [inside('dependencies { geo { url: "x" } }'), "unknown dependency key `dependencies.geo.url`: use `path` or `version` [url]"],
  [inside('dependencies { geo: "latest" }'), '`latest` is not a version: write 1.2.3 or ^1.2.3 ["latest"]'],
  [inside('native { z: "" }'), "invalid native input `native.z`: expected a nonempty file path [z]"],
  // `train` accepts an empty table of any name.
  [inside("extra { } name { }")],
  [inside("license: MIT"), "expected a string value for `license` [MIT]"],
  [inside('license "MIT"'), "expected `:` or `{` after `license` [license]"],
  [inside('license: "MIT'), 'unterminated string ["]'],
  [inside('license: "M\\nT"'), 'unsupported escape in string: only `\\"` and `\\\\` ["M\\nT"]'],
  ['freight { name: "a b", version: "1.0.0" }', 'invalid package name `a b`: use letters, digits, `-` and `_` ["a b"]'],
  [`${inside("")} x`, "unexpected content after the closing `}` [x]"],
  ['freight { name: "a", version: "1.0.0"', 'expected a key or `}` ["1.0.0"]'],
  ['freight { name: "a", version: "1" }', 'warning: the Depot expects a version such as 1.2.3 ["1"]'],
  [inside('keywords: "Maths"'), 'warning: each keyword has 1 to 24 lowercase letters, digits or `-` ["Maths"]'],
  [inside('homepage: "javascript:x"'), 'warning: the Depot expects an address that starts with http:// or https:// ["javascript:x"]'],
]) assert.deepStrictEqual(wrong(source), expected, source);

// ---- dependencies ----
const deps = freight.dependencies(app);
assert.deepStrictEqual(deps.map((d) => [d.name, d.version && d.version.text, d.path && d.path.text]), [
  ["json", "^0.1.0", undefined], ["geo", "^1.2", "../geo"], ["http", "0.1.0", undefined], ["bytes", "^0.1", undefined],
]);
const without = (i) => {
  const { start, end } = freight.removal(app, deps[i]);
  return app.slice(0, start) + app.slice(end);
};
assert.ok(!without(0).includes("json") && !without(0).includes("a comment"));
assert.ok(without(2).includes('bytes: "^0.1"') && !without(2).includes("http"));
deps.forEach((_, i) => assert.deepStrictEqual(freight.check(without(i)), []));
assert.strictEqual(text(deps[1]), 'geo { path: "../geo", version: "^1.2" }');

assert.strictEqual(freight.raise("^0.1.0", "0.2.0"), "^0.2.0");
assert.strictEqual(freight.raise("1.2.3", "1.10.0"), "1.10.0");
assert.strictEqual(freight.raise("^1.2", "1.2.0"), undefined);
assert.strictEqual(freight.raise("^2.0.0", "1.9.9"), undefined);
assert.strictEqual(freight.raise("^1.0.0", '1.0.1", evil: "x'), undefined);

// ---- what is being written ----
const at = (mark) => freight.contextAt(app, app.indexOf(mark) + mark.length);
assert.deepStrictEqual(at('version: "0.1'), { tables: [], key: "version", typed: "0.1" });
assert.deepStrictEqual(at('json: "^'), { tables: ["dependencies"], key: "json", typed: "^" });
assert.deepStrictEqual(at('path: "'), { tables: ["dependencies", "geo"], key: "path", typed: "" });
assert.deepStrictEqual(at("dependencies {\n  "), { tables: ["dependencies"], key: undefined, typed: undefined });
assert.strictEqual(at("// a com"), undefined);
assert.strictEqual(freight.contextAt("", 0).tables, undefined);

// The manifests of this repository are without errors.
for (const dir of ["selfhost", "examples", "editors"]) {
  for (const e of fs.readdirSync(path.join(__dirname, "../../..", dir), { withFileTypes: true, recursive: true })) {
    if (e.name !== "manifest.freight") continue;
    const source = fs.readFileSync(path.join(e.parentPath || e.path, e.name), "utf8");
    assert.deepStrictEqual(freight.check(source).filter((p) => !p.warning), [], e.parentPath);
  }
}

// ---- the Depot ----
assert.strictEqual(registry({}), "https://trainlang.xyz");
assert.strictEqual(registry({ TRAIN_REGISTRY: "http://localhost:8080/" }), "http://localhost:8080");
for (const bad of ["http://example.org", "http://localhost:@evil.example/", "https://a.example/?q", "ftp://x"]) {
  assert.strictEqual(registry({ TRAIN_REGISTRY: bad }), undefined, bad);
}

(async () => {
  let asked = [];
  const answers = {
    "search?q=js%20on%26x&per_page=30": { packages: [
      { name: "json", latest: "0.1.1", description: "Reads\u0000\u202e\nJSON" },
      { name: "../evil", latest: "1.0.0" }, { name: "x", latest: '1.0.0", a: "' }, null, { name: 3 },
    ] },
    json: { versions: [
      { version: "0.9.0", yanked: false, description: "old" }, { version: "0.10.0", yanked: false, description: "new", license: "MIT" }, { version: "1.0.0", yanked: true },
    ] },
    gone: { versions: [] },
  };
  const depot = new Depot("https://d.example", async (url) => {
    asked.push(url);
    const answer = answers[url.replace("https://d.example/depot/api/v1/", "")];
    if (!answer) throw new Error("not in the Depot");
    return answer;
  });
  assert.deepStrictEqual(await depot.search("js on&x"), [{ name: "json", latest: "0.1.1", description: "Reads JSON" }]);
  assert.deepStrictEqual(await depot.info("json"), { name: "json", latest: "0.10.0", description: "new", license: "MIT" });
  await depot.info("json");
  assert.strictEqual(asked.length, 2, "the second answer is kept");
  await assert.rejects(depot.info("gone"), /no published version/);
  await assert.rejects(depot.info("none"), /not in the Depot/);
  await assert.rejects(depot.info("../accounts"), /not a package name/);

  const server = http.createServer((request, reply) => {
    if (request.url === "/ok") return reply.end('{"a": 1}');
    if (request.url === "/moved") return reply.writeHead(302, { location: "/ok" }).end();
    if (request.url === "/long") return reply.end(Buffer.alloc(3 * 1024 * 1024, 32));
    if (request.url === "/text") return reply.end("<html>");
  });
  await new Promise((ready) => server.listen(0, "127.0.0.1", ready));
  const base = `http://127.0.0.1:${server.address().port}`;
  assert.deepStrictEqual(await getJson(`${base}/ok`), { a: 1 });
  await assert.rejects(getJson(`${base}/moved`), /answered 302/);
  await assert.rejects(getJson(`${base}/long`), /too long/);
  await assert.rejects(getJson(`${base}/text`), /not JSON/);
  await assert.rejects(getJson(`${base}/silent`), /in time/);
  server.closeAllConnections();
  server.close();
  console.log("freight: ok");
})().catch((error) => {
  console.error(error);
  process.exit(1);
});
