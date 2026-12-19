# Platform support

Validated on 2026-12-19 with the full suite (`cargo fmt --check`,
`cargo clippy --all-targets -- -D warnings`, `cargo test`), plus the
Valgrind race, memcheck and fuzz scripts on Linux.

| Platform | Toolchain | Status |
|----------|-----------|--------|
| Windows 11 x86_64 (MSVC) | Rust 1.97, MSVC Build Tools linker | **Supported.** Full suite passes; CI (`windows-latest`) |
| Linux x86_64 (glibc 2.41, Debian 13) | Rust 1.100, GCC 14 | **Supported.** Full suite, Helgrind/DRD race check, memcheck of every run-pass/run-fail program, fuzzing; CI (`ubuntu-latest`) |
| macOS (x86_64, arm64) | — | **Not supported yet.** Float output needs `strfromd`, which macOS lacks; Mach-O debug information has object-level tests only. Not tested on hardware |
| Linux arm64, Windows arm64 | — | **Untested.** Windows ARM64 COFF relocations are unsupported by the current Cranelift backend |

## Requirements

- Rust **1.97** or newer (Cranelift 0.138's minimum). CI builds with
  exactly 1.97 to keep this honest.
- A C toolchain: MSVC Build Tools on Windows, `cc` (GCC or Clang) on Linux.
  It compiles the small C runtime and links executables.
- Worker programs need POSIX threads on Linux (linked with `-pthread`).

Cross-compilation emits objects for other targets (`--target`, `--emit obj`)
but linking needs a target linker (`TRAIN_LINKER`).
