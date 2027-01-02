# Progress

**Current source version:** 2.5.13 (see the [changelog](CHANGELOG.md)), with experimental read-only parameter lending. Before it: 2.5.12, with the fixes of the second security review (docs/SECURITY_REVIEW.md, F3 to F6) and cheaper vector appends. Before it: 2.5.11, with independently cached parsed modules, native funnel shifts, and grouped SHA-256 rounds. Before it: 2.5.10, with opt-in incremental LLVM frontend records and checked decimal division. Before it: 2.5.9, with bounded checked literal UTF-8 push groups. Before it: 2.5.8, with optional compact procedure declarations, short bindings, grouped parameters, and checked Result propagation. Before it: 2.5.7, with contextual alternative syntax and preserved Train semantics. Before it: 2.5.6, with native TLS address folding, bounded file/hash reads and checked record-allocation improvements and corrected reference assignment evaluation order. Before it: 2.5.5, with explicit LLVM profiles, checked native code generation improvements and opt-in native incremental builds. Before it: 2.5.4, with application-style text and record-vector optimizations and hardened cleanup. Before it: 2.5.3, with checked
scalar and aggregate fast paths, bounded text storage, and reproducible
LLVM-release benchmark comparisons. Before it: 2.5.2, with bulk array and
text improvements and more validation; 2.5.1
(2026-12-27), which lets imports take and return C structs by value (D-121),
and 2.5.0 (2026-12-27), the rest of the C interface:
pointers, C structs and unions, callbacks, variable arguments and `train bind`
(D-116). It also gives hashes a secret (D-117) and works through the Windows
defects of [KNOWN_ISSUES](KNOWN_ISSUES.md) (D-118 to D-120). Before it: 2.4.0
(2026-12-25), shared libraries for other languages (D-113), and evaluation
order, float payloads and whole output lines (D-114); 2.3.0
(2026-12-25), separate module namespaces in the Train-written
compiler (D-104), bounds on `impl` parameters (D-105), traits for `String`
(D-106), generic collections in Railway (D-107), an optimising native back
end (D-108), completion, references and rename in `trainlsp` (D-109),
system libraries named by packages (D-110), and running a source file without a
project (D-112); 2.2.0
(2026-12-22), platform variants of a carriage (D-101 to D-103), 2.1.0
(2026-12-22), the Depot release,
and 2.0.0 "Autonomous Locomotive" (2026-12-21). Released for
Linux x86-64, Windows x86-64 and macOS (arm64, x86-64); archives are built
by `scripts/package_selfhost.py` (workflow `release.yml`).

**Since 2.5.13, not in a release:** the guides in [docs/](docs/README.md) (D-129).
The website's code moved out of this repository (D-130).

## Self-hosting status (2026-12-21)

Done and measured (Linux x86-64, Arch, clang 23): `trainself` bootstraps from
the IR seeds with clang alone; the parity scoreboard through `trainself` is
357 MATCH, 0 MISMATCH, 0 UNSUPPORTED of 357 cases (2026-12-22); `selfhost_diagnostics` has
every compile-fail case byte-identical to trainc with an empty allow-list; the
Train-written `train` tool has every command of the Rust tool, `debug`
included; `trainfmt`, `trainlint` and `trainlsp` are compared with the Rust
tools on the repository corpus. The self-hosted C backend and its seed were
retired (D-089).

Known limits of v2.0.0: on macOS only the Train-written toolchain is
supported (arm64 and x86-64 GitHub runners, D-097),
Linux arm64 has been run under qemu-user only (D-092); Windows x86-64 is
verified on a runner with both clang flavours (D-098); the native back end (D-091) is Linux x86-64 only and
lightly optimised (D-094); bootstrapping without clang needs an existing
`trainself` (D-096); `String`,
`Vec` and `Slice` are still mostly compiler built-ins: the raw storage
primitives and `--no-core` exist in both compilers (D-093, RFC 0004), core
library functions and `impl String` blocks are compiled into programs, and
`String.slice` is Train code in core (D-095), but every other collection
operation is built in and the two runtimes own collection buffers
differently (docs/INTRINSICS.md); the Rust compiler `trainc` is still the test reference, though no longer
needed to install or use the toolchain on Linux x86-64 (D-096); small gaps are listed in
[TODO](TODO.md) and [KNOWN_ISSUES](KNOWN_ISSUES.md). Depot package signing
(*Proposed*) waits for the project owner, and so does confirming the registry
deployment (the registry is recorded as live below and in docs/FREIGHT.md, but
the TODO item is still open).

