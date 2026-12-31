# Blood comparison

These independently implemented Blood 0.0.28 equivalents exercise the same fixed-size workloads and expected results as the existing Train/Rust comparisons. Build each source in a separate Blood package; the runner does that automatically.

Use the official [Blood v0.0.28 release](https://github.com/anomalyco/blood/releases/tag/v0.0.28), including its adjacent standard library store. Linux x86-64 archive SHA-256: `6722f48ec0407017595c0539682077132385607710f1657e3766884a6483365b`. Verify the published Train compiler distribution and Rust installation before running. For example:

```sh
python benches/run_blood.py \
  --blood /path/to/blood --trainself /path/to/trainself --train-version 2.5.4 \
  --rustc rustc --clang clang --verify-only --json-report verification.json
python benches/run_blood.py \
  --blood /path/to/blood --trainself /path/to/trainself --train-version 2.5.4 \
  --rustc rustc --clang clang --cpu 8 --warmups 2 --runs 20 \
  --rust-release --valgrind /usr/bin/valgrind --json-report comparison.json
```

Choose an allowed, otherwise idle CPU; don't run benchmarks alongside compiler builds. The actual benchmark processes run with the requested CPU affinity. Record compilers, exact flags, binary/source hashes, CPU model, raw measurements, compile elapsed time and artifact sizes. Blood uses checked release mode, opt 2, LTO disabled, generic CPU, offline package resolution, object cache disabled. Train 2.5.4 uses clang -O2 (legacy link flags); Rust checked uses -O plus overflow checks, and ordinary Rust is optional and explicitly distinguished. Different compilers and libraries can optimize the same observable workload differently; this is not a claim about language-wide performance.

Every executable is checked once before measurements and again on every warmup, measured and instrumented run. The rotation changes the starting compiler each round. Medians and nearest-rank p95 are reported for every profile, including losses; Train speedup >1 means Train is faster than that profile. The JSON includes every sample. GNU time peak resident memory and optional Valgrind Memcheck aggregate heap events come from separate untimed passes, not the timed runs. Valgrind heap counts measure intercepted allocator calls, not logical allocations inside custom arenas. Missing counters are explicit nulls; incomplete/error runs do not establish performance. Compiler build seconds are single-build observations, not cold-cache compilation guarantees. `--verify-only` makes no formal performance measurements.

Tests: `python -m unittest discover -s benches -p test_run_blood.py`.

## Released Train 2.5.4 baseline

The two checked-in receipts use the exact 2.5.4 Linux release compiler,
Blood v0.0.28, Rust 1.85.1 and clang 19.1.7 on AMD EPYC 9V45, with 10 rotating
measured runs + 2 warmups on each of CPU 0 and CPU 8. All 64 compiler/workload
rows (32 per core) matched the independently pinned outputs. Train O2 beat
Blood's O2 release profile in all eight workloads in both cohorts, with
median ratios 1.07–3.85× across the cohorts. The first cohort also includes
separate GNU time peak RSS and Valgrind-observed heap events (all measurements
available; no memcheck errors). The second cohort repeats timing and RSS;
heap counters are explicitly null because that pass was not requested.

Rust checked compilation was faster than Train on these fixtures, ordinary
Rust won Collatz, and Blood's allocation behavior on the fixed-array workload
was better (0 intercepted allocator calls vs Train's ~30,000). The comparison
is workload- and configuration-specific; no claim of identical language-wide
safety or superiority. Local install/temp paths in receipts are normalized,
while command flags, source/executable hashes and all numeric measurements
are preserved.

`python benches/blood/check_safety.py /path/to/blood` independently confirms
that the exact pinned release/O2/LTO-off configuration traps on live unsigned
integer overflow and an out-of-bounds fixed-array index (exit status 101).
Both probes passed; this confirms these two runtime checks, not completeness
of the Blood ownership or concurrency model.
