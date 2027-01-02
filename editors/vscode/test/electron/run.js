// Starts the extension in a real VS Code that is downloaded for it, with a user
// profile of its own. It needs a display (`xvfb-run -a` on a server):
//
//     npm install --no-save @vscode/test-electron
//     xvfb-run -a node test/electron/run.js
//
// Not part of `npm test`.
"use strict";

const fs = require("fs");
const os = require("os");
const path = require("path");
const { runTests } = require("@vscode/test-electron");

(async () => {
  const temp = fs.mkdtempSync(path.join(os.tmpdir(), "train-electron-"));
  const project = path.join(temp, "demo");
  for (const [name, text] of Object.entries({
    "manifest.freight": 'freight {\n    name: "demo",\n    version: "0.1.0",\n}\n',
    "src/main.train": 'board fares;\n\ndepart {\n    say("{fares.price(1)}");\n}\n',
    "src/fares.carriage": "carriage fares;\n\npub fn price(km: i64) -> i64 { km * 15 }\n",
    "tests/fares.ticket": "board fares;\n\nfn test_price() { assert(fares.price(1) == 15); }\n\ndepart {}\n",
  })) {
    fs.mkdirSync(path.dirname(path.join(project, name)), { recursive: true });
    fs.writeFileSync(path.join(project, name), text);
  }
  await runTests({
    // The oldest version the extension says it works with, unless told otherwise.
    version: process.env.VSCODE_VERSION || "1.82.0",
    extensionDevelopmentPath: path.join(__dirname, "../.."),
    extensionTestsPath: path.join(__dirname, "suite.js"),
    launchArgs: [project, "--disable-extensions", "--disable-workspace-trust", "--user-data-dir", path.join(temp, "user")],
  });
  fs.rmSync(temp, { recursive: true, force: true });
})().catch((error) => {
  console.error(error);
  process.exit(1);
});
