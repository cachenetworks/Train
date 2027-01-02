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

## D-009: Value semantics for structs and enums until references exist (2026-12-15)
Structs and enums are copied on assignment and when passed. `&self` methods
receive a copy, and `&mut self` methods use copy-in/copy-out (the callee
returns the updated receiver and the caller writes it back to the place). With
no references in the language, no alias can observe the difference from real
borrowing, so this is sound and keeps the upgrade path open. When v0.3.0 adds
references and the borrow checker, the same surface syntax becomes genuine
borrows, and non-Copy types (`String`) will move instead of copy.

## D-010: Flattened aggregate representation in codegen (2026-12-15)
Aggregates lower to lists of scalar SSA values. An enum is an `i32` tag plus
`i64` payload slots sized for its largest variant. This needs no stack memory
or layout ABI yet, cannot produce memory errors, and lets Cranelift keep values
in registers. Large values are passed and returned as many values, relying on
Cranelift's `enable_multi_ret_implicit_sret`. It will be revisited together
with TIR, a proper memory layout and C FFI (v0.8.0), which need addressable,
ABI-compatible layouts.

## D-011: Railway "event" words are contextual keywords (2026-12-15)
`signal emit listen station couple halt` were reserved, but the language's own
`match` example uses `signal` as a parameter name. They are now identifiers,
recognised as keywords only in the syntactic positions their features will
use. `track` stays reserved because it begins a statement block like `depart`.

