# Native function alignment experiment — rejected

This prototype aligns every native function entry to 16 bytes, padding
outside the function's rehearsal. It is based on exact Train 2.5.10
2cc3e781c4d9f22149a01498becad7a6e321264b.

The actual compiler (SHA256
8c2ad43a796ec814179942d88cf33378b53be563ae4f95d4832a0a74dbbffcff)
passed all 284 native correctness cases. Both CPU-pinned benchmark cohorts
preserved every expected output. However, while Fibonacci and integer
formatting improved and the short literal workload improved roughly 3%,
Sieve and UTF-8 regressed materially on both cores. Several executable
sizes also increased by one page.

| Workload | CPU0 baseline/align speed | CPU8 baseline/align speed |
| --- | ---: | ---: |
| Fibonacci | 1.084× | 1.058× |
| Sieve | 0.913× | 0.898× |
| Collatz | 1.005× | 0.977× |
| Particles | 0.949× | 0.977× |
| Array bulk | 1.002× | 1.006× |
| Integer formatting | 1.090× | 1.060× |
| UTF-8 bulk | 0.927× | 0.910× |
| Literal bulk | 1.027× | 1.033× |

**Do not integrate this prototype.** It trades away larger workloads for
small or mixed wins. Keep the source and both complete measurement reports
for reproducibility; a blanket function alignment policy is not a universal
optimization on this runner. All safety checks remain mandatory.
