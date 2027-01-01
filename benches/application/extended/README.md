# Extended application benchmarks

These deterministic synthetic workloads augment JSON aggregation, stable record sorting,
sensor concurrency and HTTP in the parent directory. They measure specific operations on
representative generated data, not complete production services or universal language speed.

- **UTF-8 event parsing:** 2,048 records, 69,893 UTF-8 bytes, scanned 64 times
  (131,072 events, about 4.47 MB). Records contain numeric IDs and amounts, multilingual
  labels (1–4 byte Unicode scalars), and delimiters. Train and Rust implement equivalent
  checked byte scanners and scalar validation. A separate Python Unicode/record-based
  oracle computes `131072 614348685`. This is not a file I/O or arbitrary-input parser
  benchmark; the same valid UTF-8 corpus is embedded in the two executables. Rust
  black-boxes the input each iteration to avoid hoisting. The original Train scanner
  takes a String by value, causing copies in 2.5.4. The **UTF-8 borrowed** variant
  explicitly uses an immutable `&self` receiver on a struct that owns the same
  String, avoiding that per-call copy. Free-function `&String` is unsupported
  by 2.5.4. Both variants retain the same checked byte loop and expected output.
  The original cohort also includes Rust's explicit owned-copy variant
  (`--cfg owned_scan`) to show allocation cost separately from the ordinary
  borrowed Rust baseline. The borrowed cohort compares no-per-pass-copy scanners;
  Train still allocates its corpus once, while Rust can borrow the embedded static
  bytes. Report all variants; do not erase the original copying behavior.
- **Pooled records and indexed search:** 8,192 four-field slots, 16,384 open-addressed
  hash buckets (nontrivial collisions), a sorted index, 12 batch refills and 393,216
  lookup pairs (one-quarter misses). Both implementations start with empty vectors,
  fill them once, then reuse slots and indexes for each batch. Linear probing and
  binary lookup must agree on every query. The separate Python dictionary-based
  oracle expects `294912 98304 834272504`. This is an intentionally fixed-volume
  synthetic table rather than a general Map implementation or adversarial hash test.

Run from this directory with released Train 2.5.4, Rust and clang on Linux:

```sh
python3 -m unittest -v test_run
python3 run.py --trainself /path/to/trainself --rustc rustc --clang clang --output verify.json
# Only after other builds/benchmarks have stopped; choose an allowed idle CPU:
python3 run.py --trainself /path/to/trainself --rustc rustc --clang clang \
  --measure --cpu 8 --runs 7 --warmups 2 --output measurements.json
# Optional separate process-level heap checks (not included in timing):
python3 run.py --trainself /path/to/trainself --valgrind valgrind --output heap.json
```

The harness builds native Train, clang Train -O2, and Rust -O with overflow checks
enabled. On newer Train compilers use `--typed-opt-flags` if supported. Bounds,
arithmetic and runtime checks remain enabled. Every process must match the oracle;
Train also must report zero live strings, vectors and boxes. Verification mode never
reports speed. Measurement mode records single-build wall time (not a statistically
robust compile benchmark), binary size including runtime/debug overhead, rotating
whole-process runtime samples and median/p95, and separate Linux peak RSS (GNU time in PATH, otherwise null)
when available. Optional Valgrind reports observed process heap traffic (including
runtime overhead, not language-level pool allocations). Keep raw receipts with exact
compiler/source digests, affinity and hardware details when reporting comparisons.
No timing conclusions should be drawn from a busy shared host.

### Released 2.5.4 baseline, CPU 0

The recorded Linux cohort `results/train-2.5.4-cpu0.json` contains 7 rotating
runs and 2 warmups per executable. Matching outputs and clean memcheck runs
were verified for all ten variants. Representative median milliseconds:

| Workload | Train native | Train clang O2 | Rust checked |
|---|---:|---:|---:|
| UTF-8 value-copy | 33.13 | 10.30 | 7.62 |
| UTF-8 borrowed receiver | 27.48 | 9.13 | 6.14 |
| Pooled hash/sorted search | 76.16 | 45.84 | 34.48 |

