# Troubleshooting

## Reading an error

```text
DERAILED [T0022]: cannot assign twice to immutable variable `speed`
  --> src/main.train:3:5
 2 |     let speed = 100;
 3 |     speed += 50;
   |     ^^^^^^^^^^^
   |     cannot assign

Suggested repair:

    Declare it as mutable: `let mut speed`.
```

The first line says what is wrong and has a code, the second says where, and the
end often says how to fix it. Every code is explained in the
[list of codes](../diagnostics/CODES.md). Fix the first error first, because
later ones are sometimes caused by it.

## Common errors

| Code | Message | What to do |
|---|---|---|
| T0021 | expected `String`, found `str` | Write `String.from("...")` |
| T0021 | expected `i64`, found `u32` | Convert it: `n as i64` |
| T0022 | cannot assign twice | Declare it with `let mut` |
| T0031 | interpolation needs a `String` type | Name the type: `let s: String = "{n}";` |
| T0032 | module not found | Check `board NAME;`, the file name, and `train add` for packages |
| T0033 | it is private | Mark it `pub` in its own file |
| T0060 | `match` is not exhaustive | Add the missing cases, or `_ =>` |
| T0070 | the type cannot be worked out | Name the type: `let v: Vec<i64> = Vec.new();` |
| T0080 | used after `move` | Use the new name, or leave out `move` |
| T0087 | a task is never awaited | `await` or `cancel` every handle |

## The program stops with `train: panic`

A check failed while the program ran. See
[When the program stops](errors.md#when-the-program-stops).

| Message | Meaning |
|---|---|
| `attempt to add with overflow` | The result does not fit. Use a bigger type, or check first |
| `index out of bounds` | The position is past the end. Compare it with `len()` |
| ``value out of range for `u8` in `as` conversion`` | The number does not fit the new type |
| `assertion failed at FILE:LINE:COL` | An `assert` was false |
| `stack overflow` | A function calls itself without end, or too deeply |

To see where it happened, build with `train debug` and ask the debugger for a
backtrace, or add `say` before the place you suspect.

## `train`: command not found

The folder with the tools is not on your `PATH`. Add `~/.train/bin` (on Windows
`%USERPROFILE%\.train\bin`) and open a new terminal. Check with `train version`.

## clang is missing

- Linux: `sudo apt install clang`, or build without it: `--backend native`.
- macOS: `xcode-select --install`.
- Windows: install LLVM with the Visual Studio Build Tools, or llvm-mingw.

If clang is somewhere unusual, set `TRAIN_CLANG` to its full path.

## The linker cannot find a library

A package such as `sqlite` needs a C library with its development files. The
package's page on the Depot names it. The native back end cannot link extra
libraries, so build with clang.

## A package cannot be downloaded

- Train uses the system's `curl`. Check that `curl --version` works.
- `train search NAME` shows whether the package exists and how it is spelled.
- `checksum mismatch` means the download is not what the registry recorded. Do
  not work around it; try again, and report it if it stays.

## The program is slow

Build with `--release`. On Linux without clang, programs are made by the native
back end, which are slower; install clang.

## On Windows

- In Git Bash and other Unix-like shells, call `train.cmd`.
- Avoid folders with `%` in their name.

## Common questions

**Is there a garbage collector?** No. Memory is freed when the blocks and
functions that use it end. See [Ownership](ownership.md).

**Is there null?** No. Use [`Option`](errors.md#a-value-that-may-be-missing).

**Are there exceptions?** No. Use [`Result`](errors.md#an-operation-that-can-fail).

**Can I build for another system?** Not with `train`: build on the system the
program is for.

**Will my code keep working?** Programs that compile keep their behaviour
through version 2. See [Compatibility](../COMPATIBILITY.md).

**What is missing?** The [known issues](../../KNOWN_ISSUES.md) list the open
defects and the limits.

## Still stuck?

Search or open an [issue on GitHub](https://github.com/cachenetworks/Train/issues).
Include the output of `train version`, your operating system, and the smallest
program that shows the problem.
