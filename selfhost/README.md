# Train frontend

Build from the repository root. The bootstrap needs only clang (run on
Windows and Linux x86-64):

```sh
python scripts/trainself_bootstrap.py --install build/train   # needs only clang
build/train/trainself program.train -o program
```

The bootstrap links the IR seeds in `seed/` (`trainself.ll`, the compiler, and
`rt.ll`, its runtime) with the IR files in `rt/`, checks that the result
reproduces both seeds, and installs `trainself` with `rt/`, `railway/` and `core/`
beside it (`--core`/`--railway` override). No Rust and no C compiler is involved. `trainself` is
`src/trainself.train`: it emits IR and runs clang (`--clang`, `TRAIN_CLANG`,
`clang` on PATH, or the default Windows install; when none is found it says
so and stops). Tasks, async functions and
signals (D-071) are supported. `--check` only reports
diagnostics; `--package NAME=DIR` makes a dependency package in `DIR/src`
boardable. After changing `src/` or
`rt/`, run the script with `--update` to refresh the seeds. See
[rt/README.md](rt/README.md) for what the runtime is made of.

`trainself --backend native` (D-091, Linux x86-64 with glibc only) needs no
clang, assembler or linker: `src/native.carriage` translates the merged IR
module to x86-64 machine code and writes the ELF executable itself, linked
dynamically against `libc.so.6` and `libm.so.6`. The default stays
`--backend clang`. The native back end allocates registers (D-094), folds
constants and generates small functions in place of their calls (D-108); its
programs are still slower than clang's ([BENCHMARKS](../BENCHMARKS.md)).
It writes no debug information (`-g` is refused) and links only `.ll` files
(`--link` of anything else is refused). On any other platform the option is
refused with a message. It is checked by `cargo test -p locomotive --test
selfhost_native`.

Windows x86-64 (D-098). The same script builds the same toolchain there
(`python scripts\trainself_bootstrap.py --install DIR`) with either kind of
clang: LLVM for Windows, which targets MSVC and links with the Visual Studio
libraries, or llvm-mingw, which targets MinGW with the UCRT. The script asks
clang for its target (`clang -dumpmachine`) only to spell the linker option
that gives the compiler and the tools a 256 MiB stack
(`-Wl,/STACK:268435456` or `-Wl,--stack,268435456`); nothing else differs.
`scripts\install.ps1` installs the result (see the top-level README), and
`python scripts/trainself_tool_check.py DIR [--cases]` runs the end-to-end
checks of the five tools against expected output on any platform.
`.github/workflows/platforms-windows.yml` runs all of it on `windows-latest`
for both kinds of clang with Rust removed from `PATH`. From Linux,
`scripts/trainself_bootstrap.py --wine` and `scripts/trainself_tool_check.py
--wine` do the same under Wine with a Windows clang (an unpacked llvm-mingw
in a `WINEPATH` directory); `scripts/trainself_cross_check.sh windows-gnu`
uses them when `TRAIN_WINDOWS_CLANG_DIR` names such a clang. What does not
exist on Windows: the native back end (clang is always needed) and
`--from-trainself`.

