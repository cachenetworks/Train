# Train runtime, written in Train

`rt.carriage` is the runtime for owned strings, vectors and boxes: handle
tables, growth, UTF-8 encoding, deep copies, slices, printing and the panic
messages. It is a port of `selfhost/runtime/strvec.h` and the printing half of
`checked.h`, with the same function names and behaviour.

It is not used by a backend yet. The C backend still uses the C headers; the
LLVM backend will call this runtime once it can compile it.

## What is not Train

Train has no raw pointers, so three small LLVM IR files supply what the
language cannot express:

| File | Provides |
|---|---|
| `mem.ll` | read/write a byte or word at an address, call through a function address, unsigned divide by 10, and the runtime's 16 words of global state |
| `platform_windows.ll`, `platform_unix.ll` | write one byte to standard error |

The C library supplies `malloc`, `realloc`, `free`, `memcpy`, `memcmp`,
`putchar` and `exit`, declared as `unsafe extern "C"` in `rt.carriage`.

Checked arithmetic (`wadd`, `wconvert` and so on in `checked.h`) needs
wrapping and unsigned operations that Train does not have, so it is written
in LLVM IR with the overflow intrinsics: `arith.ll`. All its parameters are
`i64`, including width codes.

## Testing

`check.train` calls every runtime function. `cargo test -p locomotive --test
selfhost_rt` builds it with `trainc`, links the IR files with clang and
compares the result with `check.out` and `check.err` (exit status 101: the
last line indexes an empty vec on purpose). The test is skipped with a notice
when clang is not installed.

`arith_check.train` compares `arith.ll` with Train's own operators (36
results), and the same test file runs 23 overflow and conversion cases, each
of which must exit with status 101 and trainc's panic message.
`check_panic.ll` is test support only.