The Rust explicit owned-copy UTF-8 comparison was 7.50 ms (same checksum).
The borrowed Train fixture reduced process allocator traffic from 68 calls
and 8,524,176 bytes to 4 calls and 135,568 bytes, while the pooled Train
fixture remains allocation-heavy (6,694 calls versus 45 for the checked Rust
reference). These are improvement targets, not a claim of beating Rust on
these larger workloads. Peak RSS comes from GNU time's untimed runs; all
raw samples plus source/tool hashes are retained.

### Plain record-slot replacement prototype (not released)

The experimental compiler source `fb4f802f563b556d605b26be5d32c047d217c064`
replaces a matching three- or four-word scalar-only record in its existing
checked owned vector box. It does not change other record layouts,
ownership drops, evaluation order or bounds checks. Tests include
copy/slice independence, RHS and index side effects, high-bit bounds panic,
generic/owned record fallback, and both ordinary and detector allocations.
Actual native/clang tests and memcheck passed.

The same pooled fixture, same source, native and checked LLVM O2 with
baseline and candidate independently compiled using 2.5.4's trainself,
and Rust 1.85.1 `-O -C overflow-checks=on` on the same cores; 10 rotated
trials plus 2 warmups, all independent checksums equal. Median ms:

| CPU | Train native before / after | Train LLVM O2 before / after | Rust checked |
|---|---:|---:|---:|
| 0 | 72.74 / 72.88 | 46.34 / 46.02 | 36.36 |
| 8 | 73.26 / 73.51 | 46.61 / 49.27 | 38.13 |

Runtime is mixed; ordinary pooled LLVM performance remains behind Rust, and
the CPU8 candidate was slower. No release speed claim. Separate Valgrind
3.24.0 measurements, identical results on native/clang:

| Runtime allocation mode | Allocation calls before / after | Bytes allocated before / after |
|---|---:|---:|
| Default pooled | 6,694 / 550 | 5,853,952 / 938,752 |
| TRAIN_NOCACHE=1 | 106,534 / 8,230 | 3,937,024 / 791,296 |

All eight memcheck executions had zero errors and zero live strings,
vectors or boxes. Default allocations fell 91.8%; this does not make
execution universally faster. Generated IR removes the replacement's
record-box allocation and ownership replacement call (3→2 static box
allocation callsites; 1→0 ownership replacement callsites).
Raw receipts: `results/train-record-slot-prototype-cpu0.json`,
`results/train-record-slot-prototype-cpu8.json`,
`results/train-record-slot-prototype-heap.json`.

### Checked scalar field-projection experiment

The compiler prototype recognizes an immediate scalar field projection from
an existing boxed three/four-word plain record. As before, it evaluates
the collection/index in effect-aware order and calls checked `rt_vec_get`.
It then reads one scalar from the verified live record box rather than
copying the whole record. The pointer does not escape. Unknown, inline,
generic, foreign, and owning types keep the existing fallback.

The deterministic generated-IR fixture verifies one checked lookup, direct
field address and no whole-record load/store for the eligible projection;
the owning fallback keeps its aggregate load. The previous compiler fails
the direct-projection shape assertion. The runtime fixture checks both
native and clang, evaluation order with collection replacement, copying,
inline/temporary collections and narrow/float scalar types, and an invalid
high-bit index's unchanged panic. Full Linux suite: 267/267 native and
528/528 clang; eight focused memcheck cases pass across both backends.

Same pooled workload, 10 measured rotating runs + 2 warmups, checksummed
on two cores. Baseline already includes the experimental record-slot reuse.
Same released 2.5.4 stage-0 compiler, exact same other source/runtime;
native and portable LLVM O2, Rust 1.85.1 checked:

