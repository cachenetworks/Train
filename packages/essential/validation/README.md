# validation 0.1.0

Explicit, pure Train input validation for application forms and data. No
network, regex, external libraries or unsafe code. Tested on Train 2.5.13.

Install when the package is available in your Depot:
`train add validation@0.1.0`. For local development, publish this source
directory with `train publish --local` and add the same dependency to a
separate project.

Each check returns `Option<String>`: `None` on success, `Some(code)` on
failure. Codes are stable identifiers and never contain input values.

```train
board validation;

depart {
    let mut problems = validation.errors();
    assert(problems.record(String.from("profile.name"), validation.scalars_between(String.from("Ada"), 1, 80)));
    assert(problems.record(String.from("age"), validation.int_between(200, 0, 130)));
    assert(problems.record(String.from("profile.email"), validation.email(String.from("not-an-email"))));
    assert(!problems.is_valid());
    assert(!problems.truncated());
    assert(problems.len() == 2);
    let mut i: u64 = 0;
    while i < problems.len() {
        match problems.at(i) {
            Option.Some(problem) => { say(problem.field); say(problem.code); },
            Option.None => assert(false),
        }
        i += 1;
    }
}
```

Expected output:

```text
age
out_of_range
profile.email
invalid_email
```

## Validators

- `bytes_between(value: String, min: u64, max: u64)`: inclusive UTF-8 byte
  count. Returns `too_short`, `too_long`, or `invalid_range`.
- `scalars_between(value: String, min: u64, max: u64)`: inclusive Unicode
  scalar count for valid Train strings (not grapheme clusters). Combining
  marks count separately, no normalization. Input >1 MiB returns
  `input_limit` before scanning. Other codes as for byte count.
- `int_between(value: i64, min: i64, max: i64)` and
  `uint_between(value: u64, min: u64, max: u64)`: inclusive range, no parsing
  or arithmetic. Returns `out_of_range` or `invalid_range`.
- `identifier(value: String)`: ASCII `[A-Za-z_][A-Za-z0-9_]*`, at most 128
  bytes; returns `invalid_identifier`. Does not check reserved words.
- `email(value: String)`: conservative ASCII syntax screen, not full RFC
  email validation. Total 5–254 bytes, nonempty local part up to 64 bytes,
  only letters, digits, underscore, plus, percent, hyphen and nonconsecutive
  dots (no leading or trailing dot). A single @ precedes a domain with at
  least two labels, each 1–63 ASCII alphanumeric or hyphen bytes; labels
  cannot start/end with a hyphen. No whitespace, quoted local parts, domain
  literals, Unicode addresses, IDNA processing or normalization.
  Numeric domain labels are allowed as syntax, not evidence of validity.
  Returns `invalid_email`. Does not check DNS, mailbox existence, ownership,
  deliverability, abuse, or security. Use a confirmation flow where needed.

## Error collection

`validation.errors()` creates an empty collector. `record(field, issue)`
accepts any validator result, including custom codes. It returns true if the
check passed or the issue was retained; observe `is_valid()` to decide if
validation passed. The collector stores the first 64 issues, in record order.
Field names are dotted ASCII identifiers, total 1–128 bytes; custom issue
codes follow the same path grammar up to 64 bytes. Invalid or overflowing
error metadata is not retained: record returns false and sets the sticky
`truncated()` flag. A truncated collector is always invalid even when no
errors could be stored. No raw input values are retained. `at(index)` safely
returns an optional owned `FieldError` (field and code); `len()` is retained
error count, not total attempts.

These checks are application-validation primitives, not sanitizers or
authentication/authorization controls. Use contextual encoding and parameter
binding for external systems. Keep field names/code application-controlled.
