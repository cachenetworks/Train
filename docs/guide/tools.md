# Tools and commands

Everything goes through `train`. Run `train help` for the full list.

## Projects

| Command | |
|---|---|
| `train new NAME` | Create a project in a new folder |
| `train init` | Create a project in this folder |
| `train depart [-- ARGS]` | Build and run. Also `train run` |
| `train inspect` | Check for errors without building. Also `train check` |
| `train assemble` | Build an executable. Also `train build` |
| `train test [FILTER]` | Run the [tests](testing.md) |
| `train clean` | Remove `build/` |

`train FILE.train [ARGS]` runs one file without a project.

Executables go to `build/debug/` or `build/release/`. A finished one needs no
Train installation to run.

## Debug and release

`--release` builds a faster program and takes longer to compile. It works with
`assemble`, `depart` and `test`.

| Option | |
|---|---|
| `--release` | Optimise |
| `--opt-level 3` | Optimise harder (2 is the default) |
| `--cpu native` | Use everything this processor has. The result may not run on another computer. Linux x86-64 |
| `--lto thin` | Optimise across the whole program. Linux x86-64, needs `lld` |

Safety checks stay on in every build.

### Back ends

| Back end | Needs | Good for |
|---|---|---|
| `clang` (the default) | clang | Fast programs, debugging, linking C libraries. Every system |
| `native` | nothing | Building without clang. Linux x86-64 only, and slower programs |

Choose with `--backend native`, or set `TRAIN_BACKEND`.

## Code quality

| Command | |
|---|---|
| `train fmt` | Format the source. `--check` only reports, for CI |
| `train lint` | Look for style problems and likely mistakes. `--strict` fails on any |
| `train repair` | Apply the linter's safe fixes. `--dry-run` shows them first |
| `train doc` | Write HTML documentation of your project to `build/doc/` |

## Trying and measuring

| Command | |
|---|---|
| `train repl` | Type Train and see results at once |
| `train debug` | Build with debug information and start `lldb`, `gdb` or `cdb` |
| `train speedtest` | Time the compiler and your program |

## Packages

| Command | |
|---|---|
| `train search WORDS` | Search the Depot |
| `train add NAME[@VERSION]` | Add a package |
| `train publish` | Publish this package. `--local` keeps it on your computer |
| `train login TOKEN`, `train logout` | Save or forget your token |
| `train yank VERSION` | Withdraw a version |
| `train owner` | List or change a package's owners |
| `train bind FILE.h` | Write [C imports](c-interop.md) from a header |

See [Packages](packages.md).

## Useful options

| Option | |
|---|---|
| `--quiet`, `--verbose` | Say less or more |
| `--message-format json` | Errors as JSON, for other tools |
| `--professional` | Plain headings without the railway theme |
| `--color never` | No colours. `NO_COLOR` works too |
| `--locked` | Fail if `freight.lock` would change |

## Exit status

| Status | Meaning |
|---|---|
| 0 | Everything went well |
| 1 | There are errors in the source, or a test failed |
| 2 | The tool could not do its work, for example because of a missing file |
| 64 | The command was written wrongly |
| 101 | A program stopped with a panic |

`train depart` and `train FILE.train` end with the status of your program.

## Environment variables

| Variable | |
|---|---|
| `TRAIN_BACKEND` | `clang` or `native` |
| `TRAIN_CLANG` | Which clang to use |
| `TRAIN_HOME` | Where Train keeps its files (default `~/.train`) |
| `TRAIN_DEPOT` | Where downloaded packages go |
| `TRAIN_REGISTRY` | Another registry |
| `TRAIN_RAILWAY`, `TRAIN_CORE` | Another copy of the standard library |

Next: [Ways to write Train](syntax-styles.md)
