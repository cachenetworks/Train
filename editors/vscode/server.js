// Which language server to start.
"use strict";

const fs = require("fs");
const os = require("os");
const path = require("path");

const windows = process.platform === "win32";

/// Whether `name` is an executable that can be started without a shell in one
/// of PATH's directories (`.cmd` launchers cannot).
function onPath(name, env) {
  const file = windows ? `${name}.exe` : name;
  return (env.PATH || env.Path || "")
    .split(path.delimiter)
    .some((dir) => dir && fs.existsSync(path.join(dir, file)));
}

/// The command for the setting `train.signal.path`. A path or name the user
/// chose is used as it is. The default, `signal`, is looked for on PATH and
/// then where the installers put it: an editor started from the desktop often
/// has a PATH without `~/.train/bin`.
function serverCommand(setting, env = process.env, home = os.homedir()) {
  if (setting && setting !== "signal") return setting;
  if (onPath("signal", env)) return "signal";
  const base = env.TRAIN_HOME || path.join(home, ".train");
  // On Unix the launcher also raises the stack limit, so it is preferred.
  const installed = windows
    ? path.join(base, "toolchains", "selfhost", "bin", "trainlsp.exe")
    : path.join(base, "bin", "signal");
  return fs.existsSync(installed) ? installed : "signal";
}

module.exports = { serverCommand };
