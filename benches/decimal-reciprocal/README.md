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

## Focused repeat and additive runtime trial

The previous Collatz loss did not repeat across 15 measured + 3 warmup
rotated runs on CPU0/8 (0.997× / 1.026×). Literal bulk was 0.980× /
0.949× on those cohorts. Exact compiled files had identical 81,976-byte
sizes. Disassembly showed identical normalized instruction sequences for
Collatz fn_steps and literal mt_3_byte, rt_sv_handle, rt_str_len,
rt_str_push_bytes and rt_str_push_value; runtime function addresses
shifted due to changed emitted decimal operations. This is evidence of
changed layout, not proof of a specific microarchitectural cause.

A separate same-source 2×2 experiment tested the original 2.5.9 compiler
or reciprocal compiler, each with original runtime or decimal-quotient
reuse runtime. 15 measured + 3 warmup rotated runs; every workload matched
its independent expected checksum.

| workload / CPU | original | runtime only | reciprocal only | both (ms) |
|---|---:|---:|---:|---:|
| Formatting / 0 | 132.734 | 96.432 | 95.509 | 90.661 |
| Formatting / 8 | 132.596 | 94.741 | 95.911 | 90.504 |
| Literal bulk / 0 | 9.335 | 9.455 | 9.327 | 9.592 |
| Literal bulk / 8 | 8.649 | 8.806 | 8.718 | 8.748 |

The combined variant showed formatting about 1.46× faster, roughly 5–6%
better than either alone; literal bulk at most about 2.7% slower in this
cohort. Literal timings are short and vary, so retain all samples and
recheck the integrated toolchain; make no claim of uniform speedup.
These are isolated experiments, not final integrated correctness checks.

Focused repeat reproduction: compile identical benches/collatz.train and
benches/literal_bulk.train with the baseline and reciprocal native compiler
to DIR/{collatz,literal_bulk}-{baseline,candidate}; run
`taskset -c 0 python benches/decimal-reciprocal/focused-repeat.py DIR`
and repeat on CPU8. For the 2×2 test compile benches/format_int.train and
benches/literal_bulk.train with each compiler/runtime pair, using --rt for
the original or quotient-reuse runtime, to DIR/{format_int,literal_bulk}-
{baseline,reciprocal}-{baseline,decimal}. Run additive-repeat.py DIR
on each pinned CPU. Scripts verify expected output and record binary hashes.
