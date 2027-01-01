# Train 2.5.11 local paired measurements

These measurements use exact 2.5.11 compiler/runtime/seed from 21ba6ea, with the subsequent Rust-reference test-only correction at 5571142e; installed compiler and tool binary SHA256 values match the original validation. Hosted release gates have not run for 2.5.11 yet.

## Runtime
Ten samples and one warm-up in each of two pinned CPU cohorts. All expected outputs matched. LLVM O2 beats Rust -O with overflow checks enabled on all eight original workloads in both cohorts (1.09–3.13x). Ordinary Rust was about 5% faster on Collatz in both cohorts; do not interpret the checked comparison as universal superiority. Native versus 2.5.10 was within approximately 2% on most cases; CPU8 literal 1.044x faster.

## Developer loop
On small (8 modules, 24 functions per module) and large (24 x 80) fixtures, opt-in check no-op and private-body edits improved in both CPU cohorts and both backends. Large edited checks: CPU0 native 436.9→368.4 ms, clang 450.8→378.0 ms; CPU8 native 461.8→370.7 ms, clang 443.2→383.2 ms. Small native test/build edit times improved in both cohorts; small clang cached no-op test was 490.6→522.4 ms in CPU0 and 516.8→518.2 ms in CPU8; cached build no-op 465.0→477.8 ms in CPU0 and 481.4→463.1 ms in CPU8; native build no-op CPU8 109.7→112.2 ms. Default uncached measurements were mixed (mostly within ±6%, small native private-body test CPU8 +9.5%). Native CPU8 frontend 4726.74→4529.67 ms and codegen 13194.96→12550.39 ms; clang CPU0 codegen 9821.93→9884.03 ms and CPU8 10263.68→10052.41 ms. Cache opt-in remains the default-off workflow; no independent full checked-module/object reuse claim.

## Application workloads (ms, median)
Initial three-sample CPU0 clang single-worker regression (41.75→46.27 ms) was not reproduced in either 10-sample repeat; retain all three receipts. The two independent 10-sample repeats:

| workload | native baseline→candidate CPU0 | clang baseline→candidate CPU0 | checked Rust CPU0 | native baseline→candidate CPU8 | clang baseline→candidate CPU8 | checked Rust CPU8 |
|---|---:|---:|---:|---:|---:|---:|
| JSON | 54.13→52.69 | 11.97→11.97 | 13.10 | 51.35→53.60 | 11.45→11.48 | 12.86 |
| stable record sort | 188.43→181.60 | 128.74→132.17 | 36.85 | 189.66→182.02 | 131.90→129.50 | 38.06 |
| sensor single worker | 75.94→74.12 | 41.33→41.09 | 43.14 | 73.44→73.07 | 41.15→40.43 | 41.82 |
| sensor four workers | 20.89→21.14 | 12.93→12.62 | 17.87 | 21.28→20.93 | 12.53→13.03 | 14.14 |

All checksums matched. Sorting still substantially trails checked Rust; no generalized performance claim. The raw JSON records compile/runtime and other available metrics separately. These paired local results, full local correctness and memory/race checks are not a substitute for the five exact hosted workflows and four platform package checks before release.
