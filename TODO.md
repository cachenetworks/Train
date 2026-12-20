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
- [x] Owned `String`, slices, growable collections
- [x] Explicit, checked `as` conversions
- [x] Generic functions (monomorphised)
- [x] Generic structs and enums
- [x] `impl` blocks on generic types, generic methods
- [x] Traits and trait bounds (signatures, `impl Trait for Type`, `<T: A + B>`)
- [x] Default trait methods, `Self`, trait impls for built-in types

## Phase 3 — Native compilation
- [x] Design TIR ([docs/TIR.md](docs/TIR.md); implementation is a v0.3.0 prerequisite)
- [x] Implement TIR (`train-tir` crate, TIR backend, differential test)
- [x] Cranelift backend integration
- [x] Function calling convention (platform C ABI)
- [x] Linking (MSVC `link.exe` on Windows, `cc` on Unix)
- [x] Standalone executables
- [x] Debug and release builds
- [x] Debug info: DWARF line tables and functions for ELF (`trainc -g`), verified with binutils
- [x] Debug info: CodeView/PDB for Windows x64, DWARF for Mach-O, primitive scalar variables and types
- [x] Cross-compilation targets (objects for Windows x64 and x86_64/aarch64 Linux and macOS; Linux validated under WSL)
- [x] Performance benchmarks (see BENCHMARKS.md)

## Phase 4 — Memory safety
- [x] Specify ownership semantics ([RFC 0001](docs/rfcs/0001-ownership.md))
- [x] Move analysis (explicit whole-local transfers)
- [x] Immutable and mutable borrowing (scoped aliases)
- [x] Lifetime analysis (lexical loans and TIR liveness)
- [x] Deterministic destruction (native buffer cleanup)
- [x] Borrow checker
- [x] Explicit `unsafe` boundaries
- [x] Positive and compile-fail ownership tests
- [x] [Memory-safety audit](docs/MEMORY_SAFETY_AUDIT.md)

## Phase 5 — Advanced language
- [x] Generics (functions, types, methods; monomorphised)
- [x] Traits (signatures, impls, bounds; see Phase 2 for follow-ups)
- [x] Closures (local expression closures, snapshot captures)
- [x] Iterators (custom `next()` protocol)
- [x] `Result` and `?` propagation
- [x] `track` structured concurrency (joined scalar workers)
- [x] async / await (native scalar workers, immediate await)
- [x] Typed signals (scalar FIFO queues)
- [x] C FFI (unsafe scalar imports)

See [RFC 0002](docs/rfcs/0002-advanced-language.md) and
[KNOWN_ISSUES](KNOWN_ISSUES.md) for the implemented scope. Follow-ups:
- [x] First-class closures and captures with richer ownership semantics ([RFC 0003](docs/rfcs/0003-first-class-closures.md): `fn` types, copy captures, heap environments)
- [x] General futures, cancellation and expanded worker signatures (`spawn`/`await h`/`cancel h`, cooperative `cancelled()`)
- [x] Broader C interoperability and library configuration (`str`/`bool` arguments, system libraries by name)
  - [x] Narrow integer ABI and explicit native object/archive configuration
- [x] Race-detector coverage and independent concurrency review
  - [x] Targeted C runtime ThreadSanitizer coverage and independent static review
  - [x] Independently validate task handle joins in TIR and broaden generated-code coverage

