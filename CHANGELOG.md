# Changelog

This project follows [Semantic Versioning](https://semver.org/). Before 1.0,
minor versions may contain breaking changes.

## [0.1.2] "Building Steam, part 1" — 2026-12-15

### Added
- `struct` declarations, struct literals, field access and field assignment.
- `enum` declarations with unit and payload variants.
- `impl` blocks: associated functions (`Type.new()`) and `self`, `&self` and
  `&mut self` methods.
- `match` with variant, binding, wildcard, integer and boolean patterns, and
  exhaustiveness checking (including combinations of `bool` fields).
- `pub struct` / `pub enum`, and `module.Type` paths across carriages.
- Diagnostics T0037–T0039 and T0060–T0064.

### Changed
- `signal emit listen station couple halt` are now contextual keywords, usable as identifiers.
- `a.b(...)` is parsed as a method call. The checker resolves it as a module
  function, associated function, variant constructor or method.
- `::` gets a dedicated error suggesting `.`.

## [0.1.1] "First Carriage" — 2026-12-15

### Added
- Modules: `.carriage` files declared with `carriage NAME;`, imported with
  `board NAME;`, `pub fn` visibility, qualified calls `NAME.f(...)`,
  per-module namespaces, and cyclic boarding.
- Diagnostics T0032 (module not found or not boarded), T0033 (private function),
  T0034 (bad `carriage` declaration) and T0036 (`depart` in a carriage).
- `train test` tickets can board modules from `src/`.
- End-to-end tests can be directories holding a multi-file program.

## [0.1.0] "First Departure" — 2026-12-15

### Added
- Rust workspace with the crates `train-diagnostics`, `train-lexer`, `train-ast`,
  `train-parser`, `train-types`, `train-codegen`, `locomotive` (`trainc`) and
  `train-cli` (`train`).
- Lexer with nested comments, string escapes, error recovery and a source size limit.
- Parser with precedence climbing, string interpolation, error recovery and a nesting limit.
- Type checker: integer types, `bool`, `str`, literal inference, mutability,
  scoping and shadowing, and control-flow typing with `!`.
- Native code generation with Cranelift, linked into standalone executables.
- Checked arithmetic that panics with exit code 101, and `assert`.
- `train` CLI: `new`, `init`, `depart`/`run`, `assemble`/`build`,
  `inspect`/`check`, `test`, `clean`, `version`, `help`.
- `manifest.freight` reader and `.ticket` test discovery.
- Diagnostics with stable codes, in themed, professional and JSON formats.
- Language specification, grammar, architecture notes, decision records and CI.