Stage 0 without clang (D-096, Linux x86-64 only): `python
scripts/trainself_bootstrap.py --from-trainself EXE [--install DIR]` takes an
existing `trainself` (a previous install's) and rebuilds the runtime IR and
the compiler with `--backend native`, each generation with the one before,
until two generations are the same bytes; the last one then builds the tools
below natively, with `PATH` emptied, so no clang, assembler or linker can run.
It also reports whether the rebuilt compiler's IR equals the seeds. No binary
is committed: the IR seeds stay the trust root, and `--update` still needs
clang. Every tool links only `.ll` runtime files and none is built with `-g`,
so the native back end builds all of them. `scripts/install.sh` uses
`--install` (default) or `--from-trainself`; checked by `cargo test -p
locomotive --test selfhost_install -- --ignored`.

`train` (below) links the programs it builds with clang by default; with
`--backend native` or `TRAIN_BACKEND=native`, or by itself when clang is not
found (`TRAIN_CLANG`, `PATH`) on Linux x86-64, it writes them with the native
back end and prints `note: clang not found; building with the native back
end ...` once per command. Native builds have no debug information (`--release`
makes no difference to the code), `train debug` refuses to run, and native inputs (`.o`/`.a`/`lib:`) of the manifest or a dependency are refused. `train help`
does not list `--backend`, since its text is compared with the Rust tool's.

`--install` also builds `trainlint` (`src/trainlint.train`), the linter written
in Train (`src/lint.carriage`): `trainlint [--strict] [--quiet] [--list FILE]
FILE...` prints the same warnings as `train lint`, checked by
`selfhost_lint` against the Rust linter.

`--install` also builds the project tool `train` (`src/train.train`, D-072) with
that compiler: `build/train/train new demo`, `train depart`, `train test`. It
reads `manifest.freight`, resolves dependencies, writes `freight.lock` and
compiles in process; it needs the extra IR files `rt/fs.ll`, `rt/fs_windows.ll`
(or `fs_unix.ll`), `rt/io.ll` and `rt/cli.ll`. It has every command of the
Rust `train` tool, including `fmt`, `lint`, `repair`, `repl`, `doc`,
`speedtest`, `debug`, `login` and the registry client (`trainfmt` and
`trainlint` are also separate commands, see below).

The stdin front-end drivers (`main`, `validate`, `load`, `check_paths` in
`src/`) remain for tests: they are built with `trainc` and link the C input
shims `runtime/input.c` and `runtime/files.c`, so those tests do not need
clang. The earlier C backend and its drivers are retired (D-089).


In a Windows developer command prompt use the following commands.

```bat
cl /nologo /MT /c selfhost/runtime/input.c /Foinput.obj
trainc selfhost/src/main.train --link input.obj -o frontend.exe
frontend.exe < tests/run-pass/scalar_cast.train
```

The parser prints S-expressions on success or byte diagnostics on failure
(exit 1, or 102 for input errors). It accepts UTF-8 text with ASCII identifiers.
String interpolation remains raw. Integers are limited to u64 and floats
retain their spelling. This frontend does not type-check, check loans or
generate executables. Run train test from selfhost for the Train tickets.
The Cargo selfhost integration test builds and links the shim automatically.

## Language server

`src/trainlsp.train` is the language server (Signal's counterpart, D-077). Build
it with `python scripts/trainself_bootstrap.py --install DIR`; it is
`DIR/trainlsp`, speaks LSP over standard input and output and finds Railway
beside itself or in TRAIN_RAILWAY. `cargo test -p locomotive --test
selfhost_lsp` compares it with Signal.

## LLVM backend

`src/compile_llvm.train` reads source on stdin and prints LLVM IR;
`src/compile_paths_llvm.train` reads an entry path (loading boarded carriages).
Both use `src/llvm.carriage`, the only backend (see D-065; the earlier C backend is retired, D-089).

Build either driver with `trainc`, linking the objects clang makes from
`rt/io.ll` and the platform file, as the `selfhost_llvm` test does. The IR they
print links against `rt.ll` (the Train runtime, `seed/rt.ll` or built with
`trainself --lib`) and the IR files in `rt/`; `selfhost/runtime/rt_export.c`
no longer exists (D-067). For ordinary use `trainself` does all of this.

Tests: `cargo test -p locomotive --test selfhost_llvm` (skips without clang;
`TRAIN_CLANG` selects it) and the ignored `selfhost_llvm_fixed_point`.

## Formatter

`src/fmt.carriage` is Rail, the formatter, ported from `crates/train-fmt`;
`src/trainfmt.train` is its command line (D-073). Build it with the installed
compiler: `trainself src/trainfmt.train -o trainfmt --link rt/io.ll --link
rt/cli.ll` (`scripts/trainself_bootstrap.py --install DIR` does this). `trainfmt
[--check] [--quiet] FILE...` rewrites or checks the files, `trainfmt --out OUT
FILE` writes the result elsewhere. Tested by `selfhost_fmt` against
`train_fmt` on the whole repository.