## Bulk scalar array operations (D-122, unreleased)

The self-hosted runtime reserves the whole plain-word repeat once and fills
it by doubling a fully initialised prefix with disjoint `memcpy` calls.
Plain-word equality uses `memcmp`; nested arrays retain recursive equality
and floats and aggregates retain their generated comparators. No ownership,
overflow or bounds checks were removed. The runtime seed was regenerated;
the Train-written compiler rebuilt itself to identical native executable
bytes with the new runtime on Linux x86-64, and the 212 native run-pass and
run-fail cases (including mode cases) passed. See [BENCHMARKS.md](BENCHMARKS.md)
for the targeted before/after measurement. Clang, the Rust reference and
cross-platform validation remain to run in CI.

## Bulk string literal lowering (D-123, unreleased)

The self-hosted compiler now emits static multi-scalar literal runs as
immutable, explicitly sized UTF-8 constants. The runtime reserves and copies
each run once instead of appending each scalar. Empty and single-scalar
runs, mutation, embedded NULs, escapes, and the order of interpolated
expressions retain their existing semantics. A targeted 500,000-string
native benchmark measured 10.12x faster than the checked-vector-access
branch, with the same checksum. See [BENCHMARKS.md](BENCHMARKS.md).
The native compiler rebuilt to identical bytes twice, both regenerated IR
seeds reproduced exactly, and all 218 native regression cases passed.
The benchmark driver now includes Train's O2 release-level profile by
default and accepts optional O3. Cross-platform measurements remain CI work.

## Checked scalar and text fast paths (D-124, unreleased candidate)

Full-width integer operations call their existing overflow-checked helpers
directly; `u64` comparisons use unsigned LLVM predicates. Known identical
plain scalar element types use the checked non-owning store. Vector and
string accesses retain live-slot and range checks; character appends use a
capacity-checked fast path, and decimal formatting writes two digits at once.
Both LLVM IR seeds were regenerated and two consecutive native self-rebuilds
were byte-identical. Linux x86-64: 222/222 native run cases, 476/476 clang
cases (including compile-fail cases), and direct invalid/freed string panic
checks passed. Local same-machine results are in BENCHMARKS.md. Cross-platform
CI, Rust workspace tests and detector checks have not yet run on this candidate.
The full checked Rust benchmark release gate remains unmet.

## Second optimisation pass (D-125, unreleased candidate)

Implemented conservative local array representations, uniform scalar storage,
checked arithmetic specializations, direct pure recursive base-case lowering,
bounded strided bool updates and string runtime improvements. Native successive
self-rebuilds and both regenerated seeds reproduce. Local formal checked Rust
comparison: 8/8 first run; 7/8 repeat (particles remains slower). See
BENCHMARKS.md for both sets of actual timings. A release remains blocked by the
repeat performance gate and full cross-platform CI.

## Raw storage and no-core mode (D-093)

`Raw.alloc`, `free`, `read8`, `write8`, `read64`, `write64` and `copy` work in
trainc and trainself, reserved for the core library (`T0090`) or enabled with
`--unstable-raw`, inside `unsafe` only. `--no-core` compiles without the
prelude (`T0091`). `crates/locomotive/tests/modes.rs` runs `tests/modes/` on
both compilers. Nothing has moved into `core/`.

## Formatter in Train (D-073)

`selfhost/src/fmt.carriage` ports Rail (`crates/train-fmt`) to Train and
`selfhost/src/trainfmt.train` is its command line, built by `trainself`
(`scripts/trainself_bootstrap.py --install DIR` installs `DIR/trainfmt`).
`selfhost_fmt` compiles it with a seed-built `trainself` and compares it with
`train_fmt::format` on all 222 Train files of the repository plus 55 further
inputs (the Rust unit-test inputs and corner cases): 266 give identical bytes
(198 of them already formatted), 11 are refused with the same message; a second
run changes nothing. Since D-085 `trainfmt` also formats a project's `src/` and
`tests/` and directories, like `train fmt` (which has no standard-input mode).

