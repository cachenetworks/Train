# Known Issues and Limitations

- **Tasks, async functions and signals in the self-hosted compiler (D-071)**
  work through the LLVM backend only (the C emitter rejects them with T0099).
  The pthread half of the task runtime (`platform_unix.ll`) has been run on
  Linux x86-64 only (`selfhost_llvm` task groups and `llvm_tasks_stress_runs`,
  2026-12-20); macOS and Linux arm64 have not been run. Workers and signals
  over `f32`/`f64` work (D-068; `run-pass/tasks` and `tasks_wide` match). Async
  methods and async functions used as values are rejected by trainc too (T0010,
  T0020) and the self-hosted compiler reports the same codes. A `spawn` handle
  in a local closure works: local closures arrive lowered (D-079) and the
  handle analysis treats `let g = h` as a transfer, as trainc does. In nested
  closure values the number of T0087 reports can differ from trainc's.
  Concurrent `say` calls may interleave their output
  characters. A task's runtime tables are per thread and freed when it ends,
  which is correct because only scalars cross between tasks.
- The self-hosted LLVM backend (`selfhost/src/llvm.carriage`, D-065) needs
  LLVM (clang) to turn IR into an executable. Its runtime is no longer C
  (D-067): strings, vectors and boxes are Train (`selfhost/rt/rt.carriage`),
  and what Train cannot express is hand-written LLVM IR in `selfhost/rt`
  (raw memory, checked arithmetic, standard input and files, process
  services). The Unix platform file (`platform_unix.ll`) and `trainself` were
  run on Linux x86-64 (WSL 2 Debian 13, clang 19.1.7) and pass the same tests
  as on Windows (D-075, docs/PLATFORMS.md), and again natively on Linux x86-64
  (Arch Linux, clang 23, 2026-12-20) with floats, tasks and the `train` tool;
  macOS and Linux arm64 have not been run.
  The runtime IR is merged into each program's module and its small functions
  are inlined (D-087). Runtime functions longer than 40 lines stay out of
  line, and the textual merge adds about 0.1 s to building a small program.
  If the merge is refused (metadata, named types or attributes in a runtime
  module, quoted names, a symbol defined twice), the files are compiled
  separately and nothing is inlined, silently; no current test reaches that
  path. The merged link has been run only on Linux x86-64; on Windows and
  macOS the merged IR was only compiled (`clang -c --target=...`), not linked
  or run. `selfhost_llvm.rs` still links its test programs against separately
  compiled runtime objects, so it does not exercise the merge;
  `selfhost_trainself`, parity and the train tool tests do. Statistics come from
  the `TRAIN_STATS` environment variable now, not a compile-time flag. It
  ports every construct the C backend supports, adds floats (D-068),
  fixed-size arrays and `str` (D-069) and tasks (D-071), and rejects the rest
  with T0099. Checked arithmetic is emitted as a call into `arith.ll`, which
  the merged module lets clang inline. Cast, negation and slice bound panics read as in `trainc` (D-068, D-083). The stage-0 build of the LLVM driver by `trainc` is slow (about 7.5
  minutes to compile itself); the clang-built compiler takes 3 seconds.

- `trainself` finds and checks Railway and the core library like trainc
  (D-076), without trainc's last fallback, the repository copy next to the
  compiler's source tree: pass `--core`/`--railway` or install the
  directories beside it. Its T0089 help says "trainself executable", and a
  missing `core/` is reported before the program is read (trainc reports it
  after parse errors). Front-end diagnostics are rendered like trainc's plain
  output, on standard error (D-084): `selfhost_diagnostics` holds 156 of the
  163 compile-fail cases byte-identical, with a seven-entry allow-list. Known
  differences: (a) the reason text of T0087, and the name and location for a
  handle misused inside a closure value, come from different analyses (six
  cases); (b) an unknown Railway module lacks the `available:` and
  `Railway directory:` notes (one case); (c) code-generation rejections
  (T0099) are one plain line without file or snippet, on standard output;
  (d) `trainself` has no themed style, colour or JSON output of its own (the
  `train` tool has all three). The stdin checking tools (`check.train`,
  `check_paths.train`) print diagnostics in emission order, in the old
  one-line form. The
  frozen C drivers (`check_paths`, `compile_paths`) still use the embedded
  `Option`/`Result` of `selfhost/src/prelude.carriage` and the second input
  line or `TRAIN_RAILWAY` for Railway.
