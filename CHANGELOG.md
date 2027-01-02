# Changelog

This project follows [Semantic Versioning](https://semver.org/). Before 1.0,
minor versions may contain breaking changes.

## [Unreleased]

- Documentation: guides for every part of the language, a cookbook, a command
  reference and troubleshooting (docs/README.md, docs/guide/). The test suite runs
  their examples and compares what they print (D-129).
- The registry at trainlang.xyz scans every package when it is published and
  refuses one with clear signs of a token grabber or other malware. Milder
  findings, and what a package can do, are on its Security tab and in the `scan`
  field of the API (docs/FREIGHT.md).
- The website of the Depot (`scripts/depot_web.py`) is no longer in this
  repository (D-130). The reference registry server stays.

## [2.5.13] - 2027-01-01

- Avoid deep copies of eligible immutable arguments inside Train calls.
  Preserve value semantics, take a snapshot if subsequent arguments can
  write the source or the mutable receiver is not proven independent,
  and keep ownership at exported, native and asynchronous boundaries.
  Indirect function calls retain the owning thunk ABI.
- Add direct, indirect, generic, move, receiver alias and closure escape
  regression cases. No new syntax. Paired benchmarks: 11.1–13.3x faster
  targeted read-only vector calls, 13–24% lower whole-compiler frontend
  latency, and mixed to improved application performance. Exact hosted
  platform and safety gates remain required before publication.


## [2.5.12] - 2027-01-01

- Security: both compiler frontends reserve the Windows environment APIs
  used by the runtime, preventing user exports from shadowing them.
- Security: a path given to `trainself` on Linux and macOS could run a shell
  command (`$(..)` or backticks in a directory name). Paths are now quoted so
  that the shell does not read into them.
- Security: on Windows the tools no longer run a `clang.exe`, `curl.exe` or
  debugger that lies in the project directory.
- Security: a hostile package with thousands of small files or a deeply nested
  manifest could hang the client. Packages are limited to 4,096 files, and
  reading one with 1,000 files takes 0.09 s instead of 11 s.
- Security: a hostile README could tie up the registry website
  (`scripts/depot_web.py`); rendering now takes time in proportion to its
  length. Anyone who runs a registry should update both server files.
- Appending to a vector looks its slot up once instead of twice, and dropping
  a vector of boxed elements picks the kind of element once. Each live slot
  and hook is still read again on every callback; no ownership, overflow or
  bounds check is removed.
- Sorting records is 13–15% faster in the paired application benchmark and
  still trails checked Rust. Other runtime results are mixed.
- `train test` after a small edit is 1.3–3.0% faster with the native back end
  and unchanged with clang, measured against an identical control copy on
  four machines each (benches/results/train-2.5.12/paired-control). An
  earlier single run that showed an 11% loss did not repeat.
- Larger allocator slabs were tried and rejected: they kept 3.86 times as
  much peak memory in a stress test.
- CI runs the frontend tickets with an optimized Rust host compiler that
  keeps debug assertions and overflow checks.

## [2.5.11] - 2027-01-01

- Independently cache parsed module AST records with bounded structural
  validation, exact source fingerprints, and fresh whole-program semantic
  checking. Malformed records fall back to parsing. Checked-module and
  general LLVM object reuse are not implemented. The cache remains opt-in.
- Native scalar LLVM funnel shift lowering supports i32/i64 constant and
  dynamic amounts, including zero and full-width wrapping. Reuse this
  lowering in the portable grouped SHA-256 round schedule.
- Paired experimental warm check timings improved 23–33%, with small
  private edits 19–20% and large edits 13–17% faster. Native hash throughput
  improved 1.45–1.48×. Evidence and rejected experiments are retained in
  benches/incremental/cache-next-experiment.md.

## [2.5.10] - 2027-01-01

- Extend opt-in trusted Linux x86-64 positive whole-project incremental
  checks and release frontend IR to LLVM; replay bounded import graph hints
  only after exact fresh resolution and content/edge fingerprinting. Tests
  and external links are always run; no independent AST/object cache yet.
- Reuse decimal quotients and implement checked-semantics-preserving native
  full-width constant division by common positive decimal divisors.
- The Rust reference executable runtime now establishes a 64 MiB soft stack
  limit only when inherited unlimited, preserving explicit finite limits.
  Endless recursion remains a checked stack-overflow panic instead of
  exhausting memory; a Linux test explicitly launches with unlimited stack.
- Experimental paired results and negative evidence are documented in
  benches/incremental, benches/decimal and benches/decimal-reciprocal.
  Integrated native formatting improved 1.45–1.48×; all eight checked Rust
  LLVM comparisons passed both pinned cohorts. The opt-in warm cache gains
  come with mixed edited-project costs, including slower LLVM private edits;
  the default remains uncached. See BENCHMARKS.md for all wins and losses.
  Exact fixed-point, correctness and focused safety checks passed locally,
  and all hosted platform gates passed.

## [2.5.9] - 2027-01-01

- Group adjacent literal Unicode scalar pushes on the same bare owned String
  local into a bounded checked runtime operation; preserve all ownership,
  live-handle, capacity and range checks. Dynamic, borrowed, custom, debug
  and unsafe paths remain unchanged.
- Two exact native benchmark cohorts improved the UTF-8 workload
  2.87–2.94×. All eight LLVM workloads beat checked Rust in both cohorts.
  Whole-compiler generation has a small measured overhead; rejected
  scanner alternatives and all timing losses are retained in BENCHMARKS.md.
- Exact correction, bootstrap and hosted platform gates remain mandatory.

## [2.5.8] - 2027-01-01

- Optional compact name-first procedures, bounded grouped parameters, inferred
  mutable short bindings, and contextual checked Result propagation.
- Implemented independently within Train's own checked AST, with no new reserved
  identifiers and no change to the existing syntax or safety semantics.
- Inspector also supports name-first procedure and short binding name spans.
- Formatter, REPL, editor and Rust reference support; no general multi-return or
  named tuple syntax, and no claim of Odin compatibility.
- Release requires exact compiler bootstrap, platform verification, correctness,
  memory/race and performance gates.


## [2.5.7] - 2027-01-01

- Contextual syntax alternatives: C-family type-first declarations and
  named-local standalone postfix increment/decrement; TypeScript-style
  function signature returns; Python-inspired `def` and Go-style `func`.
  Also block-scoped mutable `var` and immutable `const`. Canonical `fn`,
  `let` and `let mut` remain available; no new reserved identifiers.
- Both frontends lower the alternatives to existing checked Train AST
  nodes. Preserve original minus expressions, type checking, ownership,
  checked arithmetic and bounds. Formatter and editor treatment updated.
- Inspector uses exact parser-recorded function and binding name spans for
  every alternate spelling. Unused-mutability advice matches the spelling;
  a `var` repair changes only the introductory token to `const`.
- Five equivalent programs emit byte-identical LLVM IR; safety and
  compatibility cases cover both self-hosted and reference compilers.
  Local exact compiler bootstraps and two independent performance cohorts
  passed; see BENCHMARKS.md. Hosted platform verification remains mandatory.

## [2.5.6] - 2027-01-01

- Native Linux x86-64: fold known constant local-exec TLS scalar addresses
  into FS-relative loads/stores; materialize all escaped, aggregate and
  dynamic pointers as before. All checked vector/string paths retain
  their handle/range checks and worker isolation.
- Buffered full-file reads within the existing source cap and complete
  executing-image SHA-256 with independent buffers and strict error checks.
  Cache-disabled argument-copy avoidance and allocation-free table lookup
  retain exact matching, diagnostics and fresh module resolution.
- Reuse the existing owned box for an exact whole-record replacement of
  eligible plain scalar-vector elements. Other layouts and ownership
  operations retain the old path. Explicitly reject shipping the separate
  scalar field-projection experiment: it showed no meaningful benefit.
- Rust reference: snapshot a deferred RHS read before target index side
  effects can change its source, and check RHS indexing before target
  indexing. Both debug/release paths agree with the self-hosted semantics.
- Additional checked TLS, cache, module resolution, record replacement and
  projection behavior regression tests. The experimental benchmark receipts
  retain runtime losses alongside allocation gains.

The integrated local correctness and performance evidence, including
focused repeats of noisy comparisons, is recorded in BENCHMARKS.md.

## [2.5.5] - 2027-01-01

### Compiler and developer tooling

- Add typed clang optimization levels, portable/native CPU tuning, thin/full
  LTO, and IR instrumentation PGO on verified supported hosts. Reject
  unsupported profile combinations and stale profile data.
- Improve checked native scaled addressing and direct-register scalar results;
  reuse the length of a proven fresh collection snapshot while retaining
  element checks and ownership behavior.
- Opt-in trusted local Linux x86-64 native incremental builds reuse successful
  checks, generated IR and exact native executable images; cache records use
  no-follow descriptor operations, atomic writes and corruption detection.
  Fresh builds remain the default. Tests always execute; explicit affected
  source selection falls back to all relevant tests when the graph is unknown.
- Add larger UTF-8, hash/search/pool, developer latency and pinned Blood
  comparisons with checked outputs and independently recorded metrics.
- Cancel only superseded PR runs, preserve separate release runs, and cache
  dependency downloads rather than compiled test results in CI.

## [2.5.4] - 2026-12-31

### Security

- Make build-directory cleanup refuse directory-link traversal and unlink
  links without touching their targets; preserve unexpected regular files
  at the build root. Cover the behavior with isolated regression fixtures.
- Use private unique directories for Depot staging and no-follow temporary
  cleanup; refuse redirected package directories and protect existing data.
- Reserve the platform C symbols used by the cleanup runtime in both
  compilers, preventing user exports from replacing runtime calls.

### Performance

- Fuse checked `String.byte` reads into one live-string lookup, unsigned
  bounds comparison and byte load, preserving the existing panic and
  borrowed ownership behaviour on both self-hosted back ends.
- Avoid deep-cloning eligible plain scalar-record vectors when a direct
  block-local source is proven dead after assignment or at the block tail.
  Nontrivial, aliased, foreign-layout and uncertain sources retain the
  existing copy path.
- Specialize checked `u8 as u64` widening in the Train-written compiler:
  the normal value is forwarded; the exceptional negative word retains
  the checked conversion's panic path.
- Allocate eligible three- or four-scalar-field record boxes from stable
  thread-local 16-cell slabs, reclaiming a slab when its last box is freed.
  Other box/Raw allocations remain unchanged. Detector mode uses individual
  allocations, and sparsely occupied slabs may increase memory usage.

## [2.5.3] - 2026-12-31

Checked performance optimizations. The same eight benchmark workloads
finished faster than checked Rust in two separate 20-run trials on the
reported shared Linux host; see BENCHMARKS.md for scope and limitations.

- The Train-written compiler emits longer static string-literal runs as
  immutable UTF-8 constants and copies them into an owned string in one
  operation, including embedded NULs and escapes. Interpolation remains ordered.
- Benchmarks include a literal-heavy workload and separate clang O1/O2
  profiles; O3 can be selected explicitly.

### Performance

- Optimize call-fed signed accumulator additions inside loops: a zero delta
  returns the existing value; nonzero deltas still use checked addition.
- Register string-cache cleanup once and report exit statistics only when
  requested through the environment, preserving explicit runtime reports.

- Use bounded stack storage for proven nonescaping literal-repeated bool and
  scalar-field struct arrays, preserving checked indexing and snapshot copies.
- Compress large uniform plain-word vectors with independent lazy materialization.
- Remove repeated checked range lookups only in conservatively proven scoped
  aggregate iteration; specialize pure selected unsigned arithmetic without
  making overflowing unselected paths observable.
- Add LLVM-only text inlining, bounded thread-local buffer reuse with cleanup
  and detector opt-out, scalar interpolation capacity hints, and paired decimal
  table formatting. Add opt-in, checksum-verifying manual release benchmark gate.

- Specialize checked full-width integer arithmetic and unsigned comparisons;
  scalar array writes retain bounds checks without the ownership-drop path.
- Fuse checked vector loads/stores and string-handle lookup with raw memory
  primitives; fast UTF-8 appends use existing capacity and decimal conversion
  writes two digits per iteration. Growth, range and freed-handle failures,
  unsigned extrema and existing ownership rules remain unchanged.
- Add regression cases for wide-integer overflow, scalar replacement and
  invalid/freed string handles.

- Reduce overhead in checked vector and array reads, writes and length lookups
  with shared low-level address calculations; preserve invalid-handle,
  freed-slot, bounds and ownership checks.
  The cold panic path uses shared platform primitives rather than compiler-
  specific Train symbols, preserving reference-compiler compatibility.
- Add regression cases for empty vectors, high-bit unsigned indexes and
  out-of-range replacement of owned elements.

## [2.5.2] - 2026-12-31

A performance and reliability patch with no language syntax or runtime ABI changes.

### Performance

- In the Train-written runtime, fill repeated plain-word arrays with bounded
  block copies and compare plain-word arrays with `memcmp`. Nested array
  equality remains recursive, and owned values still use copy/drop hooks.
- Integer formatting reserves once and writes the digits directly into the
  owned string buffer; signed and unsigned extrema retain their exact output.
- Multibyte Unicode appends reserve and look up the string buffer once per
  scalar.

### Tests

- Exercise the Train-written Depot client on Linux, Windows and macOS against
  a temporary loopback registry, including platform-variant packages, locked
  yanked versions, access control and corrupted archive rejection.
- Fail the self-hosted suite on worker memory leak reports; add a deliberate
  leak control and a signal-paced cancellation regression with owned values,
  closures and nested workers. Race detectors also discover modular cases.
- Compare equivalent Train and optimized Rust workloads in Linux CI, with
  matching checksums and both checked and ordinary Rust release profiles.

## [2.5.1] - 2026-12-27

Structs and unions cross to C by value, the last common gap in calling C libraries.

### Added

- C functions that take or return structs and unions by value can be imported, and
  `train bind` no longer leaves them out. With `trainself` the call needs clang.

### Fixed

- `trainc` on Windows failed to link a program with an import that no library has, even
  when the program never calls it.

## [2.5.0] - 2026-12-27

C libraries can be used as they are: pointers, C structs and unions, callbacks, functions
like `printf`, text from C, and `train bind` for whole headers. Three things
can need a change in existing code: hash values differ from run to run ("Security"), Windows
programs end lines with `\n` ("Changed"), and a parameter declared twice is an error ("Fixed").

### Added

- A function value that is an element or a result can be called without a `let`:
  `fs[0](1)`, `pick(3)(4)`.
- Pointers for C functions: `Ptr<T>`, in imports, exports and headers. Reading,
  writing and freeing need `unsafe`; `p.text()` copies a C string into a `String`,
  and `s.to_c()` makes one.
- `extern "C" struct` and `extern "C" union`: types with the memory layout of C, for use
  behind a `Ptr`.
- Callbacks: an import can take a C function pointer (`f: fn(i32) -> i32`), and the
  argument is the name of a `pub extern "C" fn`.
- C functions with variable arguments: `fn printf(format: str, ...) -> i32`.
- `train bind FILE.h` writes a carriage with the imports, structs, unions and enum constants of a
  C header.
- `pub unsafe extern "C" fn`: an import that other carriages can call.
- `unsafe fn` in an `impl` block without a trait.
- `Process.secret()`: a random number that stays the same while the program runs.

### Security

- Every hash of `railway.hash`, and so `railway.map` and `railway.set`, depends on a
  number chosen when the program runs. Before, whoever chose the keys could make them all
  collide. Hash values now differ from run to run; the order of a map does not.
- On Windows the file with registry tokens and the files that `train` passes to curl can
  be opened by the current user only.

### Changed

- On Windows `say`, panics and the Train-written tools end lines with `\n`, not `\r\n`, and a byte 10
  in a program's output stays one byte. A script that expects `\r\n` must be changed.

### Fixed

- On Windows `train run` passes every argument on as it is; it refused those with `"`, `%` or
  a line break, and so did `train bind` with options for clang. `train debug` no longer lets cmd.exe change the arguments.
- A function that declares a parameter twice is an error (T0025). Both compilers used the last one.
- `trainlsp` completes names in a file with syntax errors on other lines.
- `trainself` accepted an enum that declares a variant twice. It is T0025 now, and so is a
  field declared twice (it was T0038), as in `trainc`.
- `trainlsp` asks the editor to report files that change on disk, and checks the open
  files again when one does.
- On Windows the tools take arguments and paths in any script, such as `größe` or `日本`.
- `?` on a value that is no `Result`, or in a function that returns none, is one
  clear error (T0021) instead of up to five that named `@ok` and `@err`.
- The names in a pattern that does not fit are not reported as unknown too.
- `trainself` accepted `f32` literals that round to infinity, at the exact edge of the
  range, and took a literal just above half the smallest `f64` for one above it.
- The Train-written tools report the system's reason for a failed read or
  write (a full disk was "Permission denied", a long name "No such file").
- `train add` keeps a `dependencies` table that is written on one line on one line.
- A stack overflow is a panic, also in a task: what was printed appears, then
  `stack overflow`, and the exit status is 101. It was a segmentation fault that lost the output.
- A program that recurses without end no longer takes all memory when an installed
  `train` starts it. The launchers lift the stack limit for the tools, and
  programs inherited that; they get 1 GiB now.

## [2.4.0] - 2026-12-25

Libraries that other languages can load, and the list of known issues worked
through. Two results change: see "Changed" before upgrading.

### Added

- **Libraries for other languages** (D-113): `pub extern "C" fn` exports a
  function under its C name, and `train assemble --lib` builds
  `src/lib.carriage` as a `.so`, `.dylib` or `.dll` with a C header. The
  compilers do the same with `trainc --emit lib [--header FILE]` and
  `trainself --shared [--header FILE]`. Numbers and `bool` can cross; text
  cannot yet.
- `trainlsp` finds the packages of a project through `freight.lock` and checks
  projects that are libraries.
- CI: the Train-written toolchain on Linux arm64.

### Changed

- **A float in an enum payload compares as a number** (D-114): `E.A(0.0) ==
  E.A(-0.0)` is true and a NaN payload differs from itself. Both were the other way round.
- **Parts of an expression keep the value they had when they were evaluated**, from
  left to right (D-114). `f(n, { n = 5; 1 })` passed the new `n` in programs
  built by `trainc`.
- `--backend native` is refused where glibc's loader is missing (musl), instead of
  making a program that cannot start.

### Fixed

- Programs built by `trainc` on Windows have a stack of 8 MiB, as on Linux, not 1 MiB.
- **Use of freed memory in programs built by `trainself`**, when one part of an
  expression replaced a `String` or `Vec` that an earlier part had read, or that an
  assignment was about to write to. Reads ended in a panic; a write could be lost.
- A private field could be written through a path (`a.b.c = x`, `v[0].f = x`) in
  programs checked by `trainself`. It is T0033 now, as in `trainc`.
- Lines that two tasks print with `say` no longer mix, and short writes are finished.
- `trainself`: comments inside a `board` path; the message for `::`.
- The Train-written `train` shows names and paths that are not ASCII (not yet on
  Windows).
- The panic for a `Vec` index out of bounds names the length in programs built by
  `trainc` too.
- `train assemble --lib` explains that a package name cannot start with a digit.
- `scripts/depot_server.py`: a client whose upload is refused receives the reason
  instead of a broken connection.

## [2.3.0] - 2026-12-25

Generic collections, a language server with completion and rename, an
optimising native back end, and single files that run without a project.

### Added

- **Run a source file directly** (D-112): `train run FILE.train [ARGS...]`, or
  `train FILE.train`, needs no project and leaves no executable behind. A file
  may start with `#!/usr/bin/env train`.
- `train run` passes arguments to the program: `train run a b`, or
  `train run -- --flag`. They were ignored before. `train debug` accepts `--`.
- **Bounds on the parameters of an inherent `impl` block** (D-105):
  `impl<K: Key, V> Map<K, V> { ... }`. A type may have several blocks with
  different bounds.
- **Traits for `String`** (D-106): `impl Trait for String`.
- **Railway collections** (D-107): `railway.map` (hash map), `railway.set`,
  `railway.deque`, `railway.order` (stable merge sort, search, least and
  greatest for any ordered type), `railway.hash` and `railway.random`
  (repeatable numbers, not for secrets).
- `railway.text`: `find`, `find_from`, `contains`, `starts_with`, `ends_with`,
  `split`, `lines`, `replace`, `trim`, `chars`, `from_chars`, `char_count`,
  `reverse`, `lower_ascii`, `upper_ascii` and `to_i64`.
- **Language server** (`trainlsp`, D-109): completion, find references,
  document highlights, rename, signature help, semantic tokens and workspace
  symbols, and go to definition for types, fields, variants, parameters and
  carriages. A rename is refused unless the renamed program checks and every
  name still means the same.
- **A package can name the system libraries it needs** (D-110):
  `native { m: "lib:m" }`, or `lib.windows:NAME`, `lib.macos:NAME` and
  `lib.linux:NAME` for one platform.
- `--no-core` and `--unstable-raw` in `train` (both tools), as in the compilers.
- `scripts/trainself_suite.py` runs the programs of `tests/` with an installed
  `trainself`, per back end, also under Valgrind, without Rust.
- `scripts/differential_fuzz.py` writes random valid programs and compares both
  back ends of the Train-written compiler with each other and with `trainc`.
- `scripts/perf_check.py` counts the instructions that shortened benchmarks and
  the compiler execute, and fails when one grows by more than 5%.
- CI: the Linux workflow of the Train-written toolchain (`toolchain-linux.yml`):
  bootstrap without Rust, reproducibility, both back ends plain and under
  Valgrind, a rebuild without clang, parity and performance. A release needs
  all of it.
- `scripts/test_parallel.sh` runs the test programs of the workspace side by
  side, and the parity test runs its cases on several threads.

### Changed

- **The native back end optimises** (D-108): constant and copy propagation,
  removal of unread results, checked arithmetic in registers, panics out of
  the main path and deeper in-place generation of small functions. All
  overflow, bounds and division checks stay.
- The Train-written runtime indexes, fills, copies and frees arrays and Vecs of
  plain words faster.
- `benches/run.py --trainself EXE` also measures the Train-written compiler, and
  reports CPU cycles and executable sizes.
- `railway.vec.sorted` is a merge sort instead of an insertion sort.
- The Train-written compiler names functions and types `module.name` in LLVM
  IR and in debugger frames, where it used `module__name` (D-104).

### Fixed

- The Train-written `train` quotes paths and arguments so that a Unix shell
  takes them literally. A project path or a `train debug` argument with `$` or a
  backquote was expanded by the shell.

- The Train-written `train` on Windows says that a missing file cannot be found,
  not its path.

The Train-written compiler (D-104):

- A `let` in a method no longer hides a function or a boarded carriage of the
  same name in the later methods of its `impl` or trait. In a carriage such a
  program was refused with "cannot find function".
- **A wrong function could be called.** Where a carriage had a function and a
  local closure of the same name, a call used the function.
- Types, functions and private structs of the entry file were visible inside
  boarded carriages, and could replace the prelude's `Option` there.
- Names in different modules could collide (`a.b` with `a_b`, a generic
  instance with a function named like it), and so could traits of one name in
  two modules: valid programs were refused and some invalid ones accepted.
- `T: module.Trait` was not parsed.
- A type parameter was taken for a type of the same name in a carriage.
- `x.field = Option.None` and `v[i] = Vec.new()` were refused with T0099.
- **Valid programs were refused with T0099, or crashed the compiler**, where
  `Option.None`, `Vec.new()` or a list took its type from a method's parameter,
  a returning branch or arm, `?` on a `Result` holding a Vec or array, or
  `Vec.from([Option.None, ...])`. In some of them two instances of one generic
  type were mixed up; clang refused the result, the native back end did not
  notice.
- A later `match` arm takes its expected type from the first, as in `trainc`.
- **Programs of the native back end used outdated C library functions**: glibc's
  first `realpath`, `posix_spawn`, `regexec` and condition variables instead
  of the current ones (D-111).
- **A `str` passed to a C function was never freed.** C functions now borrow it.
- `Vec.from` was refused (T0099) for an array that is not written as a literal.
- T0080 now marks the whole moved place, and T0025 and the order of
  diagnostics match `trainc`.

Both compilers: a struct literal inside a block in the head of an `if`, `while`,
`for` or `match` was taken for the start of the body.

The Rust compiler: a float in a stored String (`let s: String = "{x}"`) had six
digits at most and showed NaN as `-nan`; it now reads as `say` prints it.

The Rust compiler: a call `module.f()` ignored the expected type when
inferring type arguments, so `let m: map.Map<u8, u8> = map.new();` was T0070.

## [2.2.0] - 2026-12-22

Packages that call the system can now be written for Windows as well as Linux
and macOS.

### Added

- **Platform variants of a carriage** (D-101). `NAME.windows.carriage`,
  `NAME.macos.carriage` or `NAME.linux.carriage` beside `NAME.carriage` is
  loaded in its place when building for that platform, in projects and in
  packages (`src/lib.windows.carriage`). `trainc --target` and the new
  `trainself --platform windows|macos|linux` choose the platform.
- **Windows executables are linked with `ws2_32`** (D-102), so a package can
  import socket functions.
- `train --color auto` (the default) in the Train-written tool colours
  diagnostics when they go to a terminal and `NO_COLOR` is not set, as the
  Rust tool does. Not on Windows, where it stays `never`.
- `train help` of the Train-written tool lists `--backend`.

### Fixed

- **Two carriages can import the same C function** when built by the
  Train-written compiler (D-103). It reported T0025 "defined more than once";
  `trainc` always accepted it.
- **A method parameter named like a boarded carriage** no longer hides the
  carriage in the other methods of the same `impl` (Train-written compiler).
- **Registry server on a file system that ignores case** (Windows): a
  package name differing from an existing one only in case was taken for
  that package instead of being refused as too close. This failed the
  Windows CI job of 2.1.0.

### Tests

- `tests/packages-smoke` uses the Depot's system packages (files,
  environment, processes, sockets, HTTPS, a `wss://` connection); the release
  workflow runs it on Linux, Windows and macOS after installing the archive.
  It passed on `ubuntu-24.04`, `windows-latest`, `macos-15-intel` and
  `macos-latest` (arm64).

