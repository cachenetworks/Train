# testing 0.1.0

Repeatable integer property tests for Train 2.5.13, alongside built-in
`train test` tickets. Returns structured counterexamples instead of panicking
when a predicate returns false. No extra system or Depot dependencies.

After installing from the Depot (`train add testing@0.1.0`), use:

```train
board testing;

depart {
    match testing.check_range(String.from("square is nonnegative"), 42, -10000, 10000, 100, |x| x * x >= 0) {
        Result.Ok(r) => {
            assert(r.passed());
            assert(r.checked == 100);
            say("property passed");
        }
        Result.Err(e) => { say(e); assert(false); }
    }
}
```

## API

- `check_values(label: String, values: Vec<i64>, predicate: fn(i64) -> bool) -> Result<Report, String>`:
  visits explicit inputs in order, stops at the first false return.
- `check_range(label: String, seed: u64, low: i64, high: i64, cases: u64, predicate: fn(i64) -> bool) -> Result<Report, String>`:
  visits the lower bound first, upper bound second, zero third if in range,
  otherwise a seeded sample third, then seeded samples (with replacement)
  from inclusive bounds using the built-in Railway generator. A one-case check
  visits only the lower bound. The fixed seed, inputs, compiler and deterministic
  predicate reproduce the test. No secret or nondeterministic randomness.
- `Report.label`, `Report.checked` (number attempted, including failing case),
  `Report.seed` (Some(seed) for ranges, None for explicit vectors),
  `Report.failure` (None on success; Some(Failure) on first false, retaining
  `value: i64` and zero-based `index: u64`).
- `Report.passed()` converts the report to a boolean assertion.

A false predicate is a successful execution with a failing report, not
`Result.Err`; callers must check the report. Errors are `invalid_label`
(empty, longer than 128 UTF-8 bytes, or containing ASCII control bytes),
`invalid_case_count` (0 or above 100,000 inputs), and `invalid_range`
(low > high or bounds outside ±1,000,000,000). These limits avoid overflowing
the generator. The explicit-vector version accepts the entire i64 domain.
Labels are data, not a terminal/log sanitization guarantee.

This deliberately does not shrink inputs, catch predicate panics, enforce
execution time, or replace the ticket runner; predicates must be safe for their
input domain and repeatable. Use the returned counterexample in a regression
ticket; sampling cannot prove all inputs correct.

Run `train test --backend native` and `train test --backend clang` in the
package directory. For local development publish with
`train publish --local --backend native`, then run the independent consumer.
Tested on Linux using released Train 2.5.13; other platforms not yet verified.
