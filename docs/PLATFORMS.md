# Platform support

Validated on 2026-12-19 with the full suite (`cargo fmt --check`,
`cargo clippy --all-targets -- -D warnings`, `cargo test`), plus the
Valgrind race, memcheck and fuzz scripts on Linux.

| Platform | Toolchain | Status |
|----------|-----------|--------|
| Windows 11 x86_64 (MSVC) | Rust 1.97, MSVC Build Tools linker | **Supported** (the Rust tools). CI (`windows-latest`); see "The Rust workspace on Windows" below for the last run |
| Windows x86-64, the Train-written toolchain | clang (LLVM for Windows with the Visual Studio libraries, or llvm-mingw) and Python 3; no Rust | **Supported** (D-098). Installed by `scripts\install.ps1`; checked on `windows-latest` with both kinds of clang by `.github/workflows/platforms-windows.yml` (below) |
| Linux x86_64 (glibc 2.41, Debian 13) | Rust 1.100, GCC 14 | **Supported.** Full suite, Helgrind/DRD race check, memcheck of every run-pass/run-fail program, fuzzing; CI (`ubuntu-latest`) |
| macOS (arm64, x86_64) | Apple clang, python3; no Rust | **Train-written toolchain supported** (`trainself`, `train`, `trainfmt`, `trainlint`, `trainlsp`, installed by `scripts/install.sh`); CI (`macos-latest`, `macos-15-intel`), see "macOS" below. **The Rust tools (`trainc`, `--rust`) are not supported there:** trainc's C runtime needs `strfromd`, which macOS lacks, and its Mach-O debug information has object-level tests only; the Rust workspace was not built or tested on macOS |
| Linux arm64, Windows arm64 | — | **Untested** with trainc. Windows ARM64 COFF relocations are unsupported by the current Cranelift backend. The self-hosted `trainself` passed its checks on Linux arm64 under qemu-user (2026-12-21, below) |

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
Windows was re-run natively after these changes: see "The Train-written
toolchain on Windows x86-64" below.

One Unix defect was found and fixed: `loco_run` in `cli.ll` returned the raw
`system()` wait status (see CHANGELOG). macOS and Linux arm64 were not run.

## `trainself --backend native` (D-091)

The native back end of `trainself` (`selfhost/src/native.carriage`) writes an
executable without clang, an assembler or a linker. It has one target:

| Platform | `--backend native` |
|----------|--------------------|
| Linux x86-64, glibc | **Supported.** ELF64 `ET_EXEC`, dynamically linked against `libc.so.6` and `libm.so.6` through `/lib64/ld-linux-x86-64.so.2` |
| Linux x86-64 with another C library (musl) | **Not supported, not detected.** The executable names glibc's loader and library names and will not start |
| Windows, macOS, Linux arm64, anything else | **Refused** with ``trainself: `--backend native` produces Linux x86-64 executables only and this is another platform; use `--backend clang` ``. `trainself` decides by reading the header of its own executable (ELF64, little-endian, System V or Linux ABI, x86-64). The refusal has been run on macOS arm64 and x86-64 (by `trainself` and by `train build --backend native`; "macOS" below); and on Windows x86-64 (`trainself` and `train`, natively and under Wine; `scripts/trainself_tool_check.py`); Linux arm64 was not run. `tr_make_exec` in `platform_windows.ll` exists only so that `trainself` links there and has not been run |

Limits: no debug information (`-g` is refused), `--link` accepts only `.ll`
files (anything that needs a linker is refused), the code is optimised only
as far as D-094 goes (values in registers, small functions generated in
place; see below for what that leaves), and a C symbol that neither glibc
nor libm exports is found only when the program is started. Building
`trainself` from the IR seeds needs clang; an existing `trainself` rebuilds
itself natively without it (below).

## Rust-free install (D-096)

