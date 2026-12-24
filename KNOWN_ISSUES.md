# Known Issues and Limitations

- **Tasks, async functions and signals in the self-hosted compiler (D-071)**
  are supported by its only backend, LLVM.
  The pthread half of the task runtime (`platform_unix.ll`) has been run on
  Linux x86-64 only (`selfhost_llvm` task groups and `llvm_tasks_stress_runs`,
  2026-12-20), on macOS arm64/x86-64 runners (2026-12-21) and on Linux arm64
  under qemu-user. Workers and signals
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
  Run on macOS arm64/x86-64 runners (2026-12-21) and on Linux arm64 under
  qemu-user.
  The runtime IR is merged into each program's module and its small functions
  are inlined (D-087). Runtime functions longer than 40 lines stay out of
  line, and the textual merge adds about 0.1 s to building a small program.
  If the merge is refused (metadata, named types or attributes in a runtime
  module, quoted names, a symbol defined twice), the files are compiled
  separately and nothing is inlined, silently; no current test reaches that
  path. The merged link has been run on Linux x86-64, on macOS arm64/x86-64
  runners and for the Windows GNU target under Wine. `selfhost_llvm.rs` still links its test programs against separately
  compiled runtime objects, so it does not exercise the merge;
  `selfhost_trainself`, parity and the train tool tests do. Statistics come from
  the `TRAIN_STATS` environment variable now, not a compile-time flag. It
  compiles floats (D-068), fixed-size arrays and `str` (D-069) and tasks
  (D-071), and rejects what it cannot represent with T0099. The earlier C
  backend is retired (D-089). Checked arithmetic is emitted as a call into `arith.ll`, which
  the merged module lets clang inline. Cast, negation and slice bound panics read as in `trainc` (D-068, D-083). The stage-0 build of the LLVM driver by `trainc` is slow (about 7.5
  minutes to compile itself when measured, D-065); the seeded compiler takes
  about 6 s on its own source with the runtime inlined (2026-12-21). Windows
  has not been re-run since the merged link and the other changes of
  2026-12-20 and 2026-12-21.

- `trainself` finds and checks Railway and the core library like trainc
  (D-076), without trainc's last fallback, the repository copy next to the
  compiler's source tree: pass `--core`/`--railway` or install the
  directories beside it. Its T0089 help says "trainself executable", and a
  missing `core/` is reported before the program is read (trainc reports it
  after parse errors). Diagnostics are rendered like trainc's plain output, on
  standard error (D-084, D-088), code-generation rejections (T0099) included;
  `trainself` has no themed style, colour or JSON output of its own (the
  `train` tool has all three). The stdin front-end test drivers (`validate`,
  `check_paths`) still use the embedded `Option`/`Result` of
  `selfhost/src/prelude.carriage` and, for Railway, the second input line or
  `TRAIN_RAILWAY`.
- Railway and the core library are found at compile time by directory. The
  language server only supports `TRAIN_RAILWAY`/`TRAIN_CORE` and the default
  places, not flags. A custom core library can add or change public types in
  the prelude but the checker still requires `Option` and `Result` for `?` and
  built-in features; `--no-core` compiles without the prelude (`T0091` for the
  names it leaves out); the language server does not offer it.
- `String`, `Vec`, `Slice`, `say`, `assert` and interpolation remain compiler
  built-ins backed by the C runtime; see [docs/INTRINSICS.md](docs/INTRINSICS.md).
  The raw storage primitives exist (D-093) but nothing in `core/` uses them:
  core cannot hold compiled code.
- Raw primitives (D-093) read and write `u8` and `u64` only; there is no typed
  access, `size_of` or `align_of`. Blocks are not owned or freed
  automatically. `TRAIN_STATS` counts live blocks as boxes, per thread; trainc
  has no such counter. A closure body cannot contain an `unsafe` block, so
  `Raw.x(...)` in a closure is `T0020` ("cannot find `Raw`") in both compilers
  rather than a clearer message. `--unstable-raw` paths are not covered by the
  sanitizer, memcheck or race scripts, and no automated test covers them with
  `--backend native`.
- Differences between the compilers that are known and not fixed: with an
  empty custom prelude trainc reports an extra `cannot find @err` for `?` that
  trainself does not; and the panic for a `Vec` index out of bounds names the
  length in programs built by trainself but not in those built by trainc.