## Library separation (D-064)

Railway (`railway/`) and the core prelude (`core/`) are external directories
with manifests; `trainc` locates them via `--railway`/`--core`,
`TRAIN_RAILWAY`/`TRAIN_CORE`, directories beside the executable, then the
repository copy. `--no-railway` disables Railway. Covered by
`crates/locomotive/tests/libraries.rs` (flag, environment, modified copy picked
up without rebuilding, new and nested modules, no-railway, missing directory,
incompatible versions, custom core). `trainself`, the self-hosted compiler,
finds, version-checks and reads both libraries the same way (D-076,
`selfhost_libraries` test) and names the file and line:column of every
diagnostic. The self-hosted compiler compiles itself to a fixed point: three
stages emit byte-identical LLVM IR (`selfhost_llvm_fixed_point`, ignored by
default, and `selfhost_trainself`). What stays built in: docs/INTRINSICS.md.

## Published (2026-12-22)

`v2.0.0` is tagged and released on GitHub with archives for Linux x86-64,
Windows x86-64 and macOS arm64/x86-64, built by `release.yml` on runners of
each kind; every workflow was green on the tagged commit. trainlang.xyz
serves the 2.0.0 documentation, and its playground compiles with `trainc`
2.0.0.

## Windows and macOS (D-097, D-098)

Windows x86-64: the Train-written toolchain installs without Rust
(`install.ps1`). Verified on `windows-latest` with MSVC-target clang 20.1.8
(255 checks) and llvm-mingw clang 23.1.8 (260 checks), installer and
new-project flow included; under Wine with llvm-mingw (262 checks). The Rust
workspace `cargo test` passed on Windows (263 tests). macOS arm64 and x86-64:
see D-097.

## Core library code (D-095)

`trainc` and `trainself` compile the functions and `impl String` blocks of
`core/` into every program, pruning what a program does not reach.
`String.slice` is implemented in Train in `core/prelude.carriage`; its
built-in is gone from both compilers and runtimes. Parity is 352 of 352 and
the seeds are updated. Tests: `core_library` (7), `tests/core/`.

## Rust-free install (D-096)

On Linux x86-64, `scripts/install.sh` installs the Train-written toolchain
with no Rust, from the IR seeds with clang, or with no clang from an existing
`trainself` (a native fixed point). `selfhost_install` (ignored by default)
runs a project's new/depart/test/fmt/lint with cargo, rustc and trainc absent
from PATH, both with and without clang. `trainc` remains the test reference.

Release gate on `main`, 2026-12-22, at version 2.0.0 with the macOS and
Windows ports merged: 265 tests passed, 0 failed, 8 ignored; parity 352 of
352; Linux arm64 under qemu-user 155 of 155 checks; Windows GNU under Wine
with a Windows clang 262 of 262; `selfhost_install` 3 of 3 (Rust-free and
clang-free installs); `scripts/memcheck.sh` clean on 145 programs (Valgrind
in an Ubuntu 24.04 container). macOS and Windows results come from GitHub
runners (D-097, D-098).

## Native back end (D-091, D-094, D-108)

`trainself --backend native` writes Linux x86-64 ELF executables with no
clang, assembler or linker (`selfhost/src/native.carriage`). Measured
2026-12-21: all 142 run-pass/run-fail cases behave as with clang
(`selfhost_native`); `trainself` built natively rebuilds itself natively to
the same bytes (ignored test); the natively built `train` tool passes its
tests (`TRAIN_TOOL_BACKEND=native`). Since D-094 values live in registers
(linear scan) and small functions are generated in place: in CPU cycles the
code was 3.4 to 4.5 times slower than clang -O1 (29 to 61 times before), and
`trainself` was 3.5 MB instead of 10.2 MB. Since D-108 (2026-12-24) it folds
constants, removes unread results, does checked arithmetic in registers and
keeps panics out of the main path: 1.4 to 2.9 times the cycles of clang -O1 on
the benchmarks, `trainself` 3.1 MB, all 181 run-pass and run-fail cases as with
clang, and the native fixed point is now an ordinary test. clang stays the
default.

## Other platforms, cross-checked (D-092)

