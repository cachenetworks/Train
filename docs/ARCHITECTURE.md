# Architecture

## Pipeline (v0.1)

```
source ──► train-lexer ──► train-parser ──► train-types ──► train-codegen ──► system linker ──► executable
 (UTF-8)    tokens          AST + ExprIds    TypeInfo         object file      link.exe / cc
                 └──────────── diagnostics (train-diagnostics) ──────────────┘
```

| Crate | Responsibility |
|---|---|
| `train-diagnostics` | `SourceMap`, `Span`, `Diagnostic`, and the themed, professional and JSON renderers |
| `train-lexer` | Tokens, keywords, literals, comments. Reports errors and keeps lexing |
| `train-ast` | Syntax tree. Every expression has an `ExprId` for side tables |
| `train-parser` | Recursive descent plus Pratt expressions, string interpolation, error recovery, depth limits |
| `train-types` | Name resolution, scopes, literal inference, type checking, mutability and control-flow typing. Produces `TypeInfo` |
| `train-codegen` | Lowers the typed AST to Cranelift IR and writes an object file. Generates the runtime helpers (print, panic) as IR |
| `locomotive` | Driver library plus the `trainc` binary: module loading, check, emit, link |
| `train-cli` | The `train` binary: projects, manifests, build profiles, tests |

## Component boundaries

| Component | Where | Written in | Role |
|---|---|---|---|
| Compiler (Locomotive) | `crates/*`, binary `trainc` | Rust | Lexing, parsing, checking, ownership, code generation, linking. Contains no library source text |
| Core library | `core/` (`core.toml`, `prelude.carriage`) | Train | What every program sees without `board`: `Option<T>`, `Result<T, E>`, and the methods of `String` written in Train (`slice`). Both compilers check all of it and compile what a program reaches (D-095) |
| Railway | `railway/` (`railway.toml`, `*.carriage`) | Train | The standard library, boarded as `railway.<name>` |
| Runtime | `crates/locomotive/collections.c`, `tasks.c` | C | Heap buffers for `String`/`Vec`, sweeping, worker threads. Compiled into `trainc` at build time and linked into every program |
| Platform layer | `train-codegen` (calls to `write`/`exit`, task and C runtime entry points), `locomotive::link*` (system linker selection) | Rust | Everything that depends on the OS or C library, behind the object-file and linker interface |
| External packages | Freight (`manifest.freight`, `train-cli`) | Train | `board name;` modules from path dependencies; they never override `railway.*` |

The compiler and the two libraries are separate artifacts. The libraries are
found at compile time (`--core`/`--railway`, `TRAIN_CORE`/`TRAIN_RAILWAY`,
directories next to the executable, then a development fallback; the exact rules are in
[RAILWAY.md](RAILWAY.md)) and each has a manifest that the compiler checks
against its own version (`T0089` on mismatch). Changing a `.carriage` file in
either library needs no compiler rebuild. `--no-railway` disables Railway but
not the core library; `--no-core` skips the core library (its prelude is not
located or read, and uses of `Option`/`Result` that a carriage does not declare,
or of a `String` method the compiler does not build in, are `T0091`). `--unstable-raw` lets every carriage use the raw storage
primitives, which are otherwise reserved for the core library (RFC 0004). The list of things the compiler still implements itself,
and why, is [INTRINSICS.md](INTRINSICS.md).

The check pipeline loads the entry file and follows `board`, resolving
`railway.*` to the Railway directory and other names to project files or
packages; the type checker then receives the parsed core prelude as an explicit
argument (`train_types::check_modules(modules, expr_count, prelude)`). The
self-hosted compiler's command line, `trainself`, does the same through
`selfhost/src/libs.carriage`: the same discovery order and manifest checks
(without the repository fallback), `--core`, `--railway` and `--no-railway`
flags, `--no-core` and `--unstable-raw`, and a prelude read from
`core/prelude.carriage` (D-076). Only the
stdin test drivers (`validate`, `check_paths` and the `*_llvm.train` drivers)
still use the embedded prelude of `selfhost/src/prelude.carriage`, which is a
byte-for-byte copy of `core/prelude.carriage` kept by `scripts/embed_core.py`
(a test compares the two).

Core code in the two compilers (D-095). `trainc` checks the prelude as one
more module (`@prelude`) after the program's: its functions are "lazy" like
generic instances, the checker records which function names which, and
`keep_reached` turns the reached core functions into `TypeInfo::instances`,
which both back ends already lower; what was recorded for the unreached ones
is erased. The self-hosted front end parses the core source into the
program's arena after the program (`prelude.add_from`), renames the core
library's own names with a prefix no identifier can have (`scopes.resolve_core`,
`0core__`), and the emitter emits a core function when a call first needs it.
`selfhost/src/scopes.carriage` is the name resolver; `modules.carriage` is its
entry point for a loaded program and the only part that knows the loader.

## Modules

The driver loads the entry file, then follows `board` declarations to find
`.carriage` files, parsing each into a `Module` that shares one `ExprId`
space. The checker collects every module's signatures first, then checks the
bodies with per-module namespaces. It records each call's resolved target as
the qualified name `module.function`. Codegen emits one object for the whole
program and mangles symbols as `train_<module>__<function>`.

## Key properties

- **Errors never stop a stage early.** The lexer and parser recover at
  statement and item boundaries. The checker uses an `Error` type to suppress
  cascading errors. Type checking runs only on a cleanly parsed tree, and
  codegen only on an error-free program.
- **Bounded resources.** Input size is capped at 64 MiB. Nesting depth is
  capped at 128, and the compiler runs on a thread with a 64 MiB stack.
- **No runtime library.** The generated object imports only `write`
  (`_write` on Windows) and `exit` from the C runtime. On Windows it links
  against the static CRT, so executables need no DLLs beyond the OS.

## Ownership and storage

The checker resolves lexical aliases and unsafe call boundaries. The
[typed CFG](TIR.md) checks explicit moves before emission and computes
live collection roots for the native runtime. The [audit](MEMORY_SAFETY_AUDIT.md)
describes validation and remaining limits.

## Self-hosted backend

`selfhost/` has one backend over the checked tree (an older C backend was
retired). `llvm.carriage` (D-065) emits textual LLVM IR with a single value
model (`i64` scalars, `%StN`/`%EnN`
aggregates passed by value, a `Value` naming the memory slot that holds it) and
calls its runtime through `rt_*` symbols. That runtime is not C (D-067):
`selfhost/rt/rt.carriage` is Train, compiled to IR by the backend's library
mode, and `arith.ll`, `mem.ll`, `io.ll`, `cli.ll`, `exit.ll` and a platform
file are hand-written LLVM IR for what Train cannot express. The command line
`selfhost/src/trainself.train` emits IR and runs clang on it with those
files. It is bootstrapped from IR seeds with clang alone, so this path uses
neither Rust nor a C compiler; LLVM and the C library remain dependencies.
With `--backend native` (D-091, Linux x86-64 only) `trainself` does not run
clang either: `selfhost/src/native.carriage` reads the same merged IR text,
generates x86-64 code (values in registers by a linear scan, small functions
in place; D-094) and writes a dynamically linked ELF
executable, so only the C library remains at run time. Building `trainself`
from the seeds needs clang; an existing `trainself` rebuilds itself and the
tools natively without it (`trainself_bootstrap.py --from-trainself`, D-096).
`scripts/install.sh` installs this Train-written toolchain on Linux x86-64 by
default; `trainc` and the Rust crates stay as the differential test oracle.
