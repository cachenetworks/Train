# Train runtime, written in Train

`rt.carriage` is the runtime for owned strings, vectors and boxes: handle
tables, growth, UTF-8 encoding, deep copies, slices, printing and the panic
messages. It is a port of `selfhost/runtime/strvec.h` and the printing half of
`checked.h`, with the same function names and behaviour.

The LLVM backend links it (D-067): `trainself --lib rt.carriage -o rt.ll`
compiles it in library mode, where every function is named `rt_<name>`.

## What is not Train

Train has no raw pointers, so three small LLVM IR files supply what the
language cannot express:

| File | Provides |
|---|---|
| `mem.ll` | read/write a byte or word at an address, call through a function address, unsigned divide by 10, the runtime's 16 words of global state, and the float primitives (classify, widen an `f32`, `strtod`, compare) |
| `arith.ll` | checked arithmetic for every integer width, with overflow intrinsics, checked `as` (integer and float to integer, with trainc's per-type panic messages) and checked negation |
| `io.ll` | standard input, read-only source files, `TRAIN_RAILWAY` (the compiler's `loco_*` input shims) |
| `mem.ll` | read/write a byte or word at an address, call through a function address, unsigned divide by 10, and the runtime's 16 words of global state |
| `arith.ll` | checked arithmetic for every integer width, with overflow intrinsics |
| `io.ll` | standard input, read-only source files, `TRAIN_RAILWAY` (the compiler's `loco_*` input shims), binary standard output and flush (`trainlsp`) |
| `cli.ll` | arguments, the executable's path, environment, writing the IR file, running clang (for `trainself`) |
| `fs.ll` | for the project tool: file and directory services, environment, SHA-256, writing files, redirecting standard output, a process with a time limit, exit with a chosen status (`fs_windows.ll` / `fs_unix.ll` hold the system-dependent part) |
| `exit.ll` | printing object counts at exit when `TRAIN_STATS` is set |
| `platform_windows.ll`, `platform_unix.ll` | standard error, binary standard input, arguments, own path, and `tr_fmt_g` (`%.*g` through the C library's `snprintf`, used to print floats). The Unix file is untested. |
| `platform_windows.ll`, `platform_unix.ll` | standard error, binary standard input, arguments, own path. The Unix file has been run on Linux x86-64 only (D-075). |
| `platform_windows.ll`, `platform_unix.ll` | standard error, binary standard input, arguments, own path, and the thread, lock and condition-variable primitives of the task runtime (Win32 `_beginthreadex` and SRW locks; pthreads). The Unix file is untested. |

The C library supplies `malloc`, `realloc`, `free`, `memcpy`, `memcmp`,
`putchar` and `exit`, declared as `unsafe extern "C"` in `rt.carriage`.

Floats are 64-bit patterns in the same words as integers (D-068). `push_float` in
`rt.carriage` prints one as trainc does: `NaN`, `inf`, `-inf`, else the shortest
`%.Ng` (N = 1..17) that reads back equal. Formatting and parsing call the C
library (`snprintf` through `tr_fmt_g`, and `strtod`) from the IR files.

Checked arithmetic needs wrapping and unsigned operations that Train does not
have, which is why it is IR. A program needs `rt.ll`, `arith.ll`, `mem.ll`,
`exit.ll` and one platform file; only the compiler itself needs `io.ll` and
`cli.ll`.

## Tasks and signals (D-071)

`track`, `spawn`/`await`/`cancel`, `async fn` workers and signals run on OS
threads. The task runtime is the `task_*` functions at the end of
`rt.carriage`, in Train, over the thread primitives in the platform file
(`tr_thread_start`, `tr_thread_join`, `tr_lock`, `tr_unlock`, `tr_wait`,
`tr_wake`); there is no C. Only scalars cross between tasks, so the runtime
state block in `mem.ll` is thread-local and every task has its own string,
vector and box tables (freed when the task ends). What tasks share is one
global lock, one condition variable, the cancel flags and the FIFO queue of
signal messages (shared words from `tr_shared`). The first thread to panic
takes `tr_panic_enter`, so panic messages never interleave. The compiler
emits one thunk per async function (`th_fn_<name>`) that installs the copy and
drop hooks in the new thread, unpacks the argument cells and calls the worker.
`check.train` exercises the signal queue; `selfhost_llvm` runs tasks, panics
in tasks and, repeatedly, the stress programs.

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