- The self-hosting bootstrap/self compiler targets Linux x86-64 via cc.
  It supports one explicit carriage, fixed scalar arrays, functions over
  `bool` and the integer types `i8` to `i64` and `u8` to `u64`, and owned
  `String` and `Vec<T>` values within the limits in the specification.
  Structs, generics, ownership checking, task support and full trainc
  compatibility remain *Proposed*. Large recursive calls can exhaust native
  stack space. The fixed point assumes the same C runtime and tools.
- The self-hosted backend holds every integer in a 64-bit word (`u64` as its
  bit pattern); floats are 64-bit patterns in the same words (D-068). Checked
  width arithmetic is a call per operation into the helpers of
  `selfhost/rt/arith.ll`, which use LLVM's overflow intrinsics; the merged
  module lets clang inline them (D-087).
- Self-hosted generics (no trait bounds) are monomorphized per distinct
  argument *shape*: every integer width is part of the shape, so
  `Pair<i32, i64>` and `Pair<i64, i64>` are distinct instances. Instance
  generation is capped differently from `trainc`: type instances nest at most
  64 deep and the struct and enum tables hold fewer than 990 entries (both
  report T0071), and generic function instances are capped at 1000 as in
  `trainc`. Trait-bounded
  generic functions (`<T: Trait>`) are supported (D-057); explicit type
  arguments and bounds on struct or enum parameters stay
  rejected (T0099). The backend infers type arguments from argument values and
  the expected type of a `let` annotation, function result, `return` or the
  variable, field or element assigned to; a type argument only a later use
  would determine is rejected.
- Self-hosted owned values are freed at scope end, on early exit and on
  overwrite (D-058). A panic exits without freeing. Reads of an owned value
  that is stored copy it, so a copy costs time proportional to its size. A
  freed handle number is reused; the runtime panics on a double free or a use
  of a freed handle. No sanitizer has been run over the generated code; the
  `TRAIN_STATS` live-object counts are the leak check.
- Self-hosted methods cover inherent and trait `impl` blocks on structs, enums,
  built-in scalar types (`bool`, `char`, integers) and generic types
  (`impl<T> Name<T>`, D-062), and methods with their own type parameters,
  bounds included (D-080). `unsafe`, native and `async` methods are not part of the
  language: both parsers reject them with T0010. Impls on `String`/`Vec` are
  T0062. Method bodies of generic impls and generic methods are checked once
  with opaque parameters and once per instance. `pub` on methods is enforced
  across carriages (T0033; the message shows the mangled type name). A
  built-in receiver is dispatched on its integer width, so impls on `u8` and
  `i64` may share method names. A method call
  on a non-place struct value (`a.merge(b).merge(c)`) works only for `self` and
  `&self` receivers. A
  `&mut self` call needs a local or field-path receiver in the backend, and
  `self` by value does not check use-after-move (trainc does not either).
- The active selfhost parser handles traits, impls, closures and explicit
  move and borrow initializers. It does not check ownership or types.
  The lexer decodes escapes and the parser handles interpolation. Identifiers are ASCII.
  After a syntax error the parser recovers as trainc's does and drops the
  failed statement or item (D-083).
  Input is a byte stream on stdin. `load.train` loads named files and boarded
  carriages (`railway.*` modules come from the external Railway directory; dependency packages are named with `trainself --package NAME=DIR`, and
  `manifest.freight` is not read; board names are
  read from source text and a comment inside a `board` path is mishandled).
  The single-module stdin drivers (`main.train`, `validate.train`) do not
  follow `board`; `check_paths.train` and `trainself` do.

  Integer literals are held as `u64` rather than `u128`, so a literal above
  `u64::MAX` is reported at lex time instead of being carried to a later range
  check. Float literals keep their cleaned source text, which the LLVM backend
  hands to LLVM; the compiler never decodes it to a number, so a literal within
  about 1e-20 (relative) of the `f32` overflow, `f64` overflow or `f64`
  underflow threshold is classified on its decimal value, which can differ from
  `trainc` by one rounding.
- Self-hosted native imports: `f32`/`f64` parameters and results are passed
  as C `float`/`double` (D-083). `str` results are rejected by both
  compilers (T0085). `str` arguments work (D-069, `run-pass/foreign_text`).