## D-012: Arrays are values; array-holding locals live in stack slots (2026-12-16)
`[T; N]` follows D-009: arrays are copied on assignment, when passed and when
iterated. In codegen they flatten like structs (`N` copies of `T`'s leaves),
so passing and returning them reuses the existing machinery. Run-time indexing
needs addressable storage, so a local whose type contains an array (directly or
through struct fields) is kept in an explicit stack slot with one 8-byte cell
per leaf. Every index is extended to 64 bits and compared, unsigned, against
the length before the address is formed, so negative indices fail too. Indexing
a temporary first spills it to a fresh slot. Other locals remain SSA
variables. To bound generated code, a single value may hold at most 4096
leaves (`T0065`). Heap-backed collections will lift this limit.
Alternatives rejected: a compare-and-select chain over all elements, which
costs O(N) per access, and keeping every aggregate in memory, which gives up
register allocation for the common struct and enum case.

## D-013: `as` conversions are checked (2026-12-16)
Rust's `as` silently truncates and wraps (`256 as u8 == 0`, `-1 as u64 ==
u64::MAX`), a common source of bugs. Train already checks arithmetic in every
profile, so `as` follows suit: a value that does not fit the target type
panics. Wrapping and saturating conversions will be explicit library functions.

## D-014: The owned `String` waits for move semantics (2026-12-16)
A heap-allocated `String` under the current copy semantics (D-009) would
either leak or need deep copies plus drop glue on every scope exit, `break`,
`return` and panic path. Both are throwaway work, because v0.3.0 introduces
moves and destruction anyway. `String` is therefore scheduled together with
move semantics. The order within v0.2.0 is now generics, then the ownership
groundwork for `String`.

## D-015: Generics by monomorphisation of checked bodies (2026-12-16)
A generic function's body is checked once with opaque type parameters, so
errors appear at the definition, as in Rust, rather than at each use as with
C++ templates. Each call infers concrete type arguments, and every distinct
instantiation gets a renumbered copy of the AST that is re-checked with the
concrete types. Code generation then compiles copies like ordinary functions,
with no `Ty::Param` reaching it. Re-checking costs compile time but reuses the
whole checker unchanged, and catches size limits (`T0065`) that only concrete
types reveal. Instantiations are capped at 1000 (`T0071`). Without trait
bounds an opaque type supports no operations, which is sound but restrictive.
Bounds come with traits.

## D-016: Generic types are instantiated eagerly into concrete definitions (2026-12-16)
Each use of a generic struct or enum with new type arguments appends a
concrete `StructDef` or `EnumDef` (`Option<u8>`), cached by template and
arguments. Everything downstream (field access, `match`, equality, code
generation) then sees ordinary types, as with generic functions (D-015).
Instances requested while templates are still being resolved are filled in
once all templates are known. A template's self-containment is checked
through its own instance `Name<T>`, and instantiations are capped like
function instances (`T0071`).

## D-017: Minimal traits checked at definition and use (2026-12-16)
Traits declare method signatures only. `impl Trait for Type` registers its
methods as ordinary methods of the type, so monomorphised code calls them
directly, with no vtables or dictionaries. A bounded type parameter can call
its bounds' methods inside the generic body, which is checked once
opaquely. Every call checks that the inferred types implement the bounds, and
a call with an unsatisfied bound is not instantiated. Default methods, `Self`,
associated types and impls for built-in types are deferred: each needs either
`Self` substitution or method keys for built-in types, and none is needed to
make bounded generics useful.

## D-018: Floats are IEEE; float-to-integer `as` is checked; printing uses libc (2026-12-16)
Float arithmetic follows IEEE 754 with no panics, matching hardware and every
mainstream language. Converting a float to an integer is checked like integer
`as` (D-013): NaN and out-of-range values panic instead of saturating. Correct
shortest round-trip printing is subtle, so the runtime tries `%.1g` to `%.17g`
through the C library and keeps the first that reads back exactly (via
`strtod`). Cranelift cannot make variadic calls, so the runtime calls the
non-variadic `__stdio_common_vsprintf` (UCRT) on Windows and C23 `strfromd`
elsewhere. A self-contained formatter (Ryu) can replace this later.

## D-019: Benchmarks compare against Rust with overflow checks on (2026-12-16)
Train always checks overflow and bounds, so the Rust references are built with
`rustc -O -C overflow-checks=on` and use checked indexing. Results are
published only from real runs of `benches/run.py`, with the environment
recorded. Running the benchmarks exposed a crash for frames larger than a page
on Windows; Cranelift inline stack probes (`enable_probestack`,
`probestack_strategy=inline`) are now always on, at a small cost for large
frames only.

## D-020: Default trait methods are copied per implementing type (2026-12-16)
A default body is checked once with `Self` as an opaque parameter bounded by
the trait, which catches errors at the definition. Each impl that keeps the
default then gets a renumbered copy, checked with the concrete `Self` and
compiled like an ordinary method. This is monomorphisation of `Self`,
consistent with D-015/D-017: no vtables, and calls stay direct. Trait methods
of built-in types are compiled from the checker's instance list, because
their keys belong to the type rather than to the impl's module.

## D-021: Collection lifetime and backend selection (2026-12-17)

Use length-prefixed buffers with process lifetime and copy on mutation.
Snapshots remain valid without exposing pointers or requiring drop analysis.
This trades memory for simplicity and makes large growth loops expensive.
Native builds embed a host C object. Cross builds can link the same source
compiled for the target. Collection operations and debug metadata use TIR
so mutable places and named locals have one representation. The original
backend remains a differential reference for the shared language subset.

## D-022: Explicit transfers and scoped aliases (2026-12-17)

[RFC 0001](docs/rfcs/0001-ownership.md) preserves existing snapshot copies.
Transfers are explicit. Loans resolve to owner IDs and end at lexical block
boundaries. Alias reads in value contexts copy values, so no native reference
escapes. Unsafe functions require a reason-bearing call boundary without
disabling compiler checks.

## D-023: Frame reclamation (2026-12-17)

This supersedes D-021's process lifetime. Immutable buffer snapshots allow
each callee to reclaim its own allocations and keep results or receiver
updates in the caller. TIR supplies live roots for intermediate cleanup.
Conservative scanning accepts delayed reclamation for colliding integer
cells. Review this invariant before adding shared mutation or threads.

## D-024: Restricted advanced language and scalar native task boundary (2026-12-17)

[RFC 0002](docs/rfcs/0002-advanced-language.md) defines local snapshot
closures and lowers iterator and propagation syntax to existing checked
expressions. The prelude supplies generic Option and Result while retaining
module-local declarations. Workers exchange only i64 inputs and results;
all group arguments evaluate before spawn, then every private handle is
joined. Signals carry typed scalar bits through synchronized queues.
Thread-local allocation lists keep heap frames isolated. Unsafe C imports
are explicit ABI contracts limited to supported numeric scalars. Reference
escape, general futures and raw pointers remain outside the initial design.

## D-025: Explicit native linker inputs and panic termination (2026-12-17)

Accept target-compatible object and static archive paths in CLI order or in
lexicographic manifest alias order. Linking stays explicit and foreign ABI
contracts remain unsafe. Narrow signed and unsigned C integers use their
respective ABI extension attributes. Use `_Exit(101)` on panic in both the
generated code and C runtime to prevent concurrent execution of exit handlers.
Normal process exit still releases queued signals.

## D-026: Tickets, Inspector lints and verified repairs (2026-12-19)

A ticket's free `fn test_*()` functions (no parameters, no result) are its
named tests. Each runs as its own executable, built by replacing the ticket's
`depart` block, so one failing or hanging test cannot hide another. A ticket
without named tests keeps the old behaviour. Tests are killed after
`--timeout` seconds (default 60).

Lints live in a separate `train-lint` crate, work on the AST only, and are
always warnings with `L` codes. `train repair` applies only fixes that the
linter marks as machine-applicable, re-checks the whole program in memory
and writes nothing if the result has errors. The re-check makes repair safe
even where a lint's analysis is approximate.

## D-027: Rail formats tokens, not the AST (2026-12-19)

The AST drops comments, so Rail formats the lexer's token stream and reads
comments from the gaps between tokens. It changes only whitespace: it fixes
indentation and spacing, collapses blank lines, and expands brace blocks
that already span lines. It never reorders or rewrites tokens. Each output is
re-lexed and must equal the input token for token, with the same comments,
or the file is left alone. That check stands in for a semantic guarantee.

## D-028: Railway is Train source under a reserved prefix (2026-12-19; embedding superseded by D-064)

The standard library is written in Train and compiled with each program, like
any boarded carriage. The sources are embedded with `include_str!`, so a
compiler binary always carries the matching library and no install paths
are involved. `board railway.<name>;` resolves only to embedded modules;
project files cannot shadow them, and an unknown name is T0032. Diagnostics
show the virtual path `<railway>/<name>.carriage`.

## D-029: Freight path dependencies and lockfile (2026-12-19)

Until Depot exists, dependencies are local directories:
`name { path: "...", version: "req" }`. A requirement is exact (`1.2.3`) or
caret (`^1.2`). Resolution is depth-first in name order. It rejects cycles,
a key that differs from the target's package name, unmet requirements, and
one name reached at two directories. Each build has one version of each
package.

A package's modules are boarded under its name, with `-` read as `_`:
`board geo;` loads `src/lib.carriage` and `board geo.a;` loads
`src/a.carriage`. A package prefix takes precedence over local lookup.

`freight.lock` is generated, sorted text listing each package's version,
root-relative path and a checksum of its manifest and sources (SHA-256 since
D-035; FNV-1a before). It is
rewritten whenever it differs, and `--locked` turns that into an error for CI.

## D-030: Platform replays the session as one program (2026-12-19)

The REPL does not interpret Train. It builds a program from the accepted
items and statements plus the new input, compiles it with the normal
pipeline, runs it, and shows only the output after a marker line. This keeps
one semantics and one set of safety checks. The cost is latency and repeated
side effects. A rejected input is never kept.

## D-031: Signal reuses the compiler frontend synchronously (2026-12-19)

The language server checks the project entry on every open, change and save,
with editor buffers overlaid on the file system through `check_program`'s
read hook. Hover and definition queries live in `locomotive::ide` and run on
the server's single thread, because type names render through the checker's
thread-local tables. No incremental computation yet; whole-program checks
are fast enough for current project sizes.

## D-032: Conductor delegates to native debuggers (2026-12-19)

Train emits standard debug information (CodeView/PDB, DWARF), so existing
debuggers can step through Train source. Conductor builds with debug
information and starts the first of cdb, WinDbg, LLDB, GDB or Visual Studio
it finds on PATH. In VS Code, the `train` debug type rewrites itself into a
`cppvsdbg`, `lldb` or `cppdbg` launch. A Train-specific Debug Adapter
Protocol server would duplicate those engines and is deferred until Train
needs views they cannot give (for example aggregate values).

## D-033: Task handles reuse structured-task validation (2026-12-19)

`let h = spawn f(...)` binds the same private handle that `track` uses
internally. `await h` and `cancel h` desugar to that worker's join and cancel
calls; the parser knows which worker from the `spawn` binding. The TIR
flow analysis that already proves `track` handles are joined exactly once now
also runs at check time for every program with workers, so misuse is a
diagnostic (T0087), not a code generation failure. Handles stay out of data
structures, parameters and results. That keeps the analysis local to a
function body.

Cancellation is cooperative: a mutex-guarded per-task flag that workers poll
with `cancelled()`. Killing a thread can leave locks, queues and heap frames
inconsistent, so preemptive cancellation is not offered. The flag is guarded
by a mutex rather than atomics so that Helgrind and DRD can verify it.

## D-034: Function values are code pointer plus collected environment (2026-12-19)

A function value is two leaves: a code pointer and a pointer to a heap buffer
of 64-bit cells holding the captured leaves. The buffer is allocated through
the collections runtime, so the existing per-frame collector keeps it alive
while reachable (it scans the cells, which also keeps captured `String` and
`Vec` buffers alive) and frees it deterministically when its frame ends.
Named functions become values through generated thunks that ignore the
environment, so every function value has the same calling convention:
environment first, then the arguments' leaves. Captures are copies, which keeps
closures free of aliasing and lets the frame collector stay the only
lifetime mechanism.

## D-035: SHA-256 lock checksums and immutable locked versions (2026-12-19)

FNV-1a was replaced by SHA-256 (implemented in-crate and checked against the
NIST test vectors, to avoid a cryptography dependency). The encoding is
length-prefixed so file boundaries are unambiguous. A Depot package
version recorded in `freight.lock` must match its locked checksum. A
mismatch means tampering, because published versions are immutable, so it
is an error, not a silent lockfile update. The lockfile format is
`lock-version = 2`; older lockfiles are rewritten on the next resolution.

## D-036: Train 1.x compatibility and performance (2026-12-19)

Stability covers documented source behaviour on the two validated x86-64
platforms. Rebuild objects when upgrading. Cache immutable host ISA settings
per profile, keeping explicit cross-target requests independent. Only batch
redirected output in programs without workers to avoid shared buffer writes.

## D-037: Bootstrap through a Train bytecode compiler

Keep the Rust toolchain as stage 0 and a differential reference. Stage 1
uses scalar getchar for input, a precedence parser, numeric local slots
and a checked stack interpreter. Buffering the bytecode prevents invalid
trailing input from executing earlier statements. The initial bounds limit
native recursion and repeated value copies. Native code generation and a
fixed-point rebuild remain *Proposed*.

## D-038: Self-host the native subset through C

Keep the earlier bytecode experiment and the production Rust compiler.
Use a separate compiler written in the syntax it accepts. Numbered C
temporaries preserve source evaluation order. The trusted C runtime
implements checked arithmetic, bounded memory and stream operations.
The host driver selects input files and handles cc. Keeping the generated
filename stable removes incidental ELF filename differences from the
two-generation comparison. Compare actual bytes before installing output.

## D-039: Scalar types in the self-hosted subset

The self-hosted compiler tags each value with its scalar type and checks
operands, arguments, returns and assignments against it. Integer operations
use the runtime `calc` at the type's width, so overflow matches trainc.
Mismatches report `type mismatch [T0021]` rather than an i64-specific
message. Literals take the expected type and are range checked. A literal
left operand takes i64 because the left side is emitted before the right
side is typed; this rejects `0 - x` with a narrower `x` instead of guessing.
Bool locals need an explicit annotation to keep the existing rejection of
`let x = 1 < 2;` (tests/bootstrap/self/verify.py) unchanged. Both limits are
*Proposed* to lift later and are listed in KNOWN_ISSUES.

## D-040: Remote Depot protocol: JSON over HTTPS, ustar archives (2026-12-19)

Packages are published and installed over a small HTTP API under
`/depot/api/v1`: an index per name, an archive per version, an authenticated
`PUT` for publishing and `POST /tokens` for issuing tokens. Index entries carry
the SHA-256 of the archive. The client checks that hash before unpacking, so
the index is the trust anchor for transport and storage integrity. Published
versions are immutable (`409`). Ownership is per name and belongs to the token
that first published it.
Alternatives rejected: a git-based index (needs a git client and clones on each
install), an OCI registry (heavier than needed, with a different auth model),
and a binary format (no benefit for source packages of a few kilobytes).

## D-041: Uncompressed, deterministic ustar archives (2026-12-19)

A package is a plain ustar file with sorted entries, zero mtimes and fixed
modes and owners. The same package therefore always has the same bytes and the
same SHA-256. There is no compression, so there is no zlib or gzip dependency,
and the 10 MiB limit applies to the actual content. Only regular files are
accepted, which excludes links, devices and directories. The reader and writer
are small and live in `tar.rs`. The reference server validates the same rules
with Python's `tarfile`, and the Rust tests check both sides.

## D-042: HTTP client is ureq 3 with rustls (2026-12-19)

The standard library cannot do TLS, and the registry is https, so a crate is
needed. `ureq` is a blocking, synchronous client with a small dependency tree.
It runs on rustls, so there is no OpenSSL or other system TLS library to
install. The feature set is `default-features = false`, `rustls-no-provider`
and `platform-verifier`. ureq does not pick a crypto provider by itself and
panics on the first https request if none is set, so `registry.rs` passes the
provider explicitly, with `rustls` as a direct dependency. A regression test
reaches the TLS layer to keep this from breaking. The provider is aws-lc-rs,
rustls's current default. The ring provider was tried first, but rustls 0.23.48
deprecates it because it has no post-quantum key exchange. The cost of aws-lc-rs
is a C build of AWS-LC through CMake and `cc`. It took about 85 seconds here, and
it needs a C compiler and CMake wherever `train` is built from source. Certificates
come from the operating system's store, so no CA list is bundled and corporate
certificate authorities work. Redirects are off and timeouts are set, so
credentials are never forwarded and requests cannot hang. `serde_json`, already a
workspace dependency, parses index and token replies. The lockfile gained only new
packages and dependency-list entries. No existing package version changed.
`#![forbid(unsafe_code)]` still holds for `train-cli`.

## D-043: `train publish` uploads by default; `--local` keeps the old behaviour (2026-12-19)

The default registry is `https://trainlang.xyz`, so `train publish` uploads
unless `--local` or a different `--registry` is given. `--local` copies into
the directory Depot, which keeps the earlier workflow and its tests working.
Publishing is irreversible, so the risk of a mistaken upload is real. It is
limited in three ways: the upload needs a token that `train login` stored for
that registry, nothing is sent without one, and the package is fully checked
first. Choosing a default that uploads was a deliberate trade-off against
requiring `--registry` on every publish. The `--local` flag is the documented
way to avoid it.

## D-044: Installing fetches only what the local Depot lacks, and honours the lock (2026-12-19)

Resolution contacts the registry only when no local version satisfies a
requirement. A version pinned in `freight.lock` is fetched exactly, so a newer
release does not change a locked build, and the lock is checked as before.
Otherwise the newest matching version is fetched. Fetched packages are cached in
the Depot as if they had been published locally. That keeps `Source::Depot`,
`--locked` and the tamper checks unchanged. The remaining trust-on-first-use
gap is documented in SECURITY_REVIEW.md.

## D-045: Token storage: a per-registry credentials file, hashed on the server (2026-12-19)

The client keeps `[registry URL]` sections with `token = "..."` in
`~/.train/credentials` (or `$TRAIN_HOME/credentials`), with mode 0600 on Unix.
Tokens are keyed by URL, so a token for one registry is never sent to another.
The OS keychain was rejected because it would add a platform-specific
dependency to a language toolchain. The server stores only SHA-256 hashes of
tokens, and each token has an owner id that is not derived from the token.

## D-046: Reference server in Python stdlib, outside the website (2026-12-19)

`scripts/depot_server.py` is standard-library Python. It is separate from the
website, which is deployed independently. It exposes `handle(method, path,
headers, body_reader, client_ip=..., depot=...)`, so another `http.server`
application can mount it. Rate limits are per IP in a sliding window, counted
before authentication, and the limits are configurable. Storage is plain files
under one directory, written atomically within one process. A database or
multiple workers would need a different design, which is out of scope here.

## D-047: Owned String and Vec in the self-hosted subset

Owned values are handles into a runtime table in bootstrap/self/rt.h, so
every value in generated C stays an `I`. The compiler tags them as String
(3) and Vec<T> (1100 + the tag of T). Tags at or above 1000 are owned, and
the helpers `isheap` and `isvec` test them.

Reads copy. Trainc copies ordinary bindings and arguments, so a shared
handle would be observable after `let mut b = a; b.push_str(...)`. The copy
happens in `expr`, unless the caller only borrows the value. Interpolation,
`say`, `==`, and `push_str` arguments borrow. They set a flag that the next
`expr` consumes (`expr_borrow`). Method receivers and indexes read the
symbol directly and never copy.

Nothing is freed before exit. A copy has exactly one owner, so freeing at
scope end would be safe. The subset cannot yet know where scope ends are
reached by `return`, `break` and `continue` without the drop bookkeeping,
and a missed path would be a use after free. So values leak until exit
and the process panics with `allocation failed` (101) when the heap cannot
grow. This is recorded in KNOWN_ISSUES.

Vec elements are scalars stored as `I`, so every width fits and `bool`
elements are 0 or 1. Owned values are rejected as array elements and as
Vec elements, because copies of shared-storage elements would have to be
deep copies. Interpolated literals are Strings only where a String is
expected, matching trainc's `T0031` rule. Plain literals stay `str`.

The move keyword and ownership checks are not implemented, so `move` is an
undefined name. Each unsupported form is a diagnostic, not a miscompile.

## D-048: Self-host by porting trainc into Train in `selfhost/` (2026-12-19)

Instead of growing the `bootstrap/self` subset, the self-hosting compiler is a
port of the Rust `trainc` into the full Train language: an ordinary Freight
project in `selfhost/`, compiled by `trainc`, that will emit C and grow to
language and tooling parity before it compiles itself. The subset in
`bootstrap/self` is kept as a reference and for the verified fixed point.

The order follows the Rust compiler: lexer, parser/AST, type checker,
ownership, lowering, C emitter, then a self-compile fixed point and a full
differential test against `trainc`. Each stage is validated against `trainc`
before it is relied upon.

Stage 1 (the lexer) consumes a `Vec<i64>` byte buffer rather than a file,
because the full language does not yet expose file I/O or per-byte `String`
access; a later runtime shim adds real file reading. Integer literals are held
as `u64` (not `u128`), float literals keep their cleaned source text (no bit
decoding yet), and source is assumed ASCII outside comments. These Stage 1
limits are in KNOWN_ISSUES.

## D-049: Arena AST for the self-hosted compiler (2026-12-19)

The full Train language has no `Box` or other pointer indirection, so the
self-hosted AST (`selfhost/src/ast.carriage`) cannot use directly recursive
enum or struct types. Instead it is an arena: `Ast` holds parallel `Vec`s of
nodes (`exprs`, `stmts`, `lets`, `blocks`, `types`, `params`, `fns`, `items`),
and every node refers to its children by `u32` index into those `Vec`s. A
missing optional child is the sentinel `none_id()` (`u32::MAX`). This keeps
every node a fixed-size value the language already supports (scalars, `String`
and `Vec<u32>` payloads), and makes later passes able to attach side tables
keyed by node index, as the Rust compiler attaches information by `ExprId`.

The parser (`selfhost/src/parser.carriage`) is recursive-descent with a Pratt
loop for binary precedence, matching the operator table in
`crates/train-parser`. It never stops at the first error: an unexpected token
becomes a diagnostic plus a best-effort node, and the statement and item loops
bump the cursor if a sub-parse made no progress, so parsing always terminates.
Stage 2a parses items (`fn`, `depart`, `board`, `carriage`), types, blocks and
the expression grammar; declarations, `match`, `for`, closures, struct and
array literals and interpolation decoding are Stage 2b and are reported rather
than miscompiled where they appear.

## D-050 Checked scalar construction and streamed parser input

Use checked u32-to-char conversion so the Train lexer can reconstruct
non-ASCII text without an unchecked native escape hatch. The runtime shim
sets binary stdin on Windows to preserve byte offsets, distinguishes I/O
errors from EOF and provides process failure status. Train handles decoding,
input size limits and diagnostics. Binding modes survive into the AST for
future ownership analysis.

## D-051: Differential parity harness is an ignored cargo test with a checked-in baseline (2026-12-20)

The self-host versus `trainc` comparison over every `tests/` case lives in
`crates/locomotive/tests/parity.rs`, not an xtask, so it reuses
`locomotive::check_file` and the temp-dir helpers and needs no new crate. The
full run is `#[ignore]` (it shells out to `train run` and a C compiler per
case): `cargo test -p locomotive --test parity -- --ignored --nocapture`. It
classifies each case MATCH, MISMATCH or UNSUPPORTED (no driver, no C
compiler, or the self-host reported T0099), prints a table, and writes
`target/parity-report.json`. The default-suite guard is
`tests/parity-baseline.txt`, a list of cases that must keep matching: the
ignored run fails if any listed case regresses or any MISMATCH appears, and
`TRAIN_PARITY_UPDATE=1` regenerates the list. The default `cargo test` only
checks the baseline names real cases, so it stays fast. The self-host drivers
are `selfhost/src/validate.train` and `compile.train` (stdin source), run via
`train run`; where they do not exist the case is UNSUPPORTED.

## D-052: Self-hosted ownership checking mirrors trainc's CFG analysis with state merging
The self-hosted checker is a single AST walk, while `trainc` runs a move
analysis over the TIR control-flow graph. To match it, `match` arms start from
the pre-arm state and fall-through states are unioned exactly; loop bodies are
checked twice with `continue` states feeding the back edge and `break` states
forming the loop exit; a diverging body contributes no flow. Mutating built-in
methods reserve their receiver while arguments are evaluated, as
`reserve_receiver` does. Writes to an immutable owner report T0022 only. Rules
for constructs the subset rejects (closures, tasks, slices) are listed as not
applicable in `docs/OWNERSHIP_DIAGNOSTICS.md`.

## D-053: Module loading through a read-only file shim

The self-hosted compiler loads files via `selfhost/runtime/files.c`: the
program builds a path one byte at a time (`loco_path_push`), opens it read-only
(`loco_file_open`), streams bytes (`loco_file_next`) and closes it. One file is
open at a time, paths are capped at 4096 bytes, NUL bytes invalidate the path,
nothing is written, and I/O errors exit with status 102. The entry path arrives
on stdin because Train has no `argv`. `loader.carriage` mirrors
`check_program_with` in `crates/locomotive`: lookup next to the boarding file,
then the entry file's directory, with cycles and duplicate-alias rules intact.
Module names are recovered from item spans because `String` has no per-byte
access. `railway.*` and Freight packages are rejected with T0032 until
supported. The loader is a separate driver (`load.train`) so `check.carriage`
and `emit.carriage` stay single-module until cross-carriage resolution lands.

## D-055: Cross-carriage resolution by merging into one arena

`loader.load` now parses every module with `parser.parse_into` into one shared
`ast.Ast` and records, per module, the arena sizes at its start (`marks`,
stride 8: exprs, types, pats, items, lets, params, fors, closure params).
`modules.resolve` then rewrites each module's nodes in place so the unchanged
single-file checker and C emitter see a flat program: a non-entry module's
functions, structs and enums are renamed `<module>__<name>` (dots become `_`;
the entry keeps plain names), and `alias.f(..)`, `alias.S { .. }`, `alias.T`
and `alias.E.V` (expression and pattern) are replaced by the mangled name.
Visibility is enforced on qualified references with trainc's codes: T0032
(module not boarded in this module, for types and struct literals) and T0033
(private function, struct, enum, or private field in another module's struct
literal). A boarded alias is not treated as a module when a local, parameter,
`for` variable or closure parameter of the same name exists in that module.
The checker takes `check_program` to accept `board`/`carriage` items already
validated; plain `check` still rejects them with T0099. Alternatives rejected:
a per-module checker with a shared symbol table (every checker path would
change while other agents edit it) and remapping ids when merging arenas.
Limits: private field access through `.` (needs types) and `railway.*` or
package modules are not handled; diagnostics from the resolver and checker
carry spans without a file name.

## D-054 Self-hosted generics by monomorphization

The self-hosted checker and C backend support generic functions, structs and
enums without trait bounds. Bounds (`<T: Trait>`) are detected by the parser
(`Ast.bounded_starts`) and rejected with T0099; trait bounds, `impl<T>` and
generic methods are left to the traits work.

Checker: `Ty` gains `Param(u32)` (code `3000 + i`, extending the flat integer
`ty_code` encoding so `Ty` stays `==`-able). A generic struct or enum is a
*template* entry in the ordinary `structs`/`enums` tables whose fields mention
its `Param`s. Each `Name<args>` is an *instance*: another ordinary table entry
(`tmpl`, `targs`) created on first use, cached by `(template, args)`, with
fields substituted from the template once the templates' own fields are
resolved (`fill_pending`), so every other check sees instances as plain types.
A generic function keeps one signature over `Param`s plus a `GenFn`; a call
unifies parameter types with argument types, first seeding from the expected
type as `trainc` does, reporting T0070/T0021/T0071. Its body is checked once
generically (opaque `Param`s) and once per distinct instance (`check_inst`),
dropping repeated diagnostics, which is what catches polymorphic recursion
(T0071). A body whose generic check failed is not instantiated.

C backend: the emitter has no type table, only value *shapes* (display kind,
struct, enum, element kind), so it monomorphizes on shapes. A call evaluates its
arguments, binds type parameters by unifying declared type expressions with the
shapes (and with an expected shape from a `let` annotation, function result or
`return`, propagated through `if`/`match`/blocks), then emits at most one C
function `fn_<name>__g<n>` per distinct shape tuple, in a separate buffer so
it can be nested inside the function being emitted. Struct and enum instances
are laid out on demand (`St<n>`/`En<n>` appended after declared types) and
typedefs are emitted last, in dependency order. Instance numbers follow
first-use order, so output is deterministic. The result of `if`/`match` is now
declared after its branches so it can have a struct or enum C type.


## D-056: Self-hosted integer widths (i8..u64)

The self-hosted checker and emitter support the fixed-width integer types i8, i16, i32, i64, u8, u16, u32 and u64 in addition to the default integer type. `check_with` returns diagnostics together with a per-expression type code, exposed through `check`, `check_types`, `check_program` and `check_program_types`. `emit.generate(tree, types)` takes the same tree that was checked plus the type codes, so the emitter picks C types and literal suffixes from checker results instead of re-inferring them. Drivers that run the prelude must check and emit the same prelude-augmented tree.

## D-057: Self-hosted traits by registry, `Self` parameters and per-impl method copies

*Proposed.* A trait is a `TraitInfo` holding method signatures resolved with a
fresh `Ty.Param` standing for `Self`. `impl Trait for Struct` registers its
methods as ordinary methods of the struct (trait and inherent methods share a
namespace, as in trainc), re-resolves each trait signature with `Self` bound to
the struct and compares receiver, parameters and result (T0073), and copies
every default method the impl does not override as a `Method` with an `origin`.
Default bodies are checked once with `Self` opaque; a failing body is not
checked again per impl (as trainc). `<T: A + B>` is kept by the parser as the
text `T: A + B`; `ast.bare_name`/`ast.bound_names` split it. Bounds become
(param, trait) pairs; a method call on a `Ty.Param` receiver must come from a
bound (T0039) with `Self` substituted by that parameter, a call checks each
bound against the inferred argument (T0074, no instance after a failure), and
instance bodies are re-checked with concrete types so the call resolves to the
struct's method. The C backend has no type table, so dispatch is free: an
instance's receiver value already carries its struct. Trait method nodes are
never emitted as plain functions; each impl contributes `mt_<sidx>_<name>`
for its methods and for defaults it inherits. Checker diagnostics are sorted
by position because trainc sorts them. Impls on enums, built-in types and
generic types, generic trait methods and bounds on type declarations are
rejected with T0099 until the method machinery supports them.

## D-058: Self-hosted C emitter copies owned values at every copy point and frees them at scope end

Date: 2026-12-20. Scope: `selfhost/src/emit.carriage`, `selfhost/runtime/strvec.h`.

Value semantics. Train copies on `let b = a`, so the emitter does too. Every
expression yields either an alias of an existing owner (a variable, field or
element read) or a fresh object. A consumer that keeps a value (`let`, struct
and enum literal fields, call and method arguments, `push`, element and field
stores, `return`, block and branch results) calls `own`: a fresh temporary is
taken over and an alias is deep-copied (`str_copy`, `vec_copy`, generated
`cp_St`/`cp_En`). Only `let b = move a;` transfers without copying; the source
is then marked dead (`-1` for a handle, `kl_St` for a struct, `tag = -1` for an
enum). Reference bindings (`&`, `&mut`), pattern bindings and `&self` are
non-owning aliases, so `move` of one copies.

Freeing. Owning locals, parameters, `self` by value, loop variables and the
hidden `for` snapshot are freed when their scope ends, and on `return`,
`break` and `continue` for the scopes they leave. Fresh temporaries nobody
consumed (for example an argument to `say`) are tracked in a `pending` list
and freed when their statement ends. Assignment frees the old value after the
new one is computed. Dead markers make the scope-end free of a moved-from owner
a no-op, which handles conditional moves without drop flags.

Runtime. `str_free`/`vec_free`/`box_free` return slots to an intrusive free
list (a dead slot has `cap == -1` and its `len` links the next free slot), so
handles are reused and a loop that allocates uses bounded memory. Freeing
twice, or using a freed handle, panics (status 101) instead of corrupting the
heap. A `Vec` records its element kind on `push` (`vec_pushk`), which lets
`vec_free`, `vec_copy` and `vec_slice` drop or deep-copy String and boxed
struct/enum elements; the emitter installs hooks (`cp_elem`, `dr_elem`) for the
generated types. `vec_slice` now deep-copies, so `for x in v` snapshots no
longer share objects. Building the generated C with `-DTRAIN_STATS` prints live
and high-water counts at exit; `selfhost_ownership.rs` asserts zero live
objects after every program, which is the leak and double-free check used in
place of a sanitizer (none is available in this environment's toolchain).

Limits unchanged: `if`/`match` cannot yield a struct or enum value, and a `Vec`
inside a struct still cannot be mutated in place (the checker rejects it).

## D-059: Self-hosted closures use environment blocks and a contextual `fn` type

A function type is `Ty.Fn(i)`, an index into a table in the checker, so `Ty`
stays `==`-able (`ty_code` 3000 + i). A closure is checked as its own
function: no enclosing loops or result type, and a stack of local-count marks
identifies outer locals, which are copy-captured. Reads of an outer alias,
writes rooted at an outer local and `return` without a known result type
report T0088 as in train-types; parameters take their types from annotations
or the expected `fn` type, otherwise T0088. A moved captured local moves the
closure's own copy. `let name = |..| body;` (no `mut`, no type) is trainc's
older local-expansion form, so its T0084 rules (value expressions only, call
directly, no shadowing, arity) are reproduced; its parameters must be
annotated (T0099 otherwise) because the self-host does not infer them from
call sites.

The emitter represents a function value as an `I` handle to a heap block
`[code pointer, captured words...]`. A closure body is lifted to
`static R cloN(I env, params...)`, which reloads its captures (structs and
enums boxed with `box_mem`); a named function used as a value gets a thunk
`frN`. Both are placed before the function bodies. A call casts the code
pointer to the signature recorded in a per-type shape table (`EFn`). The
emitter has no types, so the checker's contextual `fn` type is re-derived by
passing the expected shape to call arguments, annotated `let`s, function
tails and `return`s; a closure with unannotated parameters and no such
context is rejected with T0099 rather than guessed. Owned captures (`String`, `Vec`, structs and enums holding them) are deep-copied
into the environment at closure creation (D-058 helpers), as trainc snapshots
them; the body reads them as non-owning aliases and copies on use. A closure
body frees its own parameters and temporaries. Environment blocks and the
copies they hold are never freed.


## D-061: In-place collection updates with copy marking (2026-12-20)

trainc's runtime (`crates/locomotive/collections.c`) treated every buffer as
an immutable snapshot: `push`, `pop` and each element write copied the whole
buffer. Building a vector of n elements cost O(n^2) time, and the self-hosted
compiler built by trainc could not type-check its own parser in two minutes.

Buffers are now updated in place unless they may be named twice. Code
generation marks the buffers named by a copied value shared (op 19) wherever
a value is duplicated: `let`/assignment from a place, struct, enum and array
construction, closure captures and by-value arguments. The runtime marks the
inner buffers of a clone, a slice, `Vec.from` and a pushed element. A
`&mut self` receiver is not marked, because the caller's copy is overwritten
by the writeback; instead the receiver's path is made unique before the call.
Mutation of a shared buffer clones it first (op 18 for element writes). The
shared flag is sticky, so a buffer copied once costs one clone later.

The frame collector had relied on callees never writing into caller buffers.
Frames are now identified by depth instead of by a list node, records form a
doubly linked list ordered by depth, and a pointer stored into a buffer in
place moves every newer buffer it reaches into that buffer's frame (op 17,
"adopt"). A sweep therefore still only follows the current frame's records.
Pointer-free buffers are never scanned, and sweeps run only after the bytes
allocated since the last sweep reach twice the surviving size (at least
1 MiB), so their cost is amortised.

Alternatives rejected: reference counting needs increments and decrements at
every copy and drop in generated code; a persistent vector changes the buffer
layout that generated string printing reads directly.

Measured on the development machine (Windows, release build): 160,000 pushes
went from 33.9 s to 0.23 s.

## D-060: Self-hosted Railway modules are embedded as byte arrays; field privacy is checked in the checker

`selfhost/src/railway.carriage` holds the `railway.math`, `railway.text` and
`railway.vec` sources as `Vec<i64>` byte lists (the language has no per-byte
`String` access, as in `prelude.carriage`). `loader.queue` adds a `railway.*`
target like a file module, with the display path `<railway>/railway/x.carriage`.
This keeps the self-host independent of the working directory and of
`crates/locomotive`. The cost is a generated file; the test
`railway_embed_is_current` fails if it drifts from `crates/locomotive/railway`.
Unsupported constructs inside them (floats, `Option<u64>` results) are
rejected by the existing T0099 paths.

Private field access through `.` needs types, so it lives in `check.carriage`:
`modules.resolve` returns `owners` (module of each struct node) and the loader
`marks`; `check_program_in` maps the base expression id to its module and
reports T0033 on reads and `local.field = ..` writes when the field is not
`pub`. The path drivers continue to the type checker after T0033-only resolver
errors so every private access is reported, as in trainc.

## D-062: Self-hosted impls on enums, built-in and generic types

*Proposed.* A method is filed under an owner code (`check.owner_of`): the
type's `ty_code`, with an instance of a generic type mapped to its template, so
`impl<T> Pair<T>` serves every `Pair<..>`. `Method` records `selfty` (the code
of `Self`, for a generic impl the instance `Pair<T>` over the impl's own
parameters) and the impl's `gnames`/`gparams`; `self_ty` is now a type code.
Like trainc, an impl's generics must be exactly the type's parameters in order
(else T0013), bounds on struct, enum and impl parameters are T0013, an
inherent method may not share a variant's name (T0025) and `impl` on a
non-scalar built-in is T0062. A call substitutes the impl's parameters with the
receiver's type arguments, or infers them from the arguments and the expected
type for an associated function. Generic-impl bodies are checked once with
opaque parameters. In the C emitter `EMeth.key` is the same code; a value finds
its methods through `owner_key` (struct or enum index, template for instances,
else the integer kind, which carries the width), `Self` is a shape
(`cur_selfv`) rather than a struct index, and each instance of a generic impl's
method (`MInst`) gets its prototype immediately and its body from `run`'s
top level, because nesting instance bodies overflows the 1 MiB stack of the
compiled self-hosted compiler.

## D-063: Self-hosted boxed payloads, nested collections and lent `&self`

*Proposed.* In the self-hosted C emitter an enum payload that is a struct or
an enum is stored as a pointer to a heap box (`box_mem`), so every enum keeps
a fixed layout of `I` words and recursive types such as an expression tree
work. Copy, drop and equality helpers dereference the box. A `Vec` element
code of `1000000 + inner` (`vbase()`) marks a nested `Vec`, and the runtime's
`vec_copy_elem`/`vec_drop_elem` recurse on it; the checker encodes `Vec` and
`Slice` in `ty_code` the same way and rejects more than five levels (T0099),
which keeps `Ty` a plain comparable integer.

A `&self` receiver is passed as a shallow alias: the caller keeps ownership
and the callee neither copies nor frees it. The borrow checker already
guarantees the receiver is not written during the call. Before this, each
`&self` call deep-copied the receiver, which made the compiler quadratic on
its own source (every lexer `peek` copied the source buffer). By-value
`self` is copied by the caller and freed by the callee. Alternative
considered: reference counting every handle; rejected for now because the
lent receiver removes the dominant cost with no runtime change.

## D-068: Floats and scalar casts in the Train-written compiler

*Proposed.* `f32` and `f64`, float literals and `as` between integers, floats,
`char` and `bool` work through `trainself` and match `trainc`.

- **Value model.** Every scalar stays an `i64` word. A float is its bit
  pattern: an `f64` as its 64 bits, an `f32` as its 32 bits zero-extended.
  Structs, enum payloads, `Vec` elements, generics, closures and function
  signatures need no change; display kinds 112 (`f32`) and 113 (`f64`) join the
  integer kinds, and the checker's type codes 12 and 13 map to them. Operations
  `bitcast` (an `f32` also `trunc`/`zext`) to `float`/`double` at the use site
  and back, so LLVM sees ordinary IEEE arithmetic: `fadd fsub fmul fdiv fneg`,
  ordered `fcmp` for `< <= > >= ==` and unordered `une` for `!=`. Nothing
  panics on float arithmetic. Alternative considered: real `double`/`float`
  SSA values and allocas; rejected because it would touch every place a struct,
  enum, vec slot or closure environment is built.
- **Literals.** The compiler has no floating point, so a literal's spelling is
  analysed as a decimal (`token.Dec`) and handed to LLVM as text:
  `bitcast double 0.1 to i64`, with `fptrunc double .. to float` for `f32`, the
  same double rounding as trainc's `v as f32`. The lexer reports `T0004` for a
  malformed spelling and for one that rounds to infinity, by exact decimal
  comparison with 2^1024 - 2^970; the checker reports `T0027` for an `f32`
  literal at or above 2^128 - 2^103; the backend writes 0.0 for a literal below
  half the smallest `f64` (LLVM would call it an underflow). Literals within
  about 1e-20 of those thresholds are decided on the decimal, not the rounded
  double.
- **Printing** is `rt.carriage`'s `push_float`: NaN, `inf`, `-inf`, else the
  shortest `%.Ng` (N from 1 to 17) that reads back equal (as an `f32` for
  `f32`), exactly trainc's `__train_print_f64`. Train cannot format a float, so
  `mem.ll` has the primitives (classify, widen, `strtod`, compare) and each
  platform file `tr_fmt_g`, which calls the C library's `snprintf` (UCRT's
  `__stdio_common_vsprintf` on Windows). This is the one place the runtime
  needs libc beyond `malloc` and friends. Tested against trainc on 759 random
  literals (as `f64` and `f32`), against a Python implementation of the same
  algorithm on special values, and by `selfhost_llvm`'s float corpus.