## Phase 6 — Ecosystem
- [x] `train` CLI: new, init, depart/run, assemble/build, inspect/check, test, clean, version, help
- [x] `manifest.freight` reader
- [x] Freight dependency resolution and lockfiles (local path dependencies; registry needs Depot)
- [x] Railway standard library (`railway.math`, `railway.text`, `railway.vec`; see [docs/RAILWAY.md](docs/RAILWAY.md))
- [x] Railway and the core prelude are external, discoverable libraries with manifests, `--railway`/`--core`/`--no-railway`, and no embedded sources in the compiler (D-064)
- [ ] Self-hosted compiler reads the external `railway/` and `core/` instead of its embedded copy
- [ ] Move `String`/`Vec` runtime operations out of the compiler (needs raw storage primitives; see docs/INTRINSICS.md)
- [x] Rail formatter
- [x] Inspector linter
- [x] `train repair`
- [x] Ticket: named test functions, filtering, timeouts
- [x] Signal language server (`signal`: diagnostics, hover, definition, symbols, formatting)
- [x] VS Code extension ([editors/vscode](editors/vscode))
- [x] Conductor debugger (`train debug` and the VS Code `train` debug type, delegating to native debuggers)
- [x] Speedometer profiler (stage timings and repeated release runs; no sampling yet)
- [x] Manual documentation generator
- [x] Junction toolchain manager (local installs, default, per-directory pins; no downloads)
- [x] Depot registry (directory registry: `train publish`, version requirements, lock pinning; no HTTP server)
- [x] Remote Depot: protocol, `train login`, publish and fetch over HTTPS, reference server (`scripts/depot_server.py`), tests
  - [ ] Deploy the registry at trainlang.xyz (not done; the site is outside this repository)
  - [ ] *Proposed* Package signing for Depot
