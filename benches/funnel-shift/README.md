# Native scalar funnel shifts and SHA rotation lowering

The native backend now implements the standard LLVM scalar i32/i64 fshl/fshr
intrinsics. Counts are reduced modulo the width by x86 integer shift semantics.
The same-operand form uses scalar ROL/ROR; distinct operands use SHLD/SHRD.
The explicit zero constant leaves the required first/second operand unchanged.
The compiler checks exact intrinsic name, type/count and non-variadic signature;
the existing checked-arithmetic overflow path still has its aggregate-only
lookahead. LLVM target uses its standard intrinsic lowering. There are no
new unchecked language operations.

The deterministic direct LLVM property fixture checked 800 values on each
backend against precomputed independent Python formulas, including maximal
values/counts, zero, width and wrap, constant and dynamic, same and unequal
operands. Actual native compiler SHA256
3a5e30ffac6def2714efd0a9c5bfd1ff4a10752f5215c88317f37b35c6f6ee24,
all 284 native compiler correctness cases passed. Portable SHA compression
uses the equivalent same-operand i32 fshr for the previous rotation triples.
Actual native-built project tool SHA256
a14154240582b1ebdcc0721f8dbf6c5b69c534447813547b81ea0980721c34b2,
both backends independently passed SHA-256 vectors and 13 padded exact
executable fingerprints plus helper tests; 14 actual incremental regressions
passed. Additional compiler bootstrap, LLVM suite and platform gates remain.

The equal padded-image probe, four hashes per sample, measured native
CPU0/8 270.74→241.33 / 270.78→247.08 ms; LLVM essentially unchanged
108.60→108.57 / 111.94→110.97 ms. Warm actual project checks improved in
all four tiny cohorts (native target 62.74→50.69 and 65.76→59.81 ms;
LLVM target 56.32→52.70 and 70.18→53.42). Private-body edit time also
improved compared to the previous graph cache (204.38→195.80,
235.71→211.08, 256.98→203.25, 218.59→214.09 ms) but baselines varied,
and uncached small edits are still faster. All samples retained.
