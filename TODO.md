# TODO

Tick a task only when it is implemented **and** covered by passing tests.

## Phase 0 — Foundation
- [x] Initialise Git repository and Rust workspace
- [x] Establish compiler architecture ([docs/ARCHITECTURE.md](docs/ARCHITECTURE.md))
- [x] Write language design principles (README, SPECIFICATION)
- [x] Define initial lexical grammar
- [x] Define syntax grammar ([docs/GRAMMAR.md](docs/GRAMMAR.md))
- [x] Specify primitive types
- [x] Establish coding standards ([CONTRIBUTING.md](CONTRIBUTING.md))
- [x] Configure CI (Linux + Windows)
- [x] Configure automated testing
- [x] Create initial documentation
- [x] Establish semantic versioning (CHANGELOG)

## Phase 1 — Frontend
- [x] Source manager
- [x] Lexer and token definitions
- [x] Parser and AST
- [x] Source spans
- [x] Diagnostic engine (themed, professional, JSON, colour)
- [x] Comments (nested block comments)
- [x] String literals, escapes and interpolation
- [x] Integer literals
- [x] Operators
- [x] Parser recovery
- [x] Lexer and parser tests
- [x] Char literals and the `char` type
- [x] Float literals and `f32`/`f64`
- [x] Parser fuzzing harness (cargo-fuzz)
- [x] Property-based tests

## Phase 2 — Core language
- [x] Variables and mutability
- [x] Checked integer arithmetic
- [x] Functions and recursion
- [x] Control flow (`if`/`else`, `while`, `loop`, `break`, `continue`, `return`)
- [x] `depart`, `say`, `assert`
- [x] Type checking and literal type inference
- [x] Modules: `carriage` declarations, `.carriage` discovery
- [x] `board` imports and name resolution across files
- [x] `pub` visibility for functions
- [x] Nested module paths (`board engine.boiler;`)
- [x] Structures (literals, field access, field assignment, nesting)
- [x] Enumerations (unit and payload variants)
- [x] `impl` blocks: associated functions, `self` / `&self` / `&mut self` methods
- [x] Pattern matching (`match`) with exhaustiveness checking
- [x] Nested variant patterns
- [x] Equality (`==`) for structs, enums and arrays
- [x] Per-field visibility (`pub` fields)
- [x] `for` loops over ranges and arrays
- [x] Fixed-size arrays with bounds-checked indexing
- [ ] Owned `String`, slices, growable collections
- [x] Explicit, checked `as` conversions
- [x] Generic functions (monomorphised)
- [x] Generic structs and enums
- [x] `impl` blocks on generic types, generic methods
- [x] Traits and trait bounds (signatures, `impl Trait for Type`, `<T: A + B>`)
- [ ] Default trait methods, `Self`, trait impls for built-in types

## Phase 3 — Native compilation
- [x] Design TIR ([docs/TIR.md](docs/TIR.md); implementation is a v0.3.0 prerequisite)
- [ ] Implement TIR (`train-tir` crate, TIR backend, differential test)
- [x] Cranelift backend integration
- [x] Function calling convention (platform C ABI)
- [x] Linking (MSVC `link.exe` on Windows, `cc` on Unix)
- [x] Standalone executables
- [x] Debug and release builds
- [x] Debug info: DWARF line tables and functions for ELF (`trainc -g`), verified with binutils
- [ ] Debug info: CodeView/PDB for Windows, DWARF for Mach-O, variables and types
- [x] Cross-compilation targets (objects for x86_64/aarch64 Windows, Linux, macOS; Linux validated under WSL)
- [x] Performance benchmarks (see BENCHMARKS.md)

## Phase 4 — Memory safety
- [ ] Specify ownership semantics (RFC)
- [ ] Move analysis
- [ ] Immutable and mutable borrowing
- [ ] Lifetime analysis
- [ ] Deterministic destruction
- [ ] Borrow checker
- [ ] Explicit `unsafe` boundaries
- [ ] Positive and compile-fail ownership tests
- [ ] Memory-safety audit

## Phase 5 — Advanced language
- [x] Generics (functions, types, methods; monomorphised)
- [x] Traits (signatures, impls, bounds; see Phase 2 for follow-ups)
- [ ] Closures
- [ ] Iterators
- [ ] `Result` and `?` propagation
- [ ] `track` structured concurrency
- [ ] async / await
- [ ] Typed signals
- [ ] C FFI

## Phase 6 — Ecosystem
- [x] `train` CLI: new, init, depart/run, assemble/build, inspect/check, test, clean, version, help
- [x] `manifest.freight` reader
- [ ] Freight dependency resolution and lockfiles
- [ ] Railway standard library
- [ ] Rail formatter
- [ ] Inspector linter
- [ ] `train repair`
- [ ] Ticket: named test functions, filtering, timeouts
- [ ] Signal language server
- [ ] VS Code extension
- [ ] Conductor debugger
- [ ] Speedometer profiler
- [ ] Manual documentation generator
- [ ] Junction toolchain manager
- [ ] Depot registry
- [ ] Trainyard playground
- [ ] Platform REPL

## Phase 7 — Production readiness
- [ ] Compiler fuzzing
- [ ] Security review
- [ ] Memory-safety review
- [ ] Compatibility test suite
- [ ] Compile-time and runtime performance work
- [ ] Platform validation
- [ ] Installers
- [ ] Published documentation and tutorials
- [ ] Stable release