- [x] Trainyard playground (hosted at https://trainlang.xyz; site code kept outside this repository)
- [x] Platform REPL

## Phase 7 — Production readiness
- [x] Compiler fuzzing (six cargo-fuzz targets, Debian WSL)
- [x] Security review ([docs/SECURITY_REVIEW.md](docs/SECURITY_REVIEW.md); internal, two findings fixed)
- [x] Memory-safety review (internal, [audit](docs/MEMORY_SAFETY_AUDIT.md#phase-7))
- [x] Compatibility test suite ([docs/COMPATIBILITY.md](docs/COMPATIBILITY.md); documentation examples are now tested)
- [x] Compile-time and runtime performance work (host ISA reuse and redirected output batching)
- [x] Platform validation ([docs/PLATFORMS.md](docs/PLATFORMS.md): Windows and Linux; macOS not yet supported)
- [x] Installers (`scripts/install.sh`, `scripts/install.ps1`, `scripts/package.py` release archives)
- [x] Published documentation and tutorials (https://trainlang.xyz/learn.html and /docs/, rendered from this repository)
- [x] Stable release ([v1.0.0](https://github.com/cachenetworks/Train/releases/tag/v1.0.0): Windows and Linux x86-64 archives)

## Phase 8 - Self-hosting (v2.0)

Scope: [native bootstrap subset](bootstrap/README.md).

- [x] Build a Train-written arithmetic subset compiler and bytecode VM with native differential tests
- [x] Token spans, comments, identifiers and source diagnostics
- [x] Functions, control flow, type checking and aggregate values (fixed i64 arrays)
- [x] Compiler runtime, modules, file I/O and executable emission (one carriage, Python driver and C runtime)
- [x] Compile the compiler with itself and verify a fixed-point rebuild (identical C and ELF on Linux x86-64)

## Self-hosted port (`selfhost/`)

The active self-hosting approach (D-048): port the Rust `trainc` into the full
Train language as an ordinary Freight project in [selfhost/](selfhost/), built
by `trainc`, growing to parity and then compiling itself. This supersedes
growing the `bootstrap/self` subset below; that subset is kept as a reference.

- [x] Lexer: token kinds and a byte-buffer lexer with recovery, ported from
  `crates/train-lexer` ([selfhost/src/token.carriage](selfhost/src/token.carriage),
  [selfhost/src/lexer.carriage](selfhost/src/lexer.carriage)), with a ticket of
  lexer tests and UTF-8 scalar decoding
- [~] Parser and AST: an arena AST
  ([selfhost/src/ast.carriage](selfhost/src/ast.carriage)) and a
  recursive-descent/Pratt parser
  ([selfhost/src/parser.carriage](selfhost/src/parser.carriage)) with recovery,
  and an S-expression pretty printer. Stage 2a: items (`fn`, `depart`, `board`,
  `carriage`), types, blocks, `let`/expression statements, and the full
  expression grammar with precedence. Stage 2b: `struct` and `enum`
  declarations, struct and array literals, `match` with patterns, and `for`
  loops (ranges and iterables). Also parses traits, impls, closures,
  move/borrow initializers and string-interpolation decoding. Remaining work
  includes FFI syntax.
- [~] Type checker and literal inference
  ([selfhost/src/check.carriage](selfhost/src/check.carriage)): scalar subset
  (`i8`–`i64`/`u8`–`u64`/`bool`/`char`, owned `String` with interpolation,
  `struct`s, `enum`s and `match` with exhaustiveness
  checking, generic functions, structs and enums without trait bounds (type
  arguments inferred as in `trainc`, T0070/T0071/T0072), functions, `if`/`else`,
  `while`, `loop`/`break`/`continue`, blocks,
  `let`, assignment, `say`/`assert`) with literal inference. Floats, traits,
  trait-bounded generics and non-scalar enum payloads (in codegen) are rejected
  with a diagnostic (T0099).
- [~] Ownership and borrow checking: moves and shared/exclusive borrows in the
  scalar subset (T0080/T0081/T0082), including cross-iteration move detection
  in `while` bodies.
- [~] Lowering and a C emitter
  ([selfhost/src/emit.carriage](selfhost/src/emit.carriage)): a scalar C
  backend over [selfhost/runtime/checked.h](selfhost/runtime/checked.h).
  `crates/locomotive/tests/selfhost.rs` differentially tests the self-hosted
  checker (diagnostics, exit status) and codegen (program output) against
  `trainc`.
- [ ] Self-compile fixed point and full differential test against `trainc`
  (needs aggregates, strings, generics and the rest of the language first)
- [x] Read redirected source bytes from stdin and report frontend errors
- [x] Named source paths and module file loading: `selfhost/src/load.train` reads an entry path from stdin and loads it and every boarded carriage through a read-only file shim, with trainc's `board` lookup order and T0006/T0012/T0025/T0032/T0034/T0036 diagnostics (D-053). Checking and code generation across carriages is still open (see below)

## Beyond the bootstrap subset

- [ ] *Proposed* Reach full trainc language and tooling parity before replacing the Rust compiler.
  - [x] *Proposed* bool, u64/i32 and other scalar types in the self-hosted subset
  - [x] *Proposed* Owned `String` in the self-hosted subset: `String.new`/`String.from`, `len`, `push_str`, `push`, `==`, `say` and interpolation, checker + codegen, checked against trainc by differential tests
  - [x] *Proposed* `Vec<scalar>` in the self-hosted subset, checker and codegen: `Vec.new`/`Vec.from`, `len`, `push`, indexing, element assignment (incl. compound), element-type and mutability checks, `vec_*` runtime, checked against trainc by the differential checker and codegen suites
  - [x] *Proposed* `Vec.pop()` and integer-range `for` loops (`for i in a..b`/`a..=b`) in the self-hosted subset, checker + codegen, checked against trainc
  - [x] *Proposed* `Vec.slice`/`String.slice`, `Slice<T>` (`len`, indexing, `T0030` on writes), `for x in v` over a `Vec` or `Slice`, and `String`/struct/enum `Vec` elements in the self-hosted subset, checker + codegen, checked against trainc
  - [x] *Proposed* Value-copy semantics and freeing for owned values in the self-hosted C emitter (D-058): deep copies at every copy point, `move` transfers, scope-end frees, handle reuse; `selfhost_ownership.rs` checks output against trainc and zero live objects at exit
  - [x] *Proposed* All integer widths (`i8`–`i64`, `u8`–`u64`) in the self-hosted C backend as locals, parameters, returns, struct fields, enum payloads and `Vec` elements, with per-width checked arithmetic and comparison (`runtime/checked.h`), checked `as` casts between integers, `bool`, `char` (checker T0069/T0027), the checker's per-expression types handed to the emitter, and the `while i < v.len()` loop, checked against trainc by differential codegen cases including overflow run-fail cases
  - [ ] *Proposed* Owned strings and growable arrays, remainder: nested `Vec<Vec<T>>` and a struct- or enum-valued `if`/`match`
  - [x] *Proposed* Structs, enums and match
  - [x] *Proposed* Inherent `impl` methods on non-generic structs in the self-hosted subset (associated functions, `self`/`&self`/`&mut self`, `Self`), checker + codegen, checked against trainc; trait and generic impls stay T0099
  - [x] *Proposed* Multiple carriages: qualified `module.name` resolution for functions, structs, enums, struct literals, types and patterns, `pub` visibility (T0032/T0033) and one module-qualified C program (`modules.carriage`, `check_paths.train`, `compile_paths.train`, D-055)
  - [x] *Proposed* Private field access through `.` across carriages (T0033, `check.carriage` `field_visible`) and `railway.*` modules (embedded sources in `selfhost/src/railway.carriage`, D-060); `railway.math` is rejected with T0099 until `f64` is supported (`railway.vec` compiles with integer widths)
  - [ ] *Proposed* Remaining module work: Freight dependency packages and file names on resolver/checker diagnostics (loader diagnostics already name the file)
  - [x] *Proposed* Generic functions, structs and enums without trait bounds: checker (inference, instance re-check) and C backend (monomorphization), checked against trainc by `crates/locomotive/tests/selfhost_generics.rs`
  - [x] *Proposed* Traits in the self-hosted subset: trait declarations (signatures and default methods), `impl Trait for Struct` for non-generic structs, `<T: A + B>` on generic functions with method calls on `T` resolved per instantiation, and trainc's trait diagnostics (T0024, T0025, T0013, T0039, T0062, T0073, T0074), checked by `crates/locomotive/tests/selfhost_traits.rs` (D-057)
  - [ ] *Proposed* Traits, remainder: impls on enums, built-in types and generic types (`impl<T> Trait for Pair<T>`), bounds on struct/enum parameters; each stays T0099
  - [x] *Proposed* Closures in the self-hosted subset: `fn` types, closure literals with annotated or contextually inferred parameters, named functions as values, indirect calls, copy captures, T0088/T0023/T0084 diagnostics, environment-block codegen (D-059), checked against trainc. Open: `move` closures (trainc has none), function values in collections/struct fields, `let f = |x| ...` parameter inference
  - [x] *Proposed* Ownership and borrow checking (parity with train-types) for the supported subset: exact branch/`match` merges, `break`/`continue` flow, field and element writes to moved variables, write conflicts with live loans, and method-receiver reservations; inventory in [docs/OWNERSHIP_DIAGNOSTICS.md](docs/OWNERSHIP_DIAGNOSTICS.md), 90 differential cases. Closure, task and slice rules (T0088, T0087, T0030) stay open with those constructs
  - [x] *Proposed* Foreign functions in the self-hosted subset: `unsafe extern "C"` imports with integer/`bool` parameters and integer/`bool`/unit results (T0085, including conflicting signatures), `unsafe fn`, and `unsafe("reason")` blocks gating calls (T0083), checker + C backend, checked against trainc. `f64`/`str` import parameters are rejected (T0099) because the subset has no floats or borrowed `str`
  - [ ] *Proposed* Tasks and the Cranelift-equivalent backend or a native emitter for Windows
  - [~] *Proposed* Harness and scoreboard done (D-051); 47 of 134 cases match (2026-12-20). Differential test: self-hosted compiler matches trainc on every run-pass/run-fail/compile-fail case
