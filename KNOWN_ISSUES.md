# Known Issues and Limitations

First the defects: places where Train does something wrong or unclear. Then the
limits: things that Train refuses or does not have, by design or because they
are not built yet ([TODO](TODO.md) has the plans). Last, what has not been
tried. A limit is reported with a diagnostic unless its entry says otherwise.

## Open defects

- **`railway.map` and `railway.set` hash without a secret seed.** Whoever chooses
  the keys can make every operation take time proportional to the size. Do not
  use them for untrusted keys in a service. A seed needs a source of
  random numbers in both runtimes.
- **Stack overflow from deep recursion ends the program with the system's own
  signal**, not with a Train panic that names the place.
- **Float literals at the exact edge of a type's range.** `trainself` keeps the
  text of a literal and never decodes it, so one within about 1e-20
  (relative) of the overflow of `f32` or `f64`, or of the underflow of `f64`, can be
  accepted where `trainc` rejects it, or the other way round.
- **Extra diagnostics after another error.** An invalid operand of `?` can
  report generated names and more than one error. With an empty custom prelude
  `trainc` adds `cannot find @err`, which `trainself` does not. After a closure
  syntax error (T0084) `trainc` can report one more code than `trainself`.
- **On Windows the credentials file and curl's request files have no
  owner-only access list.** They rely on the user profile and `%TEMP%` being private.
- **On Windows the Train-written tools cannot use names outside ASCII** in
  arguments and paths: they receive them in the system's code page and show `?`.
- **`trainlsp` sees a file changed on disk only at the next notification** from
  the editor, and offers no completion in a file with another syntax error.
- **`trainfmt` guesses the reason of a failed read or write.** The runtime has no
  `errno`: a file that exists but cannot be opened is reported as
  `Permission denied (os error 13)`, a directory as `Is a directory (os error 21)`.
- **`train add` does not reformat a manifest written on one line**; it inserts
  its line right after the `{` of `dependencies`.
- **Windows output.** Lines end with `\r\n` (text mode). The launchers are `.cmd`
  files: POSIX shells must call `train.cmd` or the `.exe` under
  `toolchains\selfhost\bin`. The Train-written `train run` refuses arguments with
  `"`, `%` or a line break, because cmd.exe would change them (D-112).

## Limits of the language

- **Loans are lexical and cover a whole named local.** Transfers use explicit
  `move`. There are no projected loans, partial moves, first-class references or
  user-defined destructors.
- **Traits** have no associated types, static functions or generic methods, and
  type parameters of structs, enums and trait implementations have no bounds
  (inherent `impl` blocks can have them, D-105). Trait methods share the
  type's method namespace. There are no `impl` blocks for `Vec` or `Slice`, no
  specialised `impl Name<i32>` and no explicit type arguments (`f::<T>()`).
- **Closures** capture by copy only. Only a local can be called (`fs[0](1)` needs a
  `let` first), and `math.add` cannot be used as a value. An unannotated
  `let f = |x| ...` is expanded where it is called, so a body that is never
  called is not fully type-checked.
- **Tasks** are module-local workers with up to 64 scalar parameters and a scalar
  result. Handles cannot be stored, passed or returned. Signals block without a
  timeout and can deadlock, queues are unbounded, and cancellation is
  cooperative (`cancelled()`). An argument of a `track` group that blocks
  keeps its siblings from starting.
- **`==` is not defined for structs, enums and arrays that contain text.**
- **Arrays** hold at most 4096 scalar values (`T0065`), their lengths are integer
  literals, and passing, returning or iterating copies every element.
- **`iter(value)` is reserved** in the iterable of a `for`. Errors are not
  converted by `?`.
- **C imports** take numbers, `bool` and `str` arguments. `str` becomes a
  NUL-terminated `const char*`, so an embedded `\0` ends it early; C must not
  keep or write through the pointer. Nothing checks that a declaration matches
  the C function. **C exports** (D-113) take numbers and `bool`; there are no
  static libraries, and the native back end makes no libraries. A panic ends the
  host process, and what a library built by `trainc` prints can appear before
  what the host has buffered.
- **Raw storage** (D-093) reads and writes `u8` and `u64` only, and its blocks are
  not freed automatically.
- **Identifiers are ASCII.** Floats print in C's `%g` notation (`1e+21`).

## Limits of the compilers

- **`trainself` nests collections five levels deep** (T0099 beyond that) and type
  instances 64 levels. Both compilers stop at 1000 generic function instances.
  It infers a type argument from the arguments and the expected type, not from a
  later use, and takes integer literals up to `u64::MAX`.
- **`trainself` programs are slow to index arrays and `Vec`s**: each access looks
  a handle up and checks it. `sieve` takes about four times the cycles of
  `trainc --release` with clang ([BENCHMARKS](BENCHMARKS.md)).