- Self-hosted closures match trainc (D-079): `fn` values in collections,
  struct fields and enum payloads, contextual function types, and the
  local-expansion form `let f = |x| ...`. Environment blocks are
  reference-counted and freed. Remaining differences: after a parser-level
  closure error (T0084) trainc's statement recovery can report an extra
  cascaded code in unusual shapes (a closure name used as a `match` arm pattern
  gives trainc `T0084 T0010`, the self-host `T0084`). The self-hosted checker reports T0031 as trainc does (D-083).
- Self-hosted ownership checking covers the supported subset only
  ([inventory](docs/OWNERSHIP_DIAGNOSTICS.md)). Task handles (T0087) are checked on a control-flow graph shaped like trainc's TIR (D-088).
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
- Bootstrap subset (`bootstrap/self`) scalar limits: a bool local needs an explicit `: bool`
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
- **Platform variants are whole files and are not compared** (D-101). A
  variant shares no code with the plain carriage, and nothing checks that the
  two offer the same public items: a function missing from one is found only
  when a program that uses it is built on that platform. Both `train` tools
  build and test with the variant of the platform they run on
  (`trainself --platform` and `trainc --target` type-check another);
  `train fmt` formats every `.carriage` file, variants included. The language
  servers use the platform they run on. The Windows `link.exe` line with
  `ws2_32.lib` (D-102) has not been run.
- **Array copies are eager.** Passing, returning or iterating over an array copies every element.
- **Traits have no associated types, static trait functions or generic trait methods**, and no bounds on type parameters of structs, enums or trait implementations (inherent `impl` blocks can have them, D-105). Trait methods share the type's method namespace.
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
  it. No `String`, raw pointers, aggregates, callbacks, variadics or
  returned strings. Objects, archives and system libraries by name
  (`trainc --link-lib m`, `native { m: "lib:m" }`) can be linked. The toolchain cannot verify the ABI of a linked file. Cross-linking task objects
  requires the target build of `tasks.c` and POSIX thread support where applicable.
- **`train run FILE.train` builds the file every time** and needs a temporary
  directory (`TMPDIR`, `TEMP` on Windows) from which programs may run. On Windows
  the Train-written `train` refuses arguments that hold `"`, `%` or a line break,
  because cmd.exe would change them (D-112).
- **Libraries for other languages are shared libraries with scalar functions**
  (D-113). Text, structs and callbacks cannot cross the C ABI, there are no
  static libraries, and the native back end makes no libraries. A panic in a
  library ends the host process. What a library built by `trainc` prints is
  written at once, so it can appear before what the host has buffered.
- **Generic copies are not shared.** Each instantiation is compiled separately, which can grow binary size.
- **Large values are passed in registers and implicit return areas**, not by reference: fine for now, but slow for very large structs.
- **Cross-linking needs a target linker.** `trainc --target T` emits objects for any supported target; producing an executable for a foreign target requires `TRAIN_LINKER`. Only x86_64 Linux (via WSL) and the Windows host have been run; aarch64 and macOS objects are generated but untested, and macOS lacks `strfromd` (floats).
- **Windows requires the MSVC linker** (Visual Studio Build Tools with the
  "Desktop development with C++" workload). Set `TRAIN_LINKER` to override it.
- **macOS: only the Train-written toolchain is supported and tested (CI);
  the Rust tools (`trainc`) are not.** Linux x86_64 is checked with `scripts/cross_check_linux.py` under WSL, not yet in CI.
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
- **Depot registry limits.** Archives and index checksums are unsigned, and
  the first fetch of a version is trusted (trust on first use; D-099). An
  account has no email address, so a lost password can only be reset by the
  registry's operator, and there are no organisation accounts. Owners cannot
  delete a version, only yank it; the operator can take one down. The README
  is sent in a second request after the archive and is not covered by any
  checksum. Website sessions are kept in memory, so a restart of the server
  signs everyone out. Download counts are raw request counts. A
  dependency can name system libraries but not bring object files (D-110),
  and trainlang.xyz refuses such packages until its server is updated. One version of each package name per build.
  The reference server has no TLS of its own. On Windows it must run as one
  process per data directory, and the credentials file is not restricted to
  the owner. A package that uses `description`, `repository`, `homepage` or
  `keywords` cannot be built or installed by a 2.0.0 toolchain. `train add`
  inserts its line right after the `{` of `dependencies` and does not
  reformat a manifest written on one line.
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
- **`signal`, the Rust server, re-checks the whole program on every change** and
  has no completion, rename, references, signature help, semantic tokens or
  workspace symbols; `trainlsp` has them (D-109). It does not load Freight
  dependencies, so `board` of a package reports T0032 in the editor. Go to
  definition covers functions, methods and `let` locals, not types or fields.
