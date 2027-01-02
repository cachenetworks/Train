// Help for `manifest.freight`: completion, hover, problems, and the commands
// that add, remove and update packages.
"use strict";

const path = require("path");
const vscode = require("vscode");
const freight = require("./freight");
const { Depot } = require("./depot");
const { run } = require("./toolchain");

const SELECTOR = { scheme: "file", language: "freight" };

const networkAllowed = () => vscode.workspace.getConfiguration("train.depot").get("enabled", true);

/// Text from the Depot is only ever added with `appendText`, which escapes it.
function describe(depot, info, requirement) {
  const text = new vscode.MarkdownString();
  text.appendMarkdown(`**${info.name}** ${info.latest}${info.license ? " · " : ""}`);
  text.appendText(info.license);
  if (info.description) text.appendMarkdown("\n\n").appendText(info.description);
  if (requirement && freight.raise(requirement, info.latest)) text.appendMarkdown(`\n\nNewer than \`${requirement}\`: run **Train: Update Packages**.`);
  text.appendMarkdown(`\n\n[Open in the Depot](${depot.page(info.name)})`);
  return text;
}

function providers(depot) {
  const item = (label, kind, { doc, insert, detail, sort } = {}) => {
    const made = new vscode.CompletionItem(label, kind);
    if (doc) made.documentation = new vscode.MarkdownString(doc);
    if (insert) made.insertText = new vscode.SnippetString(insert);
    if (detail) made.detail = detail;
    if (sort) made.sortText = sort;
    return made;
  };
  const { Property, Module, Value } = vscode.CompletionItemKind;
  const snippet = (s) => s.replace(/[$}\\]/g, "\\$&");
  const field = ([name, { doc, value }]) => item(name, Property, { doc, insert: `${name}: "\${1:${snippet(value)}}",` });

  return {
    async provideCompletionItems(document, position, token) {
      const text = document.getText();
      const offset = document.offsetAt(position);
      const at = freight.contextAt(text, offset);
      if (!at) return [];
      if (!at.tables) return freight.parse(text).entries.length ? [] : [item("freight", Module, { insert: 'freight {\n    name: "${1:my-package}",\n    version: "${2:0.1.0}",\n    edition: "2026",\n\n    dependencies {\n        $0\n    }\n}' })];
      const [table, dep] = at.tables;
      const word = document.getWordRangeAtPosition(position, /[A-Za-z0-9_-]+/);
      if (at.key !== undefined) {
        if (!table && at.key === "edition") return [item("2026", Value)];
        if (!table && at.key === "license") return ["MIT", "Apache-2.0", "MIT OR Apache-2.0", "BSD-3-Clause", "GPL-3.0-or-later", "MPL-2.0"].map((l) => item(l, Value));
        const name = table === "dependencies" && (dep ? at.key === "version" && dep : at.key);
        if (!name || !networkAllowed() || !freight.PACKAGE_NAME.test(name)) return [];
        const info = await depot.info(name).catch(() => undefined);
        if (!info || token.isCancellationRequested) return [];
        const range = new vscode.Range(document.positionAt(offset - at.typed.length), position);
        return [`^${info.latest}`, info.latest].map((v, i) => {
          const made = item(v, Value, { detail: i ? "only this version" : "this version and compatible newer ones", sort: String(i) });
          made.range = range;
          return made;
        });
      }
      if (!table) {
        const used = new Set(freight.parse(text).entries.filter((e) => e.keys.length === 1).map((e) => e.keys[0]));
        const typed = word && document.getText(word);
        const open = ([name]) => name === typed || !used.has(name);
        return [
          ...Object.entries(freight.FIELDS).filter(open).map(field),
          ...Object.entries(freight.TABLES).filter(open).map(([name, doc]) => item(name, Module, { doc, insert: `${name} {\n    $0\n}` })),
        ];
      }
      if (table !== "dependencies") return [];
      if (dep) return Object.entries(freight.DEPENDENCY_FIELDS).map(field);
      const typed = word ? document.getText(new vscode.Range(word.start, position)) : "";
      if (typed.length < 2 || !networkAllowed()) return [];
      const found = await depot.search(typed).catch(() => []);
      const list = found.map((p) => {
        const made = item(p.name, Module, { insert: `${p.name}: "^${p.latest}",`, detail: p.latest });
        made.documentation = p.description;
        return made;
      });
      return new vscode.CompletionList(list, true);
    },

    async provideHover(document, position) {
      const text = document.getText();
      const offset = document.offsetAt(position);
      const on = (place) => place && offset >= place.start && offset <= place.end;
      const range = (place) => new vscode.Range(document.positionAt(place.start), document.positionAt(place.end));
      const dep = freight.dependencies(text).find((d) => on(d.key) || on(d.version));
      if (dep) {
        if (dep.path) return new vscode.Hover("A package on your own disk.", range(dep.key));
        if (!networkAllowed() || !freight.PACKAGE_NAME.test(dep.name)) return undefined;
        try {
          return new vscode.Hover(describe(depot, await depot.info(dep.name), dep.version && dep.version.text), range(dep.key));
        } catch (error) {
          return new vscode.Hover(new vscode.MarkdownString().appendText(`${dep.name}: ${error.message}`), range(dep.key));
        }
      }
      const entry = freight.parse(text).entries.find((e) => on(e.key));
      if (!entry) return undefined;
      const [table, , last] = entry.keys;
      const known = entry.keys.length === 1 ? freight.FIELDS[table] || (freight.TABLES[table] && { doc: freight.TABLES[table] }) : table === "dependencies" && freight.DEPENDENCY_FIELDS[last];
      return known ? new vscode.Hover(new vscode.MarkdownString(known.doc), range(entry.key)) : undefined;
    },
  };
}