- **`trainc` does no loop optimisation** (Cranelift) and is about 2x behind
  optimised Rust on `sieve`. Large values travel in registers and return areas.
- **Copies.** Reading an owned value that is stored copies it, `slice` and `for`
  take snapshots, and `trainc` can keep a buffer until a later cleanup. A panic
  exits without freeing. Each instance of a generic function is compiled separately.
- **The native back end** (D-091, D-108) makes Linux x86-64 executables for glibc.
  Elsewhere, musl included, it is refused. It takes 1.4 to 2.9 times
  the cycles of clang -O1, writes no debug information, links only `.ll` inputs, and
  a C symbol missing from libc or libm is found only when the program starts.
- **Clang back end.** When the runtime cannot be merged into the program's module,
  the files are compiled separately and nothing is inlined, without a message.
- **Debug information** covers scalar locals and parameters. `trainself -g` keeps
  `-O1`, so locals can be optimised out; pass `--link -O0`. gdb finds functions by
  names such as `fn_railway.math.gcd`. A Windows build with llvm-mingw has no PDB.
- **`trainc` needs a linker**: MSVC's on Windows, `TRAIN_LINKER` for a foreign
  target, `strfromd` (glibc 2.25 or later) for floats. Cranelift does not support
  Windows arm64 debug relocations.
- **Core library code** can extend `String` only. `String`, `Vec`, `Slice`, `say`,
  `assert` and interpolation are built in ([docs/INTRINSICS.md](docs/INTRINSICS.md)). A custom
  core library must keep `Option` and `Result`.
- **`trainself` needs its library directories** beside it, in `../lib/train`, or named
  by `--core`, `--railway` or the environment. It has no JSON output of its own; `train` has.
- **The bootstrap compilers** (`bootstrap/self`, `bootstrap/main.train`) are kept as
  history and accept the small subset in the specification. In `bootstrap/self` a `bool`
  local needs `: bool`, and a literal left operand takes `i64`.

## Limits of the tools

- **`train run FILE.train` builds every time** and needs a temporary directory from
  which programs may run.
- **`train test`** builds one executable per test and runs them one after another.
- **`train speedtest`** measures whole runs, not functions.
- **`train fmt`** does not wrap long lines and leaves the spacing around `<`, `>` and
  `|` alone. It has no standard-input mode and skips files over 64 MiB.
- **`train inspect`** counts any method call as a write, so some needless `let mut`
  are not reported. It does not look for unused parameters or dead code. The naming
  lints have no automatic fix.
- **`train manual`** prints doc comments as plain text, without `impl` methods or
  dependencies.
- **`train platform`** compiles the whole session for every input, and earlier effects
  (signals, workers, C calls) happen again. Project carriages cannot be boarded.
- **`junction`** installs from a local build directory; it does not download
  releases or update itself.
- **Platform variants** of a carriage are not compared: a function missing from one is
  found when a program that uses it is built for that platform (D-101).
- **Language servers.** `trainlsp` analyses the program again for completion, signature
  help and rename. A rename that would miss a use is refused, comments are not renamed, and
  workspace symbols cover the programs of the open documents. It reads
  dependencies from `freight.lock`, so run `train build` after changing them. `signal`,
  the Rust server, is the reference for the tests: it has fewer features and does not load packages.
- **The VS Code extension is not in the Marketplace.** Build the `.vsix`. It uses the
  `trainlsp` of an installed toolchain.
- **The Rust-free install** takes about 15 minutes, has no `trainc` and no `junction`,
  and on Unix its launchers raise the stack limit, which programs started by
  `train` inherit. Programs with C inputs and `train debug` need clang.
- **Depot.** Archives are not signed, and the first fetch of a version is trusted
  (D-099). A lost password is reset by the operator; there are no organisations.
  Owners can yank a version, not delete it. No checksum covers the README. A restart signs
  everyone out of the website. The server has no TLS of its own and on Windows runs as
  one process per data directory. A build uses one version of each package, and packages
  cannot bring object files. A 2.0.0 toolchain cannot read a manifest with
  `description`, `repository`, `homepage` or `keywords`. The Train-written client needs the system `curl`.

## Not tried

- **Linux arm64** runs in CI with the clang back end; no other arm64 Linux machine was
  used. Windows arm64, MSYS2 clang, and macOS versions other than the CI images were not tried.
- **`trainc` on macOS** is not supported: only its object files are tested. Only x86-64
  Linux and Windows have run its programs.
- **Debuggers.** Scripted gdb sessions run on Linux. No debugger was run on Windows, no
  interactive session was tried, and CodeView output is unchecked.
- **On macOS and Windows** the commands of the Train-written `train` that talk to a registry
  were not run.
- **Race and memory checks** cover the C runtime and chosen programs (ThreadSanitizer, Helgrind,
  DRD, Valgrind), not every program and not `--unstable-raw`. Fuzzing has bounded sizes and times.