- Railway and the core library are found at compile time by directory. The
  language server only supports `TRAIN_RAILWAY`/`TRAIN_CORE` and the default
  places, not flags. A custom core library can add or change public types in
  the prelude but the checker still requires `Option` and `Result` for `?` and
  built-in features; there is no compilation mode without the core prelude.
- `String`, `Vec`, `Slice`, `say`, `assert` and interpolation remain compiler
  built-ins backed by the C runtime; see [docs/INTRINSICS.md](docs/INTRINSICS.md).

- The self-hosting bootstrap/self compiler targets Linux x86-64 via cc.
  It supports one explicit carriage, fixed scalar arrays, functions over
  `bool` and the integer types `i8` to `i64` and `u8` to `u64`, and owned
  `String` and `Vec<T>` values within the limits in the specification.
  Structs, generics, ownership checking, task support and full trainc
  compatibility remain *Proposed*. Large recursive calls can exhaust native
  stack space. The fixed point assumes the same C runtime and tools.
- The self-hosted C backend holds every integer in a 64-bit `I` (`u64` as its
  bit pattern) and has no floating-point types: the checker accepts floats
  (D-068) and the C emitter rejects them with T0099. Only the LLVM backend
  compiles them. Checked width arithmetic uses
  table-driven helpers in `selfhost/runtime/checked.h` rather than compiler
  intrinsics.
- Self-hosted generics (no trait bounds) are monomorphized per distinct
  argument *shape* in the C backend: every integer width is part of the shape, so
  `Pair<i32, i64>` and `Pair<i64, i64>` are distinct instances. Instance
  generation is capped differently from `trainc`: type instances nest at most
  64 deep and the struct and enum tables hold fewer than 990 entries (both
  report T0071), and generic function instances are capped at 1000 as in
  `trainc`. Trait-bounded
  generic functions (`<T: Trait>`) are supported (D-057); explicit type
  arguments and bounds on struct or enum parameters stay
  rejected (T0099). The backend infers type arguments from argument values and
  the expected type of a `let` annotation, function result or `return`; a type
  argument only a later use would determine is rejected.
- Self-hosted owned values are freed at scope end, on early exit and on
  overwrite (D-058). A panic exits without freeing. Reads of an owned value
  that is stored copy it, so a copy costs time proportional to its size. A
  freed handle number is reused; the runtime panics on a double free or a use
  of a freed handle. No C sanitizer has been run over the generated code; the
  `TRAIN_STATS` live-object counts are the leak check.
- Self-hosted methods cover inherent and trait `impl` blocks on structs, enums,
  built-in scalar types (`bool`, `char`, integers) and generic types
  (`impl<T> Name<T>`, D-062), and methods with their own type parameters,
  bounds included (D-080; LLVM backend only, the frozen C backend rejects them
  with T0099). `unsafe`, native and `async` methods are not part of the
  language: both parsers reject them with T0010. Impls on `String`/`Vec` are
  T0062. Method bodies of generic impls and generic methods are checked once
  with opaque parameters and once per instance. `pub` on methods is enforced
  across carriages (T0033; the message shows the mangled type name). In the C backend
  a built-in receiver is dispatched on its integer width, so impls on `u8` and
  `i64` may share method names. A method call
  on a non-place struct value (`a.merge(b).merge(c)`) works only for `self` and
  `&self` receivers. A
  `&mut self` call needs a local or field-path receiver in the backend, and
  `self` by value does not check use-after-move (trainc does not either).
- The active selfhost parser handles traits, impls, closures and explicit
  move and borrow initializers. It does not check ownership or types.
  String escapes and interpolation are still raw. Identifiers are ASCII.
  After a syntax error the parser recovers as trainc's does and drops the
  failed statement or item (D-083).
  Input is a byte stream on stdin. `load.train` loads named files and boarded
  carriages (`railway.*` modules come from the external Railway directory; dependency packages are named with `trainself --package NAME=DIR`, and
  `manifest.freight` is not read; board names are
  read from source text and a comment inside a `board` path is mishandled).
  The checker and emitter do not yet resolve `module.name` across carriages, so
  a program with `board` is still rejected by `compile.train`/`validate.train`.

  Integer literals are held as `u64` rather than `u128`, so a literal above
  `u64::MAX` is reported at lex time instead of being carried to a later range
  check. Float literals keep their cleaned source text, which the LLVM backend
  hands to LLVM; the compiler never decodes it to a number, so a literal within
  about 1e-20 (relative) of the `f32` overflow, `f64` overflow or `f64`
  underflow threshold is classified on its decimal value, which can differ from
  `trainc` by one rounding.
