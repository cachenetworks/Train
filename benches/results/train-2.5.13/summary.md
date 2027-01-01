# Train 2.5.13 paired performance results

Tested exact source 2.5.13 `ee099381edd3db420c7b8f21ca6674791e53c09b` and 2.5.12 `dc3e107a76cb00cf5419fda6a86e6ce8bb6a7420`. Both regenerated compilers and all four installed tool binary digests match the earlier exact correctness receipt. Debian clang 19.1.7 and Rust 1.101.0. Two independent CPU-pinned cohorts, balanced timing order; all executable checksums and runtime live-object checks passed. See unrounded JSON sample data; only the local checkout path within four codegen flag records was normalized for portability.

| Workload (median ms) | CPU0 baseline → candidate | CPU8 baseline → candidate |
|---|---:|---:|
| Read-only vector argument, native | 8.691 → 0.743 | 9.394 → 0.804 |
| Read-only vector argument, clang | 9.350 → 0.701 | 9.713 → 0.875 |
| Whole compiler frontend, native compiler | 5267.70 → 4094.02 | 5487.45 → 4768.87 |
| Whole compiler frontend, clang compiler | 3504.40 → 2668.27 | 3485.47 → 2751.03 |
| Whole compiler IR generation, native compiler | 13187.98 → 12216.21 | 13671.21 → 13660.30 |
| Whole compiler IR generation, clang compiler | 10862.71 → 9352.22 | 11906.98 → 10000.18 |
| Application sorting, native | 151.39 → 144.32 | 159.05 → 151.18 |
| Application sorting, clang | 110.45 → 100.30 | 111.22 → 105.79 |
| Application JSON, native | 49.51 → 48.68 | 57.75 → 55.36 |
| Application JSON, clang | 10.37 → 10.45 | 12.55 → 11.64 |
| Application 1 worker, native | 69.72 → 72.01 | 75.16 → 72.22 |
| Application 1 worker, clang | 38.95 → 38.50 | 40.06 → 39.43 |
| Application 4 workers, native | 22.31 → 21.44 | 20.62 → 20.71 |
| Application 4 workers, clang | 13.02 → 12.88 | 12.54 → 12.05 |

The synthetic vector case is 11.1–13.3× faster; it specifically exercises avoiding a repeated deep copy on immutable internal calls, not a general speed multiplier. Frontend latency improved about 13–24%; code generation ranged from nearly flat to 16% lower. Application sorting improved about 4.7–9.2% but checked Rust remains much faster on sorting (34–35 ms). Other application and native-original tests are mixed: original native ratios range 0.949–1.060x relative to .12, including minor losses, not universal improvements. No repeated major regression is evident. The controlled edited-test wall-clock median changes for native incremental were -6.5% and -7.35%, clang -8.13% and +0.15%, against A/A controls -2.48%/+0.80% and -3.63%/+1.69% respectively. Uncached results are mixed to improved; intervals and raw samples are in JSON.

LLVM -O2 checked Rust comparison: all eight original workloads beat checked Rust in both independent cohorts (1.16–3.15× CPU0, 1.18–3.12× CPU8). Ordinary unchecked Rust still beats Train on Collatz (98 vs 103 ms CPU0 and 97 vs 103 ms CPU8); neither safety contract nor all languages are interchangeable. No syntax or safety check was removed. Local gates are complete; exact hosted platform release checks remain required.