## [2.1.0] - 2026-12-22

The Depot registry is finished: accounts, a website, search, yanking and
shared ownership. The hosted registry at https://trainlang.xyz/depot/ runs
this version.

### Breaking

- **Registry tokens belong to accounts.** `POST /depot/api/v1/tokens` with
  only a label is refused. Create an account and a token on the registry's
  website, or send `account` and `password` with the request. `train login`
  and `train publish` work as before, also from a 2.0.0 toolchain. The hosted
  registry held no packages and no tokens when this changed.

### Added

- **Registry website** (`scripts/depot_web.py`): a front page, search, a page
  per package with its README, versions, dependencies, files with a source
  view, owners, download counts and checksums, a page per publisher, account
  pages (sign up, sign in, tokens, password) and a publishing guide.
- **Accounts and tokens** in the registry server: passwords stored as scrypt
  hashes, any number of tokens per account, optional expiry, revocation,
  sign-in rate limits.
- **`train add <name>[@<version>]`** writes a registry dependency into
  `manifest.freight`. **`train search <words>`** searches the registry.
  **`train yank <version> [--undo]`** withdraws or restores a version.
  **`train owner [add|remove <account>]`** lists and changes a package's
  owners. **`train logout`** forgets the stored token. All of them are in
  both `train` tools with the same output (`depot_commands_like_the_rust_tool`).
