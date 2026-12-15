# Changelog

This project follows [Semantic Versioning](https://semver.org/). Before 1.0,
minor versions may contain breaking changes.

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
