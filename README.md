<h1 align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/assets/train-logo-dark.png">
    <img src="docs/assets/train-logo-light.png" alt="Train" width="520">
  </picture>
</h1>

The experimental [self-hosting compiler](bootstrap/README.md) rebuilds its own Train source on Linux x86-64, and the [Train-written compiler `trainself`](selfhost/README.md) bootstraps from LLVM IR seeds with clang alone. On Linux x86-64 and on macOS (arm64 and x86-64), `scripts/install.sh` installs the Train-written toolchain (`train`, `trainself`, `trainfmt`, `trainlint`, `trainlsp`) with no Rust toolchain (D-096); on Windows x86-64, `scripts\install.ps1` does the same with clang and Python 3 (D-098). The Rust compiler `trainc` remains in the repository as the reference the Train-written one is tested against.

**Write safe code. Stay on track. Never derail.**
*Serious performance. Ridiculous branding.*

Train is a new compiled systems programming language. It aims for Rust-class
performance and safety with a friendlier syntax, excellent diagnostics, and a
railway theme you can switch off.

> **Status:** the source version is v2.5.13 (see the
> [changelog](CHANGELOG.md)). Since v2.0.0 "Autonomous Locomotive" the language is self-hosting: on Linux x86-64, macOS and Windows x86-64 the
> toolchain is written in Train and installs with no Rust (other platforms: [PLATFORMS](docs/PLATFORMS.md)). It is a stable toolchain for a
> growing language subset (integers, floats, booleans, characters, functions, control flow, modules,
> structs, enums, methods, `match`, arrays, `for` loops, generics and traits). It compiles
> to **native standalone executables**: `trainself` through LLVM IR and clang, or on Linux x86-64 with
> its own backend; the reference compiler `trainc` through Cranelift. See the [compatibility policy](docs/COMPATIBILITY.md) for the stable scope. See
> [PROGRESS.md](PROGRESS.md) and [KNOWN_ISSUES.md](KNOWN_ISSUES.md).

```train
fn fib(n: u64) -> u64 {
    if n < 2 { n } else { fib(n - 1) + fib(n - 2) }
}

depart {
    say("Hello from Train!");

    let mut speed = 100;
    speed += 50;

    say("Current speed: {speed}");
    say("fib(30) = {fib(30)}");
}
```

### Alternative syntax

Train's canonical `fn` and `let` syntax stays. An opt-in-by-spelling
surface syntax also supports familiar C-family, TypeScript,
Python-inspired and Go-style declarations without changing the type system.
See the [syntax options RFC](docs/rfcs/0005-contextual-syntax.md) for examples
and limits. The alternatives are still Train, not other-language source code.

The compact alternative is independently implemented in Train, inspired by
name-first declarations, with grouped parameters and checked error propagation:

```train
quotient :: proc(a, b: f32) -> Result<f32, str> {
    if b == 0.0 { return Result.Err("zero divisor"); }
    Result.Ok(a / b)
}
calculate :: proc() -> Result<f32, str> {
    first := quotient(18.0, 3.0) or_return;
    Result.Ok(first + 2.0)
}
depart {
    match calculate() { Ok(value) => say(value), Err(reason) => say(reason) }
}
```

See the [compact notation RFC](docs/rfcs/0006-compact-syntax.md). It is
optional Train syntax, not general Odin compatibility or multi-return tuples.

## Quick start

Linux x86-64 and macOS (the default, D-096): `scripts/install.sh` needs
python3 and clang (on macOS, Apple clang from the Xcode command line tools),
and no Rust. It builds the compiler written in Train from the LLVM IR
seeds in `selfhost/seed` (checking that it rebuilds itself to the same IR),
then the Train-written `train`, `trainfmt`, `trainlint` and `trainlsp` with it,
into `~/.train/toolchains/selfhost` (Railway and the core library in its
`lib/train`), with launchers in `~/.train/bin` (`signal` starts `trainlsp`).
Without clang, `scripts/install.sh --from-trainself <trainself>` rebuilds the
same toolchain with an existing `trainself` (for example the one a previous
install left in `~/.train/toolchains/selfhost/bin`) and its native back end:
no clang, assembler or linker, and the rebuilt compiler must rebuild itself to
identical bytes before anything is installed. The installed `train` links the
programs it builds with clang when clang is found and otherwise, on Linux
x86-64, writes them with the native back end (it says so; the code is slower
and `train debug` needs clang). `--backend clang|native` or `TRAIN_BACKEND`
chooses explicitly. Not installed this way: `trainc` (the Rust reference
compiler; `trainself` takes different options) and `junction` (the Rust
toolchain manager).

