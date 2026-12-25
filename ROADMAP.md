# Roadmap

Milestones are ordered by feature dependency, not by date. The status column
reflects the code in this repository.

| Version | Name | Objective | Status |
|---|---|---|---|
| v0.0.1 | First Tracks | Project foundation | **Done** |
| v0.0.2 | Starting Engine | Lexer and parser | **Done** |
| v0.0.3 | First Carriage | AST and module system | **Done** (shipped in v0.1.1) |
| v0.1.0 | First Departure | Executable core language | **Done** (scalar subset, native executables) |
| v0.2.0 | Building Steam | Structs, enums, `match`, `String`, arrays, generics | **Done**: structs, enums, `impl`, `match` shipped in v0.1.2; arrays and `for` in v0.1.3; `as` and aggregate `==` in v0.1.4; generic functions in v0.1.5; generic types in v0.1.6; collections since |
| v0.3.0 | Safety Inspection | Ownership and borrow checker on TIR | **Done** for explicit moves and lexical loans ([scope](docs/rfcs/0001-ownership.md)) |
| v0.4.0 | Full Steam | Better native compilation, optimisation, debug info | In progress: DWARF and CodeView debug info; the Train-written native back end optimises since 2.3.0 (D-108) |
| v0.5.0 | Freight Service | Package manager | **Done**: resolution, lockfiles and the Depot registry (2.1.0); signing, organisations and password reset are not |
| v0.6.0 | Switching Tracks | `track` structured concurrency, async | **Done** for workers with scalar parameters ([RFC 0002](docs/rfcs/0002-advanced-language.md)) |
| v0.7.0 | Green Signals | Signal LSP, Rail formatter, Inspector linter, VS Code | **Done**; the VS Code extension is not on the Marketplace |
| v0.8.0 | Connecting Stations | C FFI, standard library breadth | Unsafe numeric imports and explicit object/archive linking implemented; broader interoperability and library pending |
| v0.9.0 | Final Inspection | Security, performance, stabilisation | Implemented in 1.0.0 (internal review) |
| v1.0.0 | All Aboard | Stable release | **Done** |
| v1.1.0 | Express Service | Compiler and tooling improvements | — |
| v1.5.0 | Transcontinental | Expanded platform support | — |
| v2.0.0 | Autonomous Locomotive | Self-hosting compiler | On Linux x86-64 the complete toolchain (`train`, `trainself`, `trainfmt`, `trainlint`, `trainlsp`/`signal`) installs and runs with no Rust (D-096). Stage 0 is clang plus the IR seeds, or a previous `trainself` with no clang (`--backend native`, D-091, D-094). `trainself` matches `trainc` on 352 of 352 test cases with byte-identical diagnostics (2026-12-21); `trainc` remains the test reference. Linux arm64 passes under qemu-user and Windows GNU under Wine (D-092). **Released 2026-12-22** for Linux x86-64, Windows x86-64 and macOS. macOS arm64 and x86-64 run the Train-written toolchain (D-097, CI runners). Known limits: the Rust tools are unsupported on macOS, Windows x86-64 runs the Train-written toolchain with no Rust (D-098, CI runner), no real debugger was run on Windows, `junction` has no Train port, debugging needs clang, and `String`/`Vec`/`Slice` are still compiler built-ins except `String.slice`, which is core library code (D-093, D-095) |

Toward v2.0.0: Railway and the core prelude are now external libraries
(D-064), and the self-hosted compiler reads them from disk too (D-076).
Remaining decoupling work: move more of the runtime and built-ins into
Train once the language has raw storage primitives ([intrinsics](docs/INTRINSICS.md)).

The pre-1.0 rows record historical milestones. For current support and
limitations see [Progress](PROGRESS.md) and [Known issues](KNOWN_ISSUES.md).

## Why v0.1.0 came before the v0.0.3 module system

The v0.1 acceptance criterion (`train new` / `train depart` producing a real
native executable) shapes every later stage, so the full vertical slice was
built first to validate the architecture end to end. Modules followed in
v0.1.1. Structs, enums, methods and `match` followed in v0.1.2, and arrays
and `for` loops in v0.1.3, then checked `as` conversions and aggregate `==` in
v0.1.4, generic functions in v0.1.5 and generic structs and enums in v0.1.6.
`impl` blocks on generic types and generic methods followed in v0.1.10, and traits in v0.1.11. The owned `String` follows with move semantics (D-014).
