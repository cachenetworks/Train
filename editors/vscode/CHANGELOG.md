# Changelog

## 0.3.0

- **Run** and **Debug** above `depart`, and a run button at the top of the editor.
  A single `.train` file runs without a project.
- Tests in the Testing view: run one, a file or all, with failures at their line.
- `train` commands as tasks, with problem matchers for errors, warnings and failed
  asserts.
- `manifest.freight` and `freight.lock` are languages of their own: highlighting,
  and for the manifest completion, hover and checks.
- Add, update and remove packages, with a search in the Depot.
- Warnings of `trainlint` with quick fixes.
- Errors of `.ticket` files when they are opened or saved.
- Commands to create a project, check, lint and format it, and to create a launch
  configuration.
- An icon for each kind of Train file, and the file icon theme **Train**.
- One setting for the toolchain, `train.path`; its version in the status bar; the
  language server restarts when the toolchain is updated.
- Snippets and a walkthrough.
- Highlighting of `{{` and `}}`, `spawn`, `cancel`, `emit`, `listen`, `or_return`,
  `union` and numbers such as `2e10`. An unfinished `{` in a string no longer
  colours the lines after it.
- Fixed: debugging with `"cwd": "${workspaceFolder}"` in `launch.json` failed, and
  the editor stood still during the build.
- Fixed: on Windows the toolchain is found when only its `.cmd` launchers are on
  `PATH`.

Changed: `.carriage` and `.ticket` files have the language ids `train-carriage` and
`train-ticket`. Settings under `"[train]"` that should apply to them need those
names too. `train.signal.path` is deprecated; use `train.path`.

## 0.2.0 (not published)

- Works with `trainlsp`, the language server written in Train: completion,
  signature help, references, highlights, rename, semantic highlighting,
  workspace symbols, and go to definition for types, fields and carriages.
- Finds the server in `~/.train` when it is not on `PATH`.
- Highlights a `#!` line at the start of a file.
- `train.signal.path` is ignored in folders that are not trusted.

## 0.1.12

- Highlighting, Signal diagnostics, hover, definition, outline and formatting,
  and Conductor debug configurations.
