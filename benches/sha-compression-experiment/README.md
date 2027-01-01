# Portable SHA-256 compression experiments

The full unroll prototype compiles and passes the independent SHA-256 vectors,
all exact running-image fingerprint/padding tests under both backends, and
all 14 incremental tests. Native-built project tool SHA256
5f26809aba4b96937b5d5d6cfbe087c05a47c4f380d0e2f313a505c79624a151.

It is **rejected**: four successive hashes of each exact running, equally
padded 8 MiB executable yield the independent Python SHA-256 digest, but the
native variant is far slower (CPU0 258.77→591.44 ms; CPU8 260.79→581.14 ms).
LLVM improves (110.76→65.66, 111.23→67.84), but project tools built with the
native backend take roughly twice as long on warm cached checks. Do not
integrate full unrolling as a universal optimization.

The grouped-round alternative retains the original bounded 64-word message
schedule, unrolls only groups of rounds, and uses equivalent boolean
identities for Ch/Maj. It produced independently verified image hashes in
the equal 8 MiB probe. The same cohort also measured a separate native funnel
shift implementation which lowered portable SHA rotations to ROR.

| Variant | Native CPU0 / CPU8 ms | LLVM CPU0 / CPU8 ms |
|---|---:|---:|
| Baseline | 270.74 / 270.78 | 108.60 / 111.94 |
| Group 1 | 276.68 / 301.67 | 117.87 / 113.75 |
| Group 4 | 234.12 / 245.10 | 98.23 / 100.17 |
| Group 8 | 241.55 / 229.81 | 95.84 / 100.53 |
| Group 16 | 230.35 / 247.31 | 96.91 / 98.88 |
| Funnel shift | 241.33 / 247.08 | 108.57 / 110.97 |

Group 8 merits further work: the gain appears across both native and LLVM
probes, although the best group varies by CPU. These experiments have not
completed the full compiler/cache safety gates for the grouped variants.
Retain every code generator, independent input hash and raw measurement,
rather than claiming that an isolated throughput result is a release win.

Probe reproduction: generate a selected fs.ll from the exact baseline
runtime using generate_round_group.py, compile hash-throughput.train with the
same baseline compiler and each fs.ll plus the normal fs_unix.ll/io.ll/cli.ll
runtime links, then run benchmark_sha.py on the executable directory. It
pads each executable to 8 MiB, checks its own digest against Python after
every sample, rotates order, and records the independent expected digests.
