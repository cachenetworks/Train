# Known Issues and Limitations

- **No ownership or borrow checker yet.** v0.1 is safe only because it has no
  references or heap values (see [SPECIFICATION §9](docs/SPECIFICATION.md#9-ownership-and-memory-safety)).
- **Structs and enums are copied, not moved or borrowed** (DECISIONS D-009). This is sound today but changes with v0.3.0.
- **No `==` on values containing `str`.**
- **Arrays are limited to 4096 scalar values** per value (`T0065`), and lengths must be integer literals. Growable collections need the heap.
- **Array copies are eager.** Passing, returning or iterating over an array copies every element.
- **Traits are minimal:** no default methods, no `Self` type, no impls for built-in types, and no bounds on type parameters of structs, enums or `impl` blocks. Trait methods share the type's method namespace.
- **No specialised `impl Name<i32>` blocks**, and no explicit type arguments in expressions (`f::<T>()`).
- **No standard library yet:** programs declare their own `Option` and `Result`.
- **Generic copies are not shared.** Each instantiation is compiled separately, which can grow binary size.
- **Large values are passed in registers and implicit return areas**, not by reference: fine for now, but slow for very large structs.
- **Cross-linking needs a target linker.** `trainc --target T` emits objects for any supported target; producing an executable for a foreign target requires `TRAIN_LINKER`. Only x86_64 Linux (via WSL) and the Windows host have been run; aarch64 and macOS objects are generated but untested, and macOS lacks `strfromd` (floats).
- **Windows requires the MSVC linker** (Visual Studio Build Tools with the
  "Desktop development with C++" workload). Set `TRAIN_LINKER` to override it.
- **macOS is not tested.** Linux x86_64 is checked with `scripts/cross_check_linux.py` under WSL, not yet in CI.
- **Output is unbuffered.** Each piece of a `say` call is a separate `write` call.
- **Windows text-mode output** converts `\n` to `\r\n`.
- **Float output uses C `%g` notation** (`1e+21`), not Rust's positional form, and needs `strfromd` (glibc 2.25+) on Unix; macOS lacks `strfromd`.
- **Stack overflow from deep recursion** is not detected by Train.
- **Debug info is Linux-only and line-level.** `trainc -g` emits DWARF line tables and function entries for ELF targets. Windows (CodeView/PDB) and macOS are rejected, and variables and types are not described.
- **Runtime is behind optimised Rust** on loop- and array-heavy code (about 2x on `sieve`; see [BENCHMARKS.md](BENCHMARKS.md)). Cranelift does no loop optimisation, and bounds checks are not hoisted.
- **`train test` has no timeout.** A ticket that loops forever hangs the run.
- **Not implemented:** `repair`, `fmt`, `lint`, `speedtest`, `doc`, `repl`. These commands exit with code 3.
- **Fuzzing has not been run.** The `fuzz/` harness compiles (`cargo check` on stable), but it has not been run locally or in CI because it needs nightly Rust and `cargo-fuzz`.