- **Package metadata.** `manifest.freight` accepts `description`,
  `repository`, `homepage` and `keywords`; the registry checks and shows them.
  `train publish` sends `README.md` when the project has one.
- **`String.byte(i)`** returns one byte of a string as a `u8` (core library,
  written in Train; panics with `byte index out of bounds`). Before it, a
  program could read a string only by comparing one-character slices, which
  panics inside a character that is not ASCII.
- **Yanked versions.** The index marks them; a build that does not pin a
  yanked version no longer chooses it.
- Registry API: `GET /search`, `GET /stats`, `GET /<name>`, README, yank and
  owner endpoints (docs/FREIGHT.md). Download counts per version.
- Operator commands (`depot_server.py admin ...`): reset a password, disable
  an account, take a version or a package down.
- `DEPOT_CLIENT_IP_HEADER` makes rate limits use the address a trusted
  reverse proxy reports.

### Changed

- **A library can test itself.** A project with `src/lib.carriage` is a
  package to its own tickets and programs, so `tests/*.ticket` can
  `board` the library by its name. Before, `train test` in a library looked
  for `src/<name>.carriage` and rejected the ticket. Both `train` tools
  (`a_library_is_a_package_to_its_own_tickets_and_programs`).
- The registry refuses a manifest that sets a key twice, a package name that
  differs from an existing one only in letter case or `-`/`_`, path
  dependencies, native inputs and malformed dependency requirements.
- Registry writes also take a file lock on Unix, so the operator commands can
  run beside the server.
- A package that uses the new manifest keys needs a 2.1.0 toolchain; 2.0.0
  rejects them as unknown keys.

## [2.0.0] "Autonomous Locomotive" - 2026-12-22

The self-hosting release. On Linux x86-64 the whole toolchain is written in
Train and installs and runs with no Rust; on macOS (arm64 and x86-64) the
Train-written toolchain is verified on CI runners, the Rust tools are not
supported there. On Windows x86-64 the Train-written toolchain is verified on a
CI runner with MSVC-target clang and with llvm-mingw (D-098). Not verified
for this release: Linux arm64 on hardware (qemu-user only), Windows arm64,
and a real debugger on Windows. See KNOWN_ISSUES.md.

### Breaking

- The compiler version is 2.0.0. The core library and Railway are 2.0.0 and
  declare `compiler = "2"`; a custom `--core` or Railway copy that declares
  `compiler = "1"` is refused until its manifest is updated.
- `String.slice` is core library code (D-095): a custom `--core` library must
  supply it.

### Removed

- The self-hosted C backend and its seed (D-089). Removed
  `selfhost/src/emit.carriage`, `compile.train`, `compile_paths.train`,
  `selfhost/seed/compile_paths.c`, `scripts/selfhost_bootstrap.py`,
  `selfhost/runtime/checked.h`, `selfhost/runtime/strvec.h` and
  `crates/locomotive/tests/selfhost_fixed_point.rs`. The compiler bootstraps
  from the IR seeds with clang only (`scripts/trainself_bootstrap.py`). Tests
  that used the C backend as a vehicle now run through the LLVM drivers
  (`crates/locomotive/tests/support/llvm_backend.rs`); `selfhost_llvm_fixed_point`
  and `selfhost_trainself` cover the fixed point and the seed rebuild.
  `selfhost/src/prelude.carriage` and the C input shims `selfhost/runtime/input.c`
  and `files.c` stay for the stdin front-end test drivers. Older entries below
  that name the removed files and the C backend are records of what was true
  when they were written (since retired, D-089).

### Added

- Release archives of the Train-written toolchain for Linux x86-64, Windows
  x86-64 and macOS arm64/x86-64 (`scripts/package_selfhost.py`, workflow
  `release.yml`): each holds the tools, the runtime IR, Railway, the core
  library and an `install.sh`/`install.cmd`.
- Windows x86-64: the Train-written toolchain installs and runs without Rust
  (`scripts\install.ps1`; LLVM for Windows or llvm-mingw; `-Rust` keeps the
  previous install). New `scripts/trainself_tool_check.py`,
  `trainself_bootstrap.py --wine`, workflow `platforms-windows.yml` (D-098).
  `train`/`trainself` report `clang not found`, prefer `clang` on `PATH` over
  the default LLVM path, and accept verbatim paths.
- macOS (arm64 and x86-64): `scripts/install.sh` installs the Train-written
  toolchain with Apple clang and python3, no Rust (D-097). New
  `selfhost/rt/platform_macos.ll`, `fs_macos.ll`,
  `scripts/trainself_macos_check.sh` and the macOS workflow (`macos-latest`,
  `macos-15-intel`): 36 + 149 checks pass on both. `--backend native` is
  refused there. `install.sh --modify-path` writes `~/.zprofile` on macOS
  with zsh.
- Core library code: `pub fn`s and `impl String` blocks in `core/` are
  compiled into every program by `trainc` and `trainself` (D-095,
  specification 9.7). Core-only primitives `Raw.panic`, `Raw.string_addr`
  and `Raw.string_from`. Diagnostics `T0091`, `T0092`, `T0093`.
  `scripts/embed_core.py` generates the copy of the core library embedded in
  `trainself`.
