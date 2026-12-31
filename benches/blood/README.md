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