2026-12-21, from x86-64 Linux (`scripts/trainself_cross_check.sh`): Linux
arm64 under qemu-user, 150 of 150 checks, fixed point byte-identical. Windows
`x86_64-w64-mingw32` under Wine, 149 of 149, fixed point identical, CodeView
checked structurally. macOS arm64 and x86-64 (2026-12-21, GitHub runners):
the Train-written toolchain installs from the seeds with Apple clang and
passes 36 + 149 checks (D-097).

## Language server in Train (D-077)

`selfhost/src/trainlsp.train` (`lsp_text`, `lsp_json`, `lsp_front`, `lsp_fmt`)
is Signal ported to Train and built by `trainself`: JSON-RPC over stdio,
diagnostics from the Train front end in process (open buffers override files
through `loader.load_with`), hover, definition, outline and Rail formatting.
`cargo test -p locomotive --test selfhost_lsp` builds it from the seeds and
compares its replies with Signal's on scripted sessions; the differences it
allows are listed in D-077. Installed by `scripts/trainself_bootstrap.py
--install DIR`. It caches analyses between edits and matches Signal on `track`
groups and on handles declared in loops (sweep `hover_track.src`; D-077
addendum 2).

## Tasks, async and signals in the self-hosted compiler (D-071)

`track`, `spawn`/`await`/`cancel`, `async fn`, `cancelled()` and signals
(`emit`/`listen`) compile through `trainself` (LLVM backend). The parser lowers
them to `@start_w`/`@join_w`/`@cancel_w`/`@emit_s`/`@listen_s`/`@cancelled`
calls as `trainc` does; the checker types them and runs trainc's handle
analysis (T0087) on the syntax tree. Workers run on OS threads: the task
runtime is Train (`task_*` in `selfhost/rt/rt.carriage`) over Win32 thread,
SRW lock and condition-variable primitives in `platform_windows.ll` (pthreads in
`platform_unix.ll`, run on Linux x86-64 on 2026-12-20; macOS and arm64 unrun), with a thread-local runtime state block so every
task owns its string, vector and box tables. No C is involved. Workers and
signals over `f32`/`f64` work since the merge with D-068 (`run-pass/tasks` and
`tasks_wide` match). Not supported: async functions as values and async
methods. Tests: `selfhost_llvm`
(task, task-panic groups and `llvm_tasks_stress_runs`, 25 runs of each stress
program), `selfhost_rt` (signal queue), and the parity scoreboard.

## LLVM backend (D-065)

