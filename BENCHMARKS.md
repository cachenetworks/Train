# Benchmarks

Every number in this file comes from a reproducible run. Each entry records
the hardware, OS, compiler versions, flags, and the exact source used.

## Programs

The sources are in [`benches/`](benches/), with Rust equivalents in
[`benches/reference/`](benches/reference/). Each prints a checksum, which the
runner compares against a fixed expected value (from the Rust references or
an independent calculation) and checks Train's output.

| Benchmark | What it exercises | Expected output |
|---|---|---|
| `fib` | naive recursive `fib(35)`: calls, checked adds | `fib(35) = 9227465` |
| `sieve` | sieve of Eratosthenes on `[bool; 4096]`, 20000 rounds: bounds-checked indexing | `sieve checksum = 11339997` |
| `collatz` | total Collatz steps for 1..=1000000: loops, `%`, `/`, checked `*` and `+` | `collatz checksum = 131434424` |
| `particles` | 1000 structs × 20000 ticks: `&mut self` methods, enum with payload, `match`, a generic struct and function | `particles checksum = 6439622` |
| `array_bulk` | 30000 pairs of 4096-word arrays: repeat, equal comparison, unequal comparison at the last word | `900000000` |
| `format_int` | 1 million formatted integer telemetry records (signed and unsigned full-width values), lengths and boundary bytes | `173388885` |
| `utf8_bulk` | 500000 strings of 90 Unicode scalars (2, 3 and 4 bytes per scalar), lengths and boundary bytes | `297500000` |
| `literal_bulk` | 500000 owned 86-byte UTF-8 literals, mutated and read | `118250000` |

## How to run

```
python benches/run.py            # --runs N (default 5), --skip-debug, --trainself EXE
python benches/run.py --trainself /path/to/trainself --selfhost-only --rust-release
```

For a manual release check, run one explicit Train profile against checked Rust
with at least ten interleaved runs and a warmup, retaining the unrounded,
checksum-verified receipt:

```
python benches/run.py --trainself /path/to/trainself --selfhost-only \
  --trainself-opt 3 --runs 10 --warmups 1 --json-report comparison.json \
  --require-beat-checked-rust 3
```

This optional check rejects any missing, tied, slower or checksum-mismatched
workload. Repeat it independently on a quiet machine with current pinned
toolchains before release. Never choose the best level independently for each
benchmark or substitute unchecked Rust, and run the normal correctness gates.
Blood's [benchmark receipts](https://github.com/anomalyco/blood-benchmarks)
are a useful example of reporting noisy runs and losses honestly. The regular
hosted CI wall-time reports remain informational.

The runner builds `trainc` with `cargo build --release --bin trainc`, then
invokes `target/release/trainc` directly (so cargo startup is not counted):

- Train debug: `trainc benches/X.train -o target/bench/X-dbg.exe`
- Train release: `trainc benches/X.train -o target/bench/X-rel.exe --release`
- with `--trainself EXE`, the Train-written compiler: `EXE benches/X.train
  --link -O1` and `--link -O2` (through clang), plus on Linux x86-64,
  `--backend native`. Use repeatable `--trainself-opt 1 --trainself-opt 2
  --trainself-opt 3` to compare additional clang levels explicitly. O2 is
  the same optimization level as `train assemble --release`.
- Rust: `rustc -O -C overflow-checks=on benches/reference/X.rs -o target/bench/X-rust.exe`

With `--selfhost-only` the runner requires Rust and an installed trainself
and skips building trainc. `--rust-release` adds the ordinary optimized Rust
build with overflow checks off. The Linux toolchain workflow runs this
comparison on every build, uploads the table and records the tested commit
and compiler versions. The ratios are checked Rust's median time divided by
each measured median; above 1x means the measured build is faster. Results
are reported, not a wall-time pass/fail gate on shared runners. Checksums
must still match for every executable.

Compile time is the median of 3 `trainc` invocations (including linking with
`link.exe`); for Rust it is a single `rustc` run. Runtime is wall-clock time of
the whole process (including startup), measured with Python's
`time.perf_counter`, over 5 interleaved runs per executable on each workload.

Where `perf stat` can count them, `Mcycles` is the median number of millions of
user-mode CPU cycles over the same number of runs. It moves by about one per
cent between runs, wall time by much more.

## Results — 2026-12-30, bulk array runtime (D-122)

On a shared Linux x86-64 executor (AMD EPYC 9V74, Debian 13), the same
v2.5.1 GitHub-built `trainself` was used to compile the same
`benches/array_bulk.train` twice with `--backend native`. The second
build used the regenerated `rt.ll` via `--rt`; no compiler or benchmark
workload changed. Both checksums were 900000000 (the sum of 2r + 1 for
r = 0..29999). Median wall time of three interleaved runs per executable:

| Runtime | Time (s) | Checksum |
|---|---:|---:|
| v2.5.1 | 0.9200 | ok |
| Bulk repeat and equality | 0.1236 | ok |

This is about 7.4x faster for this workload, not an overall speedup.
The four existing benchmarks also produced their expected checksums;
their small wall-time differences are not conclusive. No CPU-cycle
counts, clang results, or Rust comparison were measured in this run.

## Results — 2026-12-30, integer and UTF-8 formatting

Same shared Debian 13 Linux x86-64 machine (AMD EPYC 9V74) and native back
end as the bulk array run. The baseline includes the bulk array changes;
the only difference between the two benchmark executables is the runtime,
regenerated with the same compiler. Five interleaved wall-time runs, median
seconds, with identical checksums (independently computed from the input).

| Benchmark | Baseline (s) | Updated (s) | Speedup | Checksum |
|---|---:|---:|---:|---|
| format_int | 1.2181 | 0.6894 | 1.77x | ok |
| utf8_bulk | 1.1830 | 0.5910 | 2.00x | ok |

Integer formatting now reserves the exact number of bytes once and writes
backwards into the owned string buffer. Multibyte UTF-8 appends reserve and
look up that buffer once per scalar. This is a workload-specific native
backend improvement, not a claim about Train versus Rust. The Rust
references and same-runner CI comparison are provided but Rust, clang and
hardware cycle counts were not available for this local measurement.

## Results — 2026-12-31, bulk string literal lowering (D-123)

On a shared Debian 13 Linux x86-64 worker (AMD EPYC 7763), compare the compiler from PR #18
to its successor, both with the native backend. On the same
`benches/literal_bulk.train` input, both executables printed 118250000,
calculated independently from 86 bytes + one appended character + first and
last byte values. One warmup and six interleaved timed runs per executable:

| Compiler | Median (s) | Checksum |
|---|---:|---:|
| PR #18 baseline | 0.9257 | ok |
| Bulk literal lowering | 0.0915 | ok |

