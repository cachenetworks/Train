# Experimental native constant decimal division

Not a released feature or performance claim. The Linux x86-64 backend
recognizes only full i64 unsigned quotient/remainder of positive constants
10, 100, and 10000, and signed quotient/remainder of 10 and 10000. All other
division operations and all checked surrounding arithmetic are unchanged.

For d in {10, 10000}, let w = 64+s and M = ceil(2^w/d).
For the chosen (M,s) pairs and all permitted input magnitudes n,
0 <= M*d-2^w < d and n*(M*d-2^w) < 2^w. Thus
floor(n*M/2^w)=floor(n/d), as the error is less than 1/d.
For signed positive division apply the same argument over n<=2^63.
The signed multipliers are positive and odd, so a negative nonzero
operand's product is never divisible by 2^w (w>63); arithmetic
floor differs from truncation by one and subtracting its sign mask
corrects it. Remainder is original - quotient*divisor, which fits.
For unsigned 100 use M=floor(2^64/100); the high product underestimates
by at most one, and remainder >=100 determines one correction.

No method changes the language's integer overflow/division diagnostics;
the emitted operations are on the backend's already-authored valid
positive-constant LLVM division instructions. Only reserved scratch
registers are used. The direct .ll fixture exercises the emitter (not
merely the source compiler's checked arithmetic helper), with independent
quotient/remainder identities over extrema, dense edge values and
100,000 deterministic pseudorandom loop iterations. The initial native
compiler built the ordinary Train and direct IR-linked fixtures correctly,
and the direct-fixture executable had 56 vs 18 division instructions
using the same objdump count. The modified compiler rebuilt itself to
identical native bytes in generations 2 and 3. Integrated timing and full
suite/seed verification are still required before release.

To test an installed native compiler:
  trainself --backend native tests/run-pass/native_decimal_div.train -o property
  ./property
  trainself --backend native benches/decimal-reciprocal/native_decimal_direct.train --link benches/decimal-reciprocal/native_decimal_direct.ll -o direct
  ./direct

## Initial measured performance (not integrated)

Both 10+2 warmup paired native benchmark cohorts used the identical
eight checked source workloads of staged 2.5.9. The new compiler
was built by its own modified native backend, with two identical
generations. Formatting improved 1.393× on CPU0 and 1.364× on CPU8.
Other native results on CPU0 ranged 0.913×–1.069× (Collatz 0.913×,
literal bulk 0.923×), and CPU8 ranged 0.973×–1.017×. The large CPU0
losses did not repeat on CPU8; focused repeat and code layout inspection
remain required. Same-source compiler IR generation had identical emitted
IR with mixed timing: CPU0 13008.94→12586.87 ms; CPU8
12534.86→12877.97 ms. These are not a compiler-wide speed claim.
