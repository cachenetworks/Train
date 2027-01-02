# Train for Visual Studio Code

Everyday support for the [Train programming language](https://trainlang.xyz):
errors while you type, completion, run and debug buttons, tests, packages, and
icons of its own for every Train file.

<!-- Pictures: none yet. Good places for real ones, served over https:
     1. here: an editor with Run | Debug above `depart` and an error under a line;
     2. under "Tests": the Testing view with a failed assert at its line;
     3. under "Packages": the hover on a dependency in manifest.freight;
     4. under "Icons": the Explorer of a new project with the Train icon theme. -->

## Start

1. Install the Train toolchain: [how to](https://trainlang.xyz/docs/guide/getting-started.html).
   The extension finds it on your `PATH` or in `~/.train`. Its version then
   appears in the status bar.
2. Run **Train: New Project…** from the command palette, or open a `.train` file.
3. Press **Run** above `depart`.

**Get started with Train** on the Welcome page goes through the rest.

## What it does

### Write

- Errors as you type, also in files you have not saved
- Completion, signature help, and the type of what you point at
- Go to definition, find references, rename, outline, workspace symbols
- Format Document, and **Train: Format Project**
- Warnings of `trainlint` with quick fixes, when a file is opened or saved
- Highlighting for every spelling the language accepts, and snippets such as
  `depart`, `fnr` (a function that can fail), `matchr`, `track` and `test`

These need the `trainlsp` server of the toolchain. In a project it reads the
program from `src/main.train`, so a `.carriage` file has errors, completion and
hover once the program boards it. Tickets have highlighting, formatting, lint
warnings, and errors when you open or save them, but no completion or hover:
the server does not read them yet.

### Run and debug

- **Run** above `depart` runs the project, or the file when it is a program of
  its own. The ▷ button at the top of the editor does the same.
- **Debug** builds the project with debug information and starts
  [CodeLLDB](https://marketplace.visualstudio.com/items?itemName=vadimcn.vscode-lldb)
  or Microsoft's [C/C++](https://marketplace.visualstudio.com/items?itemName=ms-vscode.cpptools)
  extension, whichever you have. It needs clang. Numbers and `bool` variables
  can be looked at; text, lists and structs cannot. A single file without a
  project, and a test, cannot be debugged.
- `train` commands are tasks: **Terminal › Run Task… › train**. Their errors and
  warnings go to the Problems view.

```json
{
    "version": "2.0.0",
    "tasks": [
        {
            "type": "train",
            "command": "assemble",
            "args": ["--release"],
            "problemMatcher": ["$train", "$train-caution"],
            "group": "build"
        }
    ]
}
```

If the project is in a subfolder of the folder you opened, set `"cwd"` to it.
The matchers look for files from the folder you opened, so for such a project
use **Train: Check Project** to fill the Problems view.

### Tests

Every `fn test_…()` of the `.ticket` files below a project's `tests` folder is in
the Testing view. Run one, a file, or all; a failed `assert` is shown at its
line, other panics at the test. Cancelling stops the running test too. What a
test prints with `say` is not shown, because `train test` does not pass it on.

### Packages

- `manifest.freight` has highlighting, completion and checks of its fields
- **Train: Add Package…** searches the [Depot](https://trainlang.xyz/depot/);
  **Update Packages…** and **Remove Packages…** change the manifest
- Point at a dependency to see what it is and its newest version

### Icons

`.train`, `.carriage`, `.ticket`, `manifest.freight` and `freight.lock` have
their own icons, for light and dark themes. They appear together with your
present file icon theme if it has no icon of its own for the file:

| File icon theme | |
|---|---|
| Seti, the default of VS Code | Shows all five |
| Material Icon Theme | Shows four; `freight.lock` gets its own lock icon |
| Minimal, or None | Shows none: these themes have no icons for languages |
| Others | Depends on the theme. One can switch language icons off, or have its own icon for an extension |

(The first three were read from the themes' definitions, Material's in version
5.29.) To have the Train icons in any case, choose **Train** under
**Preferences: File Icon Theme**. It also marks the `src`, `tests` and `build`
folders, and is plain for everything else.

To have an icon each, the three kinds of source file are three languages for
VS Code: `train`, `train-carriage` and `train-ticket`. Settings for Train need all
three names:

```json
"[train][train-carriage][train-ticket]": {
    "editor.formatOnSave": true
}
```

## Settings

| Setting | Default | |
|---|---|---|
| `train.path` | empty | The toolchain to use: its folder, the `bin` folder in it, or the `train` program. Empty: `PATH`, then `$TRAIN_HOME`, then `~/.train` |
| `train.signal.enabled` | `true` | Start the language server |
| `train.lint.enabled` | `true` | Show the warnings of `trainlint` |
| `train.codeLens.enabled` | `true` | Show **Run** and **Debug** above `depart` |
| `train.test.args` | `[]` | More options for `train test`, for example `["--release"]` |
| `train.test.checkOnSave` | `true` | Look for errors in the project's tickets when one is opened or saved |
| `train.depot.enabled` | `true` | Ask the Depot about packages. Only your user settings can change it |
| `train.signal.trace.server` | `off` | Write the messages of the language server to the output |

## Commands

All start with **Train:** in the command palette.

| Command | |
|---|---|
| New Project… | `train new` in a folder you choose |
| Run, Run This File, Run Project, Debug Project | See above |
| Check Project, Lint Project | Look for errors, or warnings, in the whole project |
| Format Project | `train fmt` |
| Add, Update, Remove Packages… | Change `manifest.freight` |
| Create Launch Configuration | Write a `launch.json`, for example to pass arguments |
| Restart, Stop Language Server | It restarts by itself when the toolchain is updated |
| Show Output, Open Documentation, How to Install the Toolchain | |

## Privacy and safety

- The extension collects nothing. It asks the Depot only when you complete or
  point at a package, or add or update packages, and sends the package's name or
  your search words. Packages are fetched by `train` itself. If `TRAIN_REGISTRY`
  is set, that registry is asked instead.
- In a folder you have not trusted, nothing is built, run, tested or debugged,
  and the folder's settings cannot choose the toolchain. Highlighting, the
  language server and the linter of your own toolchain work: they only read.
- Programs are started with a list of arguments, never through a shell.

## When something does not work

- **Train not found** in the status bar: click it for the install guide, or set
  `train.path`. An editor started from the desktop may not see the `PATH` of your
  terminal.
- **No errors or completion:** look at **Train: Show Output**.
- **On Windows, an update cannot replace `trainlsp.exe`:** run **Train: Stop
  Language Server** first, and restart it afterwards.
- Anything else: [report it](https://github.com/cachenetworks/Train/issues) with
  the output and `train version`.

## Development

```sh
npm ci --ignore-scripts
npm test
npx @vscode/vsce package
```

The extension is plain JavaScript without a build step. `npm test` needs no VS
Code. Tests that use the Train tools are skipped when there are none: they look
in `target/debug`, or in the folder named by `TRAIN_TEST_TOOLCHAIN` (such as
`~/.train/bin`). `test/electron/run.js` starts the extension in a real VS Code.