Windows x86-64 (the default, D-098): `scripts\install.ps1` needs Python 3 and
clang, and no Rust. It builds the same Train-written toolchain from the same
seeds, with the same fixed-point check, into
`%USERPROFILE%\.train\toolchains\selfhost`, with `.cmd` launchers in
`%USERPROFILE%\.train\bin`. clang is `TRAIN_CLANG`, else `clang` on `PATH`,
else `C:\Program Files\LLVM\bin\clang.exe`, and either kind works: LLVM for
Windows (MSVC target; it links with the Visual Studio libraries, so Visual
Studio Build Tools with "Desktop development with C++" must be installed) or
[llvm-mingw](https://github.com/mstorsjo/llvm-mingw) (MinGW target, UCRT;
self-contained). The installed `train` links the programs it builds with that
clang, so it must stay available; the native back end writes Linux executables
only and `--backend native` is refused on Windows. Details and what was run:
[docs/PLATFORMS.md](docs/PLATFORMS.md).

`scripts/install.sh --rust` and `scripts\install.ps1 -Rust` install the Rust tools
as before: a Rust toolchain (1.97 or newer; required by Cranelift), plus a
system linker. On Windows that is Visual Studio Build Tools with "Desktop
development with C++"; on Linux, `cc` must be on `PATH`. The Rust tools are
not supported on macOS, where the default install above is the one to use:
it works on arm64 and x86-64, always links with clang (the native back end
writes Linux executables only) and has no `--from-trainself` mode
([docs/PLATFORMS.md](docs/PLATFORMS.md)). They register the
result with Junction; `python scripts/package.py` makes a release archive (of
the Rust tools) with a SHA-256 file.

Railway (the standard library, `railway/`) and the core library (`core/`, the
prelude) are not compiled into `trainc`: they are Train sources found at
compile time. Installers and release archives place them beside the
executables (`lib/train/railway`, `lib/train/core`); from a source checkout
`cargo run -p locomotive` finds the repository copies. Use `--railway <dir>` /
`--core <dir>` (or `TRAIN_RAILWAY` / `TRAIN_CORE`) to pick another copy and
`--no-railway` to compile without Railway and `--no-core` to compile without
the core prelude; see [docs/RAILWAY.md](docs/RAILWAY.md).

```bash
git clone https://github.com/cachenetworks/Train
cd Train
scripts/install.sh --modify-path           # Linux x86-64, macOS: the Train-written tools in ~/.train/bin (no Rust)
# scripts/install.sh --rust --modify-path  # Linux: the Rust train, trainc, signal, junction
# Windows (PowerShell): powershell -ExecutionPolicy Bypass -File scripts\install.ps1 -ModifyPath   (no Rust)
# Windows, the Rust tools: powershell -ExecutionPolicy Bypass -File scripts\install.ps1 -Rust -ModifyPath

train new hello-world
cd hello-world
train depart
```

```text
Hello from Train!
The answer is 42
```

A single file runs without a project, and nothing is written next to it:

```bash
echo 'depart { say("Hello!"); }' > hello.train
train hello.train
```

With `#!/usr/bin/env train` as its first line and `chmod +x`, it is a script on
Linux and macOS: `./hello.train`.

## Commands

| Command | Alias | What it does |
|---|---|---|
| `train new <name>` / `train init` | | Create a project |
| `train depart [ARGS...]` | `run` | Build and run; arguments go to the program |
| `train run FILE.train [ARGS...]` | `train FILE.train` | Run one source file: no project needed, no executable left behind |
| `train assemble [--release]` | `build` | Build `build/<profile>/<name>` |
| `train assemble --lib [--release]` | `build --lib` | Build `src/lib.carriage` as a shared library with a C header, for other languages |
| `train inspect [--strict]` | `check` | Type-check without building |
| `train speedtest` | | Speedometer: compile-stage and run timings (`--runs <n>`) |
| `train debug` | | Conductor: build with debug info and start a native debugger |
| `train bind FILE.h [-- CLANG ARGS...]` | | Print a carriage of C imports for the functions and types of a C header (needs clang) |
| `train doc` | | Manual: HTML documentation in `build/doc/` |
| `train repl` | | Platform: evaluate Train interactively |
| `train fmt` | | Rail: format sources in `src/` and `tests/` (`--check` to only report) |
| `train lint` | | Inspector: style and correctness warnings (`--strict` fails on any) |
| `train repair` | | Apply the Inspector's safe fixes after re-checking (`--dry-run`) |
| `train test [FILTER...]` | | Run each `tests/**/*.ticket`, or each `fn test_*()` in it; `--timeout <secs>` |
| `train clean` | | Remove `build/` |