- **Casts.** Int to float uses `sitofp`/`uitofp`; float to float `fpext`/
  `fptrunc`; float to int is `rt_ftoi` in `arith.ll`: truncate toward zero,
  panic for NaN or a value outside the target (signed: `lo <= x < hi`;
  unsigned: `-1 < x < hi`), as trainc does. Range panics now name the target
  (`value out of range for `u8` in `as` conversion`), and negation has its own
  check (`attempt to negate with overflow`), fixing `cast_overflow` and
  `negate_overflow`. The checker's rules are trainc's: any numeric to any
  numeric, `bool` and `char` to integers only, `u8`/`u32`/`char` to `char`.
- **Equality.** Struct floats compare with `fcmp oeq` (NaN differs, `0.0 ==
  -0.0`). trainc compares enum payload cells as integers, so a float inside an
  enum equals another when the bits do (NaN equals NaN, `0.0` differs from
  `-0.0`); the backend copies that quirk, including for structs reached through
  an enum payload (a second `eqb_St` helper compares their floats as integers).
  *Superseded by D-114: floats compare as numbers everywhere.*
- **Not done.** Floats in `unsafe extern "C"` signatures are rejected with
  T0099 (trainc allows them). The C emitter was not extended: it rejects float
  types and literals with T0099 as before.
- **Bootstrap.** `trainself_bootstrap.py` now iterates until two consecutive
  generations agree, since a seed built before a code generation change needs
  one more round.

## D-067: The LLVM path has no C: Train runtime, IR shims, IR seeds, `trainself`

*Proposed.* The project owner asked for the compiler to be entirely in Train
and to reach machine code through LLVM, with no C. The LLVM backend now links
`selfhost/rt` instead of the C headers, and `rt_export.c` is removed:

- `rt.carriage` (Train) is compiled by a library mode of the backend
  (`llvm.generate_lib`): functions are named `rt_<name>`, there is no `main`,
  and runtime entry points are defined, not declared.
- `arith.ll` holds checked arithmetic (overflow intrinsics). It stays a call
  per operation for now, so panic messages are identical; inlining is open.
- `io.ll` (standard input, source files, `TRAIN_RAILWAY`) and `cli.ll`
  (arguments, own path, environment, output file, running a command) replace
  the C shims under the same `loco_*` names. Platform differences live in
  `platform_windows.ll` and `platform_unix.ll`. These are IR, not Train,
  because Train cannot pass a C string or hold a `FILE` pointer.
- Leak statistics are requested with the `TRAIN_STATS` environment variable
  and printed by an `atexit` handler (`exit.ll`), since nothing is compiled
  with flags any more.
- `trainself.train` is the command line. It writes IR by redirecting standard
  output to the file, then runs clang on the IR and the runtime files.
- Bootstrap: `selfhost/seed/trainself.ll` and `rt.ll` are the compiler's own
  IR output. clang links them, and the result must reproduce both seeds.
  The seeds are large (about 8 MB of text) and change whenever `selfhost/src`
  or `selfhost/rt` changes; that is the cost of a bootstrap that needs neither
  Rust nor a C compiler. The C emitter and its seed are kept until the LLVM
  path is validated on Linux.

LLVM itself and the C library remain dependencies, as they are for Rust.

## D-066: The self-hosted runtime is written in Train over LLVM IR primitives

*Proposed.* The project owner wants no C in the Train-written compiler's
toolchain. The string/vector/box runtime is therefore ported to Train
(`selfhost/rt/rt.carriage`). Train has no raw pointers and no global
variables, so a minimal layer is written directly in LLVM IR: load and store
at an address, an indirect call, unsigned divide by ten, 16 words of state
(`mem.ll`), and one byte to standard error per platform. Addresses are `i64`
values and the C library is reached through `unsafe extern "C"` declarations,
as Rust's standard library does. The runtime uses only integers, functions
and loops, never `String` or `Vec`, because those compile into calls to it.
Checked arithmetic stays a compiler concern (LLVM overflow intrinsics), since
it needs wrapping and unsigned operations the language does not have.
Alternatives considered: adding raw-pointer intrinsics to both compilers
first (larger change in two code generators; can follow later and replace
`mem.ll`), or keeping the C headers (rejected by the owner).

## D-064: Railway and the core prelude are external libraries (2026-12-20)

Railway moved from `crates/locomotive/railway` (embedded with `include_str!`,
a hard-coded module list, virtual `<railway>/` paths) to a top-level `railway/`
directory, and the `Option`/`Result` declarations moved from a Rust function in
`train-types` to `core/prelude.carriage`. Each directory has a manifest
(`railway.toml`, `core.toml`: name, version, supported compiler version
prefixes). `trainc` finds them at run time: `--railway`/`--core`, then
`TRAIN_RAILWAY`/`TRAIN_CORE`, then `railway/`/`core/` beside the executable or
`../lib/train/<name>`, then the repository copy next to the compiler's source
tree if it exists on disk. A flag or variable that names a missing directory is
an error rather than a fall-through, so a typo cannot silently select a
different library. `railway.a.b` is `a/b.carriage`; the module set is whatever
files exist. Diagnostics show the real path.

Compatibility rule: the manifest's `compiler` is a list of version prefixes
(`1`, `1.2`); the compiler's version must match one, else `T0089` names both
versions. The format is a flat `key = "value"` file so the compiler needs no
TOML dependency. `--no-railway` rejects `board railway.*` (`T0089`) but keeps
the core library, because the checker and built-in operations need
`Option`/`Result`. `railway.*` still cannot be shadowed by project files.
`train_types::check_modules` now takes the prelude module as an argument and
exposes every `pub` enum or struct in it, not a fixed pair of names.
Release archives and Junction toolchains carry `lib/train/{railway,core}`.

The self-hosted compiler keeps its embedded byte-array copy of Railway
(D-060); `railway_embed_is_current` now compares against the top-level
`railway/`. Moving it to read the directory is future work.

*Superseded in part by D-076: the self-hosted compiler now reads Railway and
the core prelude from disk; the embedded Railway copy is gone.*


## D-065: The self-hosted compiler emits LLVM IR (2026-12-20)

The project owner decided that the Train-written compiler must stop emitting C
and target LLVM, "whatever Rust does". `selfhost/src/llvm.carriage` is a
mechanical port of `emit.carriage` that emits textual LLVM IR with opaque
pointers and no target triple or data layout (clang supplies them). The C
backend, its drivers and the seed are unchanged; `compile_llvm.train` and
`compile_paths_llvm.train` mirror the C drivers.

Value model, kept identical to the C emitter so the port stays checkable:
every scalar is an `i64`; a struct is `%StN = type { ... }` and an enum
`%EnN = type { i64, i64... }` with the C typedef's layout; functions pass and
return them by value; function, method, generic-instance, closure and helper
names follow the C scheme. A `Value`'s `code` is the *address* of the value: an
entry-block `alloca`, a field `getelementptr`, or the `%self` pointer of a
`&mut self` method. Every temporary and local is such a slot, read with a
`load` right before use, so no SSA value lives across control flow and
dominance is never an issue; LLVM's mem2reg turns the slots into registers.
After `ret`, `br` (break/continue) an unreachable block is opened so the code
that follows stays well formed. Patterns are branch-free: a boxed payload's
address goes through `select` to a zero block when the tag does not match.
Ownership (copy, drop, kill helpers, `cp_elem`/`dr_elem` hooks, `eq_` helpers)
is generated as IR by the emitter itself.

Runtime plan: the runtime is still C. `selfhost/runtime/rt_export.c` includes
`checked.h` and `strvec.h` and exports every function the IR calls as an
external `rt_` symbol (`rt_wadd`, `rt_vec_get`, `rt_str_new`, ...; all take
and return 64-bit words). The `rt_` prefix is the one deviation from the C
names: the originals are `static inline` and live in the same translation unit.
The emitted `main` installs the copy/drop hooks and calls `rt_runtime_init`,
so `TRAIN_STATS` (built into `rt_export.c`) reports leaks as before. The plan
is to rewrite the runtime in Train behind the same entry points, then replace
the C shims (`input.c`, `files.c`) the same way. Checked arithmetic could move
into IR with overflow intrinsics; it is deliberately left in the runtime so the
panic messages stay identical to the C backend.

