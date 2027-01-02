## What gets installed

- `train`, the command that builds, runs, tests and manages packages
- the language server, which finds errors while you type
- `trainlint` and `trainfmt`, which find warnings and format

Everything goes to `~/.train` (on Windows `%USERPROFILE%\.train`). The extension looks there and on your `PATH`, so you do not have to set anything.

Install **clang** too if you can: faster programs and the debugger need it. On Linux x86-64, Train can build without it.

When Train is found, the status bar shows its version.