- Raw storage primitives `Raw.alloc`, `Raw.free`, `Raw.read8`, `Raw.write8`,
  `Raw.read64`, `Raw.write64`, `Raw.copy` over `u64` addresses, in `trainc`
  and `trainself`. Reserved for the core library (`T0090`); `--unstable-raw`
  enables them elsewhere; always inside `unsafe` (D-093, RFC 0004,
  specification 9.5).
- `--no-core` in `trainc` and `trainself`: compile without the core prelude.
  Uses of `Option`/`Result` that a carriage does not declare are `T0091`
  (specification 9.6).
- `tests/modes/<switch>/` and `crates/locomotive/tests/modes.rs` for cases
  that need a compiler switch.

- `scripts/trainself_cross_check.sh` and the ignored `selfhost_cross` tests:
  `trainself` on Linux arm64 under qemu-user, on Windows GNU
  (`x86_64-w64-mingw32`) under Wine, and compiled to macOS objects (D-092).

- `trainself --backend native` (Linux x86-64, glibc; D-091): a back end
  written in Train (`selfhost/src/native.carriage`) that turns the merged IR
  into a dynamically linked ELF executable without clang, an assembler or a
  linker. It refuses `-g`, non-`.ll` `--link` inputs and other platforms. New
  runtime shims `loco_num_*`, `loco_text_exec` (`cli.ll`) and `tr_make_exec`
  (platform files). New tests `selfhost_native`; `selfhost_train_tool` accepts
  `TRAIN_TOOL_BACKEND=native`.

### Fixed

- The C runtime kept its per-thread buffer index allocated after a thread or
  the program finished (8 KiB reported by Valgrind as lost or still
  reachable); it is freed when the outermost frame returns with nothing live.
- The Train-written `train test` keeps the time limit itself on every
  platform instead of calling the `timeout` command on Linux, whose exit
  status for a killed program differs between implementations; a ticket
  ended by a signal reads `exited with a signal`, as in the Rust tool.
- Three stale checker tickets in `selfhost/tests/check.ticket` (arrays and
  floats are accepted since D-068/D-069; `slice` is core library code).
- `trainc` passed a `&mut self` receiver as a copy; it now passes the place.
- The C runtime's allocation pacing let a caller's loop never collect when a
  callee's sweep reset the counter; pacing is now per frame.
- `trainself` reported T0020 for a function named as a value in a boarded
  carriage.
- `selfhost/rt/fs_unix.ll` used the x86-64 value of `O_NOFOLLOW` (0x20000,
  which is `O_LARGEFILE` on arm64), so private file opens followed symbolic
  links on Linux arm64. The flag is now chosen at run time.

### Changed

- `String.slice` is core library code (D-095). A custom `--core` library must
  supply it, and `--no-core` programs have no `String.slice`.
  `selfhost/src/modules.carriage` is split into `scopes.carriage` (the
  resolver) and a thin `modules.carriage`.
- `scripts/install.sh` installs the Train-written toolchain by default, with
  no Rust (Linux x86-64; D-096). `--rust` gives the previous install;
  `--from-trainself EXE` installs without clang. `trainself_bootstrap.py`
  gains `--from-trainself`. The Train-written `train` has `--backend
  clang|native` and `TRAIN_BACKEND`, and builds natively when clang is missing
  on Linux x86-64. New test `selfhost_install`.

- `trainself --backend native` allocates registers (D-094): a rehearsal walk
  records where values are read and written, scalar `alloca`s that are only
  loaded and stored become values, a linear scan gives values registers
  (callee-saved ones across calls), compare-and-branch is fused, callees with
  branches of up to 32 lines are generated in place, and aggregates are read
  in place instead of copied. Measured in CPU cycles: a `Vec` loop 4.5 times
  clang -O1 (was 61), the compiler's native self-build 3.4 times (was 29);
  `trainself` built natively 3485144 bytes (was 10157528). The back end
  itself is about 1.5 times slower. New case `run-pass/register_pressure`.

- `trainself`: integer literals up to 2^128 - 1 lex as in trainc and are
  rejected by the checker (T0027/T0067/T0065). T0087 names generic instances
  (`main.f<T>`) and trait default copies (`main.S.d`) as trainc does, with
  trainc's closure ids, nested carriage names (`rail.yard`) and spans starting
  at `pub`. `module.Type { .. }` now uses up an expression id as in trainc.

- Self-hosted: `trainself -g` names functions like trainc (type-qualified
  methods, generic instance arguments, Railway modules) and scopes each to its
  own source file; `train assemble`/`depart` of the Train-written tool now
  include debug information in debug builds (`-O0 -g`), like the Rust tool
  (D-090).

- `trainlsp`: hover in `track` groups and definitions of handles declared in
  loops match Signal, and analyses are cached between edits (D-077 addendum
  2). Signal fixes: hover on a track task shows its result type, and
  definitions find `let`s in trailing blocks.

- `trainlsp` publishes resolver and checker diagnostics for the file they
  belong to (sorted as trainc prints them, with `help:` lines), reads the core
  prelude and Railway from disk like `trainself` and publishes the prelude
  file, and answers hover (floats, arrays, generics, `()`, closure calls,
  places, `?`, `for`/`iter`, tasks) and definition (generic calls, captures,
  aliases, trait impls) as Signal does. `selfhost_lsp` now compares the
  servers message for message. Signal: go to definition works for calls of
  generic functions and methods, and for aliased locals returns the
  declaration. The checker offers `check_program_shown` (type text per
  expression) for the language server.

- Self-host diagnostic parity (D-088): T0087 task-handle checks follow
  trainc's control-flow graph, with the same reasons, closure names, spans and
  help. `trainself` lists the available Railway modules and the Railway
  directory for an unknown module, and links the fs runtime. Code-generation
  T0099 rejections are located and rendered like other diagnostics in
  `trainself` and the `train` tool (JSON `file` is set). The stdin tools and
  `lsp_front` sort diagnostics by (module, start). Many self-hosted messages
  now match trainc (if/else types, T0064 `self` outside `impl`, built-in
  arity, `Vec`/`String` associated functions, enum variant arguments,
  block-scoped shadowing of carriage names, T0039 for unknown methods). The
  `selfhost_diagnostics` allow-list is empty. trainc now names the expected
  keyword (``expected `let` ``) instead of printing an empty name.

- Runtime inlining (D-087): `trainself`, the Train-written `train` tool and
  the bootstrap merge a program's LLVM IR with the runtime IR (`rt.ll`,
  `arith.ll`, `mem.ll`, `exit.ll`, the platform file and `--link` `.ll`
  files) into one module before running clang (`selfhost/src/irlink.carriage`).
  Checked arithmetic, casts and small runtime helpers are inlined. Measured on
  Linux x86-64 (2026-12-21, machine shared with other builds): the compiler
  takes about 5.5 s on its own source instead of about 16 s, and the
  `benches/` programs run 3 to 5 times faster. Panic messages, exit codes and
  checks are unchanged. New `trainself --keep-ir`. Only clang is needed (no
  llvm-link, lld or LTO). 60 new `tests/run-fail/width_*` cases cover
  overflow, division, remainder, negation and cast panics per integer width.

- Self-hosted debug information (D-086): `trainself -g` emits LLVM debug
  metadata (DWARF on Linux/macOS, CodeView on Windows) with line tables for
  every module, functions, and primitive scalar locals and parameters; `-g`
  reaches clang. Output without `-g` is unchanged. The Train-written `train`
  tool has `debug` (Conductor), with the Rust command's messages and exit
  codes; its builds are `-O0 -g`. Verified with llvm-dwarfdump and gdb on
  Linux; Windows and macOS output is untested.

- Self-hosted diagnostics (D-084): `trainself` prints diagnostics in
  `trainc`'s plain format on standard error (`error [CODE]: message`,
  `--> path:line:col`, context lines, gutter, carets, label, notes, help);
  `selfhost/src/report.carriage` ports `train-diagnostics`' professional style
  without colour. The self-hosted lexer, parser, loader, resolver and checker
  carry trainc's messages, labels, notes, help and spans. The Train-written
  `train` tool draws compiler diagnostics like the Rust tool (themed and
  professional), and its `--message-format json` objects carry `label` and
  `notes`. New test `selfhost_diagnostics.rs` compares full stderr and exit
  status of `trainself --check` with `trainc --check --style professional
  --color never` on every compile-fail case: 156 of 163 byte-identical, 7
  allow-listed with reasons (superseded: every case is byte-identical and the
  allow-list is empty, D-088). Fixed: `registry.carriage` stored an interpolated
  string without a `String` type (T0031).
- `trainfmt` (D-085) formats a project or directories: with no arguments it
  formats the project's `src/` and `tests/` like `train fmt` (same walk,
  messages, exit codes, non-UTF-8 and size-limit handling); a directory
  argument is walked for `.train`, `.carriage` and `.ticket` files. The walk,
  format loop and project lookup are shared with the `train` tool
  (`fmtrun.carriage`, `project.carriage`). Rail accepts integer literals up to
  `u128::MAX` as `train fmt` does. `trainfmt` is built with `fs.ll` and the
  platform fs file as well as `io.ll` and `cli.ll`.

- Self-hosted compiler (D-083): `f32`/`f64` parameters and results in
  `unsafe extern "C" fn` (LLVM backend; passed as C `float`/`double`).
  `==`/`!=` on arrays of structs, enums, floats and nested arrays, alone and
  inside struct fields and enum payloads, with trainc's float rules; this
  fixes a wrong result for a struct holding an array of structs. A `spawn`
  handle used in a local closure is analysed as trainc does. T0031 for an
  interpolated string without an expected `String` type; arguments of a call
  to an unknown function are checked. The slice bound panic reads `slice out
  of bounds`, as in trainc.
- Self-hosted parser (D-083): error recovery is a port of train-parser's (a
  syntax error abandons the statement or item and parsing resumes at the same
  token), so syntax-error code lists match. T0012 and T0011 for "expected an
  item/expression/pattern" are T0010. `x as T < y` and `Option<u8>= v` parse.
  A duplicate parameter of a closure value is reported by the parser. A local
  named like a boarded carriage no longer hides it in other functions of the
  file. Parity is 240 of 240 cases.
- `trainlint` and the Train-written `train lint`/`train repair` handle tasks,
  `track`, `cancel`, signals and boolean-literal comparisons inside string
  interpolations exactly like the Rust linter; no repository file is
  unsupported.
- Self-hosted compiler: methods with their own type parameters (`fn map<U>(&self,
  f: fn(i64) -> U) -> U`, `impl<T> Box<T> { fn with<U>(self, u: U) -> Pair<T, U> }`),
  with trait bounds and inference from arguments and the expected type,
  monomorphised per instance in the LLVM backend (D-080). Method bodies of
  generic impls are re-checked per instance (T0071 for polymorphic recursion).
  `pub` is enforced on methods across carriages (T0033), and `Type.assoc()`
  works inside the type's own carriage. Only `[pub] fn` is accepted in `impl`
  and trait bodies (T0010, as trainc). `run-pass/generic_methods` matches
  trainc; parity is 199 of 199 cases with none unsupported.
