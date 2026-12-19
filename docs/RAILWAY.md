# Railway standard library

Railway ships inside the compiler. Board a module with its full name and call
it through the last segment:

```train
board railway.math;

depart {
    say(math.gcd(84, 36));
}
```

`railway.*` names are reserved: a project file cannot replace a Railway
module, and boarding an unknown one is error T0032. The sources live in
[`crates/locomotive/railway/`](../crates/locomotive/railway/) and are written
in Train.

Integer functions use Train's checked arithmetic, so overflow stops the
program the same way it does in user code.

## `railway.math`

| Function | Result |
|----------|--------|
| `abs(x: i64) -> i64` | Absolute value |
| `min(a: i64, b: i64) -> i64`, `max(...)` | Smaller / larger value |
| `clamp(x: i64, lo: i64, hi: i64) -> i64` | `x` limited to `lo..=hi`; stops if `lo > hi` |
| `is_even(x: i64) -> bool` | Whether `x` is divisible by 2 |
| `gcd(a: i64, b: i64) -> i64` | Greatest common divisor, non-negative; `gcd(0, 0) == 0` |
| `lcm(a: i64, b: i64) -> i64` | Least common multiple, non-negative; 0 if either is 0 |
| `pow(base: i64, exp: u32) -> i64` | `base` to the power `exp` |
| `isqrt(n: u64) -> u64` | Largest `r` with `r * r <= n` |
| `fabs`, `fmin`, `fmax` on `f64` | Floating-point absolute value, minimum, maximum |

## `railway.text`

Lengths and widths count UTF-8 bytes, like `String.len()`.

| Function | Result |
|----------|--------|
| `is_empty(s: String) -> bool` | Whether `s` has length 0 |
| `repeat(s: String, n: u64) -> String` | `s` repeated `n` times |
| `pad_left(s: String, width: u64, fill: char) -> String` | `fill` before `s` until at least `width` bytes |
| `pad_right(s: String, width: u64, fill: char) -> String` | `fill` after `s` until at least `width` bytes |
| `join(parts: Vec<String>, sep: String) -> String` | Parts separated by `sep` |
| `from_i64(x: i64) -> String` | Decimal text of `x` |

## `railway.vec`

Functions over `Vec<i64>`. Vectors are values, so arguments are never changed.

| Function | Result |
|----------|--------|
| `sum`, `product` | Total (0 / 1 for an empty vector) |
| `min`, `max` | `Option<i64>`; `None` for an empty vector |
| `contains(v, value) -> bool` | Whether any element equals `value` |
| `index_of(v, value) -> Option<u64>` | Position of the first match |
| `reverse(v) -> Vec<i64>` | Elements in reverse order |
| `sorted(v) -> Vec<i64>` | Ascending order (insertion sort, O(n²)) |
| `filled(n: u64, value: i64) -> Vec<i64>` | `n` copies of `value` |
| `range(start: i64, end: i64) -> Vec<i64>` | `start` up to but not including `end` |

## Limits

Railway can only offer what the language supports today. There is no
generic `Vec<T>` helper, because Train has no comparison or arithmetic traits
for bounds. There is no I/O beyond `say`, no string search, and no
character-level text API, because `String` cannot be iterated or indexed by
character. See [KNOWN_ISSUES](../KNOWN_ISSUES.md).
