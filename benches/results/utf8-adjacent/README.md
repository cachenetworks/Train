# Experimental adjacent UTF-8 literal pushes

Baseline 2.5.8 candidate `129f9ec` (runtime-equivalent tested source
`2e233f7`) versus an isolated post-2.5.8 prototype compiler; not a release.
The existing `benches/utf8_bulk.train` fixture and expected checksum
297500000 were unchanged. The 500,000 outer and 30 inner iterations, each
containing three scalar pushes, account for 45 million checked appends.
The grouped IR emits one bounded immutable 9-byte copy per inner iteration
(15 million appends), checking the destination handle and available capacity.
It retains scalar calls for other receivers, nonliteral arguments, unsafe and
debug/generic/library contexts; a slow checked fallback grows the allocation.

The first grouping experiment using the existing general byte append is
**rejected**: it sped up native but slowed LLVM (CPU0 30.98 to 85.75 ms).
Both rejected receipts are retained. The final fast checked path copies
8-byte words plus an exact 4/2/1 tail, which LLVM specializes when inlined.
Native and LLVM improved in both 15-run, 3-warmup rotated CPU-pinned cohorts:

| CPU | Backend | Baseline median ms | Fast median ms | Speedup |
| --- | --- | ---: | ---: | ---: |
| 0 | native | 208.128 | 70.734 | 2.94x |
| 8 | native | 201.832 | 68.535 | 2.94x |
| 0 | clang -O2 | 31.614 | 16.410 | 1.93x |
| 8 | clang -O2 | 31.418 | 15.365 | 2.04x |

All checksum outputs matched; both backends reported zero live runtime values.
Prototype full suite: 283/283 native and 554/554 clang, including a user
method, independent receiver, dynamic argument, mutable borrow, embedded NUL,
Unicode boundaries and worker isolation. The new Linux guard-page harness
tests all 256 fast-path lengths plus fallback, exact content, and range/freed
handle panics. The runtime IR compiled for Linux, Windows x86-64, macOS
x86-64 and macOS arm64; non-Linux execution still awaits hosted CI.
Full speed and bootstrap verification is mandatory before production release.