Diagnostics support `--professional` (no theme), `--message-format json`
and `--color never`. Run `train help` for the full list, including exit codes.

```text
DERAILED [T0022]: cannot assign twice to immutable variable `speed`
  --> src/main.train:4:5
 3 |     let speed = 100;
 4 |     speed += 50;
   |     ^^^^^^^^^^^
   |     cannot assign

Suggested repair:

    Declare it as mutable: `let mut speed`.

Departure cancelled.
1 error, 0 warnings.
```

## What is implemented

- Integer types `i8`–`i64` and `u8`–`u64`, plus `bool` and `str` literals. There are no
  implicit conversions.
- Overflow, division by zero and failed `assert`s **panic in every build
  profile** (exit code 101).
- Functions, recursion, `let`/`let mut`, shadowing, block expressions,
  `if`/`else`, `while`, `loop`, `break`, `continue`, `return`.
- `say` with `{expr}` interpolation.
- Modules:

```train
// src/database.carriage
carriage database;

pub fn connect() {
    say("Database connected!");
}
```

```train
// src/main.train
board database;

depart {
    database.connect();
}
```

- Structs, enums, methods and `match`:

```train
struct Locomotive {
    name: str,
    speed: u32,
}

impl Locomotive {
    fn new(name: str) -> Locomotive {
        Locomotive { name: name, speed: 0 }
    }

    fn accelerate(&mut self, amount: u32) {
        self.speed += amount;
    }
}

enum Signal {
    Green,
    Yellow,
    Red,
}

fn respond(signal: Signal) {
    match signal {
        Green => say("Full steam ahead!"),
        Yellow => say("Slow down!"),
        Red => say("Emergency stop!"),
    }
}

depart {
    let mut loco = Locomotive.new("Rocket");
    loco.accelerate(40);
    say("{loco.name} at {loco.speed} km/h");
    respond(Signal.Green);
}
```

Train supports [explicit moves, scoped loans and unsafe call boundaries](docs/SPECIFICATION.md#9-ownership-and-memory-safety).
The advanced language implementation includes local value-capturing
closures, custom iterators, prelude `Option` and `Result`, `?` propagation,
structured native worker groups, typed signals and unsafe scalar C imports.
Native objects and static archives can be linked via `trainc --link PATH`
or the `native` section of `manifest.freight`.
See [RFC 0002](docs/rfcs/0002-advanced-language.md) for the supported subset.
Closures can also be stored, passed and returned as [function values](docs/SPECIFICATION.md#function-values).
First-class references and general futures remain *Proposed*.

## Documentation

**[Start here: guides, how-tos and reference](docs/README.md)**, also at
https://trainlang.xyz/docs/.

- [Language specification](docs/SPECIFICATION.md) · [Grammar](docs/GRAMMAR.md) · [Diagnostic codes](docs/diagnostics/CODES.md)
- [Architecture](docs/ARCHITECTURE.md) · [Compiler intrinsics](docs/INTRINSICS.md) · [Railway](docs/RAILWAY.md) · [Decisions](DECISIONS.md) · [File types](docs/FILE_TYPES.md)
- [Roadmap](ROADMAP.md) · [TODO](TODO.md) · [Changelog](CHANGELOG.md)
- [Contributing](CONTRIBUTING.md) · [Security](SECURITY.md) · [AI agents](AGENTS.md)

## Ecosystem names

Locomotive (compiler, `trainc`), Freight (package manager), Depot (registry),
Signal (LSP), Conductor (debugger), Rail (formatter), Inspector (linter),
Speedometer (profiler), Ticket (tests), Manual (docs), Junction (toolchain
manager), Railway (standard library), Platform (REPL), Trainyard (playground).
All of them exist. Junction is part of the Rust tools only.

## License

[MIT](LICENSE)