- **Limits of `trainlsp`'s navigation (D-109).** Completion, signature help
  and rename analyse the program again for each request. Completion inside a
  file with another syntax error offers nothing. A method call on a value whose
  type name is declared in several carriages is not resolved; a rename that
  would miss such a use is refused. Comments and text in documentation are not
  renamed. Workspace symbols cover the programs of the open documents, not
  every file in the folder.
- **`trainlsp` (the language server written in Train, D-077)** matches Signal
  on diagnostics, hover, definition and outline in `selfhost_lsp`, which
  compares the two servers message for message. It differs in
  `serverInfo.name`, in having more capabilities, in definitions where Signal has none, in the OS wording of the missing-manifest error, in
  definition of names used inside closures that take over a task handle
  (trainlsp answers another range, Signal null) and in the hover range of the
  `if` of an `else if`. It answers definition of locals inside
  first-class closure bodies, which Signal does not. It caches each program's
  analysis until a document is opened, changed, saved or closed, so a file
  changed on disk with no notification is seen only at the next notification.
  It has no `--core` option: the core
  library and Railway are found through `TRAIN_CORE`/`TRAIN_RAILWAY`, beside
  the executable, or in `../lib/train`.
- **The VS Code extension is not published to the Marketplace.** Build the
  `.vsix` locally. It does not download a language server: it uses the
  `trainlsp` of an installed toolchain.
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
  x86-64): 337 MATCH, 0 MISMATCH, 0 UNSUPPORTED of 337 cases, and
  `selfhost_diagnostics` holds every compile-fail case byte-identical to
  trainc with an empty allow-list (D-088). A mutation fuzzer over `tests/`
  (not checked in) found no further difference in its last rounds. Known
  differences: self-hosted T0087 for trait default copies in generic impls
  and default methods on built-in types is not covered by tests.
- **Self-hosted floats print through the C library.** `tr_fmt_g` calls
  `snprintf` (`__stdio_common_vsprintf` on Windows) and `strtod` is called from
  `mem.ll`, as `trainc` does; run on Windows and Linux x86-64 (`selfhost_llvm`
  float and cast groups), macOS is untested. Float arithmetic is
  inline LLVM IR, but every cast to an integer is a runtime call. Float equality
  inside an enum payload compares bits, because `trainc` does (`E.A(nan) ==
  E.A(nan)` is true, `0.0 != -0.0` there).
- Self-hosted multi-carriage limits: `railway.math` (`f64`, D-068), `railway.vec`
  and `railway.text` compile through the LLVM path (`run-pass/railway` matches);
  Dependency packages
  are boarded with `trainself --package NAME=DIR` (D-070). Private field
  access is checked on field reads and `local.field = ..` writes only, a local
  variable named like a boarded module hides the module in that carriage, and
  module names that differ only by `.` versus `_` can collide after mangling.
  Resolver and checker diagnostics name their file in `trainself` (D-076) and
  `trainlsp` (D-077 addendum); in the stdin front-end drivers they carry byte
  spans without a file name.
- **`trainlint` (linter in Train, D-074)** matches the Rust linter on every
  Train file of the repository, tasks, `track`, signals and interpolations
  included (`selfhost_lint`: 0 unsupported). As a command it prints a
  line-oriented format rather than the Rust renderer's snippets and does not
  apply fixes; `train lint` and `train repair` of the Train-written tool do.
- **`trainself` on other platforms (D-092).** macOS: supported through
  `platform_macos.ll`/`fs_macos.ll` (D-097). Not run there: registry
  commands, `train repair`, interactive `train debug`; programs get the default 8 MB main
  stack; only macOS 15 (x86-64) and 26 (arm64) runner images were tested. Windows: run natively on a `windows-latest` runner with
  both clang flavours and under Wine with a Windows clang (D-098).
  Linux arm64 was run under qemu-user, not on hardware.
- **Arrays and Vecs are slow to index in `trainself` programs, with either
  back end.** An array is a handle into a table of heap blocks with one word
  per element, and each access looks the handle up and checks it. `sieve`
  takes about four times the cycles of `trainc --release` with clang and 6.5
  times natively (BENCHMARKS.md). Arrays of fixed size on the stack would
  remove that; this is not started.