- Self-hosted native imports: `f32`/`f64` parameters and results are passed
  as C `float`/`double` by the LLVM backend (D-083; the C emitter rejects them
  with T0099). `str` results are rejected by both compilers (T0085).
  `str` arguments work through the LLVM backend (D-069, `run-pass/foreign_text`);
  the C emitter rejects `str` with T0099. The C backend declares an import with the C library's
  natural types (`int` for `i32`, `long long` for `i64`, `_Bool` for `bool`),
  so declaring a libc function with a different signature than its header
  (for example `abs(x: i64)`) fails at C compile time rather than being
  accepted.
- Self-hosted closures match trainc (D-079): `fn` values in collections,
  struct fields and enum payloads, contextual function types, and the
  local-expansion form `let f = |x| ...`. Environment blocks are
  reference-counted and freed. Remaining differences: after a parser-level
  closure error (T0084) trainc's statement recovery can report an extra
  cascaded code in unusual shapes (a closure name used as a `match` arm pattern
  gives trainc `T0084 T0010`, the self-host `T0084`). The frozen C backend
  rejects function values in collections, struct fields and enum payloads, and
  `fn` parameters of generic callees and methods with their own type
  parameters, with T0099. The self-hosted checker reports T0031 as trainc does (D-083).
- Self-hosted ownership checking covers the supported subset only
  ([inventory](docs/OWNERSHIP_DIAGNOSTICS.md)). Task handles (T0087) are checked on the syntax tree, not on TIR (D-071).
- Self-hosted `Slice<T>` and `String.slice` copy their bytes or element words
  (a `Slice` is a snapshot, as in trainc), `for x in v` iterates a snapshot,
  and struct or enum `Vec` elements are boxed on the heap (freed with the Vec).
  Nested `Vec<Vec<T>>`, a `Vec` in a struct field or enum payload, struct and
  enum payloads (boxed on the heap), struct- or enum-valued `if`/`match`,
  nested patterns in `match` arms and element paths such as
  `v[i].field = x` are supported (D-063). Collections nest at most five
  levels deep (T0099 beyond that). `for` over a fixed-size array works through
  the LLVM backend (D-069). Owned values are `I` handles; `let b = a`, by-value arguments,
  fields and element reads copy deeply as in trainc (D-058); a `&self`
  receiver is lent without a copy.
- Self-hosted scalar limits: a bool local needs an explicit `: bool`
  annotation, and a literal left operand of a binary operator takes i64, so
  `0 - x` with an i32 `x` is rejected with `type mismatch`.
- Differential coverage uses fixed programs under tests/bootstrap/self, not
  the full trainc test suite. Negative cases check diagnostics, not every
  rejection trainc makes.
- The earlier bootstrap/main.train interpreter cannot compile itself. It accepts
  only a single depart block with one-letter lowercase locals and integer
  arithmetic. Comments, strings, functions, control flow and native output
  are unsupported. C getchar cannot distinguish EOF from a read failure.

- **Loans are lexical and cover a whole named local.** Transfers use
  explicit `move`. Projected loans, alias reborrowing, partial moves,
  first-class references and user-defined destructors are unsupported.
  Generic move checks run on concrete instantiations.
- **Collection cleanup is conservative and uses thread-local allocation lists.** Integer cells
  can retain buffers until later cleanup. Repeated copies and allocation
  list scans can be expensive. Panic exits without unwinding.
  Cross-linking a collection object requires compiling
  `crates/locomotive/collections.c` for the target.
- **No `==` on aggregates containing `str`.**
- **Arrays are limited to 4096 scalar values** per value (`T0065`), and lengths must be integer literals.
- **Array copies are eager.** Passing, returning or iterating over an array copies every element.
- **Traits have no associated types, static trait functions or generic trait methods**, and no bounds on type parameters of structs, enums or `impl` blocks. Trait methods share the type's method namespace.
- **No specialised `impl Name<i32>` blocks**, and no explicit type arguments in expressions (`f::<T>()`).
- **Standard library breadth is limited.** `Option` and `Result` are now
  prelude enums; Railway provides a subset of standard library functions.