- The Train-written `train` tool has `doc` (Manual, byte-identical pages),
  `speedtest` (Speedometer), `repl` (Platform), `login`, `publish` to the
  network registry and fetching Depot packages on resolve, with sha256 and
  archive-safety checks, using the system `curl` (D-081). New runtime services
  in `selfhost/rt/fs*.ll`: monotonic clock, `posix_spawn`-based process runs on
  Unix, private files and directories, a terminal check for standard input,
  raw standard output bytes. `train debug` remains Rust-only.
- Self-hosted compiler: first-class function values are complete (D-079).
  `fn(...) -> R` values can be stored in `Vec`s, arrays, struct fields and enum
  payloads (generic ones included), and take their type from context in
  `if`/`match` branches, returns, later elements and generic arguments.
  Environment blocks are reference-counted and freed with their captured
  copies, so closure programs are leak-free under `TRAIN_STATS`. The Train
  parser lowers `let f = |x| ...;` exactly as trainc does (parameter types per
  call, unused bodies unchecked, T0084 rules). `trainlint` handles files with
  closure statements. `run-pass/closures_first_class` and
  `run-pass/closures_generic` now match trainc.
- Self-hosted parser: a statement that already reported an error no longer
  also reports a missing `;`, and the rest of it is skipped as trainc does.
- Self-hosted LLVM backend: assigning `Option.None` (any generic enum value
  without payload) to an existing local compiles.
- The Train-written `train` tool gains `fmt` (`--check`), `lint`, `repair`
  (`--dry-run`), `--message-format json`, `--no-railway` and a working
  `--core` (D-078). It finds and version-checks the core library and Railway
  on disk exactly as `trainself` does; the tool no longer uses the embedded
  prelude. `fmt`, `lint` and `repair` output, exit codes and resulting files
  match the Rust tool. New `selfhost/src/render.carriage` ports the Rust
  diagnostic renderers (human snippets and JSON).
- Self-hosted parity after the merges of D-068 to D-077 (2026-12-20, Linux
  x86-64, clang 23): 165 match, 0 mismatch, 3 unsupported of 168 cases
  (`run-pass/generic_methods`, `closures_first_class` and `closures_generic`
  are the unsupported ones). `selfhost_llvm` passes 457 programs with none
  rejected, including floats, casts and tasks on pthreads; the pthread half of
  the task runtime, float printing, `fs_unix.ll` and the Train-written `train`
  tool ran on Linux for the first time. macOS and Linux arm64 remain unrun.
- Formatter in Train (D-073). `selfhost/src/fmt.carriage` is a port of Rail
  and `selfhost/src/trainfmt.train` a command line built by `trainself`:
  `trainfmt [--check] [--quiet] FILE...` and `trainfmt --out OUT FILE`. Its
  output is byte-identical to `train fmt` on every Train file in the
  repository, including the refusal of files that do not lex. New shims in
  `cli.ll` and the platform files (`loco_wfile_*`, `loco_exit`,
  `loco_stdout_to_stderr`); `trainself_bootstrap.py --install` builds
  `trainfmt` too. Test: `selfhost_fmt`.
- The no-C LLVM path is validated on Linux x86-64 (D-075): the IR seeds
  bootstrap with clang alone and reproduce, `trainself` builds the parity
  run cases correctly, and the Rust tests for it pass. New
  `scripts/trainself_linux_check.sh`. Details in docs/PLATFORMS.md.
- The linter in Train (D-074): `selfhost/src/lint.carriage` ports
  `crates/train-lint` (rules L0001 to L0005, with fixes) and
  `selfhost/src/trainlint.train` is its command line, built by `trainself`
  (`python scripts/trainself_bootstrap.py --install DIR` now installs it too).
  The `selfhost_lint` test requires diagnostics identical to `train_lint` on
  every `.train` and `.carriage` file of the repository that both front ends
  accept; files using tasks, `track` or closure statements are reported as
  unsupported instead.
- The project tool in Train (D-072): `selfhost/src/train.train` is a port of
  `crates/train-cli` built by `trainself` (`scripts/trainself_bootstrap.py
  --install DIR` builds it as `DIR/train`). It reads `manifest.freight`
  (same messages as the Rust reader), resolves path and Depot dependencies,
  writes `freight.lock` byte-identically (SHA-256 included), compiles in
  process with the Train-written compiler and links with clang, and offers
  `new`, `init`, `inspect`, `assemble`, `depart`, `test`, `clean`,
  `publish --local`, `version` and `help`. New LLVM IR services
  `selfhost/rt/fs.ll` (files, directories, environment, SHA-256, redirected
  output, process with timeout) and `fs_windows.ll` / `fs_unix.ll`. Left in Rust: `fmt`, `lint`, `repair`, `repl`, `doc`,
  `speedtest`, `debug`, `login`, the HTTP registry client, JSON messages
  (`trainfmt` and `trainlint` are separate commands, not `train` subcommands).
  Test: `crates/train-cli/tests/selfhost_train_tool.rs`.
- `trainlsp`, the language server written in Train (D-077), built by `trainself`
  (`scripts/trainself_bootstrap.py --install DIR` installs it). It answers
  initialize, document sync, diagnostics, hover, definition, document symbols
  and formatting (Rail ported to Train) like Signal, from the Train-written
  front end in process. The loader reads open editor buffers before files on
  disk (`loader.load_with`); `io.ll` gained `loco_stdout_binary` and
  `loco_flush`. `selfhost_lsp` drives both servers on scripted sessions.

- `trainself` reads the core prelude from `core/` and checks the `core.toml`
  and `railway.toml` manifests like trainc (D-076). It finds both libraries by
  `--core`/`--railway`, `TRAIN_CORE`/`TRAIN_RAILWAY`, then beside the
  executable or in `../lib/train/`, reports T0089 as trainc does, and gains
  `--core DIR` and `--no-railway`. Every diagnostic is printed trainc-style
  with its file and `line:column`, files ordered as
  trainc orders them; the checker and resolver now know which carriage each
  diagnostic belongs to. `trainself_bootstrap.py --install` installs `core/`
  too. Tested by `selfhost_libraries`.
- Tasks, async functions and signals in the Train-written compiler (D-071).
  `track`, `spawn`, `await`, `cancel`, `cancelled()`, `emit`/`listen` and
  `async fn` workers compile through the LLVM path with trainc's diagnostics
  (T0084, T0085, T0086, T0087 handle analysis on the syntax tree, T0025,
  T0021). The task runtime is Train (`task_*` in `selfhost/rt/rt.carriage`)
  over OS threads (Win32 in `platform_windows.ll`, pthreads in
  `platform_unix.ll`): no C. The runtime state is thread-local, so
  each task has its own string, vector and box tables; the cancel flags and the
  signal queue sit behind one lock. Panics from tasks print one whole message.
  Workers and signals over `f32`/`f64` work together with D-068. New
  tests: `tests/run-pass` and `run-fail` task programs, 20 `compile-fail`
  `task_*` cases, `selfhost_llvm` task groups and a repeated stress test.
- Self-hosted loader: dependency packages (D-070). `trainself --package
  NAME=DIR` makes `board NAME;` read `DIR/src/lib.carriage` and `board
  NAME.a.b;` read `DIR/src/a/b.carriage`, with trainc's T0032 message for a
  missing carriage. `trainself` does not read `manifest.freight` yet.
- `trainself --check` reports diagnostics without writing anything. The
  parity scoreboard (`tests/parity.rs`) now runs through `trainself` built
  from the IR seeds.
- Self-hosted compiler: `f32` and `f64`, float literals, arithmetic,
  comparisons, shortest-form printing and `as` casts between integers, floats,
  `char` and `bool` through `trainself`, matching `trainc` (D-068). A float is
  its bit pattern in the 64-bit word; printing is a Train routine in the runtime
  over libc `snprintf`/`strtod` reached from LLVM IR. Cast range panics now name
  the target type and negation has its own overflow message, which fixes the
  `cast_overflow` and `negate_overflow` parity cases. The lexer reports T0004
  for malformed or too large float literals. `railway.math` now compiles. The
  C backend still rejects floats with T0099. `trainself_bootstrap.py` iterates
  to a fixed point.
- Self-hosted compiler: fixed-size arrays, `str`, `?` and `iter` lowering,
  nested-pattern exhaustiveness (T0060), diagnostic deduplication and
  negation-overflow panics (D-069).
- No C in the LLVM path (D-067). The LLVM backend links the Train-written
  runtime (`selfhost/rt/rt.carriage`, compiled by a new library mode) and
  LLVM IR files for checked arithmetic, raw memory, standard input, files and
  process services; `selfhost/runtime/rt_export.c` is removed. New
  `selfhost/src/trainself.train`: `trainself main.train -o main.exe` emits IR
  and runs clang. New `scripts/trainself_bootstrap.py` builds the compiler
  from LLVM IR seeds (`selfhost/seed/trainself.ll`, `rt.ll`) with clang
  alone. Tests: `selfhost_trainself` (seeds reproduce, programs match
  `trainc`), `selfhost_llvm` and `selfhost_llvm_fixed_point` now run on the
  Train runtime. Leak statistics use the `TRAIN_STATS` environment variable.
- Runtime in Train: `selfhost/rt/rt.carriage` ports the string, vector and box
  runtime from C to Train, over raw-memory primitives written in LLVM IR
  (`mem.ll` and a per-platform file). Tested by `selfhost_rt` (needs clang).
  Checked arithmetic is ported to LLVM IR with overflow intrinsics
  (`arith.ll`). No backend uses either yet (D-066).

- Self-hosted compiler: an LLVM IR backend (`selfhost/src/llvm.carriage`,
  drivers `compile_llvm.train` and `compile_paths_llvm.train`, D-065). It
  covers everything the C backend does (scalars, structs, enums, strings,
  vecs, ownership, generics, traits, closures, foreign functions, multiple
  carriages) over the C runtime exported by `selfhost/runtime/rt_export.c`,
  and compiles itself to a fixed point. Tests: `selfhost_llvm` and the ignored
  `selfhost_llvm_fixed_point`.
- Self-hosted compiler: Railway is loaded from a directory (second input line
  or `TRAIN_RAILWAY`) instead of byte arrays compiled into the compiler;
  `selfhost/src/railway.carriage` is removed. Boarding `railway.*` with no
  directory gives T0089. Nested Railway modules work.
- Self-hosted compiler: self-compile fixed point. The compiler built by
  `trainc` and the compiler built from its own C output emit identical C for
  the compiler's source (`selfhost_fixed_point` test, ignored by default).
- Self-hosted compiler: struct and enum payloads in enums (boxed on the
  heap), nested `Vec<Vec<T>>` (up to five levels), a `Vec` in a struct field or
  enum payload with its element type kept, struct- and enum-valued `if`/`match`,
  nested patterns in `match` arms, assignment through element paths
  (`v[i].field = x`), functions whose tail expression diverges in every arm,
  and foreign functions declared in a boarded carriage (their C names are no
  longer module-qualified). A `&self` receiver is now lent to the callee
  instead of deep-copied (D-063). New ownership tests
  `enum_payloads`, `nested_vec`, `aggregate_branches` and `element_paths`.