| CPU | Train native before / after | Train LLVM O2 before / after | Rust checked |
|---|---:|---:|---:|
| 0 | 71.47 / 72.31 | 45.39 / 45.81 | 35.54 |
| 8 | 73.81 / 73.01 | 45.99 / 46.14 | 36.48 |

No meaningful consistent runtime win despite fewer static whole-record
loads (46→43; exactly 14 checked lookup callsites before and after).
Keep experimental; further profiling targets the actual hot paths.
Raw receipts: `results/train-record-projection-prototype-cpu0.json`,
`results/train-record-projection-prototype-cpu8.json`.

Separate Callgrind 3.24.0 instruction profiling of that same paired cohort
was performed before attempting backend changes. The native baseline ran
947,619,135 instructions, of which `sorted_lookup` was 635,049,900
(67.02%) and `slot_for` was 156,388,080 (16.50%). Direct field projection
*increased* native instructions to 960,079,767; LLVM O2 produced exactly
248,947,559 instructions in both variants. The LLVM optimizer already
removed those redundant loads. The next native backend experiment targets
the repeated TLS-address materialization in the disassembly, not bounds
checks or the benchmark's lookup algorithm.

### Native local-exec TLS address folding

The native x86-64 experiment at `f5bd932607bd64a1c4c9b97e01464fb75574468a`
uses FS-relative, fixed-displacement scalar loads/stores for known TLS
addresses. Constant TLS GEPs remain pointers when passed or escaped:
the emitter materializes the same address, and aggregate/variable
addresses take the original path. No handle, index, bounds or overflow
check has been removed. The checked fixture covers signed displacement,
byte/word/dword/qword loads/stores, dynamic index, escaped pointers,
aggregate copies, and independent worker TLS. Both backends and all three
Valgrind detectors passed on the actual fixture (matching glibc symbols;
zero unsuppressed errors); 267 native and 528 clang regression cases passed.

Same pooled workload, same prototype frontend and runtime (before/after
emitted LLVM IR byte-identical), same Rust reference and unchanged expected
checksum, 10+2 rotated runs:

| CPU | Native baseline | Native TLS folding | Native speedup | LLVM O2 (unchanged) | Rust checked |
|---|---:|---:|---:|---:|---:|
| 0 | 76.10 ms | 70.86 ms | 1.07x | 49.20 ms | 37.95 ms |
| 8 | 70.90 ms | 66.82 ms | 1.06x | 45.87 ms | 35.81 ms |

Callgrind on the same exact native binaries reports 960,079,767 →
828,049,707 instructions (13.8% fewer); sorted_lookup 646,060,092 →
549,327,804, slot_for 157,838,520 → 134,141,784. The actual native
program improved, but still trails the checked Rust reference on this
workload. Raw results: `results/train-tls-native-prototype-cpu0.json`
and `results/train-tls-native-prototype-cpu8.json`.

The original eight benchmarks were run against the same before/after native
compilers on both cores. Native string-literal bulk improves 1.15–1.20x,
while the other medians range 0.969–1.049x; all expected outputs agree.
See `../../results/train-tls-native-paired-cpu0.json` and
`../../results/train-tls-native-paired-cpu8.json`. These remain experimental
until the integrated candidate has reproduced its compiler seed and full
release gates.

The checked scalar field-projection experiment (8eb9384) is retained in the separate experimental branch and receipts but intentionally **not included** in the integrated 2.5.6 candidate, because the timing benefit did not reproduce and native instruction count increased. Semantic regression fixtures remain.

For an exact same-cohort release/candidate comparison, the runner accepts
`--baseline-trainself`. Both compilers use the same sources, explicit
backend and optimization flags, and the same independently expected output.
It records each compiler and executable digest, individual rotating
samples, allocation results and (where GNU time is available) peak RSS.

```sh
python3 run.py --baseline-trainself /path/to/released/trainself \
  --trainself /path/to/candidate/trainself --typed-opt-flags --measure \
  --cpu 0 --runs 7 --warmups 2 --valgrind valgrind --output paired.json
```