| Platform | `scripts/install.sh` default | `--from-trainself EXE` (no clang) | `--rust` |
|----------|------------------------------|-----------------------------------|----------|
| Linux x86-64 (glibc) | **Run.** Train-written tools from the IR seeds with clang and python3, no Rust | **Run.** Native rebuild to a fixed point, `PATH` without clang | As before |
| Linux arm64 and other Unix | Not run. `train` does not fall back to the native back end there | Refused (native back end) | As before |
| Windows x86-64 | **Run** (`scripts\install.ps1`, D-098). Train-written tools from the IR seeds with clang and Python 3, no Rust; see the next section | Refused (the native back end writes Linux executables only) | `scripts\install.ps1 -Rust`, as before |
| macOS arm64 and x86-64 | **Run** ("macOS" below). Train-written tools from the IR seeds with Apple clang and python3, no Rust. `train` never falls back to the native back end there: without clang a build fails | Refused (native back end) | Not supported |

## The Train-written toolchain on Windows x86-64 (D-098)

`scripts\install.ps1` (Windows PowerShell 5.1 or PowerShell 7) builds the
Train-written toolchain from the LLVM IR seeds with clang and Python 3 and
installs it in `%TRAIN_HOME%\toolchains\selfhost` (default `TRAIN_HOME`
`%USERPROFILE%\.train`), with `.cmd` launchers for `train`, `trainself`,
`trainfmt`, `trainlint`, `trainlsp` and `signal` in `%TRAIN_HOME%\bin`. No
Rust is used. `-Rust` installs the Rust tools as before.

