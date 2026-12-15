# Architectural Decisions

## D-001: Bootstrap compiler in Rust (2026-12-15)
Rust offers mature tooling and memory safety in the compiler itself.
Self-hosting is a v2.0 goal.

## D-002: Cranelift as the first native backend (2026-12-15)
Options considered: LLVM (via inkwell), Cranelift, and emitting C.
- LLVM optimises best, but it requires a matching LLVM installation. That makes
  building and CI heavy, especially on Windows.
- Emitting C requires a C compiler, which is not guaranteed to be present (the
  development machine has none).
- **Cranelift** is pure Rust, so `cargo build` is enough. It compiles fast and
  writes object files directly. Its weaker optimisation is acceptable for now.

The backend sits behind `train-codegen`, so LLVM can be added later as a
release backend.

## D-003: Lower directly from the typed AST for v0.1, deferring TIR (2026-12-15)
With only scalar Copy types, a dedicated IR would add nothing yet. TIR (a typed
CFG with explicit moves and drops) is a **prerequisite for the borrow
checker**, so it must exist before v0.3.0.

## D-004: Checked integer arithmetic in all build profiles (2026-12-15)
Overflow panics in both debug and release builds. Rust's release builds wrap
by default; Train prefers correctness here. Explicit wrapping operations will
come later.

## D-005: No separate runtime library (2026-12-15)
Runtime helpers (printing and panics) are generated as Cranelift IR and use only
`write` and `exit` from libc. On Windows the static CRT is linked, so
executables are self-contained.

## D-006: `say` and `assert` are prelude functions, not keywords (2026-12-15)
This keeps the keyword set small. Railway keywords are reserved only where they
introduce syntax (`depart`, `board`, `track`, ...).

## D-007: String interpolation only inside `say` until `String` exists (2026-12-15)
This avoids implicit heap allocation before ownership semantics are defined.

## D-008: MIT license (2026-12-15)
Chosen to match the manifest example. Dual MIT/Apache-2.0 can still be adopted
before v1.0.
