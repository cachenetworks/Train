# Bounded early rejection of stale import graph hints

Independent prototype based on Train 2.5.10 exact source 2cc3e781. The graph
hint schema now records the freshly read source size and a bounded weighted
checksum (all bytes of small sources, at most 2048 evenly spaced samples plus
the last byte in larger files). The resolver can reject a stale hint before
walking all remaining imports. A matching hint is never sufficient for reuse:
the existing full fresh cryptographic source/dependency/edge fingerprint is
still required. Any mismatch falls back to the existing ordinary parser.
The hint version/key is separate from old records.

The native-built actual project tool SHA256
1c01ec23940d33cce861ae196d8d85b056775bb5f0774672240551b14fbd5d74
passed all 14 integration regressions. Tests also forge valid-envelope matching
quick stamps for changed source; stale positive check results are not reused.
Malformed paths/counts/edges, valid-checksum duplicate graph edges, symlinks,
and exact diagnostics are retained. This is experimental; timing and full
compiler/hosted release validation must precede integration.

## First timed cohorts (isolated, exact outputs)

Three measured/one warmup on each pinned CPU, rotating four variants; release
profile, unchanged 48x12 module fixture. Compared to the already verified
2.5.10 original graph cache, not uncached 2.5.9.

| Target/core | Warm check before/after | Private body check before/after |
|---|---:|---:|
| Native CPU0 | 61.59 / 53.45 ms | 209.08 / 204.85 ms |
| Native CPU8 | 56.71 / 64.16 ms | 206.67 / 197.84 ms |
| LLVM CPU0 | 58.70 / 56.34 ms | 201.18 / 199.31 ms |
| LLVM CPU8 | 56.18 / 56.07 ms | 202.69 / 201.44 ms |

Only a modest private-edit improvement, no consistent no-op improvement.
The repeated uncached baseline private-edit check is still around 140–175 ms.
This is not enough to claim the edit overhead is resolved. Keep the results
and do not integrate solely for a small/noisy gain.
