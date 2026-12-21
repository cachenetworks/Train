# Compatibility

Train 2.x preserves documented source behaviour for supported programs on
Windows and Linux x86-64. Incompatible language changes require a major
version. Corrections to unsound behaviour can reject previously accepted
programs. Proposed syntax, compiler internals, native object layout and
diagnostic wording are outside this guarantee. Rebuild native objects
when upgrading. See the 2.0 changelog for migration from 1.x and the 1.0 changelog for migration from 0.x.

## The suite

| Part | Location | What it pins |
|------|----------|--------------|
| Program behaviour | `tests/run-pass/*.train` with `.out` files | Exact output of complete programs, built with both the debug and release profiles |
| Runtime failures | `tests/run-fail/` | Programs that must stop with a panic (bounds, overflow, UTF-8 boundaries) |
| Rejections | `tests/compile-fail/*.train` | The diagnostic code (`// error: T0000`) each invalid program must produce |
| Documentation | `crates/locomotive/tests/spec.rs` | Every `train` example in the specification, README, Railway, Freight and RFC 0003 docs compiles and runs |
| Standard library | `tests/run-pass/railway.train` and lint/format tests | Railway's API and behaviour, and that it stays lint- and format-clean |
| Tooling | `crates/train-cli/tests/` | CLI behaviour: tickets, lint/repair, fmt, Freight and Depot, REPL, docs, debug |

All of it runs in `cargo test` and in CI on Linux and Windows.

## Rules

- Changing an expected output or a diagnostic code, or removing a program
  from the suite, is a compatibility change. It needs a *Breaking* entry in
  `CHANGELOG.md` explaining what programs must change.
- Diagnostic codes are never reused for a different meaning
  ([CODES.md](diagnostics/CODES.md)).
- New language features add run-pass and compile-fail programs. New
  documentation examples are checked automatically.