Consequences: LLVM (clang) and a C compiler for the runtime are required to
produce an executable; the self-compile fixed point is checked by an ignored
test (`selfhost_llvm_fixed_point`). Unsupported constructs still report T0099
and emit no IR (none of the corpus is rejected today).

*Superseded in part by D-066 and D-067: the runtime is Train and LLVM IR,
`rt_export.c` is removed and no C compiler is needed.*

## D-070: Dependency packages in the self-hosted loader

Status: accepted, implemented.

The self-hosted loader's request is now lines: the entry path, the Railway
directory (may be empty), then one `name=directory` line per dependency
package. `board name;` reads `directory/src/lib.carriage` and `board
name.a.b;` reads `directory/src/a/b.carriage`, checked before Railway and
before the ordinary lookup, as `locomotive::check_program_with` does. A dash
in a package name becomes an underscore in the module name. `trainself`
passes the lines from repeated `--package NAME=DIR` options.

Resolution stays outside the loader, as in trainc, where the `train` tool
reads `manifest.freight`, resolves versions against the Depot and writes
`freight.lock`, then hands the compiler a list of (name, source directory).
Porting that tool to Train is separate work (TODO: Freight in Train); until
then a build script or the Rust `train` tool supplies the directories.
Tested in `selfhost_trainself`.

*Superseded in part by D-072: the `train` tool written in Train resolves
dependencies and supplies the directories.*

## D-069: Arrays, `str`, `?`/`iter` lowering and nested exhaustiveness in the self-hosted compiler

Fixed-size arrays `[T; N]` are checked with their own type (`Ty.Array`, interned
length and element) and lowered in the LLVM backend as heap handles shaped like
`Vec<T>`; value semantics come from the existing deep-copy-on-alias ownership.
`str` is a distinct checker type (`Ty.Text`) backed by a String handle; foreign
`str` arguments go through `rt_str_cstr`. The parser lowers `x?` and
`for x in iter(src)` as `trainc`'s parser does. Match exhaustiveness is a port of
`rows_exhaustive` over a cover arena (T0060 for nested patterns). Diagnostics
are deduplicated by (code, span, message). Negation overflow uses `rt_wneg`.
Seeds were refreshed by iterating the bootstrap to a fixed point by hand
because the backend output changed (gen2 equals gen3). Still rejected: generic
methods, function values in struct fields, floats, tasks, async, signals,
array equality over boxed elements in the backend; `emit.carriage` rejects
arrays and `str` with T0099.

*Superseded in part by D-068 (floats) and D-071 (tasks, async, signals), which
the LLVM backend now compiles.*

## D-073: The formatter in Train

Status: accepted, implemented.

`selfhost/src/fmt.carriage` is a line-by-line port of `crates/train-fmt`:
the same token-stream walk (gaps split into line breaks and comments, a frame
per open bracket, `breaks_after`, `space`), the same verification (the output
must lex to the same tokens and comments, else the file is refused). It uses
the self-hosted lexer unchanged and works on integer arrays (token tags and
offsets) so no aggregate is copied in the loops. The one difference it has to
paper over is the lexer message for an unexpected character: `trainc` names
the character (`char::escape_default`), the Train lexer does not, so `fmt`
adds it, because the refusal text is part of the observable behaviour.
`trim_end` on comments follows Unicode white space, as Rust's does.

`trainfmt` needs OS services the compiler did not: writing many files
(`loco_out_begin` reuses standard output, so only one file per process),
exit statuses other than 1, and messages on standard error. They are LLVM IR
in `cli.ll` and the platform files (`loco_wfile_begin/byte/end`,
`loco_exit`, `loco_stdout_to_stderr`, which points descriptor 1 at standard
error so `say` reports there), as D-067 requires; none is C. They are not in
the seeds, so no seed changed. A program using them links `io.ll` and `cli.ll`
with `--link`. Messages and exit codes follow `train fmt` (1: a file was
skipped or, with `--check`, needs formatting; 2: tool error). A file equal to
its result after reading CRLF as LF is not rewritten, as in `train fmt`.

Not ported: walking `src/` and `tests/` (no directory listing in the runtime)
and the project lookup; files are named on the command line.

## D-075: The LLVM path is validated on Linux, with no platform changes

`platform_unix.ll`, the Unix branches of `io.ll`, `cli.ll` and `exit.ll`,
`trainself` and `scripts/trainself_bootstrap.py` were run on Linux x86-64
(WSL 2, Debian 13, clang 19.1.7) and needed no change: the same IR seeds
link, reach the fixed point and reproduce byte for byte, so the seeds stay
platform-neutral (no target triple). Results are in docs/PLATFORMS.md.
`scripts/trainself_linux_check.sh` repeats the runtime checks with clang,
python3 and sh only, for machines without Rust. Programs built by
`trainself` report one more high-water string than `trainc` builds of
`check.train` (15 against 14) on both platforms; the script ignores the
high-water field rather than editing `check.err`. Only Linux x86-64 was
run; macOS and arm64 remain untested.

*Addendum (2026-12-20): after the merges of D-068 to D-077 the same path,
now with floats, tasks on pthreads and `fs_unix.ll`, was run natively on Linux
x86-64 (Arch Linux, clang 23); see PROGRESS.md. macOS and arm64 remain
untested.*

## D-074: The linter in Train

Status: accepted, implemented.

`crates/train-lint` is ported to `selfhost/src/lint.carriage`, with the
command line `selfhost/src/trainlint.train` (`trainlint [--strict] [--quiet]
[--list FILE] FILE...`), built by `trainself`. All five rules (L0001 to L0005)
are ported with their messages, help texts, spans, fixes and ordering. The
Rust integration test `selfhost_lint` builds `trainlint` from the IR seeds,
lints every `.train` and `.carriage` file in the repository plus the Rust
linter's unit-test inputs and requires output identical to `train_lint`.

Choices:

- The linter walks the Train parser's arena AST and re-lexes the source, so
  it needs no change to the lexer, parser, checker or either backend (the
  seeds are unchanged). The arena keeps one token position per expression
  (the operator of a binary, the `.` of a field), not trainc's span, and no
  name spans, so name spans and exact expression extents (including
  parentheses, which the arena drops) are rebuilt from the token stream.
- trainc's parser lowers some constructs before the linter sees them: `let f
  = |x| ...;` (inlined at each call), `track`, `spawn`/`await`/`cancel`,
  `listen`/`emit` and signals. The Train parser keeps them as nodes. `?` and
  `for x in iter(..)` lower to code that no lint can tell apart from the
  source form, so they are handled. For the others `trainlint` prints
  `unsupported: PATH: reason` and no lints, never lints that could differ.
  The same applies to a `==`/`!=` comparison with a boolean literal inside a
  string interpolation (the hole's tokens are not in the file's token list)
  and to expression text that is not ASCII.
- Output is a line-oriented text format (offsets are bytes, text is
  escaped), not the Rust renderer's snippets, so tests and tools can parse
  it. `trainlint` reads files itself; it does not check a project or the
  `train repair` machinery (applying fixes) yet.

Consequences: 14 of the repository's files are unsupported until the Train
front end lowers or models those constructs. Exit status: 0, or 1 with
`--strict` and warnings, or on any read or parse error.

*Addendum (2026-12-21): the Train linter treats every `@`-prefixed binding as
generated (tracked, never linted), mirroring `user_name` in train-lint, and
lexes interpolation holes on demand for extents instead of storing hole tokens
in the parser. Generated task bindings carry their own name span in trainc
(spawn handle, track result). No repository file is unsupported any more.*

## D-072: The project tool `train` in Train

Status: accepted, implemented (the compiling commands, Freight and the Depot);
the parts listed under "Left in Rust" are not ported.

`selfhost/src/train.train` is a port of `crates/train-cli`, built by
`trainself` and linked with `rt/fs.ll`, `rt/fs_windows.ll` (or `fs_unix.ll`),
`io.ll` and `cli.ll`. It is made of carriages beside it: `sys` (byte-vector text
helpers, files, directories, environment, SHA-256, redirection, processes),
`manifest` (the `manifest.freight` reader, same grammar and messages as
`manifest.rs`), `freight` (version requirements, path and Depot resolution,
checksums, `freight.lock`, local publishing, as `freight.rs`) and `driver` (the
compiler pipeline of `trainself.train`, called in process).

Ported: `new`, `init`, `inspect`/`check`, `assemble`/`build`, `depart`/`run`,
`test` (tickets, named `fn test_*()` cases, `--timeout`, filters), `clean`,
`publish --local`, `version`, `help`, and the options of `train help` that
apply (`--release`, `--locked`, `--quiet`, `--verbose`, `--strict`,
`--professional`, `--color`, `--target`, `--railway`, `--timeout`, `--runs`,
`--registry` parsing). The manifest's `native` inputs go to clang. The Rust
tool is the oracle: `crates/train-cli/tests/selfhost_train_tool.rs` builds the
tool from the IR seeds and compares manifest errors, every resolution error,
the SHA-256 checksums and `freight.lock` bytes, the Depot flow (publish,
resolve, lock pinning, tamper detection), `new`/`init` output, exit codes and
tickets with the Rust `train` on the same trees.

OS services. Train has no C strings, so `fs.ll` keeps two path buffers and a
result buffer filled byte by byte (`loco_fs_*`), with the system-dependent
parts (`GetFileAttributes`, `GetFinalPathNameByHandle`, `FindFirstFile`,
`CreateProcess`, `_dup2`, or POSIX equivalents in `fs_unix.ll`, untested) behind
`tr_fs_*`. Canonical paths are `\\?\X:\...` on Windows, as Rust's
`canonicalize` returns them, and `join_native` resolves `..` after a verbatim
prefix the way `PathBuf::push` does; both are needed for identical messages.
SHA-256 is written in IR because Train has no bitwise operators. Standard
output is redirected to the IR file with `dup2` (not `freopen`), so the tool
can print afterwards and the child process keeps a working standard output.
Tickets run with a time limit through `CreateProcess` and
`WaitForSingleObject`; on Unix `timeout -s KILL` is used.

Tickets and `board`. The loader resolves `board` relative to the entry file, but
Freight resolves against the project's `src/`; a ticket (or the publish check)
is therefore copied to `src/ticket-entry.train` for the compile and removed
afterwards, with its real path reported in diagnostics and panic messages
(`driver.compile`'s `shown` argument).

Left in Rust: `fmt`, `lint`, `repair`, `repl`, `doc`, `speedtest`, `debug`,
`login`, the HTTP registry client (`registry.rs`: fetching into the Depot,
`publish` to a registry), `tar.rs` (only used by that client),
`--message-format json`, and `--no-railway`. They need the formatter,
linter, HTTP and TLS, none of which exist in Train. Without a matching local
copy a Depot dependency reports "is not in the Depot at ..." and says the
registry client is missing. Compiler diagnostics are printed in `trainself`'s
one-line form (`T0021 in file at a..b: message`), not as Rust's source
snippets, and warnings do not exist yet (the summary says `0 warnings`).

*Superseded in part by D-073 and D-074: the formatter and the linter exist in
Train as `trainfmt` and `trainlint`, though not as `train fmt`/`train lint`
subcommands. `fs_unix.ll` has since been run on Linux x86-64
(`selfhost_train_tool`, 2026-12-20).*

## D-077: The language server in Train (`trainlsp`)

Status: accepted, implemented.

`selfhost/src/trainlsp.train` (with `lsp_text`, `lsp_json`, `lsp_front` and
`lsp_fmt` carriages beside it) is `crates/train-lsp` ported to Train and built
by `trainself`: JSON-RPC over standard input and output with `Content-Length`
framing, a JSON reader (an arena of parallel vectors, because the language has
no recursive types) and writer, and the same requests as Signal: `initialize`
(same capabilities), `shutdown`, `exit`, document sync (full text), diagnostics,
hover, definition, document symbols and formatting (Rail ported from
`crates/train-fmt`, with the same token and comment verification). Positions
are UTF-16 as in Signal. Diagnostics come from the Train front end in the same
process: the loader gained `load_with`, which takes open editor buffers as an
overlay over the files on disk (keys are paths with `/` separators, lower case
on Windows), then `modules.resolve`, `prelude.add` and
`check.check_program_in_types` run on the result.

Runtime additions (LLVM IR in `io.ll` and both platform files, never C):
`loco_stdout_binary` (so `\n` stays one byte on Windows) and `loco_flush`
(`fflush`, called after every message). Standard input needed nothing new:
`loco_input_next` refills from a single `read` that returns what a pipe has.
Output bytes go out through `putchar`.

Where it differs from Signal (all but the first because the self-hosted front
end differs; the test `selfhost_lsp` compares both servers on scripted
sessions and allows exactly these):

- `serverInfo.name` is `trainlsp`; the version is the workspace version.
- Signal also publishes empty diagnostics for the core library file; Train's
  prelude is built from source text and has no file.
- Signal appends a `help:` line to some messages; the Train checker has none.
- Syntax errors (T0010, T0011) are worded differently, are reported at another
  token and there can be more of them (the Train parser's recovery).
- A name or carriage that cannot be found in a program of several carriages is
  worded differently (`util__double`) and marks another range.
- The resolver and checker do not say which file a diagnostic is in (TODO), so
  their diagnostics are placed in the entry file. Loader and parser
  diagnostics name their file.
- Construct the Train front end rejects (T0099: floats, fixed arrays, tasks,
  and others) are published as such; Signal accepts them.
- The outline is answered even when the program has type errors (Signal
  answers `[]`); hover needs a program that checks.
- Hover types come from the checker's type codes. Unit, never, closures,
  function values and generic instances (`Option<i64>`) have no code, so
  those hovers answer null, except where the expression itself says it is `()`
  (`say`, assignments, loops, calls of functions without a result). A string
  literal is `str`; a `String` in a `let` with a declared `String` type may
  print `str`. The ranges are rebuilt from the tokens because the Train parser
  records only the first token of most expressions.
- Definition follows the same things as Signal (functions, methods, `let`
  locals; not parameters, `for` variables or match bindings, not types or
  fields). Methods are found through the receiver's type code, so only
  non-generic structs.
- Documents are expected to be UTF-8 with ASCII identifiers (the Train
  lexer's rule).

Consequences: `trainlsp` is built by `scripts/trainself_bootstrap.py --install
DIR` as `DIR/trainlsp`; it finds Railway through TRAIN_RAILWAY or `railway/`
beside its executable and needs a large stack on Windows (linked with
`/STACK:268435456`, as `trainself` is). It re-checks the whole program on every
request, like Signal. Signal remains the editor's default server until the
parity gaps above close.

*Superseded in part by D-068, D-069 and D-071 (the shared front end accepts
floats, fixed arrays and tasks) and by D-076 (the checker and resolver record
each diagnostic's file; `trainlsp` does not use that yet and still places
them in the entry file).*

## D-076: The Train-written compiler reads its libraries from disk (2026-12-20)

Status: accepted, implemented.

`trainself` now finds and checks the core library and Railway the way trainc
does (D-064), in `selfhost/src/libs.carriage`: `--core`/`--railway`, then
`TRAIN_CORE`/`TRAIN_RAILWAY`, then `core/`/`railway/` beside the executable,
then `../lib/train/<name>`. A flag or variable naming a missing directory is
an error. Manifests (`core.toml`, `railway.toml`) are parsed with the same
flat format and the same rules and T0089 messages (name, `compiler` version
prefixes against `compiler_version`, kept equal to `locomotive::VERSION` by a
test). The repository fallback is not ported, and the "not found" advice says
`trainself`. The core is located first and always, because every program needs
`Option` and `Result`; Railway is located up front too but its error is only
reported at the first `board railway.*` (the loader is told with a
`!unavailable` request line and `trainself` substitutes the real message), so
a bad `TRAIN_RAILWAY` does not affect programs that do not board it.
`--no-railway` is a `!no-railway` request line. `prelude.add_from` takes the
prelude source and adds every public enum or struct the program does not
declare, so a custom core can add types; the embedded `prelude.add` stays only
for the frozen C drivers, which also keep `TRAIN_RAILWAY` through the loader.
New OS services are LLVM IR (`loco_dir_*`, `tr_is_dir`, two more variables for
`loco_env_byte`), not C.

Diagnostics. Spans carry no file, so the checker records the module it is
checking (`cur_mod`, from per-node tables built from the loader's arena
marks) with each diagnostic, and the resolver records its current module;
`Typed.files` and `Resolved.files` expose them, and the core prelude counts as
one more module after the loaded ones. `report.carriage` prints the first lines of
trainc's plain format (header with the code, `--> file:line:col`, `= help:`) to
standard output. It leaves out the quoted source lines and carets: the parity
scoreboard and other tools scan the output for diagnostic codes, and test
programs quote codes in comments (`// error: T0008`), which would be counted
as reported diagnostics. Labels and notes do not exist in this compiler. trainc numbers files in the order it pops them from a stack of
pending boards and sorts diagnostics by (file, offset); the loader records
which module boards which and `trainself` reproduces that numbering, so
output with errors in several carriages is in trainc's order. The C bootstrap
script passes `--core`; a seed that predates the flag is run without it.