| clang | Target | Needs | Status |
|-------|--------|-------|--------|
| LLVM for Windows (`C:\Program Files\LLVM`) | `x86_64-pc-windows-msvc` | Visual Studio Build Tools with the C++ workload (its linker inputs and the Windows SDK) | **Run** on `windows-latest` |
| [llvm-mingw](https://github.com/mstorsjo/llvm-mingw) (UCRT, x86_64) | `x86_64-w64-windows-gnu` | Nothing else: unpack it and put its `bin` on `PATH` | **Run** on `windows-latest` and under Wine |
| MSYS2 clang, clang-cl, GCC | | | Not run |

How the tools find clang: `TRAIN_CLANG`, else `clang` on `PATH`, else
`C:\Program Files\LLVM\bin\clang.exe`. When there is none, `train` and
`trainself` say `clang not found` and how to provide one instead of running a
command that does not exist. The native back end is not ported: `--backend
native` and `TRAIN_BACKEND=native` are refused on Windows with a message, and
there is no fallback to it. Windows arm64 was not run.

What is checked, by `.github/workflows/platforms-windows.yml` on
`windows-latest` (Windows Server 2025 image `windows-2025-vs2026`, Python
3.12), once with the runner's LLVM (clang 20.1.8, MSVC target) and once with
llvm-mingw 20261215 (clang 23.1.8) fetched by checksum, with the runner's LLVM
moved out of the way in that job. `cargo` and `rustc` are deleted from the
machine's `PATH` first and the job fails if either can still be found.

1. `python scripts\trainself_bootstrap.py --install DIR`: clang links the
   seeds, `trainself.exe` recompiles itself and the runtime to the same IR
   (the fixed point) which equals the checked-in seeds, and builds
   `train.exe`, `trainfmt.exe`, `trainlint.exe` and `trainlsp.exe`.
2. `python scripts\trainself_tool_check.py DIR --cases`: every run-pass and
   run-fail case of `tests/parity-baseline.txt` (146) and
   `selfhost/rt/check.train` (4 checks) built by `trainself.exe` and run, and
   the end-to-end tool checks, each against expected output, exit status and
   files: `train version`, `help`, `new`, `init`, `depart`, `run` from a
   subdirectory, `assemble`/`build` in both profiles, `inspect` (also a type
   error, drawn and as JSON), `test` (tickets, `test_*` functions, filters, a
   failing assertion, a hanging test killed by `--timeout`), `fmt` and
   `fmt --check` (LF and CRLF files), `lint`, `lint --strict`, `repair` and
   `--dry-run`, `doc`, `clean`, path dependencies and `freight.lock`,
   `--locked`, `publish --local` and a Depot dependency, `login`, Railway and
   `--no-railway`, a project and a toolchain in directories with spaces,
   `speedtest`, `debug --debugger` with a stand-in debugger, `repl` (LF and
   CRLF input), `--backend`; `trainself` (default output name, `--emit-ir`,
   `-g` with CodeView, `--check`, CRLF sources, line endings of a program's
   output); `trainfmt`; `trainlint`; and `trainlsp` over JSON-RPC
   (`initialize`, diagnostics on open, formatting, document symbols,
   `shutdown`, with exact `Content-Length` framing on a binary standard
   output).
3. `scripts\install.ps1` under Windows PowerShell 5.1 with `TRAIN_HOME` in a
   directory with a space: the output must show the fixed point and the
   layout must be complete (no `trainc`, no leftover staging directory).
4. With only the launcher directory added to `PATH`, from `cmd.exe`:
   `train new`, `depart`, `test`, `fmt --check`, `lint --strict`,
   `assemble --release`, the release program on its own, `trainself
   --emit-ir`, `trainfmt --check`, `trainlint --strict`; then the outputs are
   compared and `train depart` is run again from PowerShell.
5. The tool checks of step 2 (without the cases) against the installed
   toolchain.

Results of the run of 2026-12-22
(<https://github.com/cachenetworks/Train/actions/runs/50831786610>), both
jobs green:

| | MSVC target (clang 20.1.8) | llvm-mingw (clang 23.1.8) |
|-|----------------------------|---------------------------|
| 1. Fixed point, seeds equal | yes | yes |
| 2. Cases and tool checks | 255 passed, 0 failed (150 + 105; the missing-clang group skipped) | 260 passed, 0 failed (150 + 110) |
| 3. `install.ps1` | installed, layout complete | installed, layout complete |
| 4. New project from `cmd.exe` and PowerShell | passed; a debug build leaves a PDB | passed; no PDB |
| 5. Tool checks on the installed toolchain | 105 passed, 0 failed | 110 passed, 0 failed |

From Linux, the same two scripts run the Windows executables under Wine with
a Windows clang (`--wine`; an unpacked llvm-mingw in a `WINEPATH` directory),
and `scripts/trainself_cross_check.sh windows-gnu` uses them when
`TRAIN_WINDOWS_CLANG_DIR` names that clang's `bin` directory. Run on
2026-12-22 on Arch Linux x86-64 with Wine 11.21 and llvm-mingw 20261215: 262
checks pass, 0 fail (the bootstrap with its fixed point, 150 cases, 110 tool
checks, and a PDB that names the source file for `trainself -g` with
`-Wl,--pdb=`). Without a Windows clang the script
falls back to replaying `trainself.exe`'s clang command lines with the host
clang, as described further down (154 checks pass, 0 fail on the same day).
PowerShell is not run under Wine, so `install.ps1` is checked on Windows only.

What was not run on Windows, or does not work there:

- The check that the tools report a missing clang runs under Wine and in the
  llvm-mingw job. In the MSVC job it is skipped, because the runner's LLVM
  sits at the default path where the tools look last.
- `train debug` was run with a stand-in debugger only; no real debugger
  (cdb, WinDbg, LLDB, GDB) was started. With the MSVC target a debug
  build leaves a PDB beside the executable (checked). With llvm-mingw the
  debug information is still CodeView and lld writes a PDB only when asked
  (`-Wl,--pdb=`), which `train` does not do (checked: there is none), so
  `train debug` has no debug information to offer a debugger there.
- The registry commands (`train publish` to a registry, `login` against a
  server, registry dependencies) run the system `curl`; on Windows they are
  exercised only by the Rust workspace's `selfhost_train_tool` test (below),
  not by the tool check.
- A program's standard output is a C text stream: `say` ends lines with CRLF
  on Windows (the same as programs built by `trainc`).
- The launchers are `.cmd` files, as the Rust install's were: `cmd.exe` and
  PowerShell find `train`; a POSIX shell (Git Bash) or a program that starts
  executables without a shell must use `train.cmd` or the `.exe` in
  `toolchains\selfhost\bin` (for an editor: `trainlsp.exe`).
- `--from-trainself` (the clang-free rebuild) and the native back end.

### The Rust workspace on Windows

The `rust` job of the same workflow repeats the `windows` job of
`.github/workflows/ci.yml` on `windows-latest` (it runs only on the
`ci/windows` branch, for a commit whose message contains `[rust-ci]`). In the
run of 2026-12-22
(<https://github.com/cachenetworks/Train/actions/runs/50831786610>):

| Step | Result |
|------|--------|
| `cargo fmt --all --check` | passed |
| `cargo clippy --all-targets --locked -- -D warnings` | passed |
| `cargo test --locked --no-fail-fast` | passed: 263 tests, 0 failed, 6 ignored. This includes the tests that build the Train-written tools with the runner's clang and compare them with the Rust tools (`selfhost_train_tool`, 22 tests, among them the registry commands against a local server) |
| Acceptance (`train new`, `depart`, `inspect`, `test`, `assemble --release` with the Rust `train`) | passed |
| Train frontend tickets (the Rust `train test` in `selfhost/`) | **failed**: `tests/check.ticket::test_unsupported_expressions` is rejected (it is rejected on Linux as well) and the step was stopped at its 20 minute limit before the remaining tickets had run |

What the comparison with the Rust tools showed on Windows and is now the
tools' behaviour there (each covered by a test that ran in that job):

- A path in the `\\?\` form (what Rust's `canonicalize` returns) is accepted
  for a source file and a core library directory; the tools
  convert `/` to `\` in such a path before opening it.
- Paths that the tools build themselves are shown with `\` in diagnostics,
  as the Rust tools show them.
- `train debug --debugger NAME` with a name that is not on `PATH` says
  `program not found`; with a path that does not exist it gives the system's
  message (`The system cannot find the path specified. (os error 3)`).
- One difference remains: the Train-written tools write their own messages
  through C text streams, so lines end with CRLF on Windows where the Rust
  tools write LF. The tests compare after removing the carriage returns.

Run on Linux x86-64 (Arch Linux, clang 23) by `cargo test -p locomotive
--test selfhost_install -- --ignored`, with `PATH` holding only links to `sh`,
`python3`, a few coreutils and (first case only) clang: no cargo, rustc,
trainc or junction. A fresh project's `train new`, `depart`, `test`,
`fmt --check` and `lint` were run with clang on `PATH` and without it (the
installed `train` then builds with the native back end and says so once per
command).

The back end has since been improved (D-108); current figures are in
[BENCHMARKS.md](../BENCHMARKS.md). The following is the record of D-094.

Run on 2026-12-21, Linux x86-64 (Arch Linux, clang 23), 16 threads, after
D-094. Other agents' builds and tests were running on the machine the whole
time (load average 5 to 20) and the same command varied by a factor of up to
three in wall time between runs, so wall times are indications only. Where a
ratio is given it is of user-mode CPU cycles (`perf stat -e cycles:u`), which
moved by a few per cent between runs.

- `cargo test -p locomotive --test selfhost_native`: every case in
  `tests/run-pass` and `tests/run-fail` (142: 59 and 83) is built with clang
  and with `--backend native` (with an empty `PATH` and no clang to find) and
  run; standard output, standard error and exit status are identical for 141,
  and for `run-fail/concurrent_panic`, where two tasks race to panic in either
  build, the exit status, standard output and panic prefix are. No case is
  skipped. The refusals (`-g`, `--link` of an object file, an unknown back
  end, an IR instruction the back end does not know) pass too.
- `... -- --ignored` (`native_backend_reaches_a_fixed_point`): `trainself`
  built natively by the clang-built compiler builds itself natively again to
  the same bytes (360 and 433 s for the whole test in two runs; it also
  builds the compiler with clang first).
- `TRAIN_TOOL_BACKEND=native cargo test -p train-cli --test
  selfhost_train_tool`: `train` and `trainfmt` built by the native back end
  pass all 22 tests (355 and 490 s in two runs, under load).
- Sizes: `trainself` is 2525712 bytes built with clang and 3485144 bytes
  built natively (10157528 bytes before D-094, same source). A hello program
  is 65296 bytes with clang and 99352 bytes natively (308248 before).
- Run time, a loop of three million `Vec` pushes and reads (one run, the
  three executables one after another, repeated three times): 0.20 to 0.23 s
  built with clang, 0.71 to 0.72 s built natively, 8.8 to 8.9 s built by the
  back end before D-094. In cycles: natively built code takes 4.5 times
  clang's (61 times before).
- Run time, the compiler building itself with `--backend native`: 48 s by
  the clang-built compiler and 158 s by the natively built one in the same
  run; in cycles 3.4 times (in other runs: 18 s and 73 s, 54 s and 164 s).
  The compiler built by the back end before D-094 took 1744 s for the same
  build, started at the same time (1208 s in an earlier run), and 9.5
  times the cycles; it was 29 times its clang-built counterpart.
- Compile time: the back end itself is slower than before D-094, because it
  walks every function a third time and generates more bodies in place. On
  the merged IR of `trainself` (17 MB) the back end alone took 12.7 and
  14.4 s before and 19.2 and 22.4 s after (two runs each, alternating); on a
  hello program's IR 0.38 and 0.54 s before, 0.97 and 1.08 s after. A whole
  `trainself --backend native` build of a hello program: 0.59 s before,
  0.95 s after, 1.18 s with clang. Of `trainself`: 48 s natively, 125 s with
  clang, in the same run.
- What is left against clang -O1: the larger runtime functions are still real
  calls (`rt_vec_obj` is 42% of the time of the `Vec` loop),
  the two results of a checked addition go through memory, floats and
  aggregates always live in the frame, a value has one place for its whole
  life (no splitting), and there is no common-subexpression elimination,
  no loop optimisation and no peephole pass.

## macOS (arm64 and x86-64)

Run on 2026-12-21 on GitHub Actions runners by
`scripts/trainself_macos_check.sh` (workflow
`.github/workflows/platforms-macos.yml`), with nothing but what the runner
images carry: Apple clang, python3 and bash. No Rust tool is built or used.

| Runner | System | clang |
|--------|--------|-------|
| `macos-latest` (arm64) | macOS 26.7.3 (25G342), Darwin 25.6.0 | Apple clang 21.0.0 (clang-2100.1.1.101) |
| `macos-15-intel` (x86_64) | macOS 15.8.3 (24H241), Darwin 24.6.0 | Apple clang 17.0.0 (clang-1700.0.13.5) |

Apple clang reads the IR seeds as they are; no Homebrew LLVM is needed. On
both runners, 36 checks of the script and the 149 of
`scripts/trainself_linux_check.sh` inside it pass, 0 fail:

- `scripts/install.sh` (default mode): the seeds link, the compiler reaches
  the fixed point (18182670 bytes of compiler IR, 354154 of runtime IR, the
  same bytes as on Linux) and its output equals the checked-in seeds; the
  tools are built and the toolchain is laid out in `$TRAIN_HOME` with its
  launchers; `--modify-path` adds them to `PATH` in `~/.zprofile` (zsh, the
  default login shell on macOS, does not read `~/.profile`).
- With the installed `trainself`: the 145 run-pass/run-fail cases of
  `tests/parity-baseline.txt` (60 and 85; tasks, signals and task panics
  included) give the expected output and exit status or panic message and
  status 101; `selfhost/rt/check.train` matches `check.out`/`check.err`
  (the `high` water marks aside, as on Linux) and `TRAIN_STATS` reports
  nothing live.
- A fresh project through the launchers: `train new`, `build`, `depart`,
  `depart --release`, `test` (also with a failing ticket and an endless one
  stopped by `--timeout 2`), `fmt --check`, `fmt` on an unformatted file,
  `lint`, `inspect`, `doc`, `repl`, `speedtest`, `clean`; `trainfmt --check`
  and `trainlint` on a file; `trainlsp` and the `signal` launcher answer
  `initialize`, `shutdown` and `exit`.
- A program that panics exits with 101 and the panic message; a task that
  recurses 30000 calls deep runs (it needs more than the 512 KB a thread gets
  by default on macOS).
- The compiler, the tools and the built program are Mach-O 64-bit
  executables for the machine's architecture.
- `trainself --backend native` and `train build --backend native` are refused
  with the diagnostic in the table above; with an unusable `TRAIN_CLANG`,
  `train build` fails and does not fall back to the native back end.
- `train build --target` accepts `macos-arm64` on arm64 and `macos-x86_64` on
  x86-64 and refuses the other and `linux-x86_64`.
- A debug build (`train build`) leaves a `.dSYM` bundle whose line table
  names `main.train` (`dwarfdump --debug-line`), and
  `lldb --batch` with a breakpoint at `main.train:7` stops there.
- `fs_macos.ll` does not follow a symlink when it opens a private file
  (`scripts/cross/nofollow_check.ll`).

What macOS needed (D-097):

- `selfhost/rt/platform_macos.ll` and `fs_macos.ll` stand for
  `platform_unix.ll` and `fs_unix.ll`. The seeds are unchanged in kind: one
  target-neutral pair for every platform. `trainself` and `train` choose the
  platform file through `loco_is_macos` (`tr_is_macos`, which every platform
  file defines), the bootstrap script through `sys.platform`.
- Darwin's values and names: `__stdoutp` for `stdout`; `_NSGetArgc`,
  `_NSGetArgv`, `_NSGetExecutablePath` (then `realpath`) and `_NSGetEnviron`;
  `open` flags (`O_CREAT` 0x200, `O_TRUNC` 0x400, `O_NOFOLLOW` 0x100);
  `CLOCK_MONOTONIC` 6; `dirent.d_name` at byte 21.
- `open` is called as a variadic function. On arm64 Darwin a variadic
  argument goes on the stack, so the fixed-arity declaration `fs_unix.ll`
  uses would pass the file mode where `open` does not look.
- On x86-64 the 64-bit-inode `dirent` belongs to `opendir$INODE64` and
  `readdir$INODE64`; arm64 has only the plain names. The IR carries no
  target, so `fs_macos.ll` looks the pair up with `dlsym` and falls back to
  the plain names.
- Stack: macOS refuses `ulimit -s unlimited` (the hard limit is about
  64 MB), and the compiler recurses deeply on its own source. The bootstrap
  script links `trainself` and the tools with `-Wl,-stack_size,0x10000000`
  (256 MB for the first thread), as it does with `/STACK` on Windows.
  Programs that `trainself` or `train` build get the system's default 8 MB.
  A task's thread is created with an 8 MB stack.
- `train test` runs each ticket through `tr_fs_spawn` (posix_spawn, with the
  time limit kept by the tool), as on Windows, because macOS has no `timeout`
  command. By the code, a ticket ended by a signal is then reported as
  `exited with -3` rather than as 128 plus the signal number; that case was
  not run.

Not run on macOS: the Rust workspace (`cargo test`, `trainc`,
`scripts/install.sh --rust`); the registry commands (`train publish`,
`login`, registry dependencies, which run `curl`); `train debug`
interactively (only the lldb batch session above); `train repair`; editors
with `trainlsp` beyond the three requests above; macOS versions older than
15 and clang versions other than the two in the table.

## `trainself` on Linux arm64, Windows (GNU) and macOS, from an x86-64 host

Run on 2026-12-21 on Arch Linux x86-64 with clang/lld 23.1.4, qemu-aarch64
(qemu-user) 11.1.3, the aarch64-linux-gnu glibc sysroot of the
`aarch64-linux-gnu-glibc` package (GCC 16.2.0 toolchain), Wine 11.21 and
mingw-w64 GCC 16.2.0 (its UCRT CRT and headers). The script is
`scripts/trainself_cross_check.sh TARGET [WORKDIR]`; it prints `skipped:` and
succeeds when a tool is missing. `cargo test -p locomotive --test
selfhost_cross -- --ignored` runs it for the three targets.

The IR seeds carry no target triple or datalayout, so the same seeds are used
for every target; clang supplies both. `trainself` reaches clang through
`$TRAIN_CLANG` (or `--clang`), so a cross build points that at a wrapper that
adds `--target=...` and `--sysroot=...` (D-092); nothing in the compiler was
changed for these runs.

**Linux arm64 under emulation (aarch64-linux-gnu, qemu-user).** 150 checks
pass, 0 fail:

- The seeds, merged with the runtime IR files and `platform_unix.ll`, link
  for aarch64 with clang and lld.
- The arm64 `trainself`, run under `qemu-aarch64 -L /usr/aarch64-linux-gnu`,
  compiles `selfhost/src/trainself.train` and `rt.carriage`: the IR is
  byte-identical to the seeds (the fixed point holds on arm64 in one round).
- The arm64 `trainself` builds all 140 run-pass/run-fail cases of
  `tests/parity-baseline.txt` (tasks, signals and task panics included); each
  runs under qemu with the expected stdout and exit status, or the expected
  panic message and status 101.
- `selfhost/rt/check.train`: stdout, stderr (the `high` water marks aside, as
  on x86-64) and `TRAIN_STATS` (no live strings, vecs or boxes) match.
- The arm64 `trainself` builds the Train-written `train` tool; `train new`
  creates a project and `train build` builds it (the tool runs clang through
  the wrapper), and the program prints its greeting under qemu. `train
  depart` itself cannot run the result here, because the tool executes it
  directly and the host kernel has no binfmt entry for arm64.
- `fs_unix.ll` does not follow a symlink when it opens a private file
  (`scripts/cross/nofollow_check.ll`).

One portability defect was found and fixed: `fs_unix.ll` passed the x86-64
value of `O_NOFOLLOW` (0x20000), which on arm64 is `O_LARGEFILE`, so
`tr_fs_private`, `tr_fs_private_open` and `tr_fs_size` followed symbolic
links there (the check above truncated the link's target before the fix). The
flag is now chosen at run time from `uname()` (0x8000 on arm and arm64,
0x20000 elsewhere). Nothing else needed a change: the `dirent` layout, the
other `open` flags, `CLOCK_MONOTONIC` and the wait status are the same on
both. This is emulation; no arm64 hardware was used.

**Windows under Wine (x86_64-w64-mingw32, UCRT).** 149 checks pass, 0 fail:

- The seeds with `platform_windows.ll` and `fs_windows.ll` link for
  `x86_64-w64-mingw32` with clang and lld (`-Wl,--stack,268435456`); the
  runtime IR uses only UCRT and Win32 functions that mingw-w64's UCRT import
  libraries provide, so no source change was needed.
- Under Wine, `trainself.exe` compiles itself and the runtime: the IR is
  byte-identical to the seeds.
- All 140 baseline run-pass/run-fail cases and `check.train` (4 checks) built
  by `trainself.exe` give the expected results under Wine (output compared
  with carriage returns removed: the program writes CRLF in text mode).
- `trainself.exe` builds `train.exe`, and `train new` creates a project.
- `trainself.exe -g` emits the CodeView module flag; the program links with a
  PDB that names the source file (`llvm-pdbutil dump -l`) and runs. This is a
  structural check only; no Windows debugger was run.

There is no Windows clang under Wine, so `$TRAIN_CLANG` is a recorder
(`scripts/cross/clang_record.c`, built with mingw): `trainself.exe` runs it
with the exact clang command line it would run (`--keep-ir` keeps the merged
IR), and the script replays that line with the host clang. Linking, and
`train build`/`train depart` (which run clang from inside the tool), were
therefore not exercised under Wine. What this proves is the GNU target under
Wine; native Windows with the MSVC target (`x86_64-pc-windows-msvc`, the
setting the bootstrap script uses on Windows) was not run in that run. Both
gaps are closed since: see "The Train-written toolchain on Windows x86-64"
above for the native Windows runs with both targets and for the Wine run with
a Windows clang.

**macOS from Linux: compiled to objects only.** `trainself_cross_check.sh
macos` compiles the merged compiler IR with `platform_macos.ll` and
`fs_macos.ll` with `clang -c` for `arm64-apple-macos11` and
`x86_64-apple-macos11` to Mach-O objects; nothing is linked or run on the
Linux host. macOS itself is checked on macOS runners (above).

## Requirements

- Rust **1.97** or newer (Cranelift 0.138's minimum). CI builds with
  exactly 1.97 to keep this honest.
- A C toolchain: MSVC Build Tools on Windows, `cc` (GCC or Clang) on Linux.
  It compiles the small C runtime and links executables.
- Worker programs need POSIX threads on Linux (linked with `-pthread`).

Cross-compilation emits objects for other targets (`--target`, `--emit obj`)
but linking needs a target linker (`TRAIN_LINKER`).