`selfhost/src/llvm.carriage` is the self-hosted compiler's only backend (it was
ported from the C emitter, retired in D-089) and emits textual LLVM IR. Since
D-067 nothing in this pipeline is C: the runtime is Train
(`selfhost/rt/rt.carriage`, compiled by the backend's library mode) plus
hand-written LLVM IR, and `selfhost/src/trainself.train` is a command line
written in Train (`trainself main.train -o main.exe`) that emits IR and runs
clang. It bootstraps from the IR seeds in `selfhost/seed` with clang alone
(`scripts/trainself_bootstrap.py`, `selfhost_trainself` test): the seeded
compiler reproduces both seeds exactly, so it is at a fixed point. Measured with
`cargo test -p locomotive --test selfhost_llvm -- --nocapture` (Linux x86-64,
clang 23, 2026-12-20): 457 programs go through LLVM and match `trainc` (17
tasks, 4 task panics, 189 scalar/closure, 8 panic, 42 ownership with no live
strings, vecs or boxes, 2 leak-free loops, 24 generics, 15 traits, 51 floats,
46 casts, 59 `tests/` run-pass and run-fail cases from the parity baseline), 0
rejected with T0099, 0 failed, and `llvm_tasks_stress_runs` passes. On the
same day `scripts/trainself_bootstrap.py` reached its fixed point with the
checked-in seeds (compiler IR 10,308,100 bytes, runtime IR 351,507 bytes; the
seeds have changed since). The C seed bootstrap that was measured alongside it
has since been retired (D-089). The LLVM driver compiles itself to a fixed
point: three stages emit byte-identical IR (8,091,538 bytes when first measured
for D-065), checked by hand and by the ignored `selfhost_llvm_fixed_point` test.
Stage 0 (built by `trainc`) needed about 7.5 minutes to compile the driver when
that was measured (D-065); the seeded compiler is far faster (about 6 s on its
own source with the runtime inlined, 2026-12-21).

## Linter in Train (D-074)

`selfhost/src/lint.carriage` is a port of `crates/train-lint`; `trainlint`
(`selfhost/src/trainlint.train`) is built by `trainself`. The `selfhost_lint`
test compares its diagnostics (code, message, span, help, fix, order) with
`train_lint` over the repository corpus and the Rust linter's own unit-test
inputs. Counts are printed by `cargo test -p locomotive --test selfhost_lint
-- --nocapture` (2026-12-21: 304 repository files and 43 snippets, 326
compared, 143 lints, 0 unsupported, 21 rejected by trainc's parser).

## Self-hosting work

### Differential parity scoreboard

`crates/locomotive/tests/parity.rs` (D-051) runs every case in `tests/` through
`trainc` and `trainself`, built once from the IR seeds with clang (`--check`
for diagnostics; run cases through LLVM IR and the Train runtime). Measured on
main after the diagnostic-parity merge (D-088; 2026-12-21, Linux x86-64), over
337 cases: 337 MATCH, 0 MISMATCH, 0 UNSUPPORTED (run-pass 57, run-fail 83,
compile-fail 197). `tests/parity-baseline.txt` holds all 337 cases.

The self-hosted compiler's front-end diagnostics match the reference compiler
byte for byte on every compile-fail case (header, location, snippet,
carets, label, notes, help, exit status), checked by `selfhost_diagnostics.rs`
with an empty allow-list (D-084, D-088). T0087 task-handle analysis is a port
of trainc's TIR validation, and code-generation rejections are located.
Programs are built with the runtime inlined (D-087): `trainself` takes about
6 s on its own source (it was about 16 s), measured here on 2026-12-21. The Train-written `train` tool draws the same diagnostics as the Rust
tool in both styles and in JSON. `trainfmt` has project and directory modes
and shares `fmtrun` and `project` with `train` (D-085).

Generic methods (D-080): methods with their own type parameters, bounds and
inference, re-checked per instance and monomorphised in the LLVM backend;
`pub` methods are enforced across carriages.

Closures in the self-hosted compiler are at parity with trainc (D-079).
Function values are owned, reference-counted blocks that can live in
collections, struct fields and enum payloads; expected function types flow
through branches, elements and generic arguments; and `let f = |x| ...;` is
lowered by the Train parser as train-parser lowers it. `selfhost_llvm` gained a
`closures` group of 13 leak-checked programs.

### Self-hosted port (`selfhost/`, current state)

The active Freight project in `selfhost/` reads source from stdin or a path,
lexes (UTF-8 with byte offsets), parses into an arena AST, resolves modules,
type-checks and emits LLVM IR through `llvm.carriage`, the only backend (the
earlier C backend, its seed and its bootstrap script were removed, D-089; the
tests that used it as a vehicle now run through the LLVM drivers by way of
`crates/locomotive/tests/support/llvm_backend.rs`). The parser covers structs,
enums, `match`, loops, traits, impls, closures, interpolation, tasks, signals
and explicit move and borrow bindings. The checker (`check.carriage`) performs
literal inference over every integer width, `bool`, `char`, floats, `str`,
fixed-size arrays, owned `String`, `Vec<T>`, `Slice<T>`, structs and enums with
exhaustive `match`, generics (functions, types and methods, monomorphised),
traits and bounds (D-057, D-062), closures and `fn` values (D-059, D-079),
`unsafe extern "C"` imports and the prelude `Option<T>`/`Result<T, E>`. It
does move and borrow checking (T0080 to T0082, with branch, `match`,
`break`/`continue` and method-receiver reservation parity; see
[docs/OWNERSHIP_DIAGNOSTICS.md](docs/OWNERSHIP_DIAGNOSTICS.md)) and T0087 on
task handles (D-088). Owned `String`/`Vec` values, and structs and enums that
contain them, have value semantics and are freed deterministically (D-058):
deep copy at each copy point, `move` transfers, scope-end and early-exit frees.
`crates/locomotive/tests/selfhost_ownership.rs` compares programs with trainc
and checks zero live objects at exit. Checked arithmetic and `as` casts are
width-aware (`arith.ll`). `loader.carriage` and `modules.carriage` load a named
entry file and every carriage it boards, including `railway.*` (D-060), with
cross-carriage private field checks. The remaining limits are in
[KNOWN_ISSUES](KNOWN_ISSUES.md). See [build instructions](selfhost/README.md).
`crates/locomotive/tests/selfhost.rs` and the parity scoreboard compare the
checker (diagnostics, exit status) and generated programs (output) with
`trainc`.

### Project tool in Train (D-072)

`selfhost/src/train.train` (with `sys`, `manifest`, `freight`, `driver`
carriages) ports the Rust `train` tool's manifest reader, Freight resolution,
`freight.lock`, Depot, `new`/`init`/`inspect`/`assemble`/`depart`/`test`/
`clean`/`publish --local`. Built by `trainself` (`trainself_bootstrap.py
--install DIR` produces `DIR/train`) and tested against the Rust tool on the
same trees by `crates/train-cli/tests/selfhost_train_tool.rs` (21 tests now:
lockfile bytes, every resolution and manifest error, Depot flow, scaffolding,
exit codes, tickets with timeouts, native inputs, and the commands below; the
first eight passed on Windows and, since 2026-12-20, on Linux x86-64, the first
run of `fs_unix.ll`; the whole file was last run on Linux x86-64 only).

Since D-078 the tool also formats, lints and repairs: `train fmt`, `train
lint` and `train repair` run Rail and the Inspector in process and match the
Rust tool's messages, exit codes and resulting files on the differential tests
(run on Linux x86-64). It writes JSON diagnostics and reads
the core library and Railway from disk with the same discovery and version
checks as `trainself`.

Since D-081 it also has `doc` (byte-identical pages), `speedtest`, `repl`,
`login`, `publish` to the registry and fetching on resolve, the last three
through the system `curl` (Linux x86-64). Since D-086 it has `debug` too
(Conductor, with `-O0 -g` builds), so the Train-written tool has every command
of the Rust tool. Since D-090 its debug-profile `assemble`/`depart` builds
carry debug information, and `trainself -g` names functions as trainc does.

### Bootstrap subset (`bootstrap/self`)

The [native subset compiler](bootstrap/self/compiler.train) rebuilt itself
on Debian WSL x86-64. Two generations emitted identical C and identical
ELF executables. The resulting compiler built the two-file recursive array
fixture, printing 48 and 14. An ASan/UBSan build of the generated compiler
reproduced the same C without sanitizer diagnostics. See the
[rebuild procedure](bootstrap/README.md) for scope and dependencies.

The subset now covers `bool` and the integer types `i8` to `i64` and `u8` to
`u64`, checked against trainc by differential programs in
tests/bootstrap/self. Known limits (bool locals need an annotation; a literal
left operand takes i64) are in [KNOWN_ISSUES](KNOWN_ISSUES.md).

The subset also covers owned `String` and `Vec<T>` values for scalar `T`,
including string interpolation into a `String`. Their differential programs
(`strings`, `vectors`, `owned_calls`, `owned_flow`, `vector_pop`,
`vector_index`) and negative cases run in verify.py, with an allocation
failure check. Owned values are not freed before exit, and the ownership
checks are not implemented; see [KNOWN_ISSUES](KNOWN_ISSUES.md).

The [first stage](bootstrap/main.train) compiles the arithmetic subset
into bytecode and executes it in Train. Stage 0 still builds the compiler.
The math fixture produced 14, 6, 4, -3 and 7 on Windows and Debian WSL.
See the [bootstrap instructions](bootstrap/README.md).

## Depot (D-099, 2.1.0)

- The registry is complete and live at https://trainlang.xyz/depot/:
  accounts with hashed passwords, expiring and revocable tokens, shared
  ownership, yanking, search, download counts, package metadata and READMEs,
  operator take-down commands (`scripts/depot_server.py`), and a website over all
  of it, which is kept elsewhere (D-130).
- Both `train` tools have `add`, `search`, `yank`, `owner` and `logout`,
  send the README on publish and skip yanked versions when resolving.
- Tests: `scripts/depot_test.py` (the tests of the server,
  run by `cargo test` through `depot_server.rs`), `registry.rs` (8 tests of
  the Rust client against the server) and, in `selfhost_train_tool.rs`,
  `registry_publish_login_and_install_like_the_rust_tool` and
  `depot_commands_like_the_rust_tool`, which compare the two tools.
- A Rust-independent client check, `scripts/trainself_registry_check.py`,
  starts a disposable loopback Depot and tests login/logout, remote publishing,
  search, yanking, owners, platform-specific carriages, locked downloads and
  rejection of a corrupted archive. It is wired into Linux (clang and native),
  Windows (both clang flavours) and macOS (both architectures) CI. On
  2026-12-30 it passed 39 checks locally on Linux x86-64 with the native
  backend. The subsequent Linux, macOS (both architectures) and Windows
  (both toolchains) registry jobs also passed in CI.
- A library project is a package to its own tickets and programs (D-100),
  in both `train` tools.
- Packages, written outside this repository in `~/Projects/train-packages`,
  tested with `train test` (70 tests) and published on the Depot: `bytes`,
  `url`, `base64`, `path`, `json`, `libc` (the one package that imports C:
  memory, files, processes, sockets), `fs`, `env`, `time`, `random`,
  `process`, `net` (TCP), `http` (runs the system `curl`), `websocket`
  (`wss://` through `openssl s_client`) and `discord` (gateway, slash
  commands, REST, webhooks).
- The system packages run on Windows from 2.2.0: `libc` has a Windows
  variant (`src/lib.windows.carriage`, D-101) written against the Windows API
  with UTF-16 paths, and the packages above it are one source. Their tickets
  (71 tests) pass on Linux x86-64 and, with a Windows toolchain built by
  `scripts/trainself_bootstrap.py --wine`, under Wine 11; `http` (Windows
  `curl`), `websocket` and the `discord` gateway against a local stand-in
  give the same output on both. The release workflow's package smoke test
  (`tests/packages-smoke`, nine checks) passed on GitHub's `ubuntu-24.04`,
  `windows-latest` (so with Windows PowerShell for `wss://`),
  `macos-15-intel` and `macos-latest` (arm64) runners; it found that
  directory listing was wrong on Intel macOS, fixed in `libc` 0.2.1. Not
  run: the packages' own tickets on a real Windows or macOS machine, and
  MSVC's `link.exe`.
- Not done: package signing (*Proposed*, D-099), email or password reset by
  the user, organisations, and the registry commands on Windows and macOS
  have not been run (they use the system `curl`).
  See [docs/FREIGHT.md](docs/FREIGHT.md#remote-registry).

## Work included in 1.0

- Phase 7 adds a per-profile cache of native compiler settings and buffered
  redirected output. Both x86-64 archives passed checksum, unpack, version,
  compilation and exact-output checks with `scripts/verify_package.py`.
  These are local builds. No public release or hosted CI result is implied.

- [Phase 5](docs/rfcs/0002-advanced-language.md) adds local closures,
  custom iterators, prelude enums and error propagation, native worker groups,
  typed signals and unsafe scalar imports. The Windows workspace tests and
  Linux debug/release programs passed, including the advanced fixtures.
  The C runtime also passed targeted ASan/LSan/UBSan checks under WSL.
  The follow-up adds narrow integer C imports, explicit object/archive inputs,
  native linker integration tests, and a ThreadSanitizer harness. The independent
  concurrency review found a concurrent-panic defect, addressed by immediate
  process termination. Broader closure, future and FFI forms remain pending.

- [Phase 4](docs/rfcs/0001-ownership.md) adds explicit moves, scoped
  shared and exclusive aliases, TIR move and lifetime analysis, native
  buffer cleanup and guarded unsafe calls. See the [audit](docs/MEMORY_SAFETY_AUDIT.md)
  for the Windows and Linux runtime checks and outstanding limitations.

- Owned strings, vectors and snapshot slices use a native runtime. Unshared
  buffers are updated in place (amortised O(1) push and element writes); a
  copy marks its buffer shared and the next write clones it (D-061).
- TIR validation, printing and native lowering are exercised by the suite.
- The Windows x64 PDB was inspected with LLVM. A Linux collection program
  ran under WSL. Mach-O DWARF was tested at the object level only.

## Works today

- `train new hello-world && cd hello-world && train depart` builds a **native,
  standalone executable** with Cranelift and runs it.
- `train inspect`, `train test`, `train assemble [--release]`, `train clean`.
- `trainc file.train -o out` compiles a program from its entry file.
- Modules: `.carriage` files with `carriage NAME;`, `board NAME;` imports,
  `pub fn`, qualified calls `NAME.f(...)`, per-module namespaces.
- Structs, enums with payloads, `impl` blocks with associated functions and
  `self` / `&self` / `&mut self` methods, field assignment, `match` with
  exhaustiveness checking. Types can be exported with `pub` and used as
  `module.Type`.
- Fixed-size arrays `[T; N]` with bounds-checked indexing, element assignment
  and `len()`, and `for` loops over ranges and arrays.
- Checked `as` conversions, and `==` on structs, enums and arrays.
- Generic functions, structs and enums (`Option<T>`) with inferred type
  arguments, compiled per instantiation.
- Nested variant patterns and `pub` struct fields.
- The `char` type with UTF-8 output.
- Nested module paths (`board engine.boiler;`).
- `impl<T>` blocks on generic types and generic methods.
- Traits with `impl Trait for Type` and bounded generics.
- `f32` and `f64` floats.
- Language: functions, recursion, `let` / `let mut`, shadowing, the integer
  types `i8`–`i64` and `u8`–`u64`, `bool`, `str` literals, checked
  arithmetic, comparisons, short-circuit logic, `if`/`else` expressions,
  `while`, `loop`, `break`, `continue`, `return`, `say` with interpolation, and
  `assert`.
- Diagnostics: 45 stable codes, multiple errors per run, and themed,
  professional and JSON output.

## Benchmarks

Four runtime benchmarks in `benches/` with Rust references and a runner
(`python benches/run.py`). Measured results are in BENCHMARKS.md.

## Verified on

- Windows 11 x86-64 (MSVC linker): the full test suite, in debug and release.
- Linux x86_64 (Debian 13 under WSL 2, glibc 2.41): every run-pass program,
  cross-compiled from Windows with `--target x86_64-unknown-linux-gnu`, linked
  with `cc` and run, in debug and release (`scripts/cross_check_linux.py`).
  CI is configured but has not run.
- Linux x86-64 (Arch Linux, clang 23, native), 2026-12-20, the self-hosted
  LLVM path: the IR seed bootstrap reaches its fixed point, `selfhost_llvm`
  (457 programs, with floats and tasks on pthreads), `llvm_tasks_stress_runs`
  and `selfhost_train_tool` pass (the C seed bootstrap run that day has since
  been retired, D-089). On 2026-12-21 (same machine) the parity scoreboard
  through `trainself` is 337 MATCH, 0 MISMATCH, 0 UNSUPPORTED of 337 cases, and
  `selfhost_diagnostics` has every compile-fail case byte-identical to trainc.
  Earlier the same path ran under WSL 2 (Debian 13, clang 19.1.7; D-075,
  [docs/PLATFORMS.md](docs/PLATFORMS.md)). macOS and Linux arm64 have not been
  run, and Windows has not been re-run since the changes of 2026-12-20 and
  2026-12-21 (CodeView debug information, the merged-IR link, the fs link in
  `trainself`, the Unix and Windows platform shims); the earlier Windows results
  above are dated records.

## Tests

Unit tests in each crate, plus an end-to-end suite over `tests/`: run-pass, run-fail and compile-fail programs. The run tests are built in both the
debug and release profiles.

The six cargo-fuzz targets cover lexing, parsing, checking, compilation,
formatting and linting. See [Phase 7](docs/MEMORY_SAFETY_AUDIT.md#phase-7)
for the scope and limitations of the Linux runs.

Property-based tests (proptest) in `crates/train-lexer/tests/props.rs`,
`crates/train-parser/tests/props.rs` and `crates/locomotive/tests/props.rs`:
the lexer and parser never panic on arbitrary input, lexer spans are sane,
valid token streams round-trip, well-formed integer expressions parse cleanly,
and random `i64` arithmetic (`+ - * / %`, unary `-`) compiled and run agrees
with Rust's checked arithmetic, panicking with exit code 101 on overflow or
division by zero. No compiler bugs were found by these properties so far.
