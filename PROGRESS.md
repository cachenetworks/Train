# Progress

**Current version:** 0.1.12 "Interlocking, part 2" (2026-12-16)

## Unreleased work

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

Unit tests in each crate, plus an end-to-end suite over `tests/`: 26 run-pass, 13 run-fail and 62 compile-fail programs. The run tests are built in both the
debug and release profiles.

A cargo-fuzz harness lives in `fuzz/` (targets `lex`, `parse`, `check`). It
type-checks on stable Rust, but it has **not been run yet**: the development
machine has no nightly toolchain or `cargo-fuzz`. No fuzzing results exist.

Property-based tests (proptest) in `crates/train-lexer/tests/props.rs`,
`crates/train-parser/tests/props.rs` and `crates/locomotive/tests/props.rs`:
the lexer and parser never panic on arbitrary input, lexer spans are sane,
valid token streams round-trip, well-formed integer expressions parse cleanly,
and random `i64` arithmetic (`+ - * / %`, unary `-`) compiled and run agrees
with Rust's checked arithmetic, panicking with exit code 101 on overflow or
division by zero. No compiler bugs were found by these properties so far.