- Railway and the core prelude are external to the compiler (D-064). Railway
  moved to `railway/` (with `railway.toml`) and the `Option`/`Result`
  declarations to `core/prelude.carriage` (with `core.toml`). `trainc` and
  `train` accept `--railway <dir>`, `--core <dir>` and `--no-railway`, and read
  `TRAIN_RAILWAY` / `TRAIN_CORE`, directories beside the executable, then the
  repository copy. Manifests declare compatible compiler versions; problems
  are new error `T0089`. Editing Railway needs no compiler rebuild. Release
  archives and Junction toolchains ship `lib/train/railway` and
  `lib/train/core`. `locomotive::RAILWAY` is gone (use `list_modules`), and
  `train_types::check`/`check_modules` take the prelude module. New
  `docs/INTRINSICS.md` lists what remains built into the compiler.

- trainc runtime: unshared strings and vectors are now updated in place with
  doubling capacity, so `push`, `pop` and element writes are amortised O(1)
  instead of copying the whole buffer (D-061). Copies still behave as
  independent values: a copied pointer marks its buffer shared, and the next
  write clones it. Buffers stored into an older frame's buffer join that
  frame; sweeps skip pointer-free buffers and are paced by allocation. Code
  generation reuses one scratch stack slot per size for runtime-call
  arguments, which keeps deep recursion within the default stack. New
  `run-pass/value_semantics` test; `tests/runtime_ownership.c` covers the new
  contract and passes under AddressSanitizer (MSVC).
- Self-hosted `railway.*` modules: `railway.math`, `railway.text` and
  `railway.vec` load from sources embedded in `selfhost/src/railway.carriage`
  (kept in sync by the `railway_embed_is_current` test; D-060). Constructs the
  self-hosted checker or backend lacks (`f64`) give
  T0099, an unknown `railway.x` gives T0032. Private struct fields read or
  assigned through `.` from another carriage now give T0033 like trainc, and
  type checking continues after visibility errors so all of them are reported.

- Self-hosted prelude: `Option<T>` (`Some`, `None`) and `Result<T, E>` (`Ok`,
  `Err`) are added to every program that does not declare its own type of that
  name (`selfhost/src/prelude.carriage`, used by all four drivers), as in
  train-types. A comparison's right operand now takes the left operand's type
  as its expected type, so `x == Option.None` infers `T` in the checker and
  the emitter.
- Self-hosted port (`selfhost/`): trait remainder (D-062). Inherent and trait
  impls on enums, on built-in scalar types (`impl Trait for u8`) and on generic
  types (`impl<T> Trait for Pair<T>`, `impl<T> Pair<T>`), with method calls,
  associated functions (type arguments inferred from arguments or the expected
  type), default methods and trait bounds satisfied by them. Bounds on struct,
  enum and impl type parameters are T0013 and `impl` on `String`/`Vec` is T0062,
  as in trainc. `run-pass/traits` and `run-pass/trait_defaults` now compile with
  output identical to trainc.
- Self-hosted port (`selfhost/`): traits. Trait declarations with default
  methods, `impl Trait for Struct`, `<T: A + B>` bounds on generic functions
  (method calls on `T` resolved per instantiation, so static dispatch through
  monomorphization), and trainc's diagnostics matched by code: T0024 (unknown
  trait, `Self` outside impls), T0025, T0013, T0039 (no method through the
  bounds), T0062 (inherent impl on a built-in), T0073 (missing, extra or
  mismatched impl method) and T0074 (bound not satisfied). Checker diagnostics
  are now ordered by source position like trainc's. Differential tests in
  `crates/locomotive/tests/selfhost_traits.rs`; parity cases
  `compile-fail/trait_errors` and `trait_self_errors` now MATCH.
- Self-hosted parity fixes: mutating built-in methods (`push`, `push_str`, `pop`)
  are accepted through field paths rooted in a mutable local or `&mut self`
  (T0022 only on immutable roots, T0063 on temporaries); any integer type
  indexes a `Vec`/`Slice` and out-of-range or negative indexes panic with
  `index out of bounds: the length is N`; `pop` panics with `pop from empty
  vector`; `assert` panics with `assertion failed at <path>:<line>:<col>`
  (per-module path and source threaded into the emitter); literal patterns
  against the wrong type report T0061; recursive structs and enums without
  indirection report T0037; `unsafe { }` without a reason reports T0013.
  Parity: 53 of 134 cases match, 3 MISMATCH.
- Parity harness: builds the self-hosted `check_paths`/`compile_paths` drivers
  with `trainc` and the runtime shims instead of `train run` (which could not
  link the stdin shim, so every case looked like an empty diagnostic list),
  and compiles emitted C with the host toolchain (MSVC on Windows) against
  `selfhost/runtime`. First real result: 47 of 134 cases match.
- Self-hosted native imports and `unsafe`: `unsafe extern "C" fn` declarations
  validated with train-types' rule (T0085, conflicting signatures for one
  symbol also T0085), `unsafe fn`, and `unsafe("reason")` blocks, outside of
  which calling an unsafe function is T0083 (an `unsafe fn` body is not itself
  an unsafe context). The C backend declares each import with the C library's
  own parameter types (`int`, `long long`, ...) and calls it directly.
- Self-hosted port (`selfhost/`): generic functions, structs and enums without
  trait bounds. The checker infers type arguments like `trainc` (T0070 cannot
  infer, T0071 too many instantiations, T0072 wrong number of type arguments),
  checks each generic body once generically and once per instance, and the C
  backend monomorphizes (one C function and typedef per instance, named in
  first-use order). Result values of `if` and `match` now carry their struct
  or enum type in the C backend. Differential tests in
  `crates/locomotive/tests/selfhost_generics.rs` (D-054).
- Self-hosted port: owned `String`/`Vec` values now have value semantics and
  are freed. The C emitter deep-copies at every copy point (`let`, struct
  fields, arguments, element reads and writes, nested values), transfers on
  `move`, and frees owners at scope end, on early exit and on overwrite;
  freed runtime handles are reused, so allocating loops use bounded memory.
  New `selfhost_ownership.rs` differential test (output matches trainc, zero
  live objects at exit). See D-058.
- Self-hosted port: closures and function values in the checker and C backend.
  `fn(A, B) -> R` types for parameters, locals and results, closure literals
  with annotated or contextually inferred parameters, named functions used as
  values, indirect calls through a local, and copy captures. T0088 (borrowed
  alias capture, write to a captured variable, untyped parameter, `return`
  without a known result type), T0023 arity, T0084 (older local-expansion form,
  duplicate parameters) and `==` on function values (T0028) match `trainc`.
  Function values in `Vec`, struct fields and enum payloads, unannotated
  parameters of `let f = |x| ...`, and `move` closures remain T0099 or
  unsupported. Differential tests against `trainc`; design in D-059.
- Self-hosted checker: ownership and borrow parity with `trainc` for the
  supported subset. `match` arms are checked independently and merged
  exactly, `break` and `continue` carry their move state to the loop exit and
  back edge, `break` is accepted inside `while`, field and element writes to a
  moved variable report T0080, writes to a loaned owner (including element
  writes and mutating methods) report T0081 only for mutable owners, and a
  mutating method reserves its receiver while its arguments are checked.
  The inventory is in `docs/OWNERSHIP_DIAGNOSTICS.md`.
- Self-hosted port: cross-carriage name resolution in the checker and C backend.
  `modules.carriage` merges all boarded carriages into one arena, mangles
  non-entry names as `<module>__<name>`, resolves `module.name` for functions,
  structs, enums, struct literals, types and patterns, and enforces `pub`
  visibility (T0032/T0033). New drivers `check_paths.train` and
  `compile_paths.train` take an entry path and type-check or compile a whole
  multi-file program. Differentially tested against `trainc`.
- Self-hosted port: named source paths and module loading. `selfhost/src/load.train`
  and `loader.carriage` load an entry file and its boarded carriages (sibling,
  entry-directory and nested `a.b` lookup, cycles allowed) and report
  T0006/T0012/T0025/T0032/T0034/T0036 like `trainc`; the parser now accepts
  dotted `carriage a.b;` names. Differentially tested on multi-file projects.
  Cross-carriage checking and codegen remain open.
- Self-hosted port: `Vec.slice` and `String.slice`, `Slice<T>` values and
  annotations, `for x in v` over a `Vec` or `Slice`, and `Vec` elements of
  `String`, struct and enum types in the self-hosted checker and C backend,
  with differential tests against `trainc`. The ticket that expected `T0099`
  for collection `for` now tests the working feature.
- Self-hosted `==`/`!=` on structs and enums, checker and codegen, matching
  train-types: allowed when every field or payload is an integer, `bool`,
  `char` or another such aggregate; a `String` or `Vec` inside, or `<`/`>` on
  an aggregate, is T0028. The emitter generates one `eq_StN`/`eq_EnN` helper
  per type and compares member by member.
- Added checked `u32 as char` and UTF-8 decoding in the Train lexer.
- The experimental parser reads stdin and preserves explicit binding modes.
- VS Code grammar: `move`, `extern` and `signal` are highlighted as keywords only
  in their contextual positions, not wherever the word appears.
- Differential parity harness (`crates/locomotive/tests/parity.rs`, D-051): classifies every `tests/` case as MATCH, MISMATCH or UNSUPPORTED between `trainc` and the self-hosted compiler, writes `target/parity-report.json`, and guards regressions with `tests/parity-baseline.txt`.
- Self-hosted port (`selfhost/`): the active self-hosting approach (D-048)
  ports `trainc` into the full Train language as a Freight project built by
  `trainc`. Stage 1 is the lexer: `token.carriage` defines the token kinds and
  `lexer.carriage` turns a byte buffer into a token stream with recovery,
  mirroring `crates/train-lexer`. `trainc selfhost/src/main.train` builds a
  demo that prints a sample program's tokens, and `tests/lexer.ticket` holds
  five passing lexer tests. Stage 1 limits (byte buffer not a file, ASCII
  source, `u64` integers, undecoded float text) are in KNOWN_ISSUES. This
  supersedes growing the `bootstrap/self` subset, which stays as a reference.
- Self-hosted port (`selfhost/`) Stage 2a: an arena AST (`ast.carriage`, nodes
  referenced by index since the language has no `Box`) with an S-expression
  pretty printer, and a recursive-descent/Pratt parser (`parser.carriage`) with
  recovery, covering items (`fn`, `depart`, `board`, `carriage`), types, blocks,
  `let`/expression statements and the full expression grammar with precedence.
  The demo now lexes and parses a sample program; `tests/parser.ticket` adds
  tests (D-049).
