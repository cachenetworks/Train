# Getting started

This page takes you from nothing to a running project: install Train, run one
file, create a project, test it and set up your editor.

## Install

Every release has a download for each platform on the
[releases page](https://github.com/cachenetworks/Train/releases/latest), with a
`.sha256` file beside it to check the download.

| System | File |
|---|---|
| Linux, x86-64 (glibc) | `train-VERSION-linux-x86_64.tar.gz` |
| macOS, Apple Silicon | `train-VERSION-macos-aarch64.tar.gz` |
| macOS, Intel | `train-VERSION-macos-x86_64.tar.gz` |
| Windows, x86-64 | `train-VERSION-windows-x86_64.zip` |

### Linux

```sh
V=2.5.13
curl -LO https://github.com/cachenetworks/Train/releases/download/v$V/train-$V-linux-x86_64.tar.gz
curl -LO https://github.com/cachenetworks/Train/releases/download/v$V/train-$V-linux-x86_64.tar.gz.sha256
sha256sum -c train-$V-linux-x86_64.tar.gz.sha256
tar xf train-$V-linux-x86_64.tar.gz
./train-$V-linux-x86_64/install.sh
```

Then put the tools on your `PATH`. Add this line to `~/.bashrc` or `~/.zshrc`:

```sh
export PATH="$HOME/.train/bin:$PATH"
```

Install `clang` as well if you can (`sudo apt install clang` or your system's
equivalent). Train uses it for optimised builds. Without clang, Linux x86-64
builds still work through Train's own [native back end](tools.md#back-ends).

### macOS

Install Apple's command line tools first, which contain clang, then follow the
Linux steps with the macOS file name. macOS has `shasum -a 256 -c` in place of
`sha256sum -c`.

```sh
xcode-select --install
```

### Windows

1. Install clang. Either
   [LLVM for Windows](https://github.com/llvm/llvm-project/releases) together
   with Visual Studio Build Tools ("Desktop development with C++"), or
   [llvm-mingw](https://github.com/mstorsjo/llvm-mingw), which needs nothing else.
2. Unpack the Train `.zip` and run `install.cmd` in it.
3. Add `%USERPROFILE%\.train\bin` to your `Path` and open a new terminal.

### Check it

```sh
train version
```

If the command is not found, see
[Troubleshooting](troubleshooting.md#train-command-not-found). To build Train
from source instead, see the [README](../../README.md).

## Run one file

Save this as `hello.train`:

```train
depart {
    say("Hello from Train!");
}
```

```text
Hello from Train!
```

Run it:

```sh
train hello.train
```

`depart` is where a program starts, and `say` prints a line. Nothing is left
behind next to your file. Anything after the file name goes to the program.

On Linux and macOS a file can also be a script. Make `#!/usr/bin/env train` its
first line, run `chmod +x hello.train`, and start it with `./hello.train`.

> [!TIP]
> You can try Train without installing it in the
> [playground](https://trainlang.xyz/#yard).

## Create a project

Use a project once a program has more than one file, tests or packages.

```sh
train new hello
cd hello
train depart
```

```text
Hello from Train!
The answer is 42
```

`train new` makes these files:

```text
hello/
├── manifest.freight     name, version and dependencies
├── .gitignore
├── src/
│   └── main.train       the program, with its `depart` block
└── tests/
    └── basics.ticket    tests
```

`manifest.freight` describes the project:

```text
freight {
    name: "hello",
    version: "0.1.0",
    edition: "2026",

    dependencies {
    }
}
```

## Everyday commands

| Command | What it does |
|---|---|
| `train depart` | Build and run. What follows `--` goes to the program |
| `train inspect` | Check for errors without building, which is faster |
| `train test` | Run the tests in `tests/` |
| `train fmt` | Format the source |
| `train assemble --release` | Build an optimised executable in `build/release/` |

[Tools and commands](tools.md) has all of them.

## Set up your editor

The extension for Visual Studio Code shows errors while you type and has
completion, hover, go to definition, rename and formatting. It is built from the
repository and needs Node.js:

```sh
git clone https://github.com/cachenetworks/Train
cd Train/editors/vscode
npm install
npx @vscode/vsce package
code --install-extension *.vsix
```

Any other editor that speaks the Language Server Protocol can start the same
server: the command is `signal`, and it talks over standard input and output.

## Update or remove Train

To update, install the newer release the same way. It replaces the old one, and
your projects and downloaded packages stay.

To remove Train, delete `~/.train` (on Windows `%USERPROFILE%\.train`) and the
`PATH` entry. That folder also holds your downloaded packages and your registry
login.

Next: [Language basics](basics.md)