## D-071: Tasks, async functions and signals in the Train-written compiler

Status: accepted, implemented in `selfhost/src` and `selfhost/rt` (LLVM backend
only; the frozen C emitter rejects them with T0099).

Front end. The self-hosted parser lowers the concurrency syntax exactly as
`trainc`'s does, into ordinary calls with `@` in their names: `spawn` to
`@start_w`, `await` to `@join_w` (`await w(args)` is `@join_w(@start_w(args))`),
`cancel` to `@cancel_w`, `track` to argument `let`s, then every start, then
every join, `emit`/`listen` to `@emit_s`/`@listen_s`, and `cancelled()` (only
inside an `async fn`) to `@cancelled`. A `track` argument binds to a name
`@input:w:i:pos`; the `LetNode` carries the worker and slot (`task`, `slot`) so
the checker types a literal argument by the worker's parameter. `modules.carriage`
renames workers and signals of a non-entry carriage like other functions. The
checker types the lowered calls from the worker's or signal's signature, with
trainc's codes: T0084 (parser: not a handle from `spawn`, empty `track`,
`mut`/typed handle), T0085 (worker with a non-scalar parameter or result, more
than 64 parameters, generic worker; signal payload other than bool, i32, u32,
i64, u64, f32, f64), T0086 (direct call of an async function, unknown worker or
signal), T0025 (duplicate signal) and the ordinary mismatch codes.

Handles (T0087). trainc validates private task handles on TIR; the self-hosted
checker has no TIR, so `check.carriage` carries the same analysis on the syntax
tree (`Flow`). A handle is an `i64` that is live from its `spawn` to exactly
one `await` or `cancel`. The live sets of two paths must agree where they merge
(`if`/`else`, `match`, `&&`/`||`, loop back edges, `break`, `continue`); no
handle may be live at `return` or when its block ends; any other use of a
handle (arithmetic, `say`, `let g = h`) is an error. Unreachable code is
ignored, as in TIR. The pass runs only when the program has no other
diagnostic, like trainc, and only if it uses tasks. A handle used inside a
closure (accepted by trainc through its closure expansion) and an expression
kind the walk does not know are reported with T0099 rather than accepted.

Runtime, no C. Workers run on OS threads: Win32 (`_beginthreadex`, an SRW lock
and a condition variable) in `platform_windows.ll`, pthreads in
`platform_unix.ll` (untested: this machine has no Unix). The task runtime is
Train in `rt.carriage` (`task_spawn`, `task_join`, `task_cancel`,
`task_cancelled`, `task_emit`, `task_listen`, thread entry and exit hooks) over
those primitives; nothing is C. Only scalars cross between tasks (a worker's
parameters and result and a signal's payload are integers, bool or char, one
64-bit cell each, which is the LLVM backend's own value representation, so
nothing is packed), so the string, vector and box tables need no lock: the
runtime state block in `mem.ll` is thread-local, and each task has its own
tables, which the task frees when it ends. The compiler emits, for each async
function, a thunk `i64 @th_fn_w(ptr task)` that installs the program's element
copy and drop hooks in the new thread's state, unpacks the argument cells,
calls the worker and stores the result. What is shared is guarded by one global
lock: the cancel flags and the FIFO queue of signal messages (a linked list of
malloc'd nodes; `listen` rescans under the lock and sleeps on one condition
variable, woken by every `emit`). `cancel` sets the flag, then joins;
`cancelled()` reads the flag. A task record is malloc'd and its address is the
handle, freed by the join. Panics: the first thread that reports one takes a
flag (`tr_panic_enter`, an atomic), so messages of tasks that panic together
never interleave; the others wait for the process to exit with status 101.

Limits. Floats are not yet in the self-hosted compiler, so workers and signals
over `f32`/`f64` are rejected through their type (T0099); `say` from several
tasks at once may interleave output, as it can with trainc. Async functions as
values and async methods stay unsupported. Locks are plain SRW or mutex locks
that are never held across a panic or another lock.

*Superseded in part by D-068: floats are in the self-hosted compiler, and
workers and signals over `f32`/`f64` compile. The pthread half was run on
Linux x86-64 on 2026-12-20; macOS and arm64 remain unrun.*

## D-078: `fmt`, `lint`, `repair`, JSON and external libraries in the Train-written `train` (2026-12-20)

Accepted, implemented.

- `driver.carriage` takes a `Libs` value from `driver.find_libs`, which is
  `libs.resolve` for core and Railway plus the prelude checks of
  `trainself.load_core`. It returns structured diagnostics (code, message,
  help, module, span) beside the one-line forms, sorted as `trainself` sorts
  them, with the module paths and sources. `compile_with` passes overlays to
  `loader.load_with`, so `repair` re-checks edited text before writing.