- **Closures.** First-class function values (`fn(A) -> R`) capture by copy
  only: no move captures, no mutable captures and no borrowed captures. Only a
  local can be called (`fs[0](1)` needs a `let` first), and module-qualified
  functions (`math.add`) cannot be used as values. An unannotated
  `let f = |x| ...` keeps the older local-expansion form, whose unused bodies
  are not fully type-checked until called.
- **Iterator and propagation lowering are contextual.** `iter(value)` is
  reserved in a `for` iterable. Invalid `?` operands may report generated
  names and cascading match diagnostics. No automatic error conversion.
- **Concurrency is limited to scalar workers.** `track` and `await` require
  module-local workers with up to 64 scalar parameters and a scalar result. Signals block without a timeout and
  can deadlock; queues are unbounded. Concurrent output may interleave.
  Task handles cannot be stored, passed or returned, and cancellation is
  cooperative (`cancelled()`), not preemptive or transitive. No heap/reference
  payloads. A blocking group
  argument can prevent all sibling workers from starting. TIR independently checks
  that each handle is joined exactly once with the worker's signature. The C runtime has targeted
  ThreadSanitizer coverage and a static independent review; generated code is
  checked with Helgrind and DRD on two fixtures, not exhaustively. See the memory-safety audit.
- **C FFI is unsafe and limited to scalars, `bool` and `str` arguments.** The
  actual signature and behavior must match the declaration. `str` arguments
  are passed as NUL-terminated `const char*` (an embedded `\0` ends the C
  string early); C must not keep the pointer past the call or write through
  it. No `String`, raw pointers, aggregates, callbacks, variadics, exports or
  returned strings. Objects, archives and system libraries by name
  (`trainc --link-lib m`, `native { m: "lib:m" }`) can be linked. The toolchain cannot verify the ABI of a linked file. Cross-linking task objects
  requires the target build of `tasks.c` and POSIX thread support where applicable.
- **Generic copies are not shared.** Each instantiation is compiled separately, which can grow binary size.
- **Large values are passed in registers and implicit return areas**, not by reference: fine for now, but slow for very large structs.
- **Cross-linking needs a target linker.** `trainc --target T` emits objects for any supported target; producing an executable for a foreign target requires `TRAIN_LINKER`. Only x86_64 Linux (via WSL) and the Windows host have been run; aarch64 and macOS objects are generated but untested, and macOS lacks `strfromd` (floats).
- **Windows requires the MSVC linker** (Visual Studio Build Tools with the
  "Desktop development with C++" workload). Set `TRAIN_LINKER` to override it.
- **macOS is not tested.** Linux x86_64 is checked with `scripts/cross_check_linux.py` under WSL, not yet in CI.
- **Output is unbuffered.** Each piece of a `say` call is a separate `write` call.
- **Windows text-mode output** converts `\n` to `\r\n`.
- **Float output uses C `%g` notation** (`1e+21`), not Rust's positional form, and needs `strfromd` (glibc 2.25+) on Unix; macOS lacks `strfromd`.
- **Stack overflow from deep recursion** is not detected by Train.
- **Debug information covers primitive scalar locals and parameters.** Register
  locations depend on Cranelift. Spills, optimized-away values and aggregate
  layouts are unavailable. Mach-O has object-level tests only. Windows ARM64
  COFF relocations are unsupported by the current Cranelift backend.
- **Runtime is behind optimised Rust** on loop- and array-heavy code (about 2x on `sieve`; see [BENCHMARKS.md](BENCHMARKS.md)). Cranelift does no loop optimisation, and bounds checks are not hoisted.
- **Ticket tests run one process each.** Every named `fn test_*()` is compiled
  and linked as its own executable, so large tickets build slowly. Tests run
  sequentially.
- Fuzzing uses bounded input lengths and time budgets. It cannot exclude
  deep recursion failures or guarantee safety of arbitrary foreign code.
  The T0071 growing generic recursion fixture can exceed three seconds
  under fuzz instrumentation while reaching the 1000-instance limit.
- Redirected output can be delayed. The runtime does not retry short writes.
- **Inspector is conservative about mutation.** Any method call on a variable
  counts as a write, so `let mut` on a value that only has read-only methods
  called is not reported. Unused parameters, unused closures and dead code are
  not linted yet. Naming lints (L0003, L0004) have no automatic fix because
  renaming needs every reference updated.
