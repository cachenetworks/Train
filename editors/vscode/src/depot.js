// Asks the Depot, Train's package registry, about packages. Its answers are
// written by strangers: only the fields below are used, each checked.
"use strict";

const { PACKAGE_NAME, VERSION, compareVersions } = require("./freight");

const TIMEOUT = 5000;
const MAX_ANSWER = 2 * 1024 * 1024;
const KEEP = 10 * 60 * 1000;
const KEEP_FAILURE = 30 * 1000;

/// The registry `train` uses: $TRAIN_REGISTRY under the same rules, else the public one.
function registry(env = process.env) {
  const named = env.TRAIN_REGISTRY;
  if (!named) return "https://trainlang.xyz";
  const ok = /^(https:\/\/[A-Za-z0-9.-]+|http:\/\/(localhost|127\.0\.0\.1))(:\d{1,5})?(\/[!-~]*)?$/.test(named) && !/[?#\\@]/.test(named);
  return ok ? named.replace(/\/+$/, "") : undefined;
}

/// The JSON at `url`: no redirects, a time limit and a size limit.
function getJson(url) {
  return new Promise((resolve, reject) => {
    const http = require(url.startsWith("https:") ? "https" : "http");
    const request = http.get(url, { headers: { accept: "application/json", "user-agent": "train-vscode" } }, (reply) => {
      if (reply.statusCode !== 200) {
        reply.resume();
        reject(new Error(reply.statusCode === 404 ? "not in the Depot" : `the Depot answered ${reply.statusCode}`));
        return;
      }
      const parts = [];
      let size = 0;
      reply.on("data", (part) => {
        size += part.length;
        if (size > MAX_ANSWER) request.destroy(new Error("the Depot's answer is too long"));
        else parts.push(part);
      });
      reply.on("error", reject);
      reply.on("end", () => {
        try {
          resolve(JSON.parse(Buffer.concat(parts).toString("utf8")));
        } catch {
          reject(new Error("the Depot's answer is not JSON"));
        }
      });
    });
    const timer = setTimeout(() => request.destroy(new Error("the Depot did not answer in time")), TIMEOUT);
    request.on("error", reject);
    request.on("close", () => clearTimeout(timer));
  });
}

/// One line without control or direction-changing characters.
const clean = (text, max) =>
  typeof text === "string" ? text.replace(/[\p{Cc}\p{Cf}\p{Zl}\p{Zp}]+/gu, " ").trim().slice(0, max) : "";

class Depot {
  constructor(base = registry(), get = getJson) {
    this.base = base;
    this.get = get;
    this.kept = new Map();
  }

  ask(path) {
    const now = Date.now();
    const old = this.kept.get(path);
    if (old && now < old.until) return old.answer;
    if (!this.base) return Promise.reject(new Error("TRAIN_REGISTRY is not a registry address"));
    if (this.kept.size > 500) this.kept.clear();
    const entry = { until: now + KEEP, answer: this.get(`${this.base}/depot/api/v1/${path}`) };
    entry.answer.catch(() => (entry.until = Date.now() + KEEP_FAILURE));
    this.kept.set(path, entry);
    return entry.answer;
  }

  /// Packages that match `words`, best first.
  async search(words) {
    const answer = await this.ask(`search?q=${encodeURIComponent(words)}&per_page=30`);
    const list = answer && Array.isArray(answer.packages) ? answer.packages : [];
    return list
      .filter((p) => p && typeof p.name === "string" && PACKAGE_NAME.test(p.name) && VERSION.test(p.latest))
      .slice(0, 50)
      .map((p) => ({ name: p.name, latest: p.latest, description: clean(p.description, 200) }));
  }

  /// The newest version of a package that is not withdrawn, and its description.
  async info(name) {
    if (!PACKAGE_NAME.test(name)) throw new Error("not a package name");
    const answer = await this.ask(encodeURIComponent(name));
    const all = answer && Array.isArray(answer.versions) ? answer.versions : [];
    const versions = all.filter((v) => v && VERSION.test(v.version) && v.yanked === false);
    const newest = versions.sort((a, b) => compareVersions(b.version, a.version))[0];
    if (!newest) throw new Error("no published version");
    return { name, latest: newest.version, description: clean(newest.description, 200), license: clean(newest.license, 64) };
  }

  /// The package's page for people.
  page(name) {
    return `${this.base}/depot/p/${encodeURIComponent(name)}`;
  }
}

module.exports = { Depot, getJson, registry };
