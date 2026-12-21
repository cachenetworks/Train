# Compiler intrinsics

What the compiler (`trainc`) still implements itself rather than reading from
Railway or the core library, and why it cannot move yet. This lists only what is
true of the code today; "candidate" means a plausible future move, not a
promise. Source of truth: `Builtin`, `BuiltinOp` and `Native` in
`crates/train-types/src/lib.rs`, and the matching lowering in `train-tir` and
`train-codegen`.

## Moved out of the compiler

- `Option<T>` and `Result<T, E>` declarations: now `core/prelude.carriage`.
  The compiler only requires that the prelude's `pub` enums and structs are
  visible in every module.
- All of Railway (`railway.math`, `railway.text`, `railway.vec`) and the module
  list: external, see [RAILWAY.md](RAILWAY.md).

## Raw storage primitives (RFC 0004)

The language now has the memory operations a collection library needs:
`Raw.alloc`, `Raw.free`, `Raw.read8`, `Raw.write8`, `Raw.read64`,
`Raw.write64` and `Raw.copy`, over `u64` addresses
([specification 9.5](SPECIFICATION.md#95-raw-storage-primitives)). They are
compiler intrinsics by nature, in both compilers:

| Compiler | Checking | Code |
|---|---|---|
| `trainc` | `RawOp`, `Resolved::Raw` and `raw_call` in `train-types` | TIR `Intrinsic::Raw`; reads and writes are inline loads and stores, `alloc`/`free`/`copy` call `train_collection` (ops 20-22 in `collections.c`: `calloc`, `free`, `memmove`) |
| self-hosted | `raw_call` in `check.carriage` | `raw_emit` in `llvm.carriage` calls `rt_raw_*` in `selfhost/rt/rt.carriage`, which are Train over `mem.ll` and the C allocator; clang inlines them when the runtime is merged |

They are reserved for the core library (`T0090` elsewhere) unless the compiler
is run with `--unstable-raw`, and always need an `unsafe` block. No core code
uses them yet, because core code cannot run yet (next section).

## What still blocks `String`, `Vec` and `Slice` from moving

The primitives were the first of three missing pieces. The other two are not
done:

1. **The core library cannot hold code.** Both compilers take only the `pub`
   enums and structs of `core/prelude.carriage`. `trainc` never checks or
   lowers functions and `impl` blocks of the prelude module; the self-hosted
   front end re-parses each public type declaration into the program and drops
   everything else (`selfhost/src/prelude.carriage`, `add_from`). Until core
   functions are compiled into every program and `impl String { ... }` in core
   is found by method lookup, nothing can move there.
2. **The buffers are owned by each compiler's runtime, in two different
   ways.** `trainc` gives collections value semantics with shared marks and
   frees them by tracing from live locals at frame exits (`collections.c`,
   D-061); a block from `Raw.alloc` is invisible to that trace. The self-hosted
   compiler uses handle tables with generated copy and drop code
   (`cp_elem`/`dr_elem`, `rt.carriage`). A `String` struct written in Train
   around a raw address would alias when copied and leak when dropped under
   both: it needs user-defined copy and drop hooks, which are *Proposed*, and
   one ownership model shared by the two compilers.

With (1) alone, the bodies of `String.push` (UTF-8 encoding), `String.slice`
(bounds and boundary checks), `Vec.pop`, `Vec.slice` and `Vec.from` could
become Train code over "raw parts" intrinsics of the compiler-owned buffer;
the buffer itself, its copy and its drop would stay intrinsics. That step is
designed in [RFC 0004](rfcs/0004-raw-storage-and-no-core.md) and not started.

## Still built in

| Item | What it is | Why it is not in Railway yet |
|---|---|---|
| `String` (`new`, `from`, `len`, `push_str`, `push`, `slice`; `BuiltinOp::String*`) | Heap UTF-8 text with value semantics | The buffer is owned by the runtime (`collections.c`: sharing marks, frame sweeps, in-place growth, D-061; handle tables in the self-hosted runtime), and core code cannot run yet (see above). Literals and interpolation build strings directly and stay intrinsics in any design. Slicing panics with the compiler's own messages |
| `Vec<T>` (`new`, `from`, `len`, `push`, `pop`, `slice`, indexing, `for` over it) | Heap array of any element type | Same ownership as `String`, plus element-size-generic code that only the code generator knows (ownership of nested buffers, sweeping, bounds-check panics). The raw primitives read and write integers only; storing a `T` that owns buffers through an address is unsound under both runtimes today |
| `Slice<T>` (`len`, indexing, `for`) | Borrowed view of a `Vec` or array | A view is a compiler-tracked loan (pointer and length) and is checked by the borrow rules; it cannot be expressed without a reference-with-length primitive |
| Arrays `[T; N]` and indexing | Fixed-size values | Layout, literal-index range checking (`T0067`) and runtime bounds panics are part of code generation |
| `say` | Writes values to standard output | Variadic over every printable type and takes string interpolation; there is no variadic or trait-based formatting in the language, and output goes through the buffered runtime (`write`) with ordering guarantees around C calls and panics |
| `assert` | Stops the program with a message when false | Needs the call site's file and line (taken from spans in TIR/codegen) and the runtime's panic path (exit code 101, flushing buffered output) |
| String interpolation (`"{expr}"`) | Formatting of integers, floats, `bool`, `char`, strings | Same missing formatting facility as `say`; type-dependent lowering in the checker (`T0031`) and codegen |
| Checked arithmetic, `as` conversions, comparison and logical operators | Primitive operations | Overflow panics and conversions are code generation; they are the language semantics |
| Ownership, borrowing, `move`, aliases, loans (`T0080`-`T0083`) | Memory-safety rules | These are checks, not library code, and must stay in the compiler |
| `?`, `match`, patterns, closures, generics and traits | Language constructs | `?` and exhaustiveness rely on `Option`/`Result` being enums known to the checker; the rest are language semantics |
| `native` declarations, workers, `start`/`join`/`cancel`, `emit`/`listen` (`Native`) | Foreign calls and tasks | Need the platform ABI, the task runtime (`tasks.c`) and TIR task checking (`T0087`) |
| `unsafe` blocks and `extern "C"` | Escape hatch to C | By definition a compiler/linker feature |
| `Raw.*` | Raw storage primitives | Loads, stores and allocator calls are code generation; who may call them is a check (`T0090`, `T0083`) |

## Candidates to move (not done)

- Methods on `Option` and `Result` (`is_some`, `unwrap_or`, `map`, ...) could be
  written in `core/prelude.carriage` as `impl` blocks. Today programs that want
  them declare their own `Option` (see `tests/run-pass/generic_methods.train`);
  whether `impl` blocks in the prelude are reachable from every module has not
  been verified, so none were added.
- `String` and `Vec` helper methods that can be written on top of `len`, `push`
  and `slice` already live in Railway (`railway.text`, `railway.vec`) as free
  functions. The `BuiltinOp` set itself cannot shrink until the core library can
  hold code (see "What still blocks" above).
- `selfhost/rt/rt.carriage` could use `Raw.*` instead of the `tr_peek`/`tr_poke`
  shims of `mem.ll` and its `extern "C"` allocator declarations. Not done: the
  runtime is compiled in library mode with no switch, and the shims are already
  inlined by clang, so it would change nothing observable.
- Replacing `collections.c` and `tasks.c` with Train needs the raw primitives
  plus atomics and thread creation; it is part of the self-hosting effort, not
  done here.