- **`trainfmt` read and write failures use an approximate OS error text.**
  The runtime has no errno, so a file that exists but cannot be opened is
  reported as `Permission denied (os error 13)`, and a directory as
  `Is a directory (os error 21)`. `train fmt` has no standard-input mode, so
  neither has `trainfmt` (D-085).
- **Rail does not wrap long lines.** It keeps the author's line breaks inside
  parentheses and brackets and never joins or splits expressions, so long
  lines stay long. Spacing around `<`, `>` and `|` follows the source, because
  the formatter cannot tell generic brackets or closure pipes from operators
  without parsing.
- **Railway is small.** It covers integer/float math, basic `String` building
  and `Vec<i64>` helpers. Generic collection helpers, string search,
  character iteration, files, time and environment access are missing because
  the language lacks the traits and runtime support they need.
- **Depot registry limits.** There is no yanking, deletion, search, token
  revocation UI or token expiry. Ownership cannot be transferred. Archives and
  index checksums are unsigned, and the first fetch of a version is trusted
  (trust on first use). Dependencies cannot declare native inputs. One version
  of each package name per build. Rate limits use the TCP peer address and do
  not read proxy headers. The reference server has no TLS and must run as one
  process per data directory. Windows does not restrict the credentials file to
  the owner.
- **Platform recompiles the whole session for every input.** Each input
  compiles and links a fresh program that re-runs earlier statements with their
  output hidden, so latency grows with the session and earlier side effects
  (signals, workers, C calls) happen again. Boarding project modules is not
  supported.
- **Manual renders documentation as plain text.** Doc comments are not parsed
  as Markdown, there are no cross-links between items, `impl` methods are not
  listed, and dependency packages are not documented.
- **Speedometer measures whole runs, not functions.** It reports wall-clock
  time for compile stages and complete program runs, including process
  start-up. It does not sample stacks or attribute time to functions.
- **Signal re-checks the whole program on every change** and has no completion,
  rename, references or workspace symbols. It does not load Freight
  dependencies, so `board` of a package reports T0032 in the editor. Go to
  definition covers functions, methods and `let` locals, not types or fields.
- **`trainlsp` (the language server written in Train, D-077) is not a drop-in
  replacement for Signal yet.** It answers the same requests, but it words syntax errors
  differently, places resolver and checker diagnostics in the entry file (it
  does not use the file tables `trainself` has since D-076), uses the embedded
  `Option`/`Result` prelude rather than `core/`, and cannot print hover types
  for unit, closures or generic instances. Floats, fixed arrays and tasks are
  accepted by the shared front end since D-068, D-069 and D-071, but the
  `selfhost_lsp` sessions do not exercise them. See D-077.
- **The VS Code extension is not published to the Marketplace.** Build the
  `.vsix` locally. It does not download `signal`; install it with
  `cargo install --path crates/train-lsp`.