This is **10.12x** on a targeted literal-heavy workload. It is not an overall
speedup or a Rust comparison. For the compiler itself, its generated LLVM IR
shrunk from 21,777,082 to 17,226,542 bytes (20.9% smaller), and its native
executable from 5,482,048 to 4,929,128 bytes (10.1% smaller). These are
size results, not compilation-time measurements.

A separate synthetic compiler-throughput fixture generated 300 functions
with a long static string each:

```python
literal = "Train telemetry cache: ABCDEFGHIJKLMNOPQRSTUVWXYZ abcdefghijklmnopqrstuvwxyz 0123456789 🚂 "
source = "".join(f'fn f{i}() -> String {{ String.from("{literal}{i}") }}\n' for i in range(300))
source += "depart { say(f0()); say(f299()); }\n"
```

With `trainself literal_fixture.train --emit-ir -o fixture.ll`, one warmup
and three alternating measured invocations, the prior native compiler took
0.1954 s median and emitted 2,658,121 bytes of IR. The rebuilt optimized
compiler took 0.0875 s (2.23x faster) and emitted 138,765 bytes (94.8%
smaller). This deliberately literal-heavy fixture is not a general compile
benchmark or a link-time comparison. Each run still constructs an independently
owned string and mutates it; arbitrary dynamic characters still use
`str_push_char`. Clang, Rust and CPU-cycle counts were unavailable locally.

## Results — 2026-12-31, checked scalar and text fast paths (D-124, candidate)

Shared AMD EPYC 9V45 x86-64 executor, Debian 13; clang 19.1.7 `-O2`,
Rust 1.85.1 `-O -C overflow-checks=on`. Baseline is the head of the
stacked PR #20 (`b1e83a0ae248d1edb625b38d1f3dd8308b515ffa`), not the
2.5.2 release. The candidate and baseline were built from source with
both Train-written compilers, without changing any benchmark source.
Each executable was warmed up once; seven rotating interleaved timed runs
per profile were checked against the independently established expected
outputs. Median whole-process wall time in milliseconds (lower is better):

| Workload | Baseline Train | Candidate Train | Checked Rust | Train speedup |
|---|---:|---:|---:|---:|
| `fib` | 36.48 | 37.36 | 40.21 | 0.98x |
| `sieve` | 276.46 | 122.77 | 68.77 | 2.25x |
| `collatz` | 189.88 | 195.41 | 189.01 | 0.97x |
| `particles` | 46.61 | 38.06 | 22.94 | 1.22x |
| `array_bulk` | 38.82 | 40.86 | 36.22 | 0.95x |
| `format_int` | 189.97 | 156.58 | 122.35 | 1.21x |
| `utf8_bulk` | 243.79 | 195.60 | 49.02 | 1.25x |
| `literal_bulk` | 19.02 | 13.66 | 14.56 | 1.39x |

This passes two of the eight checked Rust timings, not the requested
release gate. Shared-host wall-clock differences of a few per cent are
not conclusive; the array and Collatz results need regression investigation.
Do not cut safety checks, change the benchmark workload or selectively
report wins to obtain a release. Repeat on current CI toolchains, and
require all eight workloads to beat their checked Rust counterparts with
matching outputs and all correctness checks passing before a release.

## Results — 2026-12-31, second optimisation pass (D-125, candidate)

Shared Linux x86-64 AMD EPYC 9V45, Debian 13; same Train release-level
clang 19.1.7 `-O2` profile throughout, current stable Rust 1.101.0
`-O -C overflow-checks=on`. Every original checksum verified, no benchmark
source changes. Both benchmark gates used the same byte-identical candidate
compiler; run one pins CPU 0 with one warmup and ten rotated timed runs,
run two pins CPU 8 with two warmups and fifteen rotated timed runs. Other
correctness work continued on the shared host, so neither run is treated as
bare-metal evidence. Unrounded receipts retained separately.

| Benchmark | Run 1 Train (ms) | Run 1 checked Rust (ms) | Run 2 Train (ms) | Run 2 checked Rust (ms) |
|---|---:|---:|---:|---:|
| `fib` | 19.58 | 34.81 | 20.68 | 40.77 |
| `sieve` | 36.99 | 68.17 | 38.04 | 64.63 |
| `collatz` | 111.72 | 175.73 | 114.91 | 179.64 |
| `particles` | 22.85 | 24.74 | 23.63 | 20.38 |
| `array_bulk` | 21.67 | 45.00 | 18.11 | 37.12 |
| `format_int` | 57.97 | 158.08 | 53.52 | 135.94 |
| `utf8_bulk` | 36.19 | 53.20 | 34.28 | 49.66 |
| `literal_bulk` | 8.40 | 13.87 | 8.26 | 13.86 |

The first gate succeeded on all eight workloads. The second gate missed
`particles`, so the requirement to repeat the eight wins has **not** been
met; the version is not released. Both comparisons deliberately retain losses
and match the selected optimization profile rather than choosing per workload.
Native backend timings are recorded in the receipts as separate profiles,
not as LLVM release-profile wins.

## Results — 2026-12-31, checked reduction follow-up (D-125)

