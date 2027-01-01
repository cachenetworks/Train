# Grouped SHA rounds with native funnel rotation

Combine the original bounded schedule, the verified scalar funnel shift
lowering, and groups of 4/8/16 rounds with equivalent Ch/Maj identities.
The full 64-round unroll was rejected; the smaller groups avoid that
native register-pressure regression.

Direct probes hash each exact running, equally padded 8 MiB ELF four
times per run, verify the independent Python SHA-256 on every sample, and
rotate the six variants. All checks matched.

| Variant | Native CPU0 / CPU8 ms | LLVM CPU0 / CPU8 ms |
|---|---:|---:|
| Original | 265.71 / 267.59 | 111.66 / 109.75 |
| Group 8 without funnel | 231.38 / 231.42 | 100.73 / 100.59 |
| Funnel without group | 240.72 / 241.73 | 120.68 / 115.24 |
| Funnel group 4 | 192.15 / 189.32 | 103.27 / 101.81 |
| Funnel group 8 | 179.88 / 184.55 | 100.72 / 103.79 |
| Funnel group 16 | 184.53 / 177.50 | 102.44 / 99.84 |

Select group 8 provisionally: it is 1.45–1.48× faster in the native direct
hash probe and modestly faster in both LLVM cohorts, with less code growth
than 16. Direct throughput is not an end-to-end developer latency result.
Run the full independent SHA and image fingerprint checks, actual incremental
tests and project timing before integration; this branch is not a release.
