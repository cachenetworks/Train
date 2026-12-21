# Train

The experimental [self-hosting compiler](bootstrap/README.md) rebuilds its own Train source on Linux x86-64, and the [Train-written compiler `trainself`](selfhost/README.md) bootstraps from LLVM IR seeds with clang alone. The release toolchain still uses Rust.

**Write safe code. Stay on track. Never derail.**
*Serious performance. Ridiculous branding.*

Train is a new compiled systems programming language. It aims for Rust-class
performance and safety with a friendlier syntax, excellent diagnostics, and a
railway theme you can switch off.

> **Status: v1.0.0 "All Aboard"** is the first stable toolchain for a
> growing language subset (integers, floats, booleans, characters, functions, control flow, modules,
> structs, enums, methods, `match`, arrays, `for` loops, generics and traits). It compiles
> to **native standalone executables** through Cranelift. See the [compatibility policy](docs/COMPATIBILITY.md) for the stable scope. See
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

## Quick start

Requirements: a Rust toolchain (1.97 or newer; required by Cranelift), plus a system linker. On
Windows that is Visual Studio Build Tools with "Desktop development with C++".
On Linux, `cc` must be on `PATH`. macOS is not supported yet
([docs/PLATFORMS.md](docs/PLATFORMS.md)). The installers build from source and
register the result with Junction; `python scripts/package.py` makes a release
archive with a SHA-256 file.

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
scripts/install.sh --modify-path           # Linux: train, trainc, signal, junction in ~/.train/bin
# Windows (PowerShell): powershell -ExecutionPolicy Bypass -File scripts\install.ps1 -ModifyPath

train new hello-world
cd hello-world
train depart
```

```text
Hello from Train!
The answer is 42
```

## Commands

| Command | Alias | What it does |
|---|---|---|
| `train new <name>` / `train init` | | Create a project |
| `train depart` | `run` | Build and run |
| `train assemble [--release]` | `build` | Build `build/<profile>/<name>` |
| `train inspect [--strict]` | `check` | Type-check without building |
| `train speedtest` | | Speedometer: compile-stage and run timings (`--runs <n>`) |
| `train debug` | | Conductor: build with debug info and start a native debugger |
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
First-class references, escaping closures and general futures remain *Proposed*.

## Documentation

- [Language specification](docs/SPECIFICATION.md) · [Grammar](docs/GRAMMAR.md) · [Diagnostic codes](docs/diagnostics/CODES.md)
- [Architecture](docs/ARCHITECTURE.md) · [Compiler intrinsics](docs/INTRINSICS.md) · [Railway](docs/RAILWAY.md) · [Decisions](DECISIONS.md) · [File types](docs/FILE_TYPES.md)
- [Roadmap](ROADMAP.md) · [TODO](TODO.md) · [Changelog](CHANGELOG.md)
- [Contributing](CONTRIBUTING.md) · [Security](SECURITY.md) · [AI agents](AGENTS.md)

## Ecosystem names

Locomotive (compiler, `trainc`), Freight (package manager), Depot (registry),
Signal (LSP), Conductor (debugger), Rail (formatter), Inspector (linter),
Speedometer (profiler), Ticket (tests), Manual (docs), Junction (toolchain
manager), Railway (standard library), Platform (REPL), Trainyard (playground).
Only Locomotive, the `train` CLI and Ticket's basic runner exist today.

## License

[MIT](LICENSE)