Same shared Linux x86-64 AMD EPYC 9V45 and checked compiler profiles as
above. Candidate source tree `f6bbd9ca4b71fcb9ece24bbed163ffd01a4be0d9`
(GitHub PR #21 head `9a9e68bfa8e640f74fe49931f75f2c5f37ca96f6`);
the compiler was built from regenerated seeds. Both CPU 0 and CPU 8 trials
used 20 rotated timed runs and two warmups per executable. The earlier loss
is retained above. All checksums matched in both trials. The shared host
was not fully idle; the tightest separation (particles) is 9% in the second
trial, so results are evidence for these particular workloads, not a claim
of universal superiority or of native-backend performance.

| Benchmark | CPU 0 Train (ms) | CPU 0 checked Rust (ms) | CPU 8 Train (ms) | CPU 8 checked Rust (ms) |
|---|---:|---:|---:|---:|
| `fib` | 18.98 | 34.27 | 18.80 | 34.98 |
| `sieve` | 41.58 | 89.38 | 37.05 | 64.96 |
| `collatz` | 128.85 | 195.45 | 120.57 | 185.37 |
| `particles` | 18.52 | 21.51 | 18.27 | 19.98 |
| `array_bulk` | 21.04 | 46.70 | 18.95 | 37.63 |
| `format_int` | 57.25 | 160.10 | 53.20 | 130.18 |
| `utf8_bulk` | 34.92 | 53.05 | 33.18 | 47.55 |
| `literal_bulk` | 7.76 | 12.14 | 8.30 | 13.11 |

Both independent checked Rust benchmark gates passed. The unrounded,
checksum-verified source-candidate receipts are in `benches/results/`.
The versioned build and platform packaging must still be verified before
publication.

## Results — 2026-12-24, the Train-written compiler

Environment:

- CPU: AMD Ryzen 7 5800HS (8 cores, 16 threads), 16 GB RAM
- OS: Arch Linux, kernel 7.2.15, x86-64
- Train: the 2.3.0 development tree, `trainself` built
  with clang -O1; `trainc --release` from the same tree
- clang 23.1.4, rustc 1.99.1 (58cf8f9c3 2026-10-13), Python 3.14.10
- `benches/run.py --runs 3 --skip-debug --trainself ...`

| benchmark | build | compile (s) | min (s) | median (s) | Mcycles | size (bytes) | checksum |
|---|---|---:|---:|---:|---:|---:|---|
| fib | train --release | 0.019 | 0.059 | 0.059 | 235 | 16840 | ok |
| fib | trainself, clang -O1 | 0.299 | 0.035 | 0.035 | 139 | 57856 | ok |
| fib | trainself --backend native | 0.193 | 0.050 | 0.052 | 201 | 63264 | ok |
| fib | rust -O (overflow-checks=on) | 0.063 | 0.039 | 0.039 | 154 | 4537480 | ok |
| sieve | train --release | 0.024 | 0.200 | 0.201 | 818 | 49648 | ok |
| sieve | trainself, clang -O1 | 0.306 | 0.834 | 0.840 | 3335 | 61928 | ok |
| sieve | trainself --backend native | 0.191 | 1.335 | 1.339 | 5286 | 63232 | ok |
| sieve | rust -O (overflow-checks=on) | 0.105 | 0.072 | 0.073 | 293 | 4537800 | ok |
| collatz | train --release | 0.019 | 0.256 | 0.256 | 1048 | 16920 | ok |
| collatz | trainself, clang -O1 | 0.301 | 0.166 | 0.166 | 680 | 57864 | ok |
| collatz | trainself --backend native | 0.191 | 0.225 | 0.226 | 924 | 63264 | ok |
| collatz | rust -O (overflow-checks=on) | 0.067 | 0.168 | 0.168 | 687 | 4537896 | ok |
| particles | train --release | 0.056 | 0.107 | 0.108 | 419 | 193256 | ok |
| particles | trainself, clang -O1 | 0.318 | 0.118 | 0.120 | 471 | 62128 | ok |
| particles | trainself --backend native | 0.201 | 0.348 | 0.350 | 1371 | 67520 | ok |
| particles | rust -O (overflow-checks=on) | 0.079 | 0.028 | 0.028 | 106 | 4539336 | ok |

What the native back end of 2.2.0 needed for the same programs on the same
machine, on the same day (median of three runs):

| benchmark | 2.2.0 native, Mcycles | now, Mcycles | 2.2.0 native, bytes | now, bytes |
|---|---:|---:|---:|---:|
| fib | 397 | 201 | 99776 | 63264 |
| sieve | 30658 | 5286 | 99744 | 63232 |
| collatz | 2672 | 924 | 99776 | 63264 |
| particles | 2796 | 1371 | 104040 | 67520 |

Reading them:

- `sieve` is where the Train-written compiler loses: 4 times (clang) and 6.5
  times (native) the cycles of `trainc --release`. Its arrays are handles to
  heap blocks with a word per element (KNOWN_ISSUES).
- The native back end takes 1.4 to 2.9 times the cycles of clang on the same
  IR. `particles` is worst: structs are copied through memory.
- The Rust sizes are of unstripped executables and not comparable.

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

## Results — 2026-12-31, backend-specific control flow (2.5.3 follow-up)

The first 2.5.3 release candidate passed the repeated release-speed comparison
but failed the independent, existing instruction-count check on the shortened
Collatz case. Branchless speculative affine evaluation traded additional
instructions for less branch misprediction, including on backends where that
trade was not worthwhile. The correction keeps checked branchless evaluation
in the explicit LLVM O2/O3 profile and emits only the selected checked affine
branch for O1/default and native builds. Nonzero constant unsigned
power-of-two divisors are lowered directly to a shift or mask.

Local measurements with Debian clang 19.1.7 and Valgrind 3.24.0, using the
unchanged `scripts/perf_check.py` and `benches/instructions.json`:

| Collatz instruction count | Recorded baseline | Prior candidate (CI) | Corrected candidate (local) |
|---|---:|---:|---:|
| clang default | 5,913,946 | 11,429,043 | 5,964,947 |
| native | 11,119,739 | 25,427,700 | 10,946,945 |

The corrected candidate passed all nine instruction-count comparisons, with
the existing 5% threshold and no refreshed baselines. The targeted
unsigned-arithmetic cases now exercise both default and optimized clang
lowerings, including selected overflow traps and unselected expressions
that must not trap. This is not a claim that instruction counts measure
wall-clock speed; the independent checked-Rust release-speed gate remains
required on the same selected O2 profile.

The corrected compiler was built from fixed-point seed blob
`05a205d0204ba9671286b0c3d8d2e3ddd1e563ff` at source tree
`d5a0702bbabb0557eb47289cdf4052f16dfbf40e` before adding the receipts.
A first 20-run trial overlapped local toolchain builds and lost particles
(0.95x); the raw receipt remains available. The installed compiler was then
rechecked independently on CPU 0 and CPU 8, in serial with no concurrent
local compiler build: twenty rotated timed runs each and two warmups, same
AMD EPYC 9V45 shared Linux host, checked Rust 1.101.0
`-O -C overflow-checks=on` versus Train clang 19.1.7 `-O2`. Every
original checksum matched and all eight workloads won in both runs.

| Workload | CPU 0 Train (ms) | CPU 0 Rust (ms) | Speedup | CPU 8 Train (ms) | CPU 8 Rust (ms) | Speedup |
|---|---:|---:|---:|---:|---:|---:|
| `fib` | 20.62 | 40.30 | 1.95x | 19.66 | 35.85 | 1.82x |
| `sieve` | 40.36 | 69.70 | 1.73x | 36.58 | 64.53 | 1.76x |
| `collatz` | 125.47 | 195.60 | 1.56x | 123.38 | 193.42 | 1.57x |
| `particles` | 20.24 | 23.75 | 1.17x | 20.10 | 21.71 | 1.08x |
| `array_bulk` | 21.04 | 40.45 | 1.92x | 20.86 | 42.43 | 2.03x |
| `format_int` | 57.95 | 145.63 | 2.51x | 61.11 | 147.50 | 2.41x |
| `utf8_bulk` | 35.15 | 52.94 | 1.51x | 38.26 | 54.63 | 1.43x |
| `literal_bulk` | 8.47 | 13.17 | 1.55x | 10.11 | 15.53 | 1.54x |

These are whole-process times and shared-host results, not a universal
ranking. Raw receipts, including the overlapping trial that lost, are in
`benches/results/`. The native profile is measured separately.


## Results — 2026-12-31, application-style workload optimization (2.5.4)

The release's checked byte-read and record-vector paths were tested against
released 2.5.3, checked Rust 1.101, GCC C++ 14.2 O2, and Zig 0.17.1 ReleaseSafe.
An AMD EPYC 9V45 shared Linux x86-64 host ran two cohorts (CPU 0 and CPU 8),
each with ten rotating timed complete-process runs and two warmups per
executable. Every run matched the fixed expected output. The Train clang
profile was O2 for both releases; native results are separate.

| Workload / cohort | 2.5.3 clang ms | 2.5.4 clang ms | Checked Rust ms | C++ ms | Zig ms |
|---|---:|---:|---:|---:|---:|
| JSON token aggregation / CPU 0 | 81.27 | 11.34 | 13.17 | 11.13 | 12.85 |
| JSON token aggregation / CPU 8 | 85.59 | 12.44 | 13.89 | 12.19 | 13.70 |
| 250k-record stable sort / CPU 0 | 289.76 | 130.46 | 34.43 | 42.88 | 42.66 |
| 250k-record stable sort / CPU 8 | 312.05 | 124.48 | 36.34 | 44.81 | 42.75 |

These are medians: the JSON token scanner is 6.88–7.16x faster than 2.5.3
and about 1.12–1.16x faster than checked Rust in these cohorts. The sort is
2.22–2.51x faster than 2.5.3 but remains 3.43–3.79x slower than checked Rust.
The scanner is schema-limited, not a full JSON validator. C++ uses bounded
unsigned arithmetic, not identical runtime overflow instrumentation. No
universal language ranking is implied. All samples, including shared-host
outliers, are retained under [application/results](benches/application/results/).
Native median JSON improved from 128.04/130.04 to 60.27/59.25 ms; native sort
from 358.69/380.22 to 187.89/189.18 ms, respectively.

The focused record-box regression fixture used 921 allocation calls without
the slab cache and 123 with it (86.6% fewer). Cumulative allocated bytes grew
from 45,536 to 61,832: stable slab cells trade some allocation space, especially
sparse slabs, for fewer allocator calls. This is a fixture allocation count,
not measured peak RSS or an arbitrary allocator claim. Both pooled and
individual allocation modes passed focused memory and race-detector checks
on both back ends. The new application harness is at [benches/application](benches/application/).

The original eight workloads also still beat checked Rust in two 10-rotation,
two-warmup CPU-pinned runs at clang O2 with identical outputs (minimum speedup
1.36x, maximum 2.71x). See [CPU 0 receipt](benches/results/2026-12-31-v2.5.4-original-cpu0.json)
and [CPU 8 receipt](benches/results/2026-12-31-v2.5.4-original-cpu8.json).
The receipts retain the raw measurements; only clang's local installation
directory line was removed. The checked compiler SHA-256 is
`ba81a36484d0fe4a1f010307aa52caf67f5832645e9d8e99447b35131ee700c9`.
The original nine instruction-count checks passed unchanged with 0 regressions
at the existing 5% limit; the compiler comparison collected 40.5% fewer
instructions than the recorded baseline. This is not a universal compile-time
claim.

### Explicit optimization levels

For the Train-written compiler, `trainself --opt-level 0|1|2|3` selects a
clang optimization level; the default remains O1. `train build --opt-level 2`
or `3` selects the release profile, while ordinary `--release` remains O2.
Typed levels intentionally reject the native back end rather than silently
claiming a clang optimization. Direct builds must not mix a typed level with
a raw `--link -O...` flag. Existing raw flags remain available for past
compilers; `benches/run.py --legacy-opt-flags` selects that legacy syntax.
Every optimization level preserves checked overflow and bounds behavior.

Compare O1, O2, O3 and both checked and ordinary Rust on the same runner:

```sh
python3 benches/run.py --trainself /path/to/trainself --selfhost-only \
  --rust-release --trainself-opt 1 --trainself-opt 2 --trainself-opt 3 \
  --runs 10 --warmups 2 --json-report results/profile-comparison.json
```

The first typed-level measurement receipt is
`benches/results/2026-12-31-roadmap-opt-levels-cpu0.json` (10 rotated timing
runs and 2 warmups; pinned core 0, AMD EPYC 9V45; Debian clang 19.1.7 and
Rust 1.85.1). The compiler was native-built from the staged typed-level
source tree `ab3f62a37d18bee214ff545fd60fc2f54de348c7`, not a published 2.5.5
binary. Both O2 and O3 beat the checked Rust profile on all eight original
workloads. Ordinary optimized Rust still wins Collatz; it is not a universal
language ranking. O3 did not consistently improve over O2, so retain O2 as
the release default. Compile-time samples and all raw timings are in the
receipt; no timing gate is changed.

Advanced clang profiles are opt-in: `--cpu portable|native`, `--lto
thin|full`, and `--pgo-generate DIR` / `--pgo-use FILE`. The advanced native
CPU, LTO and PGO modes currently target Linux glibc x86-64; LTO needs LLD,
PGO needs matching LLVM instrumentation runtime and `llvm-profdata`. The
project tool selects release mode; direct `trainself` retains its O1 default
unless explicitly set. The generate option uses LLVM **IR** instrumentation
(not Clang frontend-only instrumentation, which does not profile Train IR).

```sh
train build --opt-level 3 --pgo-generate profiles
./build/release/myproject                   # representative input
llvm-profdata merge profiles/*.profraw -o trained.profdata
train build --opt-level 3 --pgo-use trained.profdata
```

Test production-like inputs for PGO, which does not make all workloads
faster. The compiler rejects missing/corrupt and mismatched profile data,
PGO with O0 or with LTO, typed advanced profiles mixed with raw non-IR linker
options, and unsupported backends/hosts. `--cpu native` binaries may not
run on older CPUs; portable remains the default. Checked panic behavior
must remain unchanged. See `scripts/check_llvm_profiles.py` for instrument,
train, merge, use, dynamic overflow/bounds and rejection regression checks.

`benches/run_llvm_profiles.py` compares portable O2 with opt-in host CPU,
ThinLTO, full LTO, and genuine instrument/train/merge/use IR-PGO on the eight
original workloads plus the application-shaped JSON and stable sort fixtures.
It verifies every executable's output, and separates instrumentation build,
training, profile merge, optimized build, and runtime samples. PGO training
and measurement use the same deterministic fixture (in-sample), not held-out
production input. Run `--verify-only` while other builds are active, then
measure only on a quiet, pinned runner:

```sh
python3 benches/run_llvm_profiles.py --trainself /path/to/trainself \
  --verify-only --report results/advanced-profile-verification.json
taskset -c 0 python3 benches/run_llvm_profiles.py --trainself /path/to/trainself \
  --runs 10 --warmups 2 --report results/advanced-profile-timing.json
```

The recorded verify-only receipt covers all 50 executable/workload outputs
with a real LLVM 19 toolchain; this establishes correctness, not performance.

### Measured advanced profile tradeoffs

`benches/results/2026-12-31-advanced-profile-timing-cpu0.json` uses the same
source-built advanced-profile compiler from the verification receipt above,
clang 19.1.7, CPU 0, 10 rotated measured runs plus two warmups per profile.
All 50 outputs matched. Median ratios versus portable O2:

| Workload | Host CPU | ThinLTO | FullLTO | IR PGO (in-sample) |
|---|---:|---:|---:|---:|
| fib | 1.04x | 0.90x | 1.04x | 1.03x |
| sieve | 0.64x | 1.01x | 0.66x | 0.30x |
| collatz | 1.06x | 1.01x | 1.02x | 1.01x |
| particles | 0.96x | 1.01x | 1.00x | 1.06x |
| array bulk | 1.00x | 1.00x | 0.99x | 0.97x |
| integer formatting | 1.00x | 1.05x | 1.05x | 1.16x |
| UTF-8 | 0.99x | 1.00x | 0.99x | 1.01x |
| literals | 0.99x | 1.14x | 1.14x | 1.10x |
| application JSON | 0.91x | 1.01x | 0.93x | 0.90x |
| application sorting | 1.03x | 1.05x | 1.03x | 1.05x |

There is no universal winner: PGO's sieve is roughly 3.3x slower than the
portable O2 baseline in this cohort, and host CPU/full LTO also lose on that
workload. These optional modes remain explicit; portable O2 remains the
release default. Full compile, training, merge, binary size, and runtime
samples are in the raw receipt.

### Train 2.5.5 candidate: original checked comparison

The independently reproducible candidate compiler (seed commit
`987ee1c313b09493286514c0cdde0f989bfa03ad`) was tested on two pinned
cores of the same Linux host, with clang 19.1.7 portable O2, Rust 1.85.1
optimized with checked overflow, ten rotated measured runs and two warmups.
All eight original workload outputs matched in each run. Median speedups
against the checked Rust reference:

| Workload | CPU 0 | CPU 8 |
|---|---:|---:|
| fib | 1.81x | 1.87x |
| sieve | 1.72x | 1.68x |
| collatz | 1.54x | 1.53x |
| particles | 1.19x | 1.20x |
| array bulk | 2.06x | 2.12x |
| integer formatting | 2.50x | 2.53x |
| UTF-8 | 1.54x | 1.55x |
| literals | 2.39x | 2.43x |

The same cohorts include ordinary unchecked Rust (faster on Collatz) and
Train's independent native backend (slower on several workloads). Exact
unrounded timings, executable sizes, compiler identities and commands are
in `benches/results/train-2.5.5-checked-rust-cpu0.json` and
`benches/results/train-2.5.5-checked-rust-cpu8.json`. These results do not
establish that every application is faster than Rust or that this candidate
is faster than 2.5.4; platform release checks are independent.

Developer latency is measured separately. See
[`benches/incremental/README.md`](benches/incremental/README.md) for the
final candidate's paired flag-off/flag-on checks, tests and builds. The
opt-in whole-project cache speeds up no-edit builds and tests, but costs
more on changed projects and is deliberately not enabled by default.

The same-core native backend comparison against the actual packaged 2.5.4
compiler is in `benches/results/train-2.5.4-vs-2.5.5-native-cpu0.json`.
The pre-fix candidate was approximately unchanged on seven workloads
(0.98–1.04x), but the native sieve regressed significantly (0.87x).
A separate 20-run repeat on two cores reproduced the loss: CPU 0 medians
118.95 to 140.58 ms and CPU 8 medians 113.83 to 134.02 ms, with identical
checksums. Shortened Callgrind instruction counts were effectively unchanged
(8,977,437 versus 8,977,420). The generated code changed a three-byte ADD
into a four-byte LEA for scale-one addressing, shifting the hot byte-array
loop's layout. The container's performance gate alone did not catch this.
The repeat receipt is `benches/results/train-2.5.5-pre-fix-native-sieve-repeat.json`.
This is pre-fix evidence, not a release performance claim.

A targeted source fix (`494bce1aadd071dd407691eceea74b7b454c590a`)
keeps the shorter ADD for unscaled byte indexing and retains scaled LEA
for scales 2, 4, and 8. A separately rebuilt compiler produced the fix
verification cohort (10 rotated measurements plus two warmups, identical
sieve checksums): CPU 0 medians 110.73 / 129.27 / 113.77 ms and CPU 8
110.45 / 131.97 / 113.68 ms (released / pre-fix / fixed). This restores
runtime to within 3% of the released native baseline on both cores.
The verification receipt is `benches/results/train-2.5.5-native-sieve-fix-verification.json`.
Final integrated bootstrap and regression checks are still required.

### Final 2.5.5 validation after the native fix

The final compiler was independently rebuilt from the fixed source and
both native and clang bootstraps converged byte-for-byte. The exact new
compiler passed 263 native and 524 clang correctness cases; both installed
variants passed 129 tool checks, ten incremental-cache checks, no-follow
cleanup/staging and 39 Depot checks. Typed optimization, dynamic checked
traps, native address instruction-shape, LLVM CPU/LTO/PGO and unchanged
instruction-count regression gates passed. The new address regression
fixture rejects the pre-fix scale-one LEA while preserving all checked
runtime/ownership tests. Hosted platform checks remain separate.

The unchanged eight original checksum-verified workloads were remeasured
with the corrected compiler (source and seed `01bd50fc5a7e15bd00faefc8539d989165b71029`)
on the same two cores, ten rotated measurements + two warmups each.
Portable clang O2 median speedup against equivalently checked Rust:

| Workload | CPU 0 | CPU 8 |
|---|---:|---:|
| fib | 1.88x | 1.85x |
| sieve | 1.68x | 1.70x |
| collatz | 1.60x | 1.54x |
| particles | 1.23x | 1.24x |
| array bulk | 2.00x | 2.02x |
| integer formatting | 2.56x | 2.56x |
| UTF-8 | 1.50x | 1.50x |
| literals | 2.43x | 2.54x |

Both `--require-beat-checked-rust 2` trials passed all eight workloads.
Receipts: `benches/results/train-2.5.5-final-checked-rust-cpu0.json` and
`benches/results/train-2.5.5-final-checked-rust-cpu8.json`. Ordinary Rust
and the slower native rows are also recorded; this is a scoped comparison,
not a claim about all workloads or all languages.

The final native compiler was also compared directly to the packaged 2.5.4
native compiler (`benches/compare_native.py`, same cores, 10+2 each).
The candidate-to-baseline speedups were:

| Workload | CPU 0 | CPU 8 |
|---|---:|---:|
| fib | 0.964x | 0.925x |
| sieve | 0.997x | 0.973x |
| collatz | 0.988x | 1.024x |
| particles | 0.997x | 1.011x |
| array bulk | 0.969x | 0.989x |
| integer formatting | 1.008x | 1.024x |
| UTF-8 | 1.079x | 1.063x |
| literals | 1.022x | 1.021x |

The prior repeatable native sieve regression is gone. The first native
Fibonacci cohort had a small slowdown, including 7.5% on CPU 8; a focused
30-measurement rotated repeat produced 23.91/23.62 ms (CPU 0) and
23.83/23.51 ms (CPU 8, baseline/candidate), so that slowdown did not
reproduce. Record both cohorts, not just the better one. Raw receipts:
`benches/results/train-2.5.5-final-native-cpu0.json`,
`benches/results/train-2.5.5-final-native-cpu8.json` and
`benches/results/train-2.5.5-final-fib-repeat.json`.

The final corrected candidate also repeated paired developer latency;
no-edit native builds improve 1.57x and tests 1.37x with explicit
`--incremental`. Fresh/edited projects still incur overhead. See
[`benches/incremental/README.md`](benches/incremental/README.md) and the
final raw receipts there.

### Integrated 2.5.6 candidate: core runtime checks

Exact integrated versioned source staged at
`f7c4ee3709826850f20c7fa1bd81acb912f8adfc` (seed independently reproduced
by native and clang bootstraps; not yet released). Two CPU-pinned cohorts
(0 and 8), 10 rotated measured runs and two checksum-verified warmups.

- All eight original workloads beat checked Rust 1.85.1 on the candidate's
  clang O2 profile in both cohorts (1.16–2.54x across the observed medians).
  Ordinary Rust remains faster for Collatz and other profiles differ.
- Same-cohort native comparison with the actual, checksummed released
  2.5.5 Linux package: string-literal bulk 1.13–1.17x, integer formatting
  1.02–1.05x and UTF-8 bulk 1.03–1.04x. Other workload medians 0.964–1.022x.
  All outputs match their independent expected values; the minor mixed
  changes are reported, not hidden.
- Local core suite: 267/267 native and 528/528 clang; exact seed fixed points,
  focused TLS/record memory and worker race checking, tool parity, Depot
  and incremental checks passed. The unchanged instruction gate shows
  zero regressions at the 5% threshold. Hosted gates remain required.

Raw receipts:
`benches/results/train-2.5.6-candidate-checked-rust-cpu0.json`,
`benches/results/train-2.5.6-candidate-checked-rust-cpu8.json`,
`benches/results/train-2.5.5-vs-2.5.6-native-cpu0.json`,
`benches/results/train-2.5.5-vs-2.5.6-native-cpu8.json`.

### Integrated 2.5.6 candidate: extended applications

Compare the installed, checksummed 2.5.5 Linux package against the integrated
2.5.6 compiler in the same rotated cohorts (CPU 0 and 8, seven measurements
and two warmups for each executable). Every run verifies the independent
expected output; standalone Train verification also requires zero live
values. Build time, runtime median/p95, executable size and (extended
harness) RSS and optional Valgrind allocation totals are separate metrics.
The larger application results remain mixed against checked Rust, so these
are not a claim of universal superiority.

| Workload | Native baseline/candidate CPU0 | Native CPU8 | Clang CPU0 | Clang CPU8 |
|---|---:|---:|---:|---:|
| UTF-8 record scanner | 1.106x | 1.157x | 1.011x | 1.009x |
| Borrowed UTF-8 scanner | 1.057x | 1.096x | 0.919x | 0.974x |
| Pooled records/search | 1.077x | 1.093x | 1.008x | 0.995x |
| JSON token aggregation | 1.152x | 1.190x | 0.990x | 1.022x |
| Record sorting | 1.088x | 1.015x | 0.979x | 0.929x |
| One sensor worker | 0.985x | 0.967x | 0.979x | 0.986x |
| Four sensor workers | 1.167x | 1.024x | 1.042x | 0.994x |

The two below-0.95 clang medians prompted focused 21-run rotated repeats
(three warmups), not removal of the original receipts. Record sort on CPU 8
repeated at 184.12/172.21 ms native and 124.74/123.59 ms clang; borrowed
UTF-8 on CPU 0 repeated at 26.48/24.71 ms native and 8.66/8.52 ms clang
(baseline/candidate). Neither apparent regression reproduced. The CPU 0
pooled-record fixture allocation count fell from 6,694 to 550 (91.8%) and
allocated bytes from 5,853,952 to 938,752 (84.0%) on both backends; the
native runtime benefit reproduced but elapsed clang performance was flat.
Checked Rust remains faster on the borrowed scanner, pooled records and
sorting; the candidate's clang JSON and sensor worker results were close
or faster in these cohorts. For example checked Rust sort 36.73–37.51 ms
versus Train clang 130.03–131.71 ms in initial cohorts. More work remains.

Receipts: `benches/application/extended/results/train-2.5.5-vs-2.5.6-extended-cpu{0,8}.json`,
`benches/application/extended/results/train-2.5.5-vs-2.5.6-borrowed-repeat-cpu0.json`,
`benches/application/results/train-2.5.5-vs-2.5.6-applications-cpu{0,8}.json`,
`benches/application/results/train-2.5.5-vs-2.5.6-sort-repeat-cpu8.json`.
Re-run with `benches/application/compare_compilers.py` or the extended
harness. Both accept focused workload selections.

### Integrated 2.5.6 candidate: developer latency

Same 48-module × 12-function fixture, actual released and candidate installed
project tools, native target, CPU 0. Five measured trials and one warmup,
rotating the compiler and incremental-mode variants. Every build/test result
is independently checked. Median milliseconds, baseline/candidate:

| Operation | No edit, cache off | No edit, cache on | Private edit, off | Private edit, on |
|---|---:|---:|---:|---:|
| Check | 101.5 / 100.6 | 107.4 / 100.2 | 103.4 / 112.4 | 128.9 / 115.4 |
| Test | 372.3 / 368.7 | 267.4 / 251.4 | 390.3 / 387.1 | 434.1 / 425.7 |
| Build | 270.0 / 261.7 | 181.1 / 169.0 | 262.7 / 259.8 | 339.9 / 313.2 |

The apparent private-edit uncached check loss did not reproduce: 15-run
rotated repeats (three warmups) gave 104.31/104.29 ms on CPU 0 and
104.10/105.78 ms on CPU 8, cache-off; cache-on was 124.70/121.97 and
127.32/122.58 ms. See `benches/incremental/results/train-2.5.5-vs-2.5.6-tool-cpu0.json`
and `benches/incremental/results/train-2.5.5-vs-2.5.6-private-check-repeat-cpu{0,8}.json`.
The exact whole-project warm cache is faster; checking and rebuilding an
edited project still has work to do. No claims about independently cached
modules or general object reuse are made.

### Reference compiler release correction

The new record replacement regression exposed a deferred RHS read in the
Rust reference's TIR lowering: an index expression on the target could
replace the source vector before its element was copied. The corrected
reference snapshots reads affected by target index evaluation, and preserves
RHS checked-index panic order. The self-hosted compiler source and seed are
unchanged from the measured candidate; two targeted assignment fixtures run
on both native and LLVM backends in addition to the original record fixture.

### 2.5.7 syntax candidate, identical-input frontend and runtime comparisons

The alternate syntax lowers to existing checked Train ASTs. The installed
2.5.7 compiler bootstraps to the same exact seed via both LLVM and native
paths. A five-style equivalent program produces byte-identical LLVM IR
and the same results, with checked overflow, immutable bindings and zero
live allocations. This is not a claim of a distinct faster dialect.

`benches/incremental/compare_frontends.py` checks the same exact 2.5.6
compiler source tree from commit 866528de0c287e2a888eb65d9438c0fe912ccef5,
with the same core/Railway input, 11 measurements and two warmups, rotating
order and pinning the host CPU. Median milliseconds (baseline/candidate):

| Compiler build | CPU 0 | CPU 8 |
|---|---:|---:|
| Native | 4377.92 / 4390.78 | 4479.21 / 4498.18 |
| Clang | 3269.71 / 3305.97 | 3351.35 / 3342.69 |

The largest observed frontend median slowdown is 1.11%; there is no
material regression in these two same-input cohorts. Runtime native paired
2.5.6 vs 2.5.7 benchmark medians range from 0.985–1.037× on CPU 0 and
0.994–1.012× on CPU 8. All original eight checksummed LLVM O2 workloads
beat equivalently checked Rust 1.101.0 in two independent CPU-pinned
10-measurement / 2-warmup rotations (1.10–2.69×). Ordinary unchecked Rust
still wins Collatz, and several native/backend/application results remain
slower: see unrounded raw receipts. No checks were relaxed.

Raw receipts: `benches/incremental/results/train-2.5.6-vs-2.5.7-frontend-{native,clang}-cpu{0,8}.json`,
`benches/results/train-2.5.6-vs-2.5.7-native-cpu{0,8}.json`,
`benches/results/train-2.5.7-candidate-checked-rust-cpu{0,8}.json`.

### 2.5.8 compact syntax: equivalent output and unchanged native code

The independent compact syntax candidate (source and exact regenerated seed
`2e233f73`) passed 833 compiler cases (281 native, 552 clang), 134 installed
tool checks for each of the two bootstraps, 30 reference CLI end-to-end
tests, and the contextual syntax equivalence scripts. Both bootstraps reached
a fixed point and emitted the exact same compiler IR seed.

On the same source checkout, alternating 11 timed frontend checks after two
warmups:

| CPU | compiler backing | 2.5.7 median ms | 2.5.8 median ms |
| --- | --- | ---: | ---: |
| 0 | native | 4686.40 | 4720.87 |
| 0 | clang | 3476.78 | 3388.08 |
| 8 | native | 4734.99 | 4567.97 |
| 8 | clang | 3481.10 | 3408.18 |

No material frontend slowdown was observed. The eight original benchmark
programs compiled to byte-identical native executables across 2.5.7 and
2.5.8, including the UTF-8 fixture (the observed wall-time ratios ranged
from 0.931–1.016x, with identical bytes proving no generated-code regression).
Checked Rust 1.101.0 versus Train clang 19 -O2: across both CPU-pinned
cohorts of ten timed runs plus two warmups, all eight expected checksums
matched and Train was 1.18–2.73x faster. Ordinary unchecked Rust still
won Collatz (0.948–0.954x); native backend losses and all other individual
timings remain in the receipts. These small workloads do not prove
universal language superiority or claim that larger application losses
were fixed in this syntax-focused patch.

Receipts: `benches/incremental/results/train-2.5.7-vs-2.5.8-frontend-{native,clang}-cpu{0,8}.json`,
`benches/results/train-2.5.7-vs-2.5.8-native-cpu{0,8}.json`,
`benches/results/train-2.5.8-candidate-checked-rust-cpu{0,8}.json`, and
`benches/results/train-2.5.7-vs-2.5.8-native-binary-equivalence.json`.

## Train 2.5.9 candidate: checked UTF-8 literal-run optimization

The exact candidate compiled from 053b750842cdaff79931f0fa369248e956916b78
was compared to the corrected staged 2.5.8 on the same Linux x86-64 host.
See benches/results/utf8-adjacent/exact259-* for unrounded samples,
compiler hashes, checksums, and source/flag information. Native paired runtime
(10 measured, 2 warmup, rotating order) improved UTF-8 2.867× on CPU0 and
2.944× on CPU8. Other native workload ratios ranged 0.956–1.072× and
0.978–1.029× respectively; retain losses rather than claim all native wins.
LLVM -O2 beat equivalently overflow-checked Rust 1.101.0 on all eight
original workloads, 1.09–3.12× and 1.11–3.09×; ordinary Rust still wins Collatz.

Compiler latency is measured separately (same complete 2.5.8 compiler
source, 7+1 frontend checks, 3+1 full IR emission per cohort):

| target compiler | CPU0 before / after ms | CPU8 before / after ms |
| --- | ---: | ---: |
| Native-built frontend | 4437.96 / 4433.19 | 4610.87 / 4613.27 |
| Clang-built frontend | 3240.82 / 3324.46 | 3342.97 / 3422.14 |
| Native-built IR generation | 12442.12 / 13004.14 | 12196.12 / 12457.35 |
| Clang-built IR generation | 9586.04 / 9888.41 | 9452.44 / 9628.39 |

The text runtime gain comes with a small measured whole-compiler IR
generation cost (1.9–4.5% in the initial pair). Balanced three-way repeat
varied (native CPU8 nearly equal; other cohorts around 0.8–3.0% slower).
Alternative scan/fused emitters produced identical output IR but had no
consistent compiler-speed gain, so are NOT included. Their raw results
and experimental diffs remain in the evidence directory; this is not
a claim of faster compilation. The native runtime benefit is narrow, and
both ownership and the runtime checks remain enabled.

Local exact source: 554 LLVM +283 native compiler cases, 134 native and
134 LLVM installed tool checks, 30 reference CLI cases, 738 Inspector
comparisons with zero unsupported, both fixed points, guarded widths,
invalid/freed-handle traps, fmt and Clippy passed. All hosted checks and
platform archives are required on the exact release tree after preceding
2.5.8 publication.

## 2.5.10 integrated cache graph, checked decimal formatting and stack guard

Exact measured source `2cc3e781c4d9f22149a01498becad7a6e321264b`, baseline 2.5.9
`053b750842cdaff79931f0fa369248e956916b78`. The native compiler and
runtime preserve the checked arithmetic, ownership, bounds and
concurrency semantics. Two separately pinned EPYC 9V45 CPU0/CPU8
cohorts, Linux glibc2.41, 10 measured + 2 warmup rotated runs, all expected
checksums. Raw samples, versions, flags, and compiler hashes are under
[`benches/results/train-2.5.10`](benches/results/train-2.5.10).

| Workload | Native CPU0 before/after ms | Native CPU8 before/after ms |
|---|---:|---:|
| fib | 24.30 / 23.83 | 23.93 / 23.53 |
| sieve | 111.25 / 113.12 | 114.40 / 116.63 |
| collatz | 177.29 / 174.86 | 187.12 / 185.97 |
| particles | 118.70 / 118.23 | 125.90 / 123.56 |
| array_bulk | 26.61 / 26.80 | 25.65 / 25.85 |
| format_int | 133.81 / 92.39 | 132.14 / 89.03 |
| utf8_bulk | 66.35 / 68.55 | 70.79 / 72.12 |
| literal_bulk | 8.90 / 8.80 | 9.14 / 9.69 |


Formatting improved 1.45–1.48×. Other native results have mixed small
differences, including a repeat ~0.55 ms literal-bulk loss on CPU8.
Do not treat the decimal optimization as a universal native speedup.
The ordinary Rust and overflow-checked Rust comparison below uses
the same Train LLVM O2 profile, clang 19.1.7, Rust 1.101.0:

| Workload | CPU0 Train / checked Rust / ordinary Rust (ms) | CPU8 Train / checked Rust / ordinary Rust (ms) |
|---|---:|---:|
| fib | 18.88 / 34.12 / 20.38 | 20.08 / 36.77 / 21.44 |
| sieve | 35.90 / 60.62 / 59.33 | 36.88 / 61.93 / 59.53 |
| collatz | 112.05 / 179.79 / 100.83 | 110.92 / 182.13 / 106.55 |
| particles | 16.67 / 18.53 / 20.92 | 17.71 / 19.66 / 22.24 |
| array_bulk | 18.22 / 36.87 / 43.05 | 19.00 / 36.92 / 43.61 |
| format_int | 46.94 / 123.99 / 126.50 | 47.08 / 128.35 / 127.25 |
| utf8_bulk | 15.08 / 46.31 / 45.92 | 15.37 / 44.68 / 44.88 |
| literal_bulk | 5.16 / 11.63 / 11.89 | 5.22 / 11.78 / 11.83 |


All eight workloads beat overflow-checked Rust in both cohorts (roughly
1.11–3.07×, 1.11–2.91×). Ordinary Rust still wins Collatz; see raw data
for exact differences. Compiler frontend and code generation are separate:

| Compiler stage | CPU0 before / after ms | CPU8 before / after ms |
|---|---:|---:|
| native frontend | 4931.97 / 4665.64 | 5013.43 / 4950.72 |
| clang frontend | 3576.68 / 3626.00 | 3579.46 / 3392.69 |
| native codegen | 13169.60 / 13331.59 | 13862.61 / 14145.72 |
| clang codegen | 10205.57 / 10286.14 | 10159.07 / 10082.26 |


The same-source native IR generation cost is around 1–2% in these small
cohorts, LLVM differences mixed. Separate project-tool checks with a release
profile and 48 modules × 12 functions, 3+1 rotated runs:

| Profile/core | Warm check before/after ms | Warm test | Warm build | Private edit check | Private edit test | Private edit build |
|---|---:|---:|---:|---:|---:|---:|
| native CPU0 | 171.21 / 58.07 | 392.38 / 178.49 | 279.30 / 155.90 | 206.24 / 197.67 | 724.50 / 754.59 | 641.38 / 661.91 |
| native CPU8 | 168.99 / 56.81 | 415.67 / 182.81 | 293.37 / 162.30 | 206.18 / 219.53 | 755.70 / 730.24 | 600.60 / 594.56 |
| clang CPU0 | 169.06 / 55.63 | 948.06 / 678.27 | 852.48 / 639.99 | 149.61 / 209.54 | 975.16 / 957.90 | 814.23 / 875.77 |
| clang CPU8 | 145.27 / 60.15 | 881.97 / 671.15 | 777.22 / 738.08 | 151.69 / 209.78 | 927.96 / 1030.47 | 832.69 / 841.46 |


Warm native project checks improve near 3×, LLVM 2.4–3×. The LLVM
private-body edit compared against previously uncached LLVM checks is
roughly 38–40% slower; native edits and tests/build are mixed. The graph
cache is **opt-in** only; for edit-heavy workloads compare with
`--no-incremental` and retain the default uncached behavior if faster.
Independent parsed/checked modules or general object caching are not in this
candidate. Tests and external links are always executed afresh.

Application-style equivalent workloads, CPU0+worker pins, 5+1 warmup
rotated runs; wall time milliseconds:

| Workload | Native baseline / candidate | LLVM baseline / candidate | Checked Rust |
|---|---:|---:|---:|
| json | 49.86 / 49.52 | 11.00 / 11.05 | 13.21 |
| sort | 170.91 / 174.23 | 122.17 / 117.81 | 34.05 |
| workers1 | 73.12 / 70.81 | 39.58 / 39.04 | 40.66 |
| workers4 | 20.29 / 20.30 | 12.22 / 13.09 | 16.13 |


The schema-limited JSON scanner and worker fixtures are competitive in
LLVM, stable-record sorting still substantially trails checked Rust.
No claim of universal language superiority; broader optimization
remains ongoing.

Local exact compiler evidence: both fixed points, all 284 native + 555 LLVM
correctness cases, 134+134 installed-tool cases, 31 Rust reference CLI
comparisons, 740 Inspector comparisons (zero unsupported), both 14-case
incremental suites, 256 guarded UTF-8 widths, invalid/freed checks, direct
decimal C and LLVM checks, 14 focused Memcheck/Helgrind/DRD cases with
positive controls, fmt/clippy passed. The Rust reference executable
unlimited-stack regression explicitly verifies a checked panic. Hosted
platform/archive verification remains required before release.



## 2.5.13 exact paired results

See [the paired benchmark report and raw samples](benches/results/train-2.5.13/summary.md). The read-only vector benchmark improves 11.1–13.3x, frontend latency falls 13–24%, and application sorting improves about 4.7–9.2% while still trailing checked Rust. All eight original LLVM workloads beat checked Rust on two cohorts; ordinary unchecked Rust still wins Collatz. Native original workload timings and edited-test A/A controls are fully disclosed, including minor losses.
