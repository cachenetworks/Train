# Benchmarks

Every number in this file comes from a reproducible run. Each entry records
the hardware, OS, compiler versions, flags, and the exact source used.

## Programs

The sources are in [`benches/`](benches/), with Rust equivalents in
[`benches/reference/`](benches/reference/). Each prints a checksum, which the
runner compares against a fixed expected value (the value was taken from the
Rust references and checked against Train's output).

| Benchmark | What it exercises | Expected output |
|---|---|---|
| `fib` | naive recursive `fib(35)`: calls, checked adds | `fib(35) = 9227465` |
| `sieve` | sieve of Eratosthenes on `[bool; 4096]`, 20000 rounds: bounds-checked indexing | `sieve checksum = 11339997` |
| `collatz` | total Collatz steps for 1..=1000000: loops, `%`, `/`, checked `*` and `+` | `collatz checksum = 131434424` |
| `particles` | 1000 structs × 20000 ticks: `&mut self` methods, enum with payload, `match`, a generic struct and function | `particles checksum = 6439622` |

## How to run

```
python benches/run.py            # --runs N (default 5), --skip-debug
```

The runner builds `trainc` with `cargo build --release --bin trainc`, then
invokes `target/release/trainc` directly (so cargo startup is not counted):

- Train debug: `trainc benches/X.train -o target/bench/X-dbg.exe`
- Train release: `trainc benches/X.train -o target/bench/X-rel.exe --release`
- Rust: `rustc -O -C overflow-checks=on benches/reference/X.rs -o target/bench/X-rust.exe`

Compile time is the median of 3 `trainc` invocations (including linking with
`link.exe`); for Rust it is a single `rustc` run. Runtime is wall-clock time of
the whole process (including startup), measured with Python's
`time.perf_counter`, over 5 runs.

## Results — 2026-12-16

Environment:

- CPU: Intel Core i7-9700K @ 3.60GHz (8 cores), 32 GB RAM
- OS: Windows 11 Pro 10.0.26300, x86-64
- Train: 0.1.11 (plus the stack-probe fix in this change), Cranelift 0.138.1,
  linked with MSVC `link.exe`
- Rust: rustc 1.97.1 (8bab26f4f 2026-07-14), `-O -C overflow-checks=on`
- Python 3.11.9

| benchmark | build | compile (s) | min (s) | median (s) | checksum |
|---|---|---:|---:|---:|---|
| fib | train debug | 0.200 | 0.054 | 0.054 | ok |
| fib | train --release | 0.201 | 0.063 | 0.064 | ok |
| fib | rust -O (overflow-checks=on) | 0.710 | 0.041 | 0.042 | ok |
| sieve | train debug | 0.405 | 0.519 | 0.719 | ok |
| sieve | train --release | 0.345 | 0.466 | 0.482 | ok |
| sieve | rust -O (overflow-checks=on) | 0.967 | 0.201 | 0.250 | ok |
| collatz | train debug | 0.659 | 1.744 | 1.875 | ok |
| collatz | train --release | 0.257 | 0.301 | 0.318 | ok |
| collatz | rust -O (overflow-checks=on) | 1.105 | 0.320 | 0.329 | ok |
| particles | train debug | 0.699 | 0.148 | 0.155 | ok |
| particles | train --release | 0.332 | 0.147 | 0.154 | ok |
| particles | rust -O (overflow-checks=on) | 0.877 | 0.091 | 0.116 | ok |

## Caveats

- **One machine, one run of the runner.** The desktop was not otherwise idle
  and no CPU pinning or frequency control was used; differences of ~10–20%
  between rows should be treated as noise. `fib` runs for well under 0.1 s, so
  process startup is a large share of its time (and is why the debug build
  appears faster than release there — that is not a meaningful result).
- **Cranelift vs LLVM.** Train uses Cranelift, which optimises far less than
  LLVM (no loop optimisations, limited inlining). Rust here uses LLVM.
- **Checked arithmetic in both.** Train always checks integer overflow and
  array bounds. The Rust references are built with `overflow-checks=on` and
  use bounds-checked indexing so the comparison is like-for-like; plain
  `rustc -O` (overflow checks off) would be faster.
- **Compile times are not comparable across languages.** `rustc` builds
  against the full standard library; Train programs are tiny and link a small
  runtime.
- No C reference was run: no C compiler (`cl`, `gcc`, `clang`) is on this
  machine's PATH.

## Train 1.0 redirected output

On Debian WSL x86-64, the release output_buffer fixture emitted 10001 lines
(90005 bytes) with two stdout write calls. The Linux readiness job links
tests/output_writes.c with --wrap=write and checks both call count and
exact output. This measures calls, not elapsed time. The codegen unit test
checks native ISA reuse by pointer identity within a profile. No compile
time speedup percentage has been measured.