/// Keeps the problems of open manifests up to date.
function checks(app) {
  const collection = vscode.languages.createDiagnosticCollection("train-freight");
  const inspect = (document) => {
    if (!vscode.languages.match(SELECTOR, document)) return;
    collection.set(
      document.uri,
      freight.check(document.getText()).map(({ message, start, end, warning }) => {
        const range = new vscode.Range(document.positionAt(start), document.positionAt(end));
        const made = new vscode.Diagnostic(range, message, warning ? vscode.DiagnosticSeverity.Warning : vscode.DiagnosticSeverity.Error);
        made.source = "freight";
        return made;
      })
    );
  };
  app.subscribe(
    collection,
    vscode.workspace.onDidOpenTextDocument(inspect),
    vscode.workspace.onDidChangeTextDocument((e) => inspect(e.document)),
    vscode.workspace.onDidCloseTextDocument((d) => collection.delete(d.uri))
  );
  vscode.workspace.textDocuments.forEach(inspect);
}

/// Lets the user look for a package; resolves with its name.
function pickPackage(depot) {
  return new Promise((resolve) => {
    const pick = vscode.window.createQuickPick();
    pick.title = "Add a package from the Depot";
    pick.placeholder = "Search by name or topic, for example json";
    pick.matchOnDescription = true;
    pick.matchOnDetail = true;
    let timer;
    let latest = 0;
    const search = async (words) => {
      const mine = ++latest;
      pick.busy = true;
      let items;
      try {
        const found = await depot.search(words);
        items = found.map((p) => ({ label: p.name, description: p.latest, detail: p.description, alwaysShow: true, name: p.name }));
        if (!items.length) items = [{ label: "No package found", alwaysShow: true }];
      } catch (error) {
        items = [{ label: `Cannot search the Depot: ${error.message}`, alwaysShow: true }];
      }
      if (mine !== latest) return;
      pick.items = items;
      pick.busy = false;
    };
    pick.onDidChangeValue((value) => {
      clearTimeout(timer);
      timer = setTimeout(() => search(value.trim()), 300);
    });
    pick.onDidAccept(() => {
      const [chosen] = pick.selectedItems;
      if (!chosen || !chosen.name) return;
      resolve(chosen.name);
      pick.hide();
    });
    pick.onDidHide(() => {
      clearTimeout(timer);
      latest += 1;
      pick.dispose();
      resolve(undefined);
    });
    pick.show();
    search("");
  });
}

