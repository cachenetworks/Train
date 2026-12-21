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

## `trainself --backend native` (D-091)

The native back end of `trainself` (`selfhost/src/native.carriage`) writes an
executable without clang, an assembler or a linker. It has one target:

| Platform | `--backend native` |
|----------|--------------------|
| Linux x86-64, glibc | **Supported.** ELF64 `ET_EXEC`, dynamically linked against `libc.so.6` and `libm.so.6` through `/lib64/ld-linux-x86-64.so.2` |
| Linux x86-64 with another C library (musl) | **Not supported, not detected.** The executable names glibc's loader and library names and will not start |
| Windows, macOS, Linux arm64, anything else | **Refused** with ``trainself: `--backend native` produces Linux x86-64 executables only and this is another platform; use `--backend clang` ``. `trainself` decides by reading the header of its own executable (ELF64, little-endian, System V or Linux ABI, x86-64). The refusal itself has been run on Linux x86-64 only, where it does not trigger; the other platforms were not run. `tr_make_exec` in `platform_windows.ll` exists only so that `trainself` links there and has not been run |

Limits: no debug information (`-g` is refused), `--link` accepts only `.ll`
files (anything that needs a linker is refused), the code is not optimised,
and a C symbol that neither glibc nor libm exports is found only when the
program is started. Building `trainself` itself from the IR seeds still needs
clang.

Run on 2026-12-21, Linux x86-64 (Arch Linux, clang 23), 16 threads, with other
tests running at the same time, so the times are indications only:

- `cargo test -p locomotive --test selfhost_native`: every case in
  `tests/run-pass` and `tests/run-fail` (140: 57 and 83) is built with clang
  and with `--backend native` (with an empty `PATH` and no clang to find) and
  run; standard output, standard error and exit status are identical for 139,
  and for `run-fail/concurrent_panic`, where two tasks race to panic in either
  build, the exit status, standard output and panic prefix are. No case is
  skipped. The refusals (`-g`, `--link` of an object file, an unknown back
  end, an IR instruction the back end does not know) pass too.
- `... -- --ignored` (`native_backend_reaches_a_fixed_point`): `trainself`
  built natively by the clang-built compiler (82 s under load) builds itself
  natively again (874 s) to the same 9663472 bytes.
- `TRAIN_TOOL_BACKEND=native cargo test -p train-cli --test
  selfhost_train_tool`: `train` and `trainfmt` built by the native back end
  pass all 21 tests (311 s; 207 s with the clang-built tools, both under load).
- Building `trainself` from source with the clang-built `trainself`: 51.1 s
  and 2318376 bytes with clang, 21.6 s and 9663472 bytes with
  `--backend native`. A hello program: 1.66 s and 65296 bytes with clang,
  0.82 s and 308248 bytes natively.
- Run time is far worse: a loop of three million `Vec` pushes and reads takes
  0.12 s built with clang and 6.1 s built natively (about 50 times), and the
  natively built compiler takes 874 s for the build the clang-built one does
  in 21.6 s (about 40 times). Every value goes through a stack slot and the
  runtime's small functions are real calls.

## Requirements

- Rust **1.97** or newer (Cranelift 0.138's minimum). CI builds with
  exactly 1.97 to keep this honest.
- A C toolchain: MSVC Build Tools on Windows, `cc` (GCC or Clang) on Linux.
  It compiles the small C runtime and links executables.
- Worker programs need POSIX threads on Linux (linked with `-pthread`).

Cross-compilation emits objects for other targets (`--target`, `--emit obj`)
but linking needs a target linker (`TRAIN_LINKER`).