- **`trainself --backend native` (D-091, D-094, D-108) is behind clang.**
  On the benchmarks of 2026-12-24 it takes 1.4 to 2.9 times the CPU cycles of
  clang -O1 ([BENCHMARKS.md](BENCHMARKS.md)). Floats and aggregates still go
  through memory, and the larger runtime functions are real calls. It writes no debug
  information, links only `.ll` inputs, assumes glibc at
  `/lib64/ld-linux-x86-64.so.2` (musl is not detected), and reports a C symbol
  missing from libc/libm only when the program starts. An `alloca` inside a
  loop and IR instructions outside the subset `llvm.carriage` emits are
  refused. The refusal on other platforms and the Windows `tr_make_exec` stub
  have not been run there. In `selfhost_native`, `run-fail/concurrent_panic`
  is compared by exit status, stdout and panic prefix only (its stderr depends
  on a race in both builds).
- **The Train-written compiler's debug information (`-g`, D-086, D-090) has
  been checked with llvm-dwarfdump and gdb on Linux only.** CodeView (Windows)
  and Mach-O output are emitted but untested. `trainself -g` alone keeps `-O1`,
  so locals can be optimised out; pass `--link -O0` (debug-profile builds of
  the Train-written `train` use `-O0 -g`). Instance names are built from value
  shapes: `str` prints as `String` and a function type as `fn`. gdb looks
  C-language functions up by their linkage (IR) names, so `break NAME` and
  frames use e.g. `fn_railway.math.gcd`; the DWARF names are trainc's.
- **Core library code (D-095) covers `String` only.** `impl` for `Vec` or
  `Slice` in core is rejected (T0013), and core free functions are private to
  core. Core `String.slice` is about 1.6 to 1.8 times slower than the old
  built-in on the Cranelift path (slice-only microbenchmark, debug-profile
  runtime); there is no measurable difference on the clang path.
- **`railway.map` and `railway.set` hash without a secret seed**, so whoever
  chooses the keys can make every operation take time proportional to the size.
  Do not use them for untrusted keys in a service.
- **`tests/runtime_tasks.c` does not compile against `collections.c`**, so
  `scripts/check_ownership.py` covers `runtime_ownership` only.
- **Windows (D-098).** Train-written tools end their output lines with CRLF
  where the Rust tools write LF. With llvm-mingw, debug builds carry no PDB,
  so `train debug` has no debug information for a debugger; no real debugger
  was run on Windows. The launchers are `.cmd` files: POSIX shells and
  shell-less spawners must call `train.cmd` or the `.exe` under
  `toolchains\selfhost\bin`. There is no native back end and no
  `--from-trainself`. Windows arm64 and MSYS2 clang are untested.
- **The Rust-free install (D-096) was first run only on Linux x86-64.**
  It now also runs on macOS (D-097) and Windows (D-098). The install has no `trainc`
  and no `junction` (no Train port). It takes about 15 minutes. Programs built
  natively have no debug information, `train debug` needs clang, and so do
  native inputs, the program's own or a dependency's. The
  launchers raise the stack limit to unlimited, and programs started by
  `train depart` inherit that limit.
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
  diagnostics (T0099) are located and drawn the same way (D-088). `lint` and `repair` keep a refusal ("cannot inspect", exit 2, nothing
  changed) for a file the Train-written linter cannot model; no known input
  reaches it. `repair` lists repaired files in path order (the
  Rust tool's order is unspecified). `fmt` skips a file larger than 64 MiB.
  The tool needs a core library beside it (or `--core`/`TRAIN_CORE`); there is
  no repository fallback. `--color auto` is `never` on Windows. The Windows paths of the
  new commands are untested. Names and paths in messages show non-ASCII bytes
  as `?`. A ticket is compiled from a temporary
  `src/ticket-entry.train` so `board` finds the project's carriages. `test`
  `--timeout` kills the program through `CreateProcess` on Windows and
  `timeout -s KILL` elsewhere; `fs_unix.ll` and the Unix paths have been run
  on Linux x86-64 only (`selfhost_train_tool`, 2026-12-21).
  The tool needs a large stack on Windows (linked with `/STACK`) and `ulimit -s
  unlimited` elsewhere. Fetching and `lib:` system libraries need the platform
  linker search path (`LIB` on Windows) when clang links.
