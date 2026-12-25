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
- `String.slice` and `String.byte`: methods in `core/prelude.carriage`, written in Train
  over `Raw.string_addr`, `Raw.read8`, `Raw.string_from` and `Raw.panic`
  (D-095). Neither compiler has code for it any more: `BuiltinOp::StringSlice`
  and the UTF-8 branch of `collections.c` op 2 are gone from `trainc`, and
  `str_slice` is gone from the self-hosted checker, emitter and runtime.

## Raw storage primitives (RFC 0004)

The language has the memory operations a collection library needs:
`Raw.alloc`, `Raw.free`, `Raw.read8`, `Raw.write8`, `Raw.read64`,
`Raw.write64` and `Raw.copy`, over `u64` addresses
([specification 9.5](SPECIFICATION.md#95-raw-storage-primitives)), and those
added for the core library's own code (D-095):

| Call | What it is |
|---|---|
| `Raw.panic("message")` | Stops the program the way a failed built-in check does: `train: panic: message`, exit status 101, no source position. The message is a literal. Not an unsafe operation |
| `Raw.string_addr(s)` | Address of the first byte of a `String`. The bytes stay there until the string is next changed or dropped |
| `Raw.string_from(addr, bytes)` | A new `String` holding a copy of the bytes at `addr`. The caller vouches that they are UTF-8 |
| `Raw.secret()` | A random number that the process keeps (D-117), from `getrandom`, `arc4random_buf` or `rand_s`. Behind `Process.secret()` |
| `Raw.size(p)`, `Raw.load(p)`, `Raw.store(p, v)` | For `p: Ptr<T>` (D-116): the size of `T` in C, the `T` at `p`, and storing one. `Ptr` in `core/prelude.carriage` is written over them |

They are compiler intrinsics by nature, in both compilers:

| Compiler | Checking | Code |
|---|---|---|
| `trainc` | `RawOp`, `Resolved::Raw` and `raw_call` in `train-types` | TIR `Intrinsic::Raw`; reads and writes are inline loads and stores, `alloc`/`free`/`copy` call `train_collection` (ops 20-22 in `collections.c`: `calloc`, `free`, `memmove`). `string_addr` is an add (a `String` is the address of its length word; the bytes follow), `string_from` is op 0 (a new buffer from bytes), `panic` is the TIR `Assert` terminator with a false condition |
| self-hosted | `raw_call` in `check.carriage` | `raw_emit` in `llvm.carriage` calls `rt_raw_*` in `selfhost/rt/rt.carriage`, which are Train over `mem.ll` and the C allocator; clang inlines them when the runtime is merged. `panic` calls `rt_demand` with the literal, as a failed `assert` does |

All of them are reserved for the core library (`T0090` elsewhere) unless the
compiler is run with `--unstable-raw`, and all but `Raw.panic` need an
`unsafe` block.

## The core library holds code (D-095)

Both compilers check every function and `impl` block of
`core/prelude.carriage` and compile the ones a program reaches:

- `impl String { ... }` is accepted there (and nowhere else). A `pub` method
  is callable on every `String` in every carriage.
- The compiler's own operations come first. A core method named like one of
  them is error `T0092`; it is never a silent override. The names are exactly
  the ones in the table below (`builtin_member` in `train-types`,
  `string_builtin` in `check.carriage`).
- Core code that nothing reaches is not compiled. `trainc` drops it before
  TIR and forgets what the checker recorded about it, so the code generator
  takes the same path as it would without it; the self-hosted emitter emits
  core functions on demand.
- `--no-core` leaves all of it out: a member of `String` that is not built in
  is then error `T0091`.

## What still blocks the rest of `String`, `Vec` and `Slice`

1. **The buffers are owned by each compiler's runtime, in two different
   ways.** `trainc` gives collections value semantics with shared marks and
   frees them by tracing from live locals at frame exits (`collections.c`,
   D-061); a block from `Raw.alloc` is invisible to that trace. The self-hosted
   compiler uses handle tables with generated copy and drop code
   (`cp_elem`/`dr_elem`, `rt.carriage`). A `String` struct written in Train
   around a raw address would alias when copied and leak when dropped under
   both: it needs user-defined copy and drop hooks, which are *Proposed*, and
   one ownership model shared by the two compilers. Not attempted (D-095).
2. **`impl` blocks for `Vec<T>` and `Slice<T>` are not accepted in core**
   (`T0013`, as anywhere else). An element is laid out differently by the two
   compilers (cells of the element's width in `trainc`, one word with an
   element kind in the self-hosted runtime), there is no typed read or write
   of a `T`, and `Vec.from` takes an array of any length, which a Train
   signature cannot say.
3. **The remaining `String` operations are the buffer itself.** `new`, `from`
   and `len` are one runtime call or one load each; `push` and `push_str`
   grow the buffer in place and would need a "reserve and return the address"
   intrinsic that takes the string by place. That is designed in
   [RFC 0004](rfcs/0004-raw-storage-and-no-core.md) and not done.

## Still built in

| Item | What it is | Why it is not in Railway yet |
|---|---|---|
| `String` (`new`, `from`, `len`, `push_str`, `push`; `BuiltinOp::String*`) | Heap UTF-8 text with value semantics | The buffer is owned by the runtime (`collections.c`: sharing marks, frame sweeps, in-place growth, D-061; handle tables in the self-hosted runtime). `new`, `from` and `len` are the buffer itself; `push` and `push_str` grow it in place (see above). Literals, interpolation, `==`, copying and dropping build or walk strings directly and stay intrinsics in any design |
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
| `Raw.*` (`alloc`, `free`, `read8`, `write8`, `read64`, `write64`, `copy`, `panic`, `string_addr`, `string_from`, `secret`) | Raw storage primitives, the core-only panic and the raw parts of a `String` | Loads, stores, allocator calls and the panic path are code generation; who may call them is a check (`T0090`, `T0083`) |

## Candidates to move (not done)

- Methods on `Option` and `Result` (`is_some`, `unwrap_or`, `map`, ...) can now
  be written in `core/prelude.carriage` as `impl` blocks (the test core
  library in `tests/core/methods` does). None are in the shipped core: adding
  names to every program is a library design decision, not a compiler one.
- `String.push` and `String.push_str` (see "What still blocks", 3).
- `String` and `Vec` helper methods that can be written on top of `len`, `push`
  and `slice` live in Railway (`railway.text`, `railway.vec`) as free
  functions. The `String` ones could become core methods.
- `selfhost/rt/rt.carriage` could use `Raw.*` instead of the `tr_peek`/`tr_poke`
  shims of `mem.ll` and its `extern "C"` allocator declarations. Not done: the
  runtime is compiled in library mode with no switch, and the shims are already
  inlined by clang, so it would change nothing observable.
- Replacing `collections.c` and `tasks.c` with Train needs the raw primitives
  plus atomics and thread creation; it is part of the self-hosting effort, not
  done here.
