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
