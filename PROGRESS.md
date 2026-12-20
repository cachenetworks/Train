# Progress

**Current version:** 1.0.0 "All Aboard" (2026-12-19)

## Self-hosting work

### Differential parity scoreboard

`crates/locomotive/tests/parity.rs` (D-050) runs every case in `tests/` through
`trainc` and the self-hosted compiler. On this branch the self-host has only a
lexer and parser: there is no `validate.train` or `compile.train` driver, no
checker, no C emitter and no source input, so the harness has nothing to run.
Measured result over 131 cases: 0 MATCH, 0 MISMATCH, 131 UNSUPPORTED
(run-pass 33, run-fail 14, compile-fail 84; all "no self-hosted driver yet").
The driver path of the harness (diagnostic-code comparison, emit C, compile,
run) is written but has not been exercised against a real driver on this
branch. `tests/parity-baseline.txt` is empty and will list MATCH cases as they
appear.

### Self-hosted port (`selfhost/`, in progress)

The active self-hosting approach (D-048) ports the Rust `trainc` into the full
Train language as a Freight project in [selfhost/](selfhost/), built by
`trainc`. Stage 1, the lexer, is implemented: [token.carriage](selfhost/src/token.carriage)
defines the token kinds and [lexer.carriage](selfhost/src/lexer.carriage) turns
a byte buffer into a token stream with best-effort recovery, mirroring
`crates/train-lexer`. `trainc selfhost/src/main.train` builds a native demo
that lexes a sample program and prints its tokens, and
[tests/lexer.ticket](selfhost/tests/lexer.ticket) checks keywords, punctuation,
integer underscores, and unterminated-string and bad-character recovery (five
named tests, all passing under `train test`). The lexer consumes a `Vec<i64>`
of bytes because the full language has no file I/O yet; the Stage 1 limits
(ASCII source, `u64` integers, undecoded float text) are in KNOWN_ISSUES. This
supersedes growing the `bootstrap/self` subset, which is kept as a reference.

Stage 2a (parser/AST) is implemented: [ast.carriage](selfhost/src/ast.carriage)
holds an arena AST (nodes reference children by index, since the language has
no `Box`) with an S-expression pretty printer, and
[parser.carriage](selfhost/src/parser.carriage) is a recursive-descent/Pratt
parser with best-effort recovery. It covers items (`fn`, `depart`, `board`,
`carriage`), types (including `module.Name<...>` and `[T; N]`), blocks,
`let` and expression statements, and the full expression grammar with
precedence (binary/unary/cast/assignment, calls, method and field chains,
indexing, `if`/`else`, `while`, `loop`, `return`/`break`/`continue`, blocks).
`trainc selfhost/src/main.train` now lexes and parses a sample program and
prints its items. Stage 2b adds `struct` and `enum` declarations, struct and
array literals, `match` with patterns (wildcards, literals, binding and variant
patterns) and `for` loops over ranges and iterables, using a `no_struct` flag
to resolve the `Name {` / block ambiguity in `if`/`while`/`for`/`match` heads.
[tests/parser.ticket](selfhost/tests/parser.ticket) holds eleven parser tests;
sixteen self-hosted ticket tests pass in total. Remaining Stage 2b work:
`trait`/`impl` declarations, closures, and string-interpolation decoding.

### Bootstrap subset (`bootstrap/self`)

The [native subset compiler](bootstrap/self/compiler.train) rebuilt itself
on Debian WSL x86-64. Two generations emitted identical C and identical
ELF executables. The resulting compiler built the two-file recursive array
fixture, printing 48 and 14. An ASan/UBSan build of the generated compiler
reproduced the same C without sanitizer diagnostics. See the
[rebuild procedure](bootstrap/README.md) for scope and dependencies.

The subset now covers `bool` and the integer types `i8` to `i64` and `u8` to
`u64`, checked against trainc by differential programs in
tests/bootstrap/self. Known limits (bool locals need an annotation; a literal
left operand takes i64) are in [KNOWN_ISSUES](KNOWN_ISSUES.md).

The subset also covers owned `String` and `Vec<T>` values for scalar `T`,
including string interpolation into a `String`. Their differential programs
(`strings`, `vectors`, `owned_calls`, `owned_flow`, `vector_pop`,
`vector_index`) and negative cases run in verify.py, with an allocation
failure check. Owned values are not freed before exit, and the ownership
checks are not implemented; see [KNOWN_ISSUES](KNOWN_ISSUES.md).

The [first stage](bootstrap/main.train) compiles the arithmetic subset
into bytecode and executes it in Train. Stage 0 still builds the compiler.
The math fixture produced 14, 6, 4, -3 and 7 on Windows and Debian WSL.
See the [bootstrap instructions](bootstrap/README.md).

## Remote Depot (unreleased)

- Depot protocol, client and reference server are implemented:
  `train login`, `train publish` (uploads by default; `--local` for the local
  Depot), and fetch-on-resolve with checksum verification. The tests in
  `crates/train-cli/tests/registry.rs` run `scripts/depot_server.py` on a random
  localhost port. They cover publish, duplicate publish (409), wrong owner
  (403), install through a dependent project, checksum mismatch, hostile
  archives, auth, size limits and rate limits.
