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

## The no-C LLVM path (`trainself`) on Linux

Run on 2026-12-20, Linux x86-64 under WSL 2 (Debian 13, glibc 2.41, Debian
clang 19.1.7, Rust 1.100), from a copy of the tree in the Linux home
directory. Only clang was used to build the compiler from the IR seeds
(D-075):

- `python3 scripts/trainself_bootstrap.py --install DIR`: seeds link with
  clang alone, the fixed point holds (compiler 8189531 bytes, runtime 246236
  bytes of IR) and the output equals the checked-in seeds, which are the same
  files Windows uses (no target triple in the IR).
- `scripts/trainself_linux_check.sh`: 29 checks pass, 0 fail: the bootstrap,
  the 24 run-pass/run-fail cases in `tests/parity-baseline.txt` built with
  `trainself` (stdout and exit status, or panic message and status 101),
  `selfhost/rt/check.train` against `check.out`/`check.err`, and `TRAIN_STATS`
  (no live strings, vecs or boxes). The `high` water marks in `check.err`
  come out as 15 strings, not 14, on both Linux and Windows when the program
  is built by `trainself` rather than `trainc`, so the script ignores that
  field.
- `cargo test -p locomotive --test selfhost_trainself --test selfhost_rt
  --test selfhost_llvm --test parity`: all pass (selfhost_llvm 1 test in
  1112 s, selfhost_rt 2, selfhost_trainself 1, parity guard 1).
- `cargo test -p locomotive --test parity -- --ignored`: 83 MATCH, 3
  MISMATCH, 49 UNSUPPORTED of 135, the same counts and the same three
  mismatches (`run-fail/cast_overflow`, `run-fail/negate_overflow`,
  `compile-fail/nested_not_exhaustive`) as on Windows.

No source change was needed. macOS and Linux arm64 were not run.

Run again on 2026-12-20 after the merges of D-068 to D-077, natively on Linux
x86-64 (Arch Linux, clang 23), which is the first Unix run of floats, tasks on
pthreads, `fs_unix.ll` and the `train` tool written in Train:

- `scripts/trainself_bootstrap.py`: fixed point with the checked-in seeds
  (compiler 10308100 bytes, runtime 351507 bytes of IR).
  The C seed fixed point (generations 1 and 2 identical, 2040965 bytes) also
  held; the C backend and its seed have since been retired.
- `selfhost_llvm`: 457 programs pass through LLVM, 0 rejected with T0099
  (tasks 17, task panics 4, scalar 189, panic 8, ownership 42, leak-free 2,
  generics 24, traits 15, floats 51, casts 46, `tests/` cases 59), and
  `llvm_tasks_stress_runs` passes.
- `selfhost_train_tool`: 8 tests pass.
- Parity scoreboard: 165 MATCH, 0 MISMATCH, 3 UNSUPPORTED of 168.

These are the numbers of 2026-12-20. On 2026-12-21 the parity scoreboard
through `trainself` is 337 MATCH, 0 MISMATCH, 0 UNSUPPORTED of 337 (PROGRESS.md).
Windows has not been re-run since the changes of 2026-12-20 and 2026-12-21.

One Unix defect was found and fixed: `loco_run` in `cli.ll` returned the raw
`system()` wait status (see CHANGELOG). macOS and Linux arm64 were not run.

## Requirements

- Rust **1.97** or newer (Cranelift 0.138's minimum). CI builds with
  exactly 1.97 to keep this honest.
- A C toolchain: MSVC Build Tools on Windows, `cc` (GCC or Clang) on Linux.
  It compiles the small C runtime and links executables.
- Worker programs need POSIX threads on Linux (linked with `-pthread`).

Cross-compilation emits objects for other targets (`--target`, `--emit obj`)
but linking needs a target linker (`TRAIN_LINKER`).