- Self-hosted port (`selfhost/`) Stage 2b: `struct` and `enum` declarations,
  struct and array literals (`[a, b]`, `[v; n]`), `match` with patterns, and
  `for` loops over ranges and iterables, with a `no_struct` flag resolving the
  `Name {`/block ambiguity. The parser also covers `trait`/`impl`
  declarations, closures, move/borrow initializers and string-interpolation
  decoding.
- Self-hosted port: the C backend now supports every integer width
  (`i8`–`i64`, `u8`–`u64`) as locals, parameters, returns, struct fields, enum
  payloads and `Vec` elements, with per-width checked `+ - * / %`, negation and
  comparison (`wadd`, `wsub`, ... in `runtime/checked.h`) that panic exactly
  where trainc does, correct `say` and interpolation for `u64`, and checked
  `as` casts (integers, `bool`, `char`; checker diagnostics T0069/T0027). The
  checker exports per-expression types (`check.check_types`) which the emitter
  consumes, and a `match` arm adopts the first arm's integer type for literals.
  Integer `for` ranges now terminate at the type's maximum. Differential
  codegen cases cover width overflow, casts, `u64` extremes and
  `while i < v.len()`.
- Self-hosted port (`selfhost/`) Stage 3: a scalar type checker
  (`check.carriage`) with literal inference and move/borrow checking
  (T0080/T0081/T0082), a scalar C backend (`emit.carriage`) over the
  `checked.h` runtime, and stdin drivers (`validate.train` checks, `compile.train`
  emits C). Covers `i8`–`i64`/`u8`–`u64`/`bool`/`char` (with UTF-8 `say`),
  non-generic `struct`s (literals, field access/assignment, nesting, struct
  parameters and returns), non-generic `enum`s with scalar payloads
  (unit and payload variants) and `match` with exhaustiveness checking
  (T0060), variant/literal/binding/wildcard patterns and payload bindings,
  owned `String` (`String.new`/`String.from`, `len`, `push`, `push_str`, `==`,
  `say` and interpolation; a handle into a small heap runtime,
  `runtime/strvec.h`), functions and recursion, `if`/`else`, `while`,
  `loop`/`break`/`continue`, integer-range `for` loops (`for i in a..b` /
  `a..=b`, counter bound immutably), blocks, `let`, assignment, `say`/`assert`
  and checked arithmetic.
  `crates/locomotive/tests/selfhost.rs` differentially tests the self-hosted
  checker and codegen against `trainc` (diagnostics, exit status and program
  output); 48 self-hosted ticket tests pass. Constructs outside the
  scalar subset are rejected with a diagnostic (T0099); self-compile is not yet
  reached.
- Self-hosted inherent methods: `impl Type { ... }` on non-generic structs,
  with associated functions (`Type.f(..)`), `self`, `&self` and `&mut self`
  methods and the `Self` type and literal. The checker registers methods,
  checks every body, and requires a mutable place for `&mut self` calls
  (T0022/T0063), reporting unknown methods (T0039) and arity (T0023) like
  `trainc`. The C backend emits each method as `mt_<struct>_<name>`; `&mut self`
  receives a pointer to the caller's variable (or field path), so writes are
  visible. Trait and generic `impl` blocks, and unsafe/native/async/generic
  methods, are rejected with T0099. Checked by differential cases and five
  new checker tickets.
- Self-hosted `Vec<T>` for scalar `T`, checker and codegen: `Vec.new`
  (element from a `let` annotation), `Vec.from([...])` with element-type
  inference and homogeneity checks, `len` (`u64`), `push` (element type,
  `&mut` receiver via T0022), indexing reads and element assignment
  (including compound `v[i] += x`), with T0066 for indexing a non-`Vec` and
  T0021 for `say` of a `Vec`. The checker carries the element type in
  `Ty.Vec(code)` via a reversible encoding so `Ty` stays `==`-comparable; the
  emitter tracks the element display kind on each value (`Value.ecode`) and
  stores a `Vec` as an `I` handle into a growable runtime table
  (`vec_*` in `runtime/strvec.h`). `pop` removes and returns the last element
  (`&mut`, panics on empty). Verified against `trainc` by the differential
  checker and codegen suites.
- Self-hosted subset: owned `String` with `String.new`, `String.from`, `len`,
  `push_str`, `push`, `==` on strings, `say` and interpolated literals. Values
  copy on read and are not freed before exit.
  The runtime heap and allocation failure (status 101) are in bootstrap/self/rt.h.
  Unsupported forms are rejected with diagnostics.
- Self-hosted subset: `bool`, `i8` to `i64` and `u8` to `u64` in parameters,
  returns, annotated locals, arrays and `as` conversions, with checked
  arithmetic at each width. Type mismatches report `type mismatch [T0021]`.
  Differential programs live in tests/bootstrap/self and run in verify.py.

