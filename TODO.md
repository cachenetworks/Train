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
- [x] Guides, cookbook and command reference with tested examples ([docs/README.md](docs/README.md), D-129)
- [ ] Let a ticket with `test_` functions leave out its empty `depart {}` (`train test` reports T0012)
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
- [x] Railway standard library (`railway.math`, `railway.text`, `railway.vec`, and since 2.3.0 `hash`, `map`, `set`, `deque`, `order`, `random`; see [docs/RAILWAY.md](docs/RAILWAY.md))
- [x] Railway and the core prelude are external, discoverable libraries with manifests, `--railway`/`--core`/`--no-railway`, and no embedded sources in the compiler (D-064)
- [x] One namespace per carriage in both compilers: types, functions, traits and symbol names of the entry file no longer leak into carriages or clash with them (D-104)
- [x] Trait bounds on `impl` type parameters and `impl Trait for String` in both compilers (D-105, D-106)
- [ ] Railway: files, time, networking, JSON, processes and synchronisation are Depot packages today, not part of Railway; decide per module whether it belongs in the toolchain
- [ ] Move `String`/`Vec` runtime operations out of the compiler (partly done: raw storage primitives exist, D-093; core library code compiles in both compilers and `String.slice` is Train code in core, D-095. Remaining: a grow-in-place intrinsic for `push`/`push_str`; `impl` for `Vec`/`Slice` in core; `pub` core free functions; see docs/INTRINSICS.md)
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
  - Registry deployment and package signing are tracked under [Needs the project owner](#needs-the-project-owner).
- [x] Depot completed (D-099): accounts, expiring and revocable tokens, owners, yanking, search, download counts, package metadata and READMEs, operator take-down, the registry website (kept elsewhere, D-130), and `train add`, `search`, `yank`, `owner`, `logout` in both tools
- [x] Platform variants of a carriage (`NAME.windows.carriage`), the same C import in several carriages, `ws2_32` on Windows links (D-101 to D-103, 2.2.0)
- [x] The Depot's system packages on Windows (`libc` variant; tickets pass under Wine)
- [ ] Run the Depot packages on macOS and on a real Windows machine (a CI job that installs them from the Depot)
- [x] Run a source file without a project or a lasting executable: `train run FILE.train`, `#!` lines, program arguments (D-112)
- [x] Shared libraries for other languages: `pub extern "C" fn`, `train assemble --lib`, C header (D-113)
- [x] A secret in every hash of `railway.hash`, from a random-number primitive in both runtimes (D-117)
- [ ] *Proposed* Text and structs across the C ABI in exported functions; static libraries (D-113)
- [ ] The rest of the C interface, in this order, in both compilers and all back ends (requested 2026-12-25, after 2.4.0):
  - [x] Raw pointers: `Ptr<T>`; reading, writing and offsets only in `unsafe`
  - [x] C strings as results: `Ptr<u8>` and a copy into a `String`
  - [x] C structs and unions with the layout of C, through pointers
  - [x] Structs by value in imports (D-121)
  - [ ] *Proposed* Structs by value in exports and callbacks, with their definitions in the C header
  - [x] Callbacks: a `pub extern "C" fn` passed to C as a function pointer
  - [x] Variadic imports such as `printf`
  - [x] Bindings written from a C header (`train bind`)
- [x] Let a dependency name system libraries to link: `lib:NAME`, `lib.windows:NAME` (D-110)
- [x] Run the registry commands of the Train-written `train` on Windows (MSVC and llvm-mingw) and macOS (arm64 and x86-64) against a local Depot in CI (2026-12-30)
- [x] The repository on GitHub: Train files highlighted, generated seeds out of the language bar (`.gitattributes`)
- [ ] Train in GitHub's Linguist: entry, colour, grammar, heuristic and samples are ready ([editors/linguist](editors/linguist/README.md)); it needs 2000 indexed files per extension across many users
- [ ] Password reset by the account holder (needs email) and organisation accounts for the registry (*Proposed*)
- [x] Trainyard playground (hosted at https://trainlang.xyz; site code kept outside this repository)
- [x] Platform REPL

## Phase 7 — Production readiness
- [x] Compiler fuzzing (six cargo-fuzz targets, Debian WSL)
- [x] Security review ([docs/SECURITY_REVIEW.md](docs/SECURITY_REVIEW.md); internal, two findings fixed)
- [x] Memory-safety review (internal, [audit](docs/MEMORY_SAFETY_AUDIT.md#phase-7))
- [x] Compatibility test suite ([docs/COMPATIBILITY.md](docs/COMPATIBILITY.md); documentation examples are now tested)
- [x] Compile-time and runtime performance work (host ISA reuse and redirected output batching)
- [x] Platform validation ([docs/PLATFORMS.md](docs/PLATFORMS.md): Windows and Linux; macOS: Train-written toolchain supported, Rust tools not)
- [x] Installers (`scripts/install.sh`, `scripts/install.ps1`, `scripts/package.py` release archives)
- [x] Published documentation and tutorials (https://trainlang.xyz/learn.html and /docs/, rendered from this repository)
- [x] Stable release ([v1.0.0](https://github.com/cachenetworks/Train/releases/tag/v1.0.0): Windows and Linux x86-64 archives)

## Phase 8 — Self-hosting (v2.0)

Two compilers written in Train exist. The first is the
[native bootstrap subset](bootstrap/README.md), a small reference compiler
that reached a fixed point on Linux x86-64. The second, and the active one
(D-048), is the port of `trainc` in [selfhost/](selfhost/): it emits LLVM IR over
a runtime written in Train (`selfhost/rt/`, D-067) and bootstraps from IR
seeds with clang alone; its older C emitter and seed were removed (D-089). It
is checked against `trainc` by differential tests in
`crates/locomotive/tests/`. The Rust compiler `trainc` is still the reference
and stage 0; see the open items below for what v2.0.0 still lacks.

### Bootstrap subset (reference, complete)
- [x] Arithmetic subset compiler and bytecode VM with native differential tests
- [x] Token spans, comments, identifiers and source diagnostics
- [x] Functions, control flow, type checking and fixed i64 arrays
- [x] Compiler runtime, modules, file I/O and executable emission
- [x] Self-compile with a verified fixed point (identical C and ELF on Linux x86-64)

### Self-hosted port: done
- [x] Lexer with recovery and UTF-8 decoding (`token.carriage`, `lexer.carriage`)
- [x] Parser and arena AST: items, types, expressions, `struct`/`enum`, `match`, `for`, traits, impls, closures, foreign functions (`ast.carriage`, `parser.carriage`)
- [x] Type checker with literal inference: all integer widths, `bool`, `char`, `String`, `Vec`, `Slice`, structs, enums, exhaustive `match`, generics, traits and bounds, closures (`check.carriage`)
- [x] Ownership and borrow checking for the supported language (T0080–T0082, D-052)
- [x] C emitter with value-copy semantics and deterministic frees (`emit.carriage`, D-058; since retired, D-089: `llvm.carriage` carries the same semantics)
- [x] Source from stdin or a named path; module loading with trainc's `board` lookup order (D-053)
- [x] Multiple carriages, `pub` visibility, private fields, `railway.*` modules (D-055, D-060)
- [x] Generic functions, structs and enums, monomorphised (D-054)
- [x] Traits: declarations, default methods, bounds, impls on structs, enums, built-in scalars and generic types (D-057, D-062)
- [x] Closures and `fn` values (D-059)
- [x] Foreign functions, `unsafe fn` and `unsafe("reason")` blocks
- [x] `Option`/`Result` prelude
- [x] Nested `Vec<Vec<T>>`, struct and enum payloads, element-path assignment, struct- and enum-valued `if`/`match`, nested patterns (D-063)
- [x] Parity harness and scoreboard against every `tests/` case (D-051)

### Self-hosted port: open
- [x] Self-compile fixed point: the compiler compiled itself to identical C twice (`selfhost_fixed_point` test; D-063; that C path and test were retired, D-089; the fixed point now holds for the LLVM IR seeds, below)
- [x] Match `trainc` on every run-pass, run-fail and compile-fail case. Last measured: 345 of 345 match, 0 mismatch, 0 unsupported (2026-12-21, Linux x86-64). Differences outside the `tests/` cases are listed in KNOWN_ISSUES.
  - [x] `f32`/`f64`, float literals, float printing and `as` casts to and from floats; `railway.math` compiles (D-068)
  - [x] Overflow panics for `as` casts and negation that match trainc (`run-fail/cast_overflow`, `run-fail/negate_overflow`; D-068)
  - [x] Exhaustiveness checking of nested patterns (`compile-fail/nested_not_exhaustive`; D-069)
  - [x] Fixed-size arrays and `for` over arrays; `str`; `?` and `iter` lowering (D-069; LLVM backend only)
  - [x] Tasks: `track`, `spawn`/`await`/`cancel`, async functions, futures (T0084-T0087) and signals, on OS threads with a task runtime written in Train and LLVM IR, no C (D-071; LLVM backend only; run on Windows and Linux x86-64)
  - [x] Floats in `unsafe extern "C"` signatures; `==` on arrays of structs, enums, floats and nested arrays; T0031; slice panic wording; parser recovery as in trainc (D-083)
  - [x] Differences a mutation fuzzer found (diagnostic order and presence, T0039 for unknown `String`/`Vec` methods, generic enum array literals, block-scoped carriage shadowing) are fixed and covered by new cases (D-088)
  - [x] Self-hosted lexer: integer literals between 2^64 and 2^128 give T0027 like trainc (`compile-fail/int_literal_u128`, `int_literal_too_large`)
  - [x] T0087 naming for generic instances, trait default copies and closures in non-entry carriages matches trainc (six new `compile-fail/tasks_*` cases; D-088 addendum)
  - [x] Generic methods, with bounds and inference; `pub` methods across carriages (`run-pass/generic_methods`; D-080). `unsafe`, `async` and native methods are not part of the language: trainc rejects them at parse time (T0010) and the self-hosted parser matches
  - [x] Function values in collections, struct fields and enum payloads; unannotated `let f = |x| ...` closures (`run-pass/closures_first_class`, `run-pass/closures_generic`; D-079)
  - [x] A `spawn` handle used inside a local closure (D-083); async functions as values and async methods are rejected by trainc too, with the same codes
- [x] Dependency packages in the module loader: `trainself --package NAME=DIR` (D-070)
- [x] Freight in Train: `selfhost/src/train.train` reads `manifest.freight`, resolves path and Depot dependencies, writes `freight.lock` byte-identically to the Rust tool, and runs `new`, `init`, `inspect`, `assemble`, `depart`, `test`, `clean` and `publish --local` (D-072)
  - [x] `train fmt` (`--check`), `train lint`, `train repair` (`--dry-run`), `--message-format json`, `--no-railway`, `--core`, and the core library and Railway found on disk like `trainself` (D-078; `selfhost_train_tool`)
  - [x] `train doc`, `speedtest`, `repl`, `login`, `publish` to the registry and fetching on resolve, through the system `curl` (D-081, hardened in D-082; `selfhost_train_tool`)
  - [x] `train debug` (Conductor) ported; `trainself -g` emits LLVM debug metadata: line tables for every module, functions, primitive scalar locals and parameters (D-086; `selfhost_debuginfo`, checked with llvm-dwarfdump and gdb on Linux)
  - [x] `trainself -g`: trainc-qualified subprogram names (methods, generic instances, Railway, closures, `depart`), every function scoped to its own file under one compile unit, debug information in debug-profile `assemble`/`depart` of the Train-written tool (D-090; `selfhost_debuginfo`, `selfhost_train_tool`)
  - [x] The tool draws compiler diagnostics with source snippets, labels and notes; JSON carries `label` and `notes` (D-084)
  - [x] `trainself` diagnostics identical to trainc's plain output (`selfhost_diagnostics`: every compile-fail case byte-identical, empty allow-list; D-084, D-088)
  - [x] `trainself`: T0087 follows trainc's control-flow graph, with the same reasons, closure names, spans and help (D-088)
  - [x] `trainself`: `available:` / `Railway directory:` notes for an unknown Railway module (`trainself` links the fs runtime, D-088)
  - [x] `trainself` and tool: code-generation diagnostics (T0099) rendered with file and snippet (D-088)
  - [x] Diagnostics sorted by (module, start) in the stdin tools and `lsp_front`
  - [x] `train lint`/`train repair` on files with `track`, tasks and signals
- [x] File names on resolver and checker diagnostics in `trainself` (D-076)
- [x] The self-hosted compiler needs no C compiler: LLVM backend, Train runtime and IR shims (D-065, D-066, D-067)
- [x] LLVM IR backend `selfhost/src/llvm.carriage` with drivers `compile_llvm.train` and `compile_paths_llvm.train` (D-065)
  - [x] Scalars, control flow, checked arithmetic and casts, `say`, `assert`
  - [x] Structs, enums, nested `match`, methods, equality
  - [x] `String`, `Vec`, `Slice`, boxed payloads, nested Vecs, ownership (copy/drop), leak-free under `TRAIN_STATS`
  - [x] Generics, traits, closures, foreign functions, multi-carriage programs
  - [x] Self-compile fixed point of the LLVM driver (`selfhost_llvm_fixed_point`, ignored test)
  - [x] Runtime rewritten in Train (`selfhost/rt/rt.carriage`) and linked by the LLVM backend; `rt_export.c` removed (D-066, D-067)
  - [x] Checked arithmetic in LLVM IR with overflow intrinsics (`selfhost/rt/arith.ll`), called per operation
  - [x] Standard input, file reading and process services in LLVM IR (`io.ll`, `cli.ll`, platform files)
  - [x] `trainself main.train -o main.exe`: a command line written in Train that emits IR and runs clang (`selfhost/src/trainself.train`)
  - [x] Clang-only bootstrap from LLVM IR seeds, no Rust and no C (`scripts/trainself_bootstrap.py`, `selfhost_trainself` test)
  - [x] Test the Unix platform file and `trainself` on Linux (WSL 2 Debian 13, clang 19.1.7; D-075, `scripts/trainself_linux_check.sh`; again natively on Arch Linux, clang 23, with floats, tasks and the `train` tool, 2026-12-20)
  - [x] `f32`/`f64` (D-068), fixed-size arrays and `str` (D-069), tasks and signals (D-071)
  - [x] Run the Unix platform files on Linux arm64 (qemu-user emulation, 2026-12-21: 150 of 150 checks, fixed point byte-identical; `scripts/trainself_cross_check.sh`, D-092)
  - [x] macOS: `platform_macos.ll`/`fs_macos.ll`; installed and run on macOS arm64 and x86-64 GitHub runners (D-097, `scripts/trainself_macos_check.sh`)
  - [x] Run the Windows path again after the changes of 2026-12-20/21: done under Wine with the `x86_64-w64-mingw32` target (2026-12-21: 149 of 149 checks, fixed point identical, CodeView checked structurally)
  - [x] Re-run natively on Windows with the MSVC target (`windows-latest` runner, D-098)
  - [x] Inline checked arithmetic and runtime calls (done by merging the runtime IR into the program's module, `selfhost/src/irlink.carriage`, D-087)
  - [x] Emit executables directly, without clang: `trainself --backend native` on Linux x86-64 with glibc (D-091; `selfhost_native`: 140 of 140 run cases behave as with clang, native self-build fixed point)
  - [x] Native back end: register allocation (D-094): values in registers by a linear scan, scalar allocas promoted, small functions with branches generated in place, aggregates read in place. Measured 2026-12-21 in CPU cycles: 4.5 times clang -O1 on a Vec loop (was 61), 3.4 times on the compiler's self-build (was 29)
  - [ ] Native back end: (done in 2.3.0, D-108: checked arithmetic in registers with `jo`, constant folding) floats in registers, interval splitting; make the back end itself faster (it is about 1.5 times slower than before D-094)
  - [ ] Improve array and Vec indexing in the self-hosted runtime (bulk scalar repeat and equality optimised in D-122; D-124 specializes scalar stores and fuses checked accesses; individual handle lookups still remain)
  - [x] Specialize checked wide integer arithmetic, unsigned comparison, capacity-checked UTF-8 and two-digit decimal writes (D-124; Linux local correctness verified)
  - [x] Add conservative nonescaping bool/plain-struct stack arrays, independent uniform scalar storage, checked pure unsigned branch lowering and bounded text caching (D-125 candidate).
  - [ ] Verify D-125 integration, independent repeat of whole-suite checked Rust wins and cross-platform CI before release.
  - [x] Fuse checked String.byte, safely specialize byte widening, and avoid proven dead-source copies of plain record vectors (D-126; exact Linux native/clang suites).
  - [x] Use stable bounded slab cells for eligible scalar-record boxes; pooled and individual allocation modes have focused memory and race checks (D-126).
  - [ ] Further tune record storage and sparse-slab memory overhead; measure actual peak RSS and more real workloads.
  - [x] Emit multi-scalar string-literal runs as UTF-8 byte constants with one owned copy (D-123); add O2 and optional O3 benchmark profiles.
- [ ] Native back end: debug information (`-g`), other targets (Windows PE, macOS, arm64), musl
  - [x] A bootstrap that needs no clang: `scripts/trainself_bootstrap.py --from-trainself EXE` and `install.sh --from-trainself EXE` rebuild compiler, runtime and tools natively from an existing `trainself` and check a byte-identical fixed point. No binary seed is committed (D-096)
  - [x] Retire the Rust compiler `trainc` as the shipped toolchain and stage 0, on Linux x86-64: the default `scripts/install.sh` installs the Train-written toolchain with no Rust; `trainc` stays in the repository as the test reference (D-096; `selfhost_install`)
  - [x] Windows Rust-free installer (`install.ps1`, D-098; verified on `windows-latest` with MSVC-target clang and llvm-mingw)
  - [ ] Windows: run `train debug` with a real debugger; emit a PDB with llvm-mingw (`-Wl,--pdb=`)
  - [ ] Windows arm64, MSYS2 clang: untested
  - [ ] Run `scripts/trainself_tool_check.py` in Linux and macOS CI (Linux: in `toolchain-linux.yml`, tried in a Debian container, not yet run on GitHub; macOS has its own `trainself_macos_check.sh`)
  - [ ] `train help` listing `--backend` (the text is compared byte for byte with the Rust tool's)
  - [ ] A Train port of `junction`, or a decision that it is not needed
  - [x] Retire the C emitter and its seed (D-089): removed `selfhost/src/emit.carriage`, `compile.train`, `compile_paths.train`, `selfhost/seed/compile_paths.c`, `scripts/selfhost_bootstrap.py`, `selfhost/runtime/checked.h`, `strvec.h` and `selfhost_fixed_point.rs`; the tests that used the C backend as a vehicle run through the LLVM drivers (`support/llvm_backend.rs`). `selfhost/src/prelude.carriage` and the C input shims `runtime/input.c` and `files.c` stay for the front-end test drivers
- [x] Tooling parity (formatter, linter, language server, `train repair`) before the Rust compiler can be retired
  - [x] Formatter in Train: `trainfmt` (`selfhost/src/fmt.carriage`) is byte-identical to `train fmt` on every Train file of the repository (D-073)
  - [x] Linter in Train: `selfhost/src/lint.carriage`, command line `trainlint`, output identical to `train_lint` on every Train file of the repository, tasks, `track`, signals and interpolations included (D-074)
  - [x] Language server in Train (`trainlsp`, D-077), compared with Signal by `selfhost_lsp`; remaining gaps listed in KNOWN_ISSUES
  - [x] `trainfmt` over a project (`src/` and `tests/`) and over directories, sharing the walk with `train fmt` (D-085); `train fmt` has no standard-input mode, so neither has `trainfmt`
  - [x] `trainlint` on files with tasks, `track` and signals; fixes are applied by `train repair` of the Train-written tool (D-078)
  - [x] `trainlsp`: diagnostics published for the file they belong to, the core prelude and Railway from disk, hover and definition answers swept against Signal (D-077 addendum)
  - [x] `trainlsp`: hover ties inside a `track` group, definition of task handles declared in loops, a request cache (D-077 addendum 2)
  - [x] `trainlsp`: completion, references, highlights, rename, signature help, semantic tokens, workspace symbols, definition of types, fields and carriages (D-109)
  - [x] `trainlsp`: load Freight dependencies from `freight.lock` (D-114)
  - [ ] `trainlsp`: analyse only what changed

## Architecture: separate compiler, core, Railway and runtime

- [x] Railway and the core prelude load from directories on disk, selected by flag, environment or install location, with no library source embedded in `trainc` (D-064)
- [x] `--no-railway` minimal mode (the core prelude is still loaded)
- [x] The self-hosted compiler loads Railway from disk (second input line or `TRAIN_RAILWAY`); `selfhost/src/railway.carriage` is gone
- [x] Document which built-ins remain compiler intrinsics and why ([docs/INTRINSICS.md](docs/INTRINSICS.md))
- [x] The self-hosted compiler (`trainself`) reads the core prelude from `core/`, checks `core.toml`/`railway.toml`, finds both libraries like trainc (`--core`, `--railway`, `--no-railway`, `TRAIN_CORE`, `TRAIN_RAILWAY`, beside the executable, `../lib/train/*`) and prints file and line:column on every diagnostic (D-076); the stdin front-end test drivers still use the embedded `selfhost/src/prelude.carriage`
- [x] String, vector and box runtime written in Train over LLVM IR memory primitives (`selfhost/rt/`, D-066), used by the LLVM backend (D-067)
- [x] Raw storage and allocation primitives in the language (`Raw.alloc`/`free`/`read8`/`write8`/`read64`/`write64`/`copy`, core-only or `--unstable-raw`, `unsafe` only; D-093, RFC 0004). Integer access only; `String`, `Vec` and `Slice` have not moved
- [x] Core library code: compile functions and `impl` blocks of `core/` into every program and find `impl String` methods there, in both compilers (D-095; `core_library`)
- [ ] `impl` for `Vec`/`Slice` in core (rejected with T0013 today)
- [ ] One ownership model for heap values in both compilers and user-defined copy/drop hooks (*Proposed*), before collection storage can move to core
- [x] `--no-core` and `--unstable-raw` in the project tools; memcheck and native-back-end runs of the raw cases (`scripts/trainself_suite.py`)
- [x] A mode that skips the core prelude: `--no-core` in trainc and trainself, T0091 for the names it leaves out (D-093)
- [x] Rebuild the self-hosted compiler from its own C output without Rust (`selfhost/seed/compile_paths.c`, `scripts/selfhost_bootstrap.py`, `seed_rebuilds_the_compiler_without_trainc` test; since retired, D-089, replaced by the IR seeds and `scripts/trainself_bootstrap.py`)

## Needs the project owner

- [x] Deploy the registry at trainlang.xyz (running as its own service behind `/depot/`; checked on 2026-12-22: it answers the documented protocol, and the server was updated to this repository's `scripts/depot_server.py`)
- [ ] *Proposed* Package signing for Depot (deferred in D-099: it needs a signature check in the Train-written client and a key-distribution design; the owner decides whether to take it up)

## Contextual syntax options
- [ ] Verify alternative spellings in both compilers, preserve canonical syntax,
  contextual identifier usage, diagnostic parity, formatter and tooling behavior;
  bootstrap exact seeds and pass full release validation (RFC 0005).