- The registry is live at https://trainlang.xyz. Not done: package signing.
  See [docs/FREIGHT.md](docs/FREIGHT.md#remote-registry).

## Work included in 1.0

- Phase 7 adds a per-profile cache of native compiler settings and buffered
  redirected output. Both x86-64 archives passed checksum, unpack, version,
  compilation and exact-output checks with `scripts/verify_package.py`.
  These are local builds. No public release or hosted CI result is implied.

- [Phase 5](docs/rfcs/0002-advanced-language.md) adds local closures,
  custom iterators, prelude enums and error propagation, native worker groups,
  typed signals and unsafe scalar imports. The Windows workspace tests and
  Linux debug/release programs passed, including the advanced fixtures.
  The C runtime also passed targeted ASan/LSan/UBSan checks under WSL.
  The follow-up adds narrow integer C imports, explicit object/archive inputs,
  native linker integration tests, and a ThreadSanitizer harness. The independent
  concurrency review found a concurrent-panic defect, addressed by immediate
  process termination. Broader closure, future and FFI forms remain pending.

- [Phase 4](docs/rfcs/0001-ownership.md) adds explicit moves, scoped
  shared and exclusive aliases, TIR move and lifetime analysis, native
  buffer cleanup and guarded unsafe calls. See the [audit](docs/MEMORY_SAFETY_AUDIT.md)
  for the Windows and Linux runtime checks and outstanding limitations.

- Owned strings, vectors and snapshot slices use a native runtime.
- TIR validation, printing and native lowering are exercised by the suite.
- The Windows x64 PDB was inspected with LLVM. A Linux collection program
  ran under WSL. Mach-O DWARF was tested at the object level only.

## Works today

- `train new hello-world && cd hello-world && train depart` builds a **native,
  standalone executable** with Cranelift and runs it.
- `train inspect`, `train test`, `train assemble [--release]`, `train clean`.
- `trainc file.train -o out` compiles a program from its entry file.
- Modules: `.carriage` files with `carriage NAME;`, `board NAME;` imports,
  `pub fn`, qualified calls `NAME.f(...)`, per-module namespaces.
- Structs, enums with payloads, `impl` blocks with associated functions and
  `self` / `&self` / `&mut self` methods, field assignment, `match` with
  exhaustiveness checking. Types can be exported with `pub` and used as
  `module.Type`.
- Fixed-size arrays `[T; N]` with bounds-checked indexing, element assignment
  and `len()`, and `for` loops over ranges and arrays.
- Checked `as` conversions, and `==` on structs, enums and arrays.
- Generic functions, structs and enums (`Option<T>`) with inferred type
  arguments, compiled per instantiation.
- Nested variant patterns and `pub` struct fields.
- The `char` type with UTF-8 output.
- Nested module paths (`board engine.boiler;`).
- `impl<T>` blocks on generic types and generic methods.
- Traits with `impl Trait for Type` and bounded generics.
- `f32` and `f64` floats.
- Language: functions, recursion, `let` / `let mut`, shadowing, the integer
  types `i8`–`i64` and `u8`–`u64`, `bool`, `str` literals, checked
  arithmetic, comparisons, short-circuit logic, `if`/`else` expressions,
  `while`, `loop`, `break`, `continue`, `return`, `say` with interpolation, and
  `assert`.
- Diagnostics: 45 stable codes, multiple errors per run, and themed,
  professional and JSON output.

## Benchmarks

Four runtime benchmarks in `benches/` with Rust references and a runner
(`python benches/run.py`). Measured results are in BENCHMARKS.md.

## Verified on

- Windows 11 x86-64 (MSVC linker): the full test suite, in debug and release.
- Linux x86_64 (Debian 13 under WSL 2, glibc 2.41): every run-pass program,
  cross-compiled from Windows with `--target x86_64-unknown-linux-gnu`, linked
  with `cc` and run, in debug and release (`scripts/cross_check_linux.py`).
  CI is configured but has not run.

## Tests

Unit tests in each crate, plus an end-to-end suite over `tests/`: run-pass, run-fail and compile-fail programs. The run tests are built in both the
debug and release profiles.

The six cargo-fuzz targets cover lexing, parsing, checking, compilation,
formatting and linting. See [Phase 7](docs/MEMORY_SAFETY_AUDIT.md#phase-7)
for the scope and limitations of the Linux runs.

Property-based tests (proptest) in `crates/train-lexer/tests/props.rs`,
`crates/train-parser/tests/props.rs` and `crates/locomotive/tests/props.rs`:
the lexer and parser never panic on arbitrary input, lexer spans are sane,
valid token streams round-trip, well-formed integer expressions parse cleanly,
and random `i64` arithmetic (`+ - * / %`, unary `-`) compiled and run agrees
with Rust's checked arithmetic, panicking with exit code 101 on overflow or
division by zero. No compiler bugs were found by these properties so far.
