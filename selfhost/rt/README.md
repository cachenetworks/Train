# Train runtime, written in Train

`rt.carriage` is the runtime for owned strings, vectors and boxes: handle
tables, growth, UTF-8 encoding, deep copies, slices, printing and the panic
messages. It began as a port of the retired C backend's string, vector and printing
runtime, with the same function names and behaviour.
It also exports `fn_copy` and `fn_free` for function-value blocks
`[code, count, drop, captures...]` (D-079).
The language's raw storage primitives (`Raw.alloc` and the rest, RFC 0004) are
the `raw_*` functions: `calloc`, `free` and `memmove` from the C library and
the byte and word accessors of `mem.ll`. A live block counts as a box in the
`TRAIN_STATS` line.

The LLVM backend links it (D-067): `trainself --lib rt.carriage -o rt.ll`
compiles it in library mode, where every function is named `rt_<name>`.

Plain-word vector repeat and array equality (D-122) use block operations.
Repeat reserves the whole range before writing, copies only initialised
words into non-overlapping ranges, and handles the zero-length owned
case as before. Equality compares only live words; a zero-length pair never
passes null pointers to `memcmp`. Nested vectors are compared recursively;
float and aggregate array equality is emitted separately by the compiler.
No pointer or slot escapes the operation.

## What is not Train

Train has no raw pointers, so a few LLVM IR files supply what the
language cannot express:

| File | Provides |
|---|---|
| `mem.ll` | read/write a byte or word at an address, the address of a word or record inside a block (`tr_at`, not checked: the runtime checks the index first), call through a function address, unsigned divide by 10, the runtime's 16 words of global state (thread-local, D-071), the shared words and panic flag of the task runtime, and the float primitives (classify, widen an `f32`, `strtod`, compare) |
| `arith.ll` | checked arithmetic for every integer width, with overflow intrinsics, checked `as` (integer and float to integer, with trainc's per-type panic messages) and checked negation |
| `io.ll` | standard input, read-only source files, `TRAIN_RAILWAY` (the compiler's `loco_*` input shims), binary standard output and flush (`trainlsp`) |
| `cli.ll` | arguments, the executable's path, environment, writing the IR file, running clang (for `trainself`), testing for a directory (library lookup, D-076), and writing further files, exit with a chosen status and pointing standard output at standard error (`trainfmt`, D-073); for the native back end (D-091): a decimal float constant to its bits through `strtod` (`loco_num_*`) and marking the written file executable (`loco_text_exec`) |
| `fs.ll` | for the project tool: file and directory services, environment, SHA-256, writing files, redirecting standard output, a process with a time limit, exit with a chosen status (`fs_windows.ll` / `fs_unix.ll` / `fs_macos.ll` hold the system-dependent part) |
| `exit.ll` | printing object counts at exit when `TRAIN_STATS` is set |
| `platform_windows.ll`, `platform_unix.ll`, `platform_macos.ll` | `tr_is_windows` and `tr_is_macos` (which platform this is), standard error, binary standard input and output, arguments, own path, `tr_fmt_g` (`%.*g` through the C library's `snprintf`, used to print floats), `tr_make_exec` (`chmod` to 0755 on Unix; on Windows it does nothing), and the thread, lock and condition-variable primitives of the task runtime (Win32 `_beginthreadex` and SRW locks; pthreads). The Unix file has been run on Linux x86-64 (D-075; floats, tasks and `fs_unix.ll` on 2026-12-20) and on Linux arm64 under qemu-user (2026-12-21); the Windows file under Wine with the `x86_64-w64-mingw32` target (2026-12-21); the macOS files on macOS arm64 and x86-64 (GitHub Actions runners, 2026-12-21; docs/PLATFORMS.md). |

The C library supplies `malloc`, `realloc`, `free`, `memcpy`, `memcmp`,
`putchar` and `exit`, declared as `unsafe extern "C"` in `rt.carriage`.

Floats are 64-bit patterns in the same words as integers (D-068). `push_float` in
`rt.carriage` prints one as trainc does: `NaN`, `inf`, `-inf`, else the shortest
`%.Ng` (N = 1..17) that reads back equal. Formatting and parsing call the C
library (`snprintf` through `tr_fmt_g`, and `strtod`) from the IR files.

Checked arithmetic needs wrapping and unsigned operations that Train does not
have, which is why it is IR. A program needs `rt.ll`, `arith.ll`, `mem.ll`,
`exit.ll` and one platform file (`platform_unix.ll` on Linux,
`platform_macos.ll` on macOS, `platform_windows.ll` on Windows; `trainself`
and `train` pick it by asking `loco_is_windows` and `loco_is_macos`); only the compiler and the tools built with
it (`trainfmt`, `trainlint`, `trainlsp`, `train`) need `io.ll` and `cli.ll`,
and only `train` needs the `fs` files.

## macOS

`platform_macos.ll` and `fs_macos.ll` are the Darwin counterparts of the Unix
files, for arm64 and x86-64 alike (the IR has no target triple). They differ
where Darwin does: the `stdout` stream is `__stdoutp`; arguments, the
executable's path and the environment come from `_NSGetArgc`, `_NSGetArgv`,
`_NSGetExecutablePath` and `_NSGetEnviron`; `open` takes Darwin's flag
values and is called as the variadic function it is (on arm64 the mode would
otherwise be passed in a register, where `open` does not read it);
`dirent.d_name` is at byte 21, through `opendir$INODE64`/`readdir$INODE64`
where `dlsym` finds them (x86-64) and the plain functions otherwise (arm64);
`CLOCK_MONOTONIC` is 6; and a task's thread is created with an 8 MB stack
instead of Darwin's 512 KB default.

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
