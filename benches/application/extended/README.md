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
