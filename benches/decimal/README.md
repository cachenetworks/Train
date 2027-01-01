# Experimental reuse of decimal quotients

Not released. In the native backend the existing base-10,000 writer computed
a quotient and remainder with two divisions. A positive constant divisor and
nonpositive signed magnitude imply that the quotient times the divisor is
within signed range; subtract to recover the remainder. The two unsigned
base-100 divisions similarly leave a bounded remainder. No ownership, width,
capacity, or bounds assumptions are changed. Independent of the UTF-8 patch.

An isolated runtime-only trial based on corrected staged 2.5.8
(ada0989b689323fdb9522f5c5f5d7b214deec67c), using the identical native-built
compiler 2014c114b0f5795640af053c213571bce46713b37aeac44a2b96b04aa26c7d0e,
and Debian clang 19.1.7 -O2, ran 15 measured + 3 warmup rotated samples
on each pinned CPU. All outputs were exactly 173388885.

| pinned CPU | native before / after | clang before / after |
| --- | ---: | ---: |
| 0 | 135.142 / 100.649 ms | 49.535 / 47.432 ms |
| 8 | 128.731 / 96.711 ms | 46.386 / 45.601 ms |

Native improved about 1.33x–1.34x; low-single-digit clang differences are
not a strong performance claim. The direct C harness passed 100,000 random
magnitudes, decimal boundaries, minimum/maximum signed input and exact
write canaries. The isolated executable had three fewer division
instructions. Stored receipts are raw measurements of the runtime-only
trial, not the integrated 2.5.9 + decimal staging branch.

Reproduce with the same compiler and two runtime directories via
compare_decimal.py --compiler TRAINSELF --baseline-rt DIR --candidate-rt DIR
--report REPORT. Pin each CPU separately. Compile decimal-check.c with
clang -O2 and the runtime .ll files (rt, arith, mem, exit, io, cli, fs,
fs_unix, platform_unix) plus -pthread -lm and run its executable.
Repeat all correctness, memory and platform gates on an integrated version.