- **Conductor has not been exercised in a live debugging session here.** (Scripted gdb batch sessions do run in the tests on Linux, for both tools' builds.) The
  launch path and generated configurations are tested, and debug builds emit
  PDB/DWARF line tables and scalar locals, but no debugger was installed on
  the development machine to step through a program. Conductor has no
  adapter of its own and relies on cdb/WinDbg, LLDB, GDB or the VS Code C/C++
  and CodeLLDB extensions.
- **Junction cannot download toolchains.** There are no published release
  artifacts yet, so `junction install` copies binaries from a local build
  directory (for example `target/release`). There is no self-update and no
  `train` proxy on PATH; use `junction run train ...`.
- **Self-host parity** (parity harness through `trainself`, 2026-12-21, Linux
  x86-64): 240 MATCH, 0 MISMATCH, 0 UNSUPPORTED of 240 cases. The harness
  compares diagnostic codes, program output and exit status; the rendering of
  diagnostics is not compared by it. Differences found by a mutation fuzzer
  over `tests/` (not checked in) that no case covers: the self-hosted checker
  can report several type errors of one function in a different order than
  trainc, and in rare programs misses or adds one (a T0022, T0025 reported as
  T0024, an extra T0080, a missing T0039); lexical errors inside an
  interpolation hole can be ordered differently relative to a syntax error;
  unknown `String` methods (`String.insert`) give T0099 where trainc gives
  T0039; an untyped array literal of generic enum values
  (`[Option.Some(1), Option.None]`) is T0099 in the LLVM backend; a local
  named like a boarded carriage hides the carriage for its whole function
  (trainc: only where the local is in scope).
- **Self-hosted floats print through the C library.** `tr_fmt_g` calls
  `snprintf` (`__stdio_common_vsprintf` on Windows) and `strtod` is called from
  `mem.ll`, as `trainc` does; run on Windows and Linux x86-64 (`selfhost_llvm`
  float and cast groups), macOS is untested. Float arithmetic is
  inline LLVM IR, but every cast to an integer is a runtime call. Float equality
  inside an enum payload compares bits, because `trainc` does (`E.A(nan) ==
  E.A(nan)` is true, `0.0 != -0.0` there).
- Self-hosted multi-carriage limits: `railway.math` (`f64`, D-068), `railway.vec`
  and `railway.text` compile through the LLVM path (`run-pass/railway` matches);
  the frozen C emitter rejects `railway.math` with T0099. Dependency packages
  are boarded with `trainself --package NAME=DIR` (D-070). Private field
  access is checked on field reads and `local.field = ..` writes only, a local
  variable named like a boarded module hides the module in that carriage, and
  module names that differ only by `.` versus `_` can collide after mangling.
  Resolver and checker diagnostics name their file in `trainself` (D-076); in
  the frozen C drivers and `trainlsp` they carry byte spans without a file name.
- **`trainlint` (linter in Train, D-074)** matches the Rust linter on every
  Train file of the repository, tasks, `track`, signals and interpolations
  included (`selfhost_lint`: 0 unsupported). As a command it prints a
  line-oriented format rather than the Rust renderer's snippets and does not
  apply fixes; `train lint` and `train repair` of the Train-written tool do.
- **The Train-written compiler's debug information (`-g`, D-086) has been
  checked with llvm-dwarfdump and gdb on Linux only.** CodeView (Windows) and
  Mach-O output are emitted but untested. `trainself -g` keeps `-O1`, so
  locals can be optimised out (Conductor builds of the Train-written tool use
  `-O0`). Methods and generic instances are named without their type or type
  arguments, and there is one compile unit for all files. Ordinary
  `train assemble` in the Train-written tool does not add debug information,
  unlike the Rust tool.
- **The Train-written `train` tool** (D-072, D-078, D-081):
  `speedtest`'s build time includes a second front-end pass.
  Registry requests (`login`, `publish`, fetching on resolve) need the system
  `curl`; the wording of a network failure after "cannot reach the registry at
  URL: " differs from the Rust tool's. The Windows halves of the new runtime
  services (clock, private files, file size, terminal check, unlimited wait)
  are untested, and on Windows the credentials file and curl's request files
  are created without an owner-only ACL, like the Rust tool: they rely on the
  user profile and `%TEMP%` being private. The self-hosted `train` prints
  non-ASCII text in messages as `?` per byte, so both registry clients reduce
  text from the registry to printable ASCII. Compiler diagnostics are drawn like the Rust tool's, in
  both styles and in JSON with `label` and `notes` (D-084); code-generator
  diagnostics (T0099) stay one plain line with an empty `file`. `lint` and `repair` keep a refusal ("cannot inspect", exit 2, nothing
  changed) for a file the Train-written linter cannot model; no known input
  reaches it. `repair` lists repaired files in path order (the
  Rust tool's order is unspecified). `fmt` skips a file larger than 64 MiB.
  The tool needs a core library beside it (or `--core`/`TRAIN_CORE`); there is
  no repository fallback. `--color auto` is `never`. The Windows paths of the
  new commands are untested. Names and paths in messages show non-ASCII bytes
  as `?`. A ticket is compiled from a temporary
  `src/ticket-entry.train` so `board` finds the project's carriages. `test`
  `--timeout` kills the program through `CreateProcess` on Windows and
  `timeout -s KILL` elsewhere; `fs_unix.ll` and the Unix paths have been run
  on Linux x86-64 only (`selfhost_train_tool`, 19 tests, 2026-12-21).
  The tool needs a large stack on Windows (linked with `/STACK`) and `ulimit -s
  unlimited` elsewhere. Fetching and `lib:` system libraries need the platform
  linker search path (`LIB` on Windows) when clang links.