- Depot: a remote registry protocol (`/depot/api/v1`) with tokens, immutable
  versions, per-name ownership, SHA-256 checked archives and size limits. See
  [docs/FREIGHT.md](docs/FREIGHT.md#remote-registry).
- CLI: `train login <token> [--registry <url>]` stores a token in
  `~/.train/credentials`. `train publish` uploads to the registry (`--registry`,
  `$TRAIN_REGISTRY`, default `https://trainlang.xyz`).
- Freight: a dependency missing from the local Depot is fetched from the
  registry, verified against its index checksum, and cached. Locked versions are
  fetched exactly.
- `scripts/depot_server.py`: a standard-library reference server with per-IP
  rate limits. It serves the hosted registry at https://trainlang.xyz.

- Added a Train-written native subset compiler, C runtime and Linux rebuild
  driver. Two successive generations must match in C and executable bytes.

- Experimental Train-written compiler and bytecode VM for a small integer
  subset in bootstrap/main.train. The default compiler remains unchanged.

### Security

- Registry clients (Rust and self-hosted `train`; D-082): registry URLs with
  user information, a query, a fragment, a backslash, non-ASCII or control
  bytes, or a malformed port are refused, and plain http needs a host of
  exactly `localhost`/`127.0.0.1`. Previously `http://localhost:@host/` sent
  requests and tokens in cleartext to `host`. Server and HTTP-client text in
  errors has every character outside printable ASCII replaced by `?`.
  Publishing checks the sha256 the registry reports. Package archives reject
  Windows device names and paths that differ only in letter case, on read and
  on write, and so does `depot_server.py`. The self-hosted client checks the
  response size before reading it and writes private files through the
  O_NOFOLLOW descriptor it created.

### Fixed

- `trainc` gave the result binding of a `track` group the whole statement as
  its name span, so the fix of lint L0001 replaced the statement. The result
  keeps its own span.
- `trainc`: an associated function of a generic impl whose impl parameter
  cannot be inferred (`Pair.mk()`) panicked in the type checker; it reports
  T0070.
- `loco_run` in `selfhost/rt/cli.ll` returned the raw `system()` wait status
  on Unix, so the Train-written `train depart` exited 255 instead of the
  program's status and `train test --timeout` never reported a timeout. It now
  decodes the status (the exit code, or 128 plus the signal number).
- The Rust parser gave the handle of `let h = spawn w(...)` the span of the
  whole statement as its name span, so the fix of lint L0001 would have
  replaced the whole statement with `_h`. The handle keeps its own span.
- `let mut h = spawn ...` reported T0084 twice (a second "not a task handle"
  on the later `await h`). Both parsers now report it once and keep the
  handle declared.
- Tests that build tools with `trainself` pass the core library location,
  which is needed since D-076.

### Breaking

- `train publish` now uploads to the registry by default. Use `train publish
  --local` for the previous behaviour of writing into the local Depot.

## [1.0.0] All Aboard - 2026-12-19

Train 1.x compatibility covers documented source behaviour on Windows and
Linux x86-64. See [compatibility](docs/COMPATIBILITY.md) for exclusions.

### Performance

- Reuse host ISA settings across compilations in one process per profile.
- Batch redirected output for programs without workers. Flush around foreign
  calls and before termination. Piped readers may see output later.

### Breaking

- `freight.lock` is now `lock-version = 2` with SHA-256 checksums; existing
  lockfiles are rewritten on the next build (`--locked` builds fail until
  then).

### Added

- Installers: `scripts/install.sh` (Linux) and `scripts/install.ps1` (Windows)
  build from source, install through Junction and add launchers to
  `~/.train/bin`; `scripts/package.py` builds release archives with SHA-256.
- `#![forbid(unsafe_code)]` in every crate.
- Compatibility suite: every `train` example in the specification, README,
  Railway, Freight and RFC 0003 documents is compiled and run by `cargo test`.
  Four specification examples that referenced undeclared types were completed.
- First-class functions (RFC 0003): `fn(A, B) -> R` types, named functions and
  closure literals as values, copy captures (heap values shared
  copy-on-write) in a frame-managed environment, and calls through local
  function values. Writes to captures and alias captures are rejected (T0088).
- Task handles: `let h = spawn worker(args);`, `await h` and `cancel h;`,
  checked at compile time to be awaited or cancelled exactly once on every
  path (T0087). Workers observe cooperative cancellation with `cancelled()`.
- C imports accept `bool` arguments and results and `str` arguments (passed
  as NUL-terminated `const char*`). System libraries link by name with
  `trainc --link-lib <name>` or `native { m: "lib:m" }` in the manifest.
- `scripts/race_check.sh`: runs concurrency fixtures under Valgrind Helgrind
  and DRD (generated code included) after a positive control; runs in CI.
- Depot: `train publish` copies a checked package into a directory registry
  (`$TRAIN_DEPOT`, default `~/.train/depot`); `name: "^1.2"` dependencies resolve
  to the newest matching version, locked versions are kept, and checksums are
  verified on every resolve.
- Junction (`junction` binary): installs toolchains from build directories
  into `~/.train/toolchains` (`TRAIN_HOME`), selects one by `TRAIN_TOOLCHAIN`,
  a `train-toolchain` pin file or the default, and runs `train`, `trainc` or
  `signal` from it.
- Conductor (`train debug`): builds with debug information and starts cdb,
  LLDB or GDB (or `--debugger <command>`). Debug-profile builds now always
  carry debug information. The VS Code extension adds a `train` debug type
  that builds the project and hands it to the C/C++ or CodeLLDB debugger, and
  allows breakpoints in Train files.
- VS Code extension in `editors/vscode`: TextMate grammar (tested with the
  real TextMate engine in CI), language configuration and a Signal client.
- Signal language server (`signal` binary, LSP over stdio): live diagnostics
  for unsaved buffers, hover types, go to definition for functions, methods
  and locals, document symbols and Rail formatting.
- Speedometer (`train speedtest`): times the frontend and the release build,
  then runs the program `--runs` times (default 10) and reports min, median,
  mean and max wall-clock time; JSON with `--message-format json`.
- Manual (`train doc`): static HTML pages per module in `build/doc/` with
  signatures, `///` item docs and `//!` module docs for public items.
- Platform (`train repl`): interactive sessions that print bare expressions and
  keep accepted items and `let` bindings; `:show`, `:reset`, `:quit`.
- Freight: local path dependencies (`geo { path: "../geo", version: "^1.2" }`)
  resolved transitively with cycle, name and version checks. Packages are
  boarded as `board geo;` (`src/lib.carriage`) and `board geo.shapes;`.
  `freight.lock` records versions, paths and checksums; `--locked` fails if it
  would change.
- Railway standard library, embedded in the compiler and written in Train:
  `board railway.math;`, `railway.text` and `railway.vec`. See docs/RAILWAY.md.
- Rail (`train fmt`): token-based formatter for `src/` and `tests/` that keeps
  comments, normalises indentation, spacing and blank lines, and expands brace
  blocks written across lines. Every result is re-lexed and must match the
  input token for token. `--check` reports without writing.
- Inspector (`train lint`): warnings for unused variables (L0001), unneeded
  `mut` (L0002), naming (L0003, L0004) and comparisons with `true`/`false`
  (L0005). `--strict` makes any lint fail the command.
- `train repair` applies the linter's machine-applicable fixes, re-checks the
  whole program in memory and writes nothing if the result would not compile.
  `--dry-run` previews.
- Ticket: `train test` runs each `fn test_*()` in a ticket as a separate test,
  accepts substring filters and kills tests after `--timeout` seconds (default 60).
- Local snapshot-capturing expression closures and custom `iter(value)` loops.
- Prelude `Option<T>` and `Result<T, E>` and checked `?` propagation.
- Structured native `track` groups, scalar async workers and immediate `await`.
- Typed FIFO signals and reason-bearing scalar C imports.
- Signed and unsigned 8/16-bit C ABI support, repeatable `trainc --link` and
  `manifest.freight` native object/archive inputs for project and ticket builds.
- Independent concurrency review and simultaneous-worker panic regressions.
  Immediate panic termination avoids racing process-exit handlers.
- Thread-local collection allocation tracking, advanced-language regression
  fixtures and a native concurrency sanitizer stress test.
- Explicit `move` bindings, lexical `&` and `&mut` aliases and diagnostics
  T0080 through T0083.
- Reason-bearing unsafe blocks and top-level unsafe functions.
- TIR liveness and collection cleanup on scope exits, jumps and returns.
- Ownership regression cases and a sanitizer harness for the C runtime.

- `String`, `Vec<T>` and read-only `Slice<T>`, including checked slicing.
- Collection lowering through TIR and native runtime linking.
- Windows x64 CodeView/PDB, Mach-O DWARF and primitive scalar debug records.
- `fuzz/` cargo-fuzz harness with `lex`, `parse` and `check` targets and a
  small seed corpus. Not yet run on CI or locally (needs nightly Rust).
- Property-based tests (proptest) for the lexer, the parser and end-to-end
  `i64` arithmetic against Rust's checked arithmetic.
- Cross-compilation: `trainc --target <triple> [--emit obj]` for
  x86_64-pc-windows-msvc, x86_64-unknown-linux-gnu, aarch64-unknown-linux-gnu,
  x86_64-apple-darwin and aarch64-apple-darwin. `TRAIN_LINKER` links foreign
  targets.
- `scripts/cross_check_linux.py`: builds every run-pass program for Linux on
  Windows and runs it under WSL (36/36 passed, debug and release, Debian 13,
  glibc 2.41).
- Default trait method bodies (checked once with an opaque `Self`, then
  copied into each impl that does not override them), the `Self` type in
  traits and `impl` blocks, and trait impls for built-in scalar types.
- `docs/TIR.md`: the design for TIR, the typed CFG intermediate representation
  that ownership, borrow checking and drops will run on (*Proposed*).
- `trainc -g`: DWARF debug info (line table and `DW_TAG_subprogram` per
  function) for ELF targets. Checked under WSL with `objdump --dwarf` and
  `addr2line`.
- `benches/`: four runtime benchmarks (fib, sieve, collatz, particles) with
  Rust reference programs and a runner, `benches/run.py`. First measured
  results in BENCHMARKS.md.

### Fixed

- The declared minimum Rust version was 1.80 but Cranelift requires 1.97;
  the workspace now declares 1.97 and CI builds with it. Clippy issues found
  only by newer Rust versions were fixed.

- Security: `trainc` and `train repl` used predictable temp directories that
  another local user could pre-create; they now use private, randomly named
  directories (mode 0700 on Unix).
- Security: Freight checksums are SHA-256, and a locked Depot version whose
  contents changed is rejected (lockfile `lock-version = 2`).

- TIR validation rejected workers with non-`i64` parameters or results that
  the type checker accepts; launches and joins are now checked against the
  worker's declared signature.
- Programs with a stack frame larger than one page (for example a local
  `[u64; 4096]`) crashed on Windows with an access violation. Cranelift
  inline stack probes are now enabled.

## [0.1.12] "Interlocking, part 2" — 2026-12-16

### Added
- `f32` and `f64` with float literals, IEEE arithmetic and comparisons,
  checked float-to-integer `as` conversions, integer-to-float and float-to-float
  conversions, and shortest round-trip printing. Floats work in structs, enum
  payloads, arrays and `==`.

### Fixed
- `<`, `<=`, `>` and `>=` on `char` were compiled as `!=` (since v0.1.8).
  They now compare scalar values. Regression test added to `tests/run-pass/chars.train`.

## [0.1.11] "Interlocking" — 2026-12-16

### Added
- Traits: `trait` declarations with method signatures, `impl Trait for Type`
  (including generic types), and trait bounds `<T: A + B>` on generic
  functions and methods, checked at every call.
- Diagnostics T0073 (impl does not match trait) and T0074 (bound not satisfied).

### Changed
- `trait` is now a keyword.

## [0.1.10] "Junction, part 2" — 2026-12-16

### Added
- `impl<T> Name<T>` blocks: methods and associated functions on generic types,
  instantiated per concrete type.
- Generic methods with their own type parameters, on any type.

## [0.1.9] "Junction" — 2026-12-16

### Added
- Nested module paths: `board engine.boiler;` loads `engine/boiler.carriage`,
  which is used as `boiler`.
- Boarded modules are also looked up next to the entry file.

## [0.1.8] "Signal Box, part 2" — 2026-12-16

### Added
- The `char` type and character literals (`'a'`, `'\n'`, `'\u{1F682}'`),
  printed as UTF-8, with comparisons, `==`, `match` patterns, `char as u32`
  and `u8 as char`.
- Diagnostic T0008 (invalid character literal).

## [0.1.7] "Signal Box" — 2026-12-16

### Added
- Nested variant patterns (`Some(Some(n))`), with exhaustiveness checking
  through every level of nesting.
- Per-field visibility: `pub name: T`.

### Changed
- **Breaking:** struct fields are now private to their carriage unless marked
  `pub`. Accessing a private field from another module is `T0033`.

## [0.1.6] "Building Steam, part 5" — 2026-12-16

### Added
- Generic structs and enums (`enum Option<T>`, `struct Pair<A, B>`), with type
  arguments in types (`Option<u8>`) and inferred in literals, variant
  constructors and patterns. They work with generic functions, arrays and `==`.
- Diagnostic T0072 (wrong number of type arguments).

### Changed
- `==` and `!=` pass the left operand's type to the right operand, so
  `x == Option.Some(5)` infers the right type.

## [0.1.5] "Building Steam, part 4" — 2026-12-16

### Added
- Generic functions `fn f<T, U>(...)`: bodies are checked once with opaque type
  parameters. Calls infer type arguments from the expected type and the
  arguments, and each instantiation is compiled as its own copy.
- Diagnostics T0070 (cannot infer a type parameter) and T0071 (too many
  instantiations).

## [0.1.4] "Building Steam, part 3" — 2026-12-16

### Added
- Explicit conversions `expr as T` between integer types and from `bool`.
  They are checked: a value that does not fit panics.
- `==` and `!=` on structs, enums and arrays that contain no `str`.
- Diagnostic T0069 (unsupported conversion).

### Changed
- `as` is an implemented keyword.
- The owned `String` is rescheduled to arrive with move semantics (DECISIONS D-014).

## [0.1.3] "Building Steam, part 2" — 2026-12-16

### Added
- Fixed-size arrays `[T; N]`: literals `[a, b]` and `[value; N]`, indexing with
  run-time bounds checks, element assignment (including `a[i].field` and
  `&mut self` calls on elements), `len()`, and arrays as struct fields,
  parameters and return values.
- `for` loops over ranges (`a..b`, `a..=b`) and arrays, with `break`,
  `continue` and `_` bindings.
- Diagnostics T0065–T0068.

### Changed
- `for` and `in` are now implemented keywords.
- In assignments, the right-hand side is evaluated before index expressions in
  the target.
- Statement error recovery skips over brackets, so `[u8; n]` gives one error.

## [0.1.2] "Building Steam, part 1" — 2026-12-15

### Added
- `struct` declarations, struct literals, field access and field assignment.
- `enum` declarations with unit and payload variants.
- `impl` blocks: associated functions (`Type.new()`) and `self`, `&self` and
  `&mut self` methods.
- `match` with variant, binding, wildcard, integer and boolean patterns, and
  exhaustiveness checking (including combinations of `bool` fields).
- `pub struct` / `pub enum`, and `module.Type` paths across carriages.
- Diagnostics T0037–T0039 and T0060–T0064.

### Changed
- `signal emit listen station couple halt` are now contextual keywords, usable as identifiers.
- `a.b(...)` is parsed as a method call. The checker resolves it as a module
  function, associated function, variant constructor or method.
- `::` gets a dedicated error suggesting `.`.

## [0.1.1] "First Carriage" — 2026-12-15

### Added
- Modules: `.carriage` files declared with `carriage NAME;`, imported with
  `board NAME;`, `pub fn` visibility, qualified calls `NAME.f(...)`,
  per-module namespaces, and cyclic boarding.
- Diagnostics T0032 (module not found or not boarded), T0033 (private function),
  T0034 (bad `carriage` declaration) and T0036 (`depart` in a carriage).
- `train test` tickets can board modules from `src/`.
- End-to-end tests can be directories holding a multi-file program.

## [0.1.0] "First Departure" — 2026-12-15

### Added
- Rust workspace with the crates `train-diagnostics`, `train-lexer`, `train-ast`,
  `train-parser`, `train-types`, `train-codegen`, `locomotive` (`trainc`) and
  `train-cli` (`train`).
- Lexer with nested comments, string escapes, error recovery and a source size limit.
- Parser with precedence climbing, string interpolation, error recovery and a nesting limit.
- Type checker: integer types, `bool`, `str`, literal inference, mutability,
  scoping and shadowing, and control-flow typing with `!`.
- Native code generation with Cranelift, linked into standalone executables.
- Checked arithmetic that panics with exit code 101, and `assert`.
- `train` CLI: `new`, `init`, `depart`/`run`, `assemble`/`build`,
  `inspect`/`check`, `test`, `clean`, `version`, `help`.
- `manifest.freight` reader and `.ticket` test discovery.
- Diagnostics with stable codes, in themed, professional and JSON formats.
- Language specification, grammar, architecture notes, decision records and CI.
