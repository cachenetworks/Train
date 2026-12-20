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

## Still built in

| Item | What it is | Why it is not in Railway yet |
|---|---|---|
| `String` (`new`, `from`, `len`, `push_str`, `push`, `slice`; `BuiltinOp::String*`) | Heap UTF-8 text with value semantics | Needs allocation, byte access and copy-on-write buffer sharing. The language has no raw pointers, allocation or byte-buffer intrinsics, and the buffers are managed by the C runtime (`collections.c`: sharing marks, frame sweeps, in-place growth, D-061). Slicing also needs character-boundary checks that panic with the compiler's own message |
| `Vec<T>` (`new`, `from`, `len`, `push`, `pop`, `slice`, indexing, `for` over it) | Heap array of any element type | Same allocation and sharing runtime as `String`, plus element-size-generic code that only the code generator knows (ownership of nested buffers, sweeping, bounds-check panics). A Train `Vec` would need generic raw storage, which the language lacks |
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

## Candidates to move (not done)

- Methods on `Option` and `Result` (`is_some`, `unwrap_or`, `map`, ...) could be
  written in `core/prelude.carriage` as `impl` blocks. Today programs that want
  them declare their own `Option` (see `tests/run-pass/generic_methods.train`);
  whether `impl` blocks in the prelude are reachable from every module has not
  been verified, so none were added.
- `String` and `Vec` helper methods that can be written on top of `len`, `push`
  and `slice` already live in Railway (`railway.text`, `railway.vec`) as free
  functions. The `BuiltinOp` set itself cannot shrink without raw storage
  primitives.
- Replacing `collections.c` and `tasks.c` with Train needs those same primitives
  plus atomics and thread creation; it is part of the self-hosting effort, not
  done here.
