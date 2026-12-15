# Known Issues and Limitations

- **No ownership or borrow checker yet.** v0.1 is safe only because it has no
  references or heap values (see [SPECIFICATION §9](docs/SPECIFICATION.md#9-ownership-and-memory-safety)).
- **Flat module namespace.** Modules cannot be nested (`board a.b;`), and only functions can be exported.
- **Host-only compilation.** `--target` accepts only the host platform.
- **Windows requires the MSVC linker** (Visual Studio Build Tools with the
  "Desktop development with C++" workload). Set `TRAIN_LINKER` to override it.
- **Linux and macOS are not tested locally.** They need `cc` on `PATH`. macOS is not in CI.
- **Output is unbuffered.** Each piece of a `say` call is a separate `write` call.
- **Windows text-mode output** converts `\n` to `\r\n`.
- **Stack overflow from deep recursion** is not detected by Train.
- **No debug info** in generated executables.
- **`train test` has no timeout.** A ticket that loops forever hangs the run.
- **Not implemented:** `repair`, `fmt`, `lint`, `speedtest`, `doc`, `repl`. These commands exit with code 3.