function commands(app, depot) {
  const open = async (root) => vscode.workspace.openTextDocument(vscode.Uri.file(path.join(root, "manifest.freight")));
  const online = () => {
    if (networkAllowed()) return true;
    vscode.window.showInformationMessage("Asking the Depot is turned off in the setting `train.depot.enabled`.");
    return false;
  };
  const edit = async (document, changes) => {
    const all = new vscode.WorkspaceEdit();
    for (const { start, end, text } of changes) {
      const range = new vscode.Range(document.positionAt(start), document.positionAt(end));
      all.replace(document.uri, range, text);
    }
    return (await vscode.workspace.applyEdit(all)) && document.save();
  };
  return {
    "train.addPackage": async () => {
      const tools = app.trusted() && online() && app.requireTools();
      const root = tools && (await app.project());
      const name = root && (await pickPackage(depot));
      if (!name) return;
      const document = await open(root);
      await document.save();
      app.log(`${root}: train add ${name}`);
      const done = await run(tools.train, ["add", name], { cwd: root, timeout: 60000 });
      if (done.code !== 0) return app.failed(`Could not add ${name}`, done);
      const choice = await vscode.window.showInformationMessage(done.stderr.trim(), "Open manifest.freight");
      if (choice) vscode.window.showTextDocument(document);
    },
    "train.removePackage": async () => {
      const root = app.trusted() && (await app.project());
      if (!root) return;
      const document = await open(root);
      const text = document.getText();
      const deps = freight.dependencies(text);
      if (!deps.length) return vscode.window.showInformationMessage("This project has no packages.");
      const items = deps.map((dep) => ({ label: dep.name, description: (dep.path || dep.version || { text: "" }).text, dep }));
      const chosen = await vscode.window.showQuickPick(items, { title: "Remove packages", canPickMany: true });
      if (!chosen || !chosen.length || document.getText() !== text) return;
      await edit(document, chosen.map(({ dep }) => ({ ...freight.removal(text, dep), text: "" })));
    },
    "train.updatePackages": async () => {
      const root = app.trusted() && online() && (await app.project());
      if (!root) return;
      const document = await open(root);
      const text = document.getText();
      const deps = freight.dependencies(text).filter((d) => d.version && !d.path && freight.PACKAGE_NAME.test(d.name));
      const failed = [];
      const found = await vscode.window.withProgress({ location: vscode.ProgressLocation.Window, title: "Asking the Depot for newer versions" }, () =>
        Promise.all(deps.map(async (dep) => {
          try {
            return { dep, to: freight.raise(dep.version.text, (await depot.info(dep.name)).latest) };
          } catch (error) {
            failed.push(`${dep.name}: ${error.message}`);
            return { dep };
          }
        }))
      );
      if (failed.length) vscode.window.showWarningMessage(`Could not ask about ${failed.join(", ")}`);
      const items = found.filter((f) => f.to).map(({ dep, to }) => ({ label: dep.name, description: `${dep.version.text} → ${to}`, picked: true, dep, to }));
      if (!items.length) return failed.length ? undefined : vscode.window.showInformationMessage("Every package is at its newest version.");
      const chosen = await vscode.window.showQuickPick(items, { title: "Update packages", canPickMany: true });
      if (!chosen || !chosen.length || document.getText() !== text) return;
      await edit(document, chosen.map(({ dep, to }) => ({ start: dep.version.start + 1, end: dep.version.end - 1, text: to })));
    },
  };
}

function start(app, depot = new Depot()) {
  const provider = providers(depot);
  checks(app);
  app.subscribe(
    vscode.languages.registerCompletionItemProvider(SELECTOR, provider, '"'),
    vscode.languages.registerHoverProvider(SELECTOR, provider)
  );
  return commands(app, depot);
}

module.exports = { describe, providers, start };