- `render.carriage` is a byte-for-byte port of `train_diagnostics::render` and
  `render_json` (keys in serde_json's alphabetical order). It is used for lints
  (human and JSON) and for compiler diagnostics in JSON only; human compiler
  diagnostics stay in the one-line form until the self-hosted compiler carries
  labels and notes.
- Lints come from re-lexing and re-parsing each loaded module inside the
  project root with `lint.carriage`, in trainc's load order.
- A file the linter marks unsupported is never silently skipped: `lint`
  reports it and exits 2, and `repair` refuses the whole run. Results either
  equal the Rust tool's or are rejected.
- `fmt` validates UTF-8 itself (with Rust's `read_to_string` error text) and
  refuses files over the reader's limit rather than rewriting a truncated file.

## D-079: Self-hosted function values are counted blocks; local closures are lowered in the parser (2026-12-21)

Accepted, implemented. Supersedes the "environment blocks are never freed" and
"T0099 otherwise" parts of D-059.

A function value in the LLVM backend is an owned `i64` handle to `[code,
count, drop function, captured words...]`. Copying shares the block
(`rt_fn_copy` increments the count); dropping decrements it (`rt_fn_free`), and
the last drop calls the per-closure drop function `cldN`, which frees the
captured copies and their boxes, then frees the block. Sharing instead of
deep-copying is sound because a block is never written after it is built and
captures are copies, so no cycle can form. The count is not atomic: function
values cannot cross the worker ABI (T0085). As a `Vec` element a function value
has code `500000 + efns index` (enum codes stay below, `Vec` codes start at
1000000), and the generated `cp_elem`/`dr_elem` hooks route that range to
`rt_fn_copy`/`rt_fn_free`. Function-type shapes (`efns`) are interned so equal
types compare equal in generic instance keys. The expected function type is an
ordinary expected shape (hint), which carries it into `if`/`match` branches,
block tails, fields, payloads and elements; for a generic callee it is computed
from the type arguments the earlier arguments determine, as trainc's `subst`
does, and is absent when they do not determine it. `let f = |x| body;` is
lowered in `parser.carriage` exactly as train-parser's `closure`/`invoke` do,
replacing D-059's checker-level emulation and its T0099 for unannotated
parameters; the linter and the C backend see the lowered form.

## D-080: Self-hosted generic methods (2026-12-21)

Accepted, implemented.

A method's own type parameters are appended to its impl's: `Method.mnames/mparams`
in the checker and `EMeth.gnames` (with `nimpl` marking the impl's share) in the
LLVM backend, so one type-argument list `[impl args.., method args..]` describes
an instance everywhere. In a call the receiver's instance fixes the impl's part;
the expected type is tried first and the arguments then bind the rest (trainc's
order), with bounds checked afterwards (T0074). A fully concrete call registers
an `InstFn` with `meth` set; `check_method_inst` re-checks the body with the
arguments substituted, exactly like `check_inst`, and this applies to every
method of a generic impl too, which is what reports polymorphic recursion
(T0071) before the backend could instantiate without end. In the backend the
arguments bind the method's parameters as they are evaluated (first binding
wins, the expected shape fills the rest). The expected shape of a
function-typed argument is computed under the callee's full type-argument list
and set both as the closure's wanted function type and as the argument's hint,
sharing the hint mechanism of D-079. `Self` is the impl type under the impl's
arguments only. Method privacy is by the module of the method's function node
against the module being checked. The parser accepts only `[pub] fn` in impl
and trait bodies, because trainc has no unsafe, native or async methods.

## D-081: The Train-written `train` tool's registry client runs `curl` (2026-12-21)

Accepted, implemented. Train has no sockets or TLS, and writing a TLS stack in
Train was rejected as out of proportion and unsafe.

Each request gets a fresh 0700 work directory with a 0600 `curl -K` config
holding the URL, the token header and the limits (no redirects, http/https
only, 15 s connect, 120 s total, `max-filesize` plus a re-check of the body
size). curl is started with `-q` and only tool-controlled, quoted paths on the
command line; the token is never on a command line. Archives are verified
(index sha256, the safety rules of `tar.carriage`, manifest name and version,
publishability) before anything is cached. Without `curl` the commands fail
with a tool error that says so. `doc`, `speedtest` and `repl` are plain ports
(`manual.carriage`; clock and `posix_spawn` services in `fs*.ll`). `debug` is
not ported: the LLVM backend emits no debug information.

## D-082: Registry URL grammar and message cleaning (2026-12-21)

Accepted, implemented, after a security review of the registry clients.

Both clients accept only `https://host[:port][/path]`, or
`http://localhost|127.0.0.1[:port][/path]`, in printable ASCII with a port of
one to five digits. User information (`@`), `?`, `#` and `\` are refused with
their own message: `http://localhost:@host/` used to pass the loopback check
and send the token in cleartext. Text from the registry or the HTTP client is
reduced to printable ASCII before it is printed, which blocks terminal escape
sequences and keeps the Rust and self-hosted clients identical, since the
self-hosted output is ASCII-only. The sha256 a registry reports for an upload
is compared with the local archive's. Archive member paths that are Windows
device names or differ only in letter case are rejected on read and on write.
The self-hosted client bounds a reply by the body file's size before reading
it (curl's `max-filesize` alone is not enforced by older curl without a
Content-Length) and writes private files through the descriptor it opened with
O_NOFOLLOW and mode 0600.

## D-083: The self-hosted parser recovers like train-parser; array equality helpers (2026-12-21)

Accepted, implemented.

trainc unwinds to the enclosing block or item with `Err(Bail)`. The
Train-written parser has no `Result` plumbing, so `fail` records the token
position, sets `bail`, and moves to the end-of-file token. Every parsing
function then returns without reporting, and the statement loop of `block` or
the item loop restores the position, drops the failed statement or item, and
runs ports of `recover_stmt`, `recover_item` and `skip_construct`. An
interpolation hole clears the flag, because trainc uses a sub-parser there.
`clos_err` and `task_err` are both trainc's `advanced_error` (T0084 and bail).
The two partial recovery implementations that the closures (D-079) and
generic-methods (D-080) work had added were removed in favour of this one.

The task handle analysis has no closure special case: local closures arrive
lowered by the parser (D-079), and `Flow.let_stmt` treats `let g = h;` as
trainc's transfer of the handle to `g` under a fresh number.

Array equality is generated per element code as `eq_Ar<code>` / `eqb_Ar<code>`
helpers (the bitwise variant is used under enums, as trainc compares floats bit
for bit there), requested on demand and emitted with the struct and enum
helpers. `rt_vec_equal` remains for plain words.

## D-084: Self-hosted diagnostics mirror trainc's (2026-12-21)

`token.Diag` has `label`, `notes` and `help` and is built with
`token.diag(code, msg, start, end)` (no struct literals); `loader.LDiag`,
`driver.Diag` and `render.D` carry the same fields. Spans needed only for
diagnostics live in side tables of `ast.Ast` (`wide`, `named`, `fn_names`,
`struct_names`, `enum_names`, `trait_names`, `let_names`, `pat_names`,
`pat_types`, bound and generic name tables); the node `span` that lint, LSP and
the LLVM backend rely on keeps its meaning, except that `span_to` ends at the
last consumed token and `FieldInit.span` is the field name.

The parser has one error path on top of the bail mechanism of D-083:
`expected(what, context)` / `expect(tag, context)` / `expect_ident(context)`
with train-parser's context strings, `fail_dressed` for errors with a label,
note or help, and `unimplemented` for reserved keywords. The checker tracks the
current expression, prints types as Rust's `Display` does, and receives module
names through `check.check_program_named`.

There are two renderers on purpose. `report.carriage` (plain, used by
`trainself`) and `render.carriage` (bytes, colour, themed style, JSON; used by
the tool) cannot be one, because `render` boards `sys` and `trainself.train`
cannot (both declare the same C imports, T0025), and `trainself` is not linked
with `fs.ll`. Tests hold both to trainc's bytes. `trainself` writes
diagnostics to standard error and orders each phase by (module rank, start),
stable, as trainc does.

T0087 reasons are mapped to trainc's wording only where the correspondence is
definitional (a handle live at scope end, a handle transfer); the rest is
allow-listed, not imitated. A case that differs from trainc must be on the
allow-list of `selfhost_diagnostics.rs` with a reason, and the test fails when
a listed case becomes identical, so the list can only shrink.

## D-085: `trainfmt` project mode and shared walk (2026-12-21)

`find_sources`, `same_as_lf`, `valid_utf8` and the format loop moved into
`selfhost/src/fmtrun.carriage`, and the project lookup into
`project.carriage`, so `train fmt` and `trainfmt` cannot drift. `trainfmt`
with no PATH means project mode, the same as `train fmt` (it previously
printed usage and exited 2). This supersedes D-073's "Not ported: walking
`src/` and `tests/`".

Rail ignores the "integer literal is too large" lexer diagnostic for values up
to `u128::MAX`, because trainc's lexer holds literals in 128 bits and Rail
never reads literal values. The proper fix, a 128-bit integer in
`token.carriage`/`lexer.carriage`, was left out of scope.

## D-086: Self-hosted debug information (2026-12-21)

The LLVM backend emits debug metadata directly while generating IR. The
current `, !dbg !N` suffix is appended by `line()` to indented instruction
lines, and nested functions (generic instances, closures) save and restore it.
Declares use the `llvm.dbg.declare` intrinsic form, which clang 23 upgrades
and older clang reads. Module flags select CodeView on Windows and DWARF 4
elsewhere. There is one compile unit, with one DIFile per module. The working
directory comes from a new `tr_cwd` platform shim. Conductor builds in the
Train-written tool are `-O0 -g` so stepping and locals work (at `-O1` gdb
could not stop inside an inlined function); `trainself -g` alone keeps `-O1`.

## D-087: Inline the runtime by merging textual IR modules (2026-12-21)

clang compiles each `.ll` argument separately, and `-flto` needs a linker
plugin (LLVMgold or lld) that users may not have, so `trainself`, the
Train-written `train` tool and the bootstrap script merge the IR themselves
(`selfhost/src/irlink.carriage`; `merge_ir()` in `scripts/trainself_bootstrap.py`
is a Python port of the same rules). Runtime locals that clash are renamed
`NAME.mK`, a `declare` of a defined or already-declared symbol is dropped, and
runtime bodies over 40 lines are marked `noinline`, because inlining every
runtime function made clang about six times slower on the compiler (76 s
against 13 s) for no run-time gain. Anything the merger does not understand
falls back to separate compilation, so correctness does not depend on it.

Emitting overflow intrinsics inline in `llvm.carriage` was not taken: once
merged, the `rt_w*` calls inline with constant width codes and fold to the
same code. Measured on Linux x86-64: self-compile about 16 s to about 5.5 s;
`benches/` programs 3 to 5 times faster; building a small program about
0.1 s slower.

## D-088: Self-hosted T0087 mirrors trainc's TIR validation (2026-12-21)

The self-hosted T0087 check builds trainc's TIR-shaped control-flow graph in
`check.carriage` and ports `validate_handles`, instead of using its own walk of
the syntax tree: matching trainc exactly (reasons, merge points, closure ids)
needs the same graph. Closure ids come from a post-order expression/pattern
counter in the AST (`Ast.eids`) that copies trainc's ExprId numbering. Like
trainc, task checks run only when type checking is clean, and T0080 is dropped
when other diagnostics exist.

`trainself` links `fs.ll` plus the platform fs file so it can list the Railway
directory in its notes; this was chosen over leaving the listing to trainc
only. The bootstrap script and all test link lines changed together.
`llvm.reject` records the module of the function being generated
(`Output.mods`), so T0099 is rendered with file and snippet.

## Addendum to D-088: instance order, closure ids and u128 literals (2026-12-21)

Instance bodies follow trainc: the checker records which body requested each
instance, and trainc's order is rebuilt (item order per module, then a
last-in-first-out stack of pending instances). Closures in instances and in
default-method copies get trainc's fresh pre-order ids (`renumber_expr`),
counted from the parser's last id, with default copies first. The self-hosted
integer token carries the low and high 64 bits of trainc's u128.

## Addendum to D-077: `trainlsp` uses the file tables and the core from disk (2026-12-21)

Differences 4 to 6 of D-077 are closed: file names, the core from disk, and
the `help:` line. Diagnostics come from the resolver's and checker's file
tables and are sorted in trainc's order. Hover types come from `Typed.shown`
(recorded by the checker only for the language server) instead of being
reconstructed from type codes, and expression extents are the parser's `wide`
spans. The core is found by a copy of `driver.find_libs` in `lsp_front`,
because boarding `driver` would pull in `sys` and `input`, which clash with
the extern declarations of `trainlsp.train` (T0025) and need `fs.ll`. Two
Signal bugs (definition of generic calls, definition of aliased locals) were
fixed in `crates/locomotive/src/ide.rs` instead of being copied.

## Addendum 2 to D-077: track ties, block tails and a request cache (2026-12-21)

`track` tasks are lowered to an argument binding, a launch and a join with the
same span. Hover and definition pick the shortest span, then prefer any
expression over a `@start_` launch and the launch over generated `@` locals,
so hovering a task shows its result type (Signal showed the handle's `i64`, a
bug fixed in `ide.rs`). Signal's search for `let`s now also walks block tails,
so locals in a trailing loop, `if` or `match` resolve. `trainlsp` caches
analyses per entry file and clears the cache on didOpen, didChange, didSave,
didClose and didChangeWatchedFiles. Clearing everything is simpler than
tracking which programs a buffer belongs to, and any edit can affect any
program. The non-protocol request `trainlsp/analyses` reports the count for
tests.

## D-089: Retire the self-hosted C backend (2026-12-21)

Since D-075 the LLVM path is validated, and it is the only one that supports
floats, arrays, `str` and tasks. The C seed doubled the bootstrap work: every
compiler change needed a C seed regeneration next to the IR seeds. The C
backend is therefore retired: `selfhost/src/emit.carriage`, `compile.train`,
`compile_paths.train`, `selfhost/seed/compile_paths.c`,
`scripts/selfhost_bootstrap.py`, `selfhost/runtime/checked.h` and `strvec.h`
are removed. `selfhost/src/prelude.carriage` stays.

Tests that used the C backend as a vehicle were ported to the LLVM drivers
through `crates/locomotive/tests/support/llvm_backend.rs`. Tests whose subject
was the C seed (`selfhost_fixed_point.rs`: the C fixed point and the seed
rebuild) were removed, because `selfhost_llvm_fixed_point` and
`selfhost_trainself` cover the same properties for the IR seeds.

The C input shims `selfhost/runtime/input.c` and `files.c` stay, because the
trainc-built front-end test drivers (`main`, `validate`, `load`, `check_paths`)
link them, which keeps those tests independent of clang.

## D-090: Self-hosted debug names, file scopes and debug-profile builds (2026-12-21)

`trainself -g` names subprograms as trainc does (`MODULE.NAME`,
`MODULE.Type.method`, type arguments in `<>`, `MODULE.@closureN` from the AST's
trainc-compatible expression ids, `depart` for the entry) and keeps the IR
symbol as `linkageName`. Module names come from each module's `carriage` line.
We keep one `DICompileUnit` per IR module, as LLVM does and as trainc's single
DWARF unit does; each `DISubprogram` and its locations use the function's own
`DIFile`, which is enough for line tables and `break file:line` in every file.
The Train-written `train` mirrors the Rust tool: the debug profile of
`assemble`/`depart` builds with debug information, unoptimised (`-O0 -g`),
`--release` without, and `test`/`speedtest` builds without.

## D-091: A native back end in Train for Linux x86-64 (2026-12-21)

`trainself --backend native` writes the executable itself:
`selfhost/src/native.carriage` reads the merged textual IR module (the same one
clang gets, D-087) and emits x86-64 code and an ELF64 `ET_EXEC` image.
Consuming the IR text rather than adding a second code generator to
`llvm.carriage` keeps one lowering and makes the clang path the reference for
differential testing. Code generation is two passes per function (assign frame
slots; emit accumulator-style code through rax/rcx/rdx and xmm0/xmm1), scalars
follow the System V ABI, aggregates are passed as a pointer to the caller's
copy and returned through a hidden pointer, phis go through shadow slots
written on the edges, and functions without branches (at most 40 lines) are
generated in place of their calls. The image is linked dynamically against
`libc.so.6` and `libm.so.6` (`PT_INTERP`, `DT_NEEDED`, `DT_HASH`,
`R_X86_64_GLOB_DAT` into a GOT, `PT_TLS` local-exec, non-executable stack); the
entry stub calls `__libc_start_main` with a wrapper that runs
`llvm.global_ctors` and `main`. Decimal float constants are converted by libc
`strtod` through a shim in `cli.ll`. Rejected: a static executable with our own
system calls (the runtime uses malloc, stdio, pthreads and strtod), writing
`.o` files (still needs a linker), and an optimiser now (measured cost: code
about 40 to 50 times slower than clang -O1). clang stays the default back end;
`-g`, non-`.ll` `--link` inputs, unknown IR and every platform other than
Linux x86-64 are refused with a diagnostic. The seeds stay LLVM IR, so
bootstrapping still needs clang.

## D-092: Cross targets go through `TRAIN_CLANG` (2026-12-21)

`trainself`'s IR has no triple or datalayout, so one seed set serves every
target. Cross builds set `$TRAIN_CLANG` to a wrapper that adds `--target` and
`--sysroot`, instead of new compiler flags. Windows-GNU (`x86_64-w64-mingw32`,
UCRT) is accepted as a second Windows target because the runtime IR uses only
UCRT and Win32 functions. Constants that differ between Unix architectures
(`O_NOFOLLOW`) are chosen at run time from `uname()` rather than splitting
`fs_unix.ll`. Emulated runs (qemu-user, Wine) are recorded as such; they do
not stand in for hardware or for the MSVC target.

## D-093: Raw storage primitives and a no-core mode (RFC 0004) (2026-12-21)

The owner asked for v2.0.0 to be ready and delegated the open design
decisions, which unblocked raw storage and a mode without the core prelude.
The language gets seven primitives over `u64` addresses (`Raw.alloc`, `free`,
`read8`, `write8`, `read64`, `write64`, `copy`), spelled as calls on the
built-in namespace `Raw` so there is no new syntax. They are reserved for the
core library (`T0090`) unless the compiler runs with `--unstable-raw`, and
always need an `unsafe` block (`T0083`). The switch belongs to whoever runs
the compiler; source text cannot enable it. Addresses are integers, not a
pointer type, as in D-066. Typed access and `size_of`/`align_of` are left
out: the two compilers lay values out differently, and trainc's tracing sweep
cannot see a collection stored in a raw block, so only integers are sound in
both. `--no-core` skips the core library; uses of `Option`/`Result` that a
carriage does not declare are `T0091`, and when any exist only they are
reported. Both are implemented in trainc and trainself with identical
diagnostics. `String`, `Vec` and `Slice` did not move: core cannot hold code
yet (both compilers take only its public types), and their buffers are owned
by two different runtime models; see docs/INTRINSICS.md. Alternatives
considered: a `RawPtr` type, generic `read<T>`, an in-source opt-in, an
implicit no-core via an empty prelude (RFC 0004).

## D-094: Registers in the native back end by rehearsal and linear scan (2026-12-21)

The native back end (D-091) kept every value in a stack slot; its code was 29
to 61 times slower than clang -O1 in CPU cycles. It now walks each function
three times: the scan, a rehearsal that runs the emitter with its output
thrown away and records every read and write of a value, the blocks, the
jumps and the positions of calls, and the real emit after `allocate` has
placed the values. Running the emitter itself as the analysis keeps one
description of what each instruction reads and writes, at the price of a
slower back end (about 1.5 times, 2 to 2.5 on small programs) and the rule
that both walks take the same decisions; where the rehearsal cannot know one
(an aggregate read in place) the function is checked afterwards and
generated again without it. A scalar `alloca` that is only loaded and stored
with one type class becomes a value, so the IR needs no SSA construction.
Liveness is one interval per value (block-local, or the hull of a backward
propagation over the blocks); a linear scan assigns rsi, rdi, r8 to r10 and,
for intervals that span a call or a large copy, rbx and r12 to r15; rax, rcx,
rdx and r11 stay scratch; the least used value is spilled. Callees with
branches of up to 32 lines are generated in place, constant arguments fold
`switch`es, and aggregates are read where they are: a field from the
aggregate it is loaded from, a by-value parameter through the caller's
pointer, and an `alloca` that only ever holds one whole value as that value.
Rejected for now: SSA construction and a separate IR in memory (a second
representation to keep in step with the text), interval splitting, floats in
registers, and splitting checked-arithmetic pairs into registers; these are
what is left of the remaining 3.4 to 4.5 times against clang -O1
(docs/PLATFORMS.md).

## D-095: Core library code; `String.slice` in Train (2026-12-21)

**Decision.** The core library is one more module compiled into every
program. Both compilers check and compile its `pub fn`s and `impl` blocks,
and code a program does not reach is not compiled. Core's `pub` types are
visible unqualified; its functions and private types are its own. Only core
may write `impl String` (T0062 elsewhere). Built-ins come first: a core
method named like a built-in is T0092, and a core item of a kind that is not
allowed is T0093. `impl` for `Vec` or `Slice` in core stays T0013. Under
`--no-core` an unknown `String` member is T0091.

Core may use `Raw` without the switch, plus three core-only primitives:
`Raw.panic("literal")` (safe, type never), and `Raw.string_addr` and
`Raw.string_from` (both unsafe).

`String.slice` is now Train code in `core/prelude.carriage` with the same
panic messages. Its built-in is removed from both compilers and both
runtimes. A custom `--core` library must supply `slice` itself, and
`--no-core` programs have none.

**What stays built in.** `String.push` and `push_str` (they need a
grow-in-place intrinsic and are the hottest path); `String.new`, `from` and
`len` (they are the buffer); every `Vec` and `Slice` operation. Unifying the
two ownership models and user copy/drop hooks are out of scope (RFC 0004,
"After D-095").

**Cost (measured).** No measurable difference on the clang path. On the
Cranelift path with a debug-profile runtime, a slice-only microbenchmark is
about 1.6 to 1.8 times slower than the old built-in.

**Also changed.** The C runtime's allocation pacing is per frame: a callee's
threshold sweep used to reset the global counter, so a caller looping over
it never collected. `trainc` passed a `&mut self` receiver as a copy; it now
passes the place. Seed commit `684251b` is a transitional bootstrap
generation between the old seeds and the new ones.

## D-096: Retiring `trainc` as the shipped toolchain and stage 0 (2026-12-21)

1. For v2.0.0, "retiring trainc" means a user can install and use the complete
   Train toolchain with no Rust toolchain. The installed `train`, compiler
   (`trainself`), formatter, linter and language server are the Train-written
   ones; `signal` is a launcher for `trainlsp`. `trainc` and the Rust crates
   stay in the repository as the differential test oracle and are still built
   and tested by `cargo test`. They are installed only with `install.sh
   --rust` or by the Windows installer. Nothing is deleted. `junction` has no
   Train port and is not part of the Rust-free install.
2. Stage 0 without Rust is one of two things: (a) clang plus the textual IR
   seeds, which is auditable and remains the trust root; or (b) an existing
   `trainself`, which rebuilds the compiler, runtime and tools with
   `--backend native`, runs with `PATH` emptied, and must reach a
   byte-identical fixed point before anything is installed. No binary seed is
   committed to git: a binary cannot be reviewed.
3. The Train-written `train` links programs with clang when clang is found.
   Otherwise, on Linux x86-64, it uses the native back end and says so once
   per command, because native code is measured at 3.4 to 4.5 times slower.
   `--backend` or `TRAIN_BACKEND` forces either one. Native builds carry no
   debug information, so `train debug` requires clang.

## D-097: macOS platform files for the Train-written toolchain (2026-12-22)

**Decision.** macOS gets its own `selfhost/rt/platform_macos.ll` and
`fs_macos.ll` rather than run-time selection inside the Unix files, because
the differences include link-time symbol names (`__stdoutp`,
`_NSGetEnviron`) that cannot be chosen at run time without linker flags. The
seeds stay target-neutral: a program asks `loco_is_macos` (`tr_is_macos`,
defined by every platform file), as it already asks `loco_is_windows`.

One pair of files serves arm64 and x86-64. The one architecture difference
(`opendir$INODE64`/`readdir$INODE64` on x86-64) is resolved with `dlsym`.
`open` is called as variadic, because arm64 Darwin passes variadic arguments
on the stack.

The compiler and tools are linked with a 256 MB first-thread stack
(`-Wl,-stack_size`), because macOS caps `ulimit -s` near 64 MB; task threads
get 8 MB. `train test` uses `tr_fs_spawn` on macOS, which has no `timeout`
command. The native back end is not ported: it is refused on macOS and
`train` never falls back to it. Apple clang (17 and 21 tested) is the
supported clang. `--from-trainself` is refused on macOS. The Rust tools
remain unsupported on macOS.

**Verified.** GitHub runners `macos-latest` (arm64) and `macos-15-intel`
(x86-64): `scripts/trainself_macos_check.sh` passes 36 checks plus the 149
compiler cases on both (workflow `platforms-macos.yml`).

## D-098: Rust-free Train-written toolchain on Windows x86-64 (2026-12-22)

**Decision.** `scripts\install.ps1` builds the toolchain from the LLVM IR
seeds with clang and Python 3, checks the fixed point, installs to
`%TRAIN_HOME%\toolchains\selfhost` and writes `.cmd` launchers in
`%TRAIN_HOME%\bin`. `-Rust` keeps the Rust install.

Clang lookup order is `TRAIN_CLANG`/`--clang`, `clang` on `PATH`, then
`C:\Program Files\LLVM\bin\clang.exe`. PATH comes before the default so a
chosen llvm-mingw wins. A missing clang is a `clang not found` diagnostic.
The stack-size link option is chosen from `clang -dumpmachine` (MSVC
`/STACK` or mingw `--stack`). Verbatim (`\\?\`) paths are accepted by
converting `/` to `\`. The native back end and `--from-trainself` are not
ported and are refused with a diagnostic.

**Verified.** Both clang flavours on the `windows-latest` runner
(`.github/workflows/platforms-windows.yml`, `scripts/trainself_tool_check.py`):
MSVC-target clang 20.1.8, 255 checks; llvm-mingw clang 23.1.8, 260 checks;
installer and new-project flow included. The same script runs under Wine
(`--wine`): 262 checks with llvm-mingw.

## D-099: Completing the Depot: accounts, website, yanking; signing deferred (2026-12-22)

**Decision.** The registry gets accounts. A package is owned by a list of
accounts, a token belongs to an account, may expire and can be revoked.
Bare-label tokens (`POST /tokens {"name"}`) are gone; the hosted registry
held no tokens and no packages, so nothing was migrated. `train login
<token>` is unchanged, so a 2.0.0 toolchain still publishes and installs.

Passwords are hashed with scrypt from the Python standard library. There is
no email: a registry that stores no addresses has nothing to leak and needs
no mail service, at the price that only the operator can reset a password
(`admin reset-password`).

The website (`scripts/depot_web.py`) is a second module over the same `Depot`
object and is rendered on the server with no inline script or style. README
files go through a small Markdown renderer in the module that escapes all
HTML, because the standard library has none and a dependency would break the
"standard library only" rule of the server.

**README outside the archive.** `train publish` sends `README.md` in a second
request. The archive format and its checksum stay as they were, so packages
remain installable by 2.0.0 and a README never changes what is compiled.

**Metadata in the manifest.** `description`, `repository`, `homepage` and
`keywords` are plain strings (the manifest grammar has no lists; keywords are
comma-separated). The tools accept them and the registry validates them. A
2.0.0 toolchain rejects unknown keys, so packages using them need 2.1.0;
this is why the version is 2.1.0 and not a patch.

**Yanking, not deletion.** Owners can yank and un-yank. A yanked version
stays downloadable, so locked builds keep working; unpinned resolution and
`train add` skip it. Only the operator removes content
(`admin remove-version`, `remove-package`), and a removed version number or
package name is never reused.

**Names.** A new package name is refused when it equals an existing one
after folding letter case and `-`/`_`, since both would be boarded as the
same module and look alike.

**`train add`** edits the manifest text instead of rewriting the file, so
comments and layout survive. It inserts one line after the `{` of the
top-level `dependencies` table, or a new table before the final `}`, and
re-parses the result before writing.

**Signing stays *Proposed*.** A registry-signed index would need a signature
check in both clients. The Train-written client has no big-number or
elliptic-curve code, and the server may use only the Python standard
library, which has no signature scheme either. Writing Ed25519 by hand in
two places for this release would add unreviewed cryptography to the install
path. What protects installs today is HTTPS, the archive SHA-256 from the
index and the package checksum pinned in `freight.lock`. The remaining gap
is the first fetch of a version from a compromised registry. Whether to
close it, and with which trust model (a registry key or author keys), is
left to the project owner.

**Verified.** `scripts/depot_test.py` (16 tests), `registry.rs` (8 tests),
and `depot_commands_like_the_rust_tool`, which runs every new command
through both `train` tools against the server and compares the transcripts.

## D-100: A library project is a package to itself (2026-12-22)

`train test` in a project with only `src/lib.carriage` could not run a ticket
that began `board <name>;`: the project's own name was not a package, so the
loader looked for `src/<name>.carriage`. Only `train publish` added the
project to the package list, for its own check.

Both `train` tools now add the project to its package list whenever
`src/lib.carriage` exists, unless a dependency already has that module name.
Tickets, `src/main.train` and the publish check all see the library the way a
dependent project does, so a ticket tests the public surface a user gets.
The lockfile is unchanged: it is written from the resolved dependencies, not
from the package list.

Rejected: a special case in `train test` only (an example program in the same
project would still fail), and requiring tickets to board `lib` (a different
name from the one users write).

## D-101: Platform variants of a carriage (2026-12-22)

The system packages on the Depot (`libc` and what is built on it) import
POSIX functions, so a program that used them did not link on Windows. Train
has no conditional compilation, and an unused import still has to resolve.

A carriage can now have a whole-file variant per platform:
`NAME.windows.carriage`, `NAME.macos.carriage`, `NAME.linux.carriage`. The
loaders of both compilers pick the variant for the platform being built for
when it exists, for a project's carriages and for packages. `trainc` takes
the platform from `--target`; the Train-written tools pass their own platform
to the loader in a `!platform=NAME` request line, and `trainself --platform`
overrides it (which type-checks a Windows variant on Linux). The language
server uses the platform it runs on.

Why files and not items: selection happens before parsing, so nothing in the
lexer, parser, checker, formatter or linter changes, a 2.1.0 toolchain reads
such a package as before (it ignores the extra file), and the two compilers
cannot disagree about a half-checked inactive branch. Go's `_windows.go`
files are the precedent. The cost is duplication: the files share no code,
and the compiler does not check that they offer the same items. `libc` is
the only package that needs a variant; the packages above it are one source
and ask `libc.windows()` where behaviour differs.

Rejected: a `when windows { ... }` item block (a keyword, changes in every
tool, and unchecked code in the inactive branch); a manifest table mapping
platforms to entry files (the compilers resolve packages from a directory and
do not read manifests); dropping unused imports at link time (a wrapper that
calls `fork` is still referenced).

**Verified.** `tests/run-pass/module_platform` (both compilers, parity),
`platform_carriages_and_shared_imports_in_a_project` (both `train` tools),
and the Depot packages' tickets under Wine with a Windows toolchain built by
`scripts/trainself_bootstrap.py --wine`.

## D-102: Windows executables link the socket library (2026-12-22)

Windows keeps sockets in `ws2_32`, which neither clang nor `link.exe` links
by default, and a dependency cannot declare native inputs. Rather than open
manifests of dependencies to linker arguments, both tools add `ws2_32` to
every Windows link (`-lws2_32` for clang, `ws2_32.lib` for `link.exe`), as
Rust's standard library does. An import library that nothing uses adds
nothing to the executable. The `link.exe` line was not run: this machine has
no MSVC.

## D-103: The same C import in several carriages (2026-12-22)

`trainc` keys an import by its carriage, so two carriages could always import
the same symbol with the same signature. The Train-written checker keeps an
import under its bare symbol and reported the second one as a duplicate
definition (T0025), which made two packages that both declared `fclose`
unusable together. It now accepts an import of a symbol another carriage has
imported with the same signature, and the code generator declares the symbol
once. A second import in the same carriage is still T0025 and a different
signature still T0085, as in `trainc`.

Found by the same work: a method parameter named like a boarded carriage hid
the carriage in the rest of its `impl`, because the resolver gave parameters
the scope of their enclosing item, which for a method is the `impl`. A
parameter's scope now ends with its own function. (`trainc` was right.)
`tests/run-pass/module_shared_import` and `module_param_scope` cover both.

## D-104: Module names in symbols, and what a carriage can see (2026-12-24)

The Train-written resolver rewrites names to one flat namespace before
checking. It joined module and name with `__` and left the entry file's names
bare. Both were wrong: `a.b` and `a_b` could give one symbol, and a carriage
that used an undeclared name found the entry's declaration of it.

Names are now `module.name`; a dot cannot occur in an identifier, so nothing
written in a program can collide. Core's own names start with `0core.`. A name a
carriage uses but only the entry declares becomes `0lib.name`, which stands for
the prelude's type of that name or for nothing. Generic instances end in `.N`.
Traits have their own namespace per module, as in `trainc`. Diagnostics remove
the prefixes.

Rejected: escaping `_` in module names (unreadable symbols and still a
convention to keep), and a check for collisions (refuses valid programs).

This changes symbol names seen in `--emit-ir` and in gdb. They were never a
stable interface.

## D-105: Bounds on inherent `impl` parameters (2026-12-24)

A hash map needs `K: Key` for some methods. Writing the bound on every method
is not possible, since a method cannot bound its type's parameters. So an
inherent `impl` block may bound them, in both compilers. The bounds are part of
each method of that block and are checked where the method is called.

Bounds on struct and enum parameters stay T0013: they would have to be checked
wherever the type is named. Bounds on `impl<T: A> Trait for Name<T>` stay T0013
too: whether a type implements a trait would then depend on its arguments,
which neither compiler's trait lookup handles.

## D-106: `String` implements traits (2026-12-24)

Built-in scalars could implement traits and `String` could not, which made it
useless as a key or in a sort. `impl Trait for String` is now accepted by both
compilers under the same rules. Inherent `impl String` stays reserved for core.

## D-107: What goes into Railway and what stays on the Depot (2026-12-24)

Railway gets what is pure Train and the same on every platform: collections,
ordering, hashing, text, repeatable random numbers. Files, environment, time,
processes, sockets, HTTPS and JSON are already published Depot packages, some
with a variant per platform and C libraries to link. Copying them into Railway
would give two versions of each to maintain and tie their fixes to compiler
releases.

The hash has no secret seed, because Railway cannot read the system's random
source. That is recorded as a limit in KNOWN_ISSUES.

## D-108: The native back end optimises what it can prove, in its own two passes (2026-12-24)

`--backend native` generated code directly from LLVM IR meant for clang's
optimiser: every variable in memory, every checked operation a call that
returns a pair. There were two ways to improve that: a separate optimiser on
an own intermediate form, or more knowledge in the passes the back end already
makes over a function. The second was chosen. It keeps the back end one file
and one IR, and it does not slow small programs down.

What it does now, per function:

- Constants and copies are followed through variables that are written once,
  and comparisons, selects, casts and small arithmetic on constants are
  computed at compile time. A checked operation is folded only when its result
  is known not to overflow; otherwise the check and its panic stay.
- A pure result that is never read generates nothing. An operation that can
  panic is never removed for being unread.
- Checked `+`, `-` and `*` compute in a register and test the processor's
  overflow or carry flag, in place of a pair in memory.
- A comparison used only by the next branch becomes part of the branch.
- Panicking calls are generated once per function, after its last block. The
  runtime marks them with a `noreturn` comment, which compilers up to 2.2.0
  ignore, so they can still build this version.
- A copy of a variable that does not change while the copy lives shares its
  register. Which value goes to memory is decided by its use weighted by loop
  depth.
- Small functions are generated in place up to five levels deep (three
  before). Five was both faster and smaller on the programs measured.

No check is dropped: an index check disappears only if both the index and the
length are constants and the index is inside. The tests are the evidence:
every run-pass and run-fail program behaves as when built with clang,
`optimiser_edges` and the `live_*` cases aim at the new code, and the compiler
rebuilds itself natively to the same bytes.

Floats in registers and removing copies of structs are not done.

The runtime (`rt.carriage`) was the other half of the cost. It computed
addresses inside its own tables with checked arithmetic; it now uses `tr_at`,
which is not checked, after the handle and the index have been. Handle, freed
and bounds checks are unchanged. Letting clang inline larger runtime functions
(`irlink`'s limit of 40 lines raised to 110 or more) made the compiler about a
tenth faster and its executable 44% larger, so the limit stays.

The panic functions in `arith.ll` now end in `unreachable`. clang concludes that
they do not return and drops the code it generated for after a panic.

## D-109: One name index behind the new language server requests (2026-12-24)

References, highlights, rename, completion, semantic tokens and definitions of
types, fields and carriages need the same thing: which declaration each name
in the program means. `lsp_names.carriage` walks the checked tree once and
records that for every name it can resolve. It repeats the scope rules, but
takes the types of expressions from the checker.

A name it cannot resolve is left out. For most requests that means a missing
answer. For a rename it could mean a broken program, so rename is strict:

- it refuses if any identifier spelled like the old name in the program's own
  files (for a local: in the enclosing declaration) is not in the index;
- it refuses to touch a file outside the directory of the entry file, and to
  rename a carriage;
- it checks the edited program before answering. It must have no errors, and
  the same names must refer to the renamed declaration as before. (So a method
  that a trait asks for is refused: the program would no longer check.)

Completion and signature help are asked for in text that does not parse. The
server repairs a copy: it takes out the unfinished member access or call, or
puts a placeholder where a name is being typed, and analyses that. No answer
is given if no repair parses.

`signal`, the Rust server, does not get these requests. It stays the reference
for what both servers answer.

## D-110: A dependency may name system libraries, nothing else (2026-12-24)

A package that wraps a C library could not be used: every program that
depended on it had to repeat the library in its own manifest, and could not
say so for one platform. Both tools and the registry server now accept
`lib:NAME` in the `native` table of a dependency and of a published package,
and `lib.windows:NAME`, `lib.macos:NAME`, `lib.linux:NAME` for one platform
(the names of D-101; `trainc` takes the platform from `--target`). Each
library is passed to the linker once.

Object files and archives stay refused outside the program's own manifest.
They are machine code that nobody can review, they fit one platform, and the
package checksum does not cover them. A name may hold letters, digits and
`_ - . +` and may not start with `-`, so a package cannot smuggle in a path or
a linker option. What it can do is load a library that is installed on the
machine, which an `extern` declaration already lets it call.

The native back end does not link other libraries, so it refuses such a
program, as it does for the program's own native inputs. `ws2_32` stays linked
on Windows (D-102): published packages rely on it.

## D-111: Native executables name symbol versions, from a fixed table (2026-12-24)

glibc keeps old versions of functions whose behaviour changed, and gives a
program that names no version the oldest. Executables of the native back end
named none. So they got a `realpath` that fails on a null buffer, a
`posix_spawn` that runs a script without `#!` through the shell, and the
condition variables from before NPTL, which Helgrind reported as a wait with a
mutex that is not held. Programs linked by clang got the current functions.

The back end now writes `DT_VERSYM` and `DT_VERNEED` for the functions in a
table in `native.carriage`: those in libc.so.6 whose first x86-64 version is
outdated and whose replacement is not newer than glibc 2.27. Every other
symbol is bound as before.

Rejected: reading the versions from the C library of the building machine, as a
linker does. The back end would need that file, the executable would depend on
the machine, and a program built on a new system would not start on an older
one.

## D-112: A source file runs without a project or a lasting executable (2026-12-25)

`train run FILE.train [ARGS...]` builds the file in a new private temporary
directory, runs it and removes the directory. `train FILE.train` is the same,
so `#!/usr/bin/env train` works without `env -S`. Train stays a compiled
language: there is an executable for as long as the program needs one.

- Options of `train` come before the file. Everything after it, or after `--`,
  belongs to the program, so a script can have its own `--release`.
- A file inside a project can board what the project can, wherever the command
  is run. Another file can board the carriages beside it and Railway.
- The Rust tool removes the directory as soon as the program runs on Unix. The
  Train-written tool, and both on Windows, remove it when the program ends, so
  killing the tool itself leaves the directory behind.
- The Train-written tool starts programs through the system shell. On Unix every
  argument is quoted literally. cmd.exe cannot pass on `"`, `%` and line breaks
  safely, so there such an argument is refused.

Rejected: keeping built programs in a cache. It would save the build (measured
on one small file: 0.02 s in total with the Rust tool, 0.3 s with the
Train-written one) at the price of deciding when an entry is stale and who may
write to it.

Libraries for other languages followed in D-113.

## D-113: Shared libraries export `pub extern "C"` functions (2026-12-25)

`pub extern "C" fn` with a body mirrors the import `unsafe extern "C" fn`. The
Train function stays as it is; beside it the compiler writes an entry point
with the bare C name and C types. Only numbers and `bool` cross, because the
compiler can check nothing about a pointer that C passes in, and memory that
Train owns has no owner on the other side.

- **No start-up call.** The Rust runtime needs none. The state of the
  Train-written runtime belongs to a thread, so the outermost exported call on
  a thread sets it up and releases it at the end. Nothing but a number can
  outlive the call, so nothing is lost.
- **Names are checked, not changed.** A symbol that the runtimes, C or C++ would
  take for something else is refused. Both compilers hold the same list.
- **Only the exports are visible** (version script, Apple's exported symbols
  list, `dllexport`), so two Train libraries in one process do not meet.
- **`train assemble --lib`** compiles an entry that boards the package. So a
  library is built from what its Train users get, and exports of its
  dependencies are included.
- **The header** lists the functions by name with the parameter names as
  comments, since those may be C keywords. Both compilers write the same bytes.
- A panic ends the process. Unwinding into C is not possible, and returning
  a value would hide the failure.

Rejected: static libraries for now. They would carry the runtime's symbols into
the host's link, where two of them collide. Also rejected: an attribute or a
manifest entry for exports, which would put the ABI away from the signature.

## D-114: Parts keep their value, floats are numbers, a line is one unit (2026-12-25)

Clearing the list of known issues turned up behaviour that no document defined
or that contradicted the specification. Both compilers now follow these rules.

- **Evaluation is left to right and each part keeps the value it had.** `trainc`
  read variables late, so `f(n, { n = 5; 1 })` passed 5. `trainself` lent the
  storage of a `String` or `Vec` that a later part could replace, and then read
  freed memory. `trainc` now copies a place when a later part writes to its
  variable. `trainself` does the same where it would otherwise lend.
  Without such a write no copy is made.
- **An assignment evaluates its value first**, then finds the target. The old
  order in `trainself` could write into a buffer that the value had replaced.
- **A float in an enum payload compares as a number.** It compared bits, only
  because a payload is stored as integers. `E.A(0.0) == E.A(-0.0)` is now true, and
  a NaN payload differs from itself.
- **`say` writes its line as one unit** in both runtimes, under the lock of the
  output stream or of the task runtime. The parts are evaluated before, so
  a hole that prints cannot split the line that holds it.
- **`trainlsp` reads `freight.lock`** for the directories of packages. It never
  resolves, fetches or writes: an editor must not change a project.

Rejected: refusing a write to a variable that an earlier part read. It would break
programs that work, for a case that a copy settles.

## D-115: Stack overflow is a panic; programs get a finite stack (2026-12-25)

A runaway recursion ended with a segmentation fault that lost the buffered
output. Started by an installed `train` it did not end at all: the launchers
lift the stack limit for the tools, programs inherited that, and the recursion
took all memory.

- **A handler on its own stack** writes the buffered output, prints
  `train: panic: stack overflow` and exits with 101. It acts only when the fault lies in
  the range of the stack; every other fault ends the process as before.
- **Executables only.** A library must not replace the handlers of its host.
- **Every thread has its own handler stack**, a thread-local 64 KiB, set when `main` or a task starts.
- **The tools lower an unlimited stack to 1 GiB for the programs they start.** A finite
  limit is left as it is. 1 GiB leaves room for programs that recurse deeply, such as the compiler.

Rejected: removing `ulimit -s unlimited` from the launchers. The compiler recurses
over the program it compiles.

## D-116: C pointers are a core library type (2026-12-25)

C libraries return pointers, fill in memory that the caller passes and hand out
strings. Imports took numbers and literals only.

- **`Ptr<T>` is a struct of the core library with one `u64`.** Every target passes a
  pointer and a 64-bit integer the same way, so both compilers needed no new
  type, only three primitives (`Raw.size`, `Raw.load`, `Raw.store`) and the rule that an
  import or export may name it. A program's own type called `Ptr` still wins.
- **Making a pointer is safe, using the memory is not.** Arithmetic only yields an
  address. `read`, `write`, `text` and `free` are `unsafe fn`, which `impl` blocks now
  allow. Not in a trait: a call through a bound could not show the obligation.
- **`T` must be a type of C**, checked where `Ptr<T>` is written or inferred, so the
  error is at the program's own line and never inside the core library.
- **`text` returns an `Option`.** A `String` is UTF-8, and C promises no such thing.
- **Nothing is freed automatically.** Only the C library knows who owns its memory.

- **A callback is the name of a `pub extern "C" fn`.** The parameter reuses the type
  `fn(A) -> R`. A closure has an environment that C cannot carry, and an ordinary
  function has no C entry point, so both are errors, not hidden trampolines.

- **A union value holds every member, decoded.** Loading reads each member from
  the same bytes, so a member is an ordinary field and reading one is safe. Only a
  literal needs code of its own. The price is copies as wide as all members
  together, and that one member cannot be assigned alone.
- **Structs do not cross by value yet.** System V, Windows x64, AAPCS64 and Apple's
  variant each split a struct over registers differently, and Cranelift leaves
  that to the compiler. A one-line C function that takes a pointer does it today.
- **A variadic call goes through the runtime in `trainc`.** Cranelift has no such
  calls. `train_variadic` gets the arguments as words and places them as the platform
  wants. The limits (8 named, 16 in all, no named floats) keep it one small function
  without assembly. LLVM makes the call itself; `trainself` keeps the same limits.

- **`train bind` reads clang's printed syntax tree.** clang is already needed to link,
  and it knows every detail of C that a parser of our own would get wrong. The JSON
  form is ten times as large and says nothing more. The command exists in the Train-written
  `train` only, the one that is released. What it cannot express is left out with a comment,
  never approximated: a wrong layout would corrupt memory.
- **`printf` and its relatives need one more library with MSVC**, whose headers have them only
  as inline functions: `legacy_stdio_definitions`. `trainc` always names it. `trainself` cannot
  tell which C library its clang uses, so for a program with a variadic import it adds
  a C file of three lines in which `_MSC_VER` decides.

Rejected: `str` results, which would need a rule for who frees them and would
trust C to return UTF-8.

## D-117: every hash depends on a secret of the process (2026-12-25)

`railway.map` hashed with fixed constants, so a client that chooses the keys could
prepare thousands that share one place.

- **The secret goes into the hash, not into the table.** Keys with equal hashes
  collide in every table, whatever seed the table adds.
- **One number per process**, drawn from the operating system at the first use. Maps
  keep insertion order, so a program prints the same as before.
- **`Process.secret()` is public**, because `railway` is ordinary Train code and can use
  only what every program can. A program's own type `Process` still wins.
- **`join` mixes its first part before it adds the second.** With a fixed factor,
  pairs could be prepared whose sums agree for many secrets.

Rejected: SipHash, which needs wrapping arithmetic on 64 bits that Train does not
have. These hashes stop prepared keys, not someone who can measure single
lookups for a long time.

## D-118: the Windows tools ask for UTF-8 and set access lists (2026-12-25)

- **A manifest makes the process code page UTF-8** (`selfhost/utf8.manifest`), so the
  runtime keeps the functions with narrow strings. Before Windows 10 1903 the
  manifest is ignored and everything works as before. The bootstrap writes it as a
  resource file, since link.exe embeds the text only with `mt.exe`.
- **A private file gets one access entry, for the current user**, while it is still
  empty. "Owner rights" would be shorter, but files made from an elevated
  prompt belong to the Administrators group. If the list cannot be set, the tool
  reports that it cannot write the file.
- **`advapi32` is loaded by name**, so that nobody who links the runtime needs another library.

## D-119: On Windows `run` and `debug` start programs without cmd.exe (2026-12-27)

The Train-written tool used the C function `system` for this, and so cmd.exe, which
expands `%` and ends its quoting at a `"`. D-112 refused such arguments. `_spawnvp` of
the C runtime starts the program directly. The command line is quoted as Rust's
standard library does it, so both tools send the same one. Commands that need the
shell (clang, curl, redirected output) still use it; `train bind` hands clang its options
in a response file. On Unix the shell stays: single quotes pass every byte on.

## D-120: Programs write `\n` on Windows too (2026-12-27)

Standard output and error were C text streams, so `say` wrote `\r\n` on Windows and any
byte 10 in the output became two bytes. `main` now puts both into binary mode with
`_setmode`, in both compilers. The same program then writes the same bytes everywhere,
as with Rust and Go. A library changes nothing, because the streams belong to its host. This can
break a script that expects `\r\n`; the alternative, a switch, would keep the damage
as the default.

## D-121: clang makes the calls that pass structs by value (2026-12-27)

Every platform splits a struct over registers in its own way (D-116), and LLVM leaves that
to the front end. `trainself` has clang at hand whenever C is linked. For each such
import that a program calls it writes a C function, `train_c_NAME`, that takes the structs
behind pointers and makes the real call. The text travels as `;C ` comments at the top of the
IR, so nothing between the compiler and the linker step had to change, and `--emit-ir`
still says everything. An import that is never called gets none, since its library may lack it.

- **The native back end refuses such a call.** It has no C compiler, and it cannot link the
  libraries that need one either.
- **`trainc` has the rules for x86-64 itself** (System V and Windows), about 60 lines, because
  Cranelift has no C compiler beside it. On other processors it refuses.
- **Exports and callbacks wait.** They also need the struct's definition in the C header.

`tests/c-by-value` compares both with the platform's C compiler: 17 shapes in both
directions, and calls with more structs than the registers hold.

Rejected: the same rules in the LLVM back end. Four more conventions by hand, where a
mistake passes wrong numbers without a word.

## D-122: Plain-word repeat and equality use bulk memory operations (2026-12-30)

The runtime's vec slots still hold length, capacity, a data pointer and
element kind; each element is one fully initialised 64-bit word. A repeated
plain-word array knows its final size, so reserve once, write the first
word, then double the prefix with disjoint `memcpy` ranges, capped at the
remaining count. Check the total word count against `max_word() / 8` before
allocating. The owned-element path retains the existing copy and drop hooks,
including dropping the value when the repeat count is zero.

Equality first checks both handles and lengths. Empty arrays are equal
without reading a data pointer. Plain-word arrays have bitwise equality,
so compare exactly the live bytes with `memcmp`. Nested array equality
recurses without allocating or mutating the operands; their data pointers
can be held during the comparison. The compiler already emits distinct
comparators for float and aggregate arrays; those do not take this path.

Rejected: skipping bounds or freed-handle checks, and treating boxed values
as equal by bytewise comparison of their handles. Individual array access
remains unchanged. No public ABI or representation change.

**Verified on Linux x86-64:** 212 native suite cases, direct runtime repeat
and equality cases, the compiler rebuilt twice to the same executable, and
the regenerated runtime IR reproduced byte for byte. The targeted benchmark
in BENCHMARKS.md uses the exact same compiler with the original and new
runtimes. Clang/reference and cross-platform validation are pending CI.


## D-123: Lower longer string-literal runs to owned bulk byte copies (2026-12-31)

The self-hosted compiler previously called the character append runtime
once per literal scalar, even for known ASCII text. It already has the
decoded scalar sequence and an LLVM byte constant emitter. Emit a private
immutable UTF-8 global for a run of two or more scalars, with an explicit
byte count that excludes its terminator but includes embedded NULs.
Single scalar runs use the existing character path; empty ones emit no
append. The internal `rt_str_push_bytes` entry reserves and copies exactly
that count; all buffers remain independently owned. Literal and hole
evaluation order is unchanged.

Rejected: sharing mutable string constant storage, C-string length
discovery (would truncate NULs), and removing checked allocation or
ownership. No syntax or public language semantics change. Both IR seeds
must be regenerated together with the runtime, since generated code uses
the new internal entry point. End-to-end tests cover UTF-8 boundaries,
escaped bytes, ownership and ordered interpolation.

Measured a 10.12x native improvement on the new literal-heavy benchmark;
this is not a general runtime result or a Rust result. Clang and Rust
comparison profiles will run on CI; `benches/run.py` now includes O2 and
allows explicit additional clang optimization levels.


## D-124: Specialize checked scalar operations and compact text writes (2026-12-31)

The LLVM emitter knows the exact scalar type. Use the existing width-specific
checked `rt_add/sub/mul` or `rt_uadd/usub/umul` for full-width integers and
unsigned `icmp` for `u64` ordering. Narrow widths retain their range checks.
Use `rt_vec_set` only when source and destination have the same known plain
scalar element code; owned elements and unknown/aggregate codes retain
`rt_vec_set_own` with its existing replacement/drop behaviour. The runtime
checked word access primitives reuse live-handle and index validation. Panic
paths are marked nonreturning because they terminate the process; no successful
path skips a safety check.

String slots use the same checked handle-validation strategy with their own
existing error messages. For a character append, a live slot with sufficient
capacity writes exactly the encoded byte width; otherwise it is unchanged and
growth follows the existing Train path. The encoding bitfields use shifts and
masks after capacity is reserved. Decimal formatting retains the overflow-safe
nonpositive magnitude and unsigned final-digit handling; the new compact loop
writes one or two digits per iteration using nonzero constant divisors.

Rejected: assuming a vector stays valid across mutation, skipping bounds
checks based on benchmark inputs, removing the generic ownership path, and
changing observable benchmark work. No public ABI or syntax change.

Verified locally: 222/222 native cases and 476/476 clang cases passed; direct
forged/freed string checks preserved panic text and exit 101, and the compiler
and runtime IR seeds reproduce with byte-identical successive native compiler
builds. The local 8-workload comparison is recorded in BENCHMARKS.md. Train
does not beat checked Rust across all workloads yet; no release or version
bump. Rust workspace and cross-platform CI remain outstanding.

## D-125: Fail-closed local optimisations, contiguous scalar storage and bounded text caching (2026-12-31; candidate)

The next performance pass takes inspiration from Rust's
[MIR passes](https://rustc-dev-guide.rust-lang.org/mir/optimizations.html) and
Blood's [checked BIR prover](https://github.com/anomalyco/blood/blob/dev/compiler/prove/README.md):
prove a narrow transformation safe before lowering and leave the checked
fallback unchanged when the proof does not apply. No upstream implementation
was copied.

- A fixed, literal-repeated, nonescaping bool array may use byte storage in
  its stack frame; a nonescaping plain scalar-field struct array may use
  contiguous struct storage. Every direct index is checked before address
  formation. Unknown/escaping whole-array uses retain the owned vector path;
  collection iteration still takes an independent snapshot. Extra frame
  space is bounded, and debug/lib paths retain their established lowering.
- A scoped aggregate range cache is legal only for an owned plain aggregate
  vector with an exclusive zero-to-own-length loop, argument-free element
  methods and independent scalar writes. Unsupported or aliasing patterns
  retain the checked lookup path. Only program-local private functions gain
  internal linkage; public, C-exported and runtime functions retain linkage.
- For small positive constant full-width unsigned multipliers, a mathematical
  threshold proves the multiplication fits before ordinary machine lowering.
  A separate if-conversion recognizes only bounded monotone unsigned affine
  assignments to a known owned local, with optional final nonzero power-of-two
  division or remainder. The chosen path's proven exact bound guards the
  result, and a failing path replays the original checked expression. Neither
  side effect nor a potentially trapping unused expression is speculated.
- A large uniform plain-word repeat can use an independent uniform slot rather
  than a heap element buffer. Reads and equality use the mathematical scalar
  value; mutation or growth materialises independent checked storage. Owned
  values and float/aggregate comparison retain their existing semantics.
- A thread-local string-buffer cache holds at most one 4096-byte buffer, with
  reset length on reuse and cleanup on thread, export and process exit. It can
  be disabled with `TRAIN_NOCACHE`; detector suite runs turn caching off so
  allocator-level stale-pointer diagnostics remain valid. A separate detector
  test with caching enabled must confirm its own allocation lifecycle.
- Bounded scalar-only interpolation reserves capacity once while preserving
  source expression evaluation order, and decimal writing uses a bounded
  pair table for four-digit chunks. Selected checked UTF-8 runtime helpers
  receive LLVM-only inline hints in both module mergers; native IR stays
  supported. Allocation, bounds, overflow and ownership checks are retained.

Release uses a single declared Train optimisation profile, independently
verified against checked Rust with unchanged benchmarks, matching checksums,
recorded unrounded samples and all correctness gates. No release is authorised
by an isolated speedup or a noisy single run. See BENCHMARKS.md and the optional
manual benchmark receipt/gate in benches/run.py.

Additional D-125 local transformations: a directly called private, pure
single-parameter recursive u64 function with a trivial literal-comparison
base and bare scalar return may skip the call only on that base path, without
altering its normal callable ABI. A nonescaping inline bool array with a
literal-bounded, two-statement strided write/increment loop may batch only
complete in-range chunks for positive small strides. Endian-neutral masks
preserve intervening bytes, checked arithmetic proves the group fits, and
the ordinary checked loop completes the tail or unsupported strides.
Adversarial base-return effects, overflow, bounds, stride and tail behaviour
are covered by dedicated regression cases.


Additional D-125 checked reduction and exit cleanup: loop-local signed i64
compound additions fed by a scalar call use a separate identity edge. The
call runs exactly once before the accumulator is read. Only an actually
zero delta skips the ordinary checked sum; every other delta runs the same
overflow check and panic path. This exposes a common zero-status return to
LLVM without speculative assumptions about the callee or the data. Dedicated
regressions exercise method effects, signed extrema, overflow and underflow
and are included in the cross-platform parity inventory.

The string cache is cleaned unconditionally, but automatically emitted
statistics remain conditional on TRAIN_STATS. The runtime exit hook is
registered once on the initializing thread, with a separate cleanup-only
callback when statistics were not requested. A manually requested report
must not silently enable a second report at process exit.


## D-126: Application-style checked string and vector performance

A string byte read in the core previously checked its length, obtained the
raw address in another operation, checked address addition and read the byte.
The checked reserved raw primitive can instead locate the live slot once,
compare the unsigned index to its length and read only inside the allocation.
The Rust reference uses its existing String representation with the same
bounds panic. Both ordinary and NUL/multibyte values use the same path.

For plain-scalar record vectors, the compiler may transfer a block-local
owned handle when the original value's scope is ending and the remaining
syntax proves no subsequent observation of the source. The unchanged drop
path sees the dead sentinel; other owners are not changed. Nontrivial
record fields, nested and foreign layouts, aliased/later-use values and
uncertain constructs remain on the deep-copy path. This is not packed record
storage; retained vectors still own individually allocated record boxes.
A separate stable-address slab size class keeps existing vector pointer
words and copy/drop hooks. Three- or four-scalar-field plain ordinary
records use 16 cells (16-byte header and 32-byte payload) per 800-byte slab.
Allocation and release are selected consistently from the compile-time
type, including vectors, enum payloads and captures. Last live cell frees
the slab; unrelated box and Raw alloc/free remain unchanged. Detector
mode uses ordinary exact-size allocations and the existing live counters.
The tradeoff is bounded internal fragmentation, especially a sparse slab.
The existing vector storage representation does not change.

Narrow `u8 as u64` widening can forward a nonnegative word, while the
exceptional negative edge replays the original checked conversion so it
retains diagnostics. Other widths and narrowing/cross-signed casts retain
the original lowering. This allows ordinary LLVM analysis to remove
redundant table loads from safe hot loops without custom pointer hoisting.

Do not infer universal speed or broader ownership changes from this
optimization. Retain benchmark code and safety checks and compare the same
workloads with the same compiler profiles and repeated checksum-verified runs.


## Candidate: native TLS address folding and bounded I/O

Known local-exec TLS scalar addresses may use the native FS displacement
encoding because the final TLS layout is fixed before functions are scanned.
Constant offsets must fit signed disp32; a pointer used as a value, a
dynamic address or an aggregate copy is materialized normally. The
optimization does not remove any runtime check. Explicit fixture coverage
includes narrow and wide accesses, escaped addresses, aggregate copies and
independent worker TLS. Full-file buffer refills are bound by the existing
source length limit and reject stream failures. Exact content fingerprints
remain mandatory. The plain record replacement experiment reuses only the
existing independently owned scalar box after the checked element lookup;
other layouts retain the drop/copy path. The scalar field projection
experiment was excluded from this candidate after mixed timings and an
increase in native instructions.

## Contextual syntax alternatives (candidate, 2027-01-01)

Prefer one language and one typed AST over distinct dialect compilers. Familiar
function/binding introductions, type-first signatures, Go/TypeScript-style
signatures and standalone postfix increment/decrement are syntactic sugar;
existing identifier names remain legal. Type checking and lowering reuse
existing declaration and checked compound-assignment nodes, preserving the
ownership and arithmetic model. Do not introduce implicit casts, platform-
dependent C integer aliases, Python indentation or JS hoisting. See RFC 0005.

## D-127: Limits and program lookup found by the second security review (2027-01-01)

A package holds at most 4,096 files. The largest official package has far
fewer, and the limit bounds the comparison of every path with the others, so
no hash table is needed. On Windows the tools turn off cmd.exe's lookup in the
working directory with `NoDefaultCurrentDirectoryInExePath` around each
command instead of resolving `clang` and `curl` themselves: one place covers
every command, and the variable is taken back so that the user's programs do
not see it. A value set by the user stays.

## Reference assignment evaluation order (2027-01-01)

An indexed assignment evaluates its right-hand value before locating the
left-hand target (Specification §6.1). The Rust reference's TIR expression
lowering may return a deferred place operand. Insert a temporary snapshot at
the RHS's evaluation point if target-index operations can write a local it
reads, using the existing written-since analysis, or if a checked RHS index
must precede a target index. Preserve the no-extra-copy path where possible.
Test a scalar local, a replaced record/vector, owned record text, compound
assignment and RHS panic precedence, on the reference and both self-hosted
backends.

## D-128: Internal read-only parameter lending (2027-01-01, candidate)

Retain the existing language-level value-copy semantics. The Train-written
compiler may lend immutable parameters in internal calls when they are
not moved from. At a call site, a possible later mutation requires an
owned snapshot. A mutable receiver whose independence cannot be proven
also requires a snapshot, including unknown receiver/argument places.
Keep exported, foreign, async, core/library boundaries owned as before.
Function-value thunks retain the owned-argument ABI and drop the
values they lend. Return and closure escape must still independently
own their result. The Rust reference keeps the original semantics.
Do not ship until parity, bootstrap, memory and performance checks pass.

## D-129: The guides are Markdown in docs/guide, and their examples are tests (2027-01-02)
They are written to be read on GitHub, and the website is made from the same
files, with `docs/README.md` as its start page and sidebar.
`crates/locomotive/tests/spec.rs` runs each example and compares a `text` block
that follows it with the real output. Examples that board Depot packages or
several files are skipped there, because that suite has no registry; they were run
by hand with 2.5.13.

## D-130: The website's code is not in this repository (2027-01-02)
The owner wants the code of trainlang.xyz, the Depot's website and the rules of
its security scan private. Publishing the rules would also tell the authors of
malware what to avoid. What a user of Train needs stays here: the registry
protocol, a reference server for it, which the tests use, and what the scan means for a
publisher.
