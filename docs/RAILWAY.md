# Railway standard library

Railway is a separate library written in Train, not part of the compiler
binary. It is a directory of `.carriage` files plus a manifest, found by
`trainc` at compile time. Board a module with its full name and call it through
the last segment:

```train
board railway.math;

depart {
    say(math.gcd(84, 36));
}
```

`railway.*` names are reserved: a project file cannot replace a Railway
module, and boarding a module the Railway directory does not contain is error
T0032. The repository copy lives in [`railway/`](../railway/); the module set is
whatever `.carriage` files that directory holds (`railway.a.b` is
`a/b.carriage`), with nothing listed inside the compiler.

## Where the compiler finds Railway

Searched in this order; the first hit is used and later places are not tried:

1. `--railway <dir>` (`trainc` and every `train` subcommand that compiles or checks).
2. The `TRAIN_RAILWAY` environment variable.
3. `railway/` next to the `trainc` executable, then `../lib/train/railway`
   relative to it (the layout of release archives and Junction toolchains).
4. Development builds: the repository's `railway/` directory, located from the
   compiler's source tree, used only if it exists on disk when the compiler runs.

A directory named by the flag or variable that does not exist is an error
(`T0089`), never silently skipped. If nothing is found and a program boards
`railway.*`, `T0089` explains the three ways to supply one. The core library
(`core/`, the prelude) is found the same way with `--core`, `TRAIN_CORE`,
`core/` and `../lib/train/core`. The language server has no flags; it uses the
environment variable and the other places.

Because Railway is read at run time, editing a `.carriage` file under the
directory (or adding a new one) takes effect on the next compile with the same
`trainc` binary. The `modified_railway_is_picked_up_without_rebuilding` test
does exactly this.

## Manifest and version compatibility

`railway/railway.toml` (and `core/core.toml`) is a flat file of quoted strings:

```text
name = "railway"
version = "2.0.0"
compiler = "2"
```

`compiler` lists comma-separated version prefixes: `1` matches every `1.x.y`,
`1.2` matches `1.2.x`. The compiler rejects a library whose list does not match
its own version, with `T0089` naming both versions (for example "Railway 7.1.0
supports trainc 6 or 7, but this is trainc 2.0.0"). A missing, unreadable or
malformed manifest, or a `name` that is not `railway` / `core`, is also `T0089`.
No other compatibility checks are made: a library that passes the manifest
check but uses features the compiler lacks fails with ordinary diagnostics that
show the real file path.

## Minimal mode

`--no-railway` makes every `board railway.*` an error (`T0089`, "Railway is
disabled"). Railway is then never searched for, so programs that do not board it
compile and run exactly as before. The core library is still loaded: its prelude
declares `Option` and `Result`, which the type checker needs for `?` and
which built-in features rely on.

`--no-core` (`trainc` and `trainself`) leaves the core library out as well: it
is not searched for and its manifest is not checked, so `--core` and
`TRAIN_CORE` have no effect. `Option` and `Result` are then not declared, and a
use of either name in a carriage that does not declare its own is `T0091`
([specification 9.6](SPECIFICATION.md#96-compiling-without-the-core-prelude)).
The two switches are independent.

## Replacing Railway

Copy `railway/` somewhere, change it, and pass `--railway <copy>` (or set
`TRAIN_RAILWAY`). Keep a `railway.toml` whose `compiler` matches your trainc.
A replacement may omit modules: only the ones a program boards are read.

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

Lengths, widths and positions count UTF-8 bytes, like `String.len()` and
`String.slice()`.

| Function | Result |
|----------|--------|
| `is_empty(s: String) -> bool` | Whether `s` has length 0 |
| `repeat(s: String, n: u64) -> String` | `s` repeated `n` times |
| `pad_left(s: String, width: u64, fill: char) -> String` | `fill` before `s` until at least `width` bytes |
| `pad_right(s: String, width: u64, fill: char) -> String` | `fill` after `s` until at least `width` bytes |
| `join(parts: Vec<String>, sep: String) -> String` | Parts separated by `sep` |
| `find(s, part) -> Option<u64>`, `find_from(s, part, from: u64)` | Where `part` first stands (at `from` or later) |
| `contains(s, part)`, `starts_with(s, part)`, `ends_with(s, part)` | `bool` |
| `split(s: String, sep: String) -> Vec<String>` | The texts between the separators; an empty `sep` splits nothing |
| `lines(s: String) -> Vec<String>` | Lines without `\n` or `\r\n` |
| `replace(s, part, with) -> String` | Every occurrence replaced, left to right |
| `trim(s: String) -> String` | Without ASCII white space at the ends |
| `chars(s: String) -> Vec<char>`, `from_chars(cs) -> String` | Unicode scalar values and back |
| `char_count(s: String) -> u64` | Number of characters |
| `reverse(s: String) -> String` | Characters in reverse order |
| `lower_ascii(s)`, `upper_ascii(s)` | Changes `A`-`Z` / `a`-`z` only |
| `from_i64(x: i64) -> String` | Decimal text of `x` |
| `to_i64(s: String) -> Option<i64>` | Decimal digits after an optional sign; `None` for anything else or out of range |

Characters are Unicode scalar values. Case mapping beyond ASCII, normalisation
and grapheme clusters are not provided.

## `railway.vec`

Functions over `Vec<i64>`. Vectors are values, so arguments are never changed.

| Function | Result |
|----------|--------|
| `sum`, `product` | Total (0 / 1 for an empty vector) |
| `min`, `max` | `Option<i64>`; `None` for an empty vector |
| `contains(v, value) -> bool` | Whether any element equals `value` |
| `index_of(v, value) -> Option<u64>` | Position of the first match |
| `reverse(v) -> Vec<i64>` | Elements in reverse order |
| `sorted(v) -> Vec<i64>` | Ascending order (`railway.order`) |
| `filled(n: u64, value: i64) -> Vec<i64>` | `n` copies of `value` |
| `range(start: i64, end: i64) -> Vec<i64>` | `start` up to but not including `end` |

## `railway.map`

`Map<K, V>` is a hash map whose keys implement `hash.Key`.

```train
board railway.map;

depart {
    let mut ages: map.Map<String, u32> = map.new();
    ages.insert(String.from("Ada"), 36);
    say(ages.get_or(String.from("Ada"), 0));
}
```

| Function or method | Result |
|--------------------|--------|
| `map.new()` | An empty map |
| `insert(key, value) -> Option<V>` | The value `key` had before |
| `get(key) -> Option<V>`, `get_or(key, other) -> V` | The value of `key` |
| `contains(key) -> bool` | Whether `key` is present |
| `remove(key) -> Option<V>` | The value removed |
| `len()`, `is_empty()`, `clear()` | |
| `keys() -> Vec<K>`, `values() -> Vec<V>`, `key_at(i)`, `value_at(i)` | Entries by position |

Entries keep the order they were inserted in until one is removed: the last
entry then takes the removed one's place. Hashing uses no secret seed, so an
attacker who chooses the keys can make operations slow.

## `railway.set`

`Set<T>`, with the same key types: `set.new()`, `insert(v) -> bool` (whether it
was new), `remove(v) -> bool`, `contains`, `len`, `is_empty`, `clear`, `at(i)`,
`values() -> Vec<T>`, `union`, `intersection`, `difference` and `is_subset`.

## `railway.deque`

`Deque<T>`, a double-ended queue in a ring buffer: `deque.new()`, `push_back`,
`push_front`, `pop_front`, `pop_back`, `front`, `back` and `get(i)` (each an
`Option<T>`), `len`, `is_empty` and `clear`. `push_back` with `pop_front` is a
first-in, first-out queue.

## `railway.hash`

The trait `Key` (`hash(&self) -> u64` and `same(&self, other: Self) -> bool`),
implemented for `String`, `char`, `bool`, `u8` to `u64`, `i32` and `i64`. For a
type of your own, write `impl hash.Key for Name`; `mix(x: u64)`, `join(h, next)`
and `of_string(s)` help to build the hash. Every run of a program has its own hashes, so that nobody
can prepare keys that collide: do not store a hash or send one. A `hash` of your own is
protected when it goes through these functions. The hash is not cryptographic.

## `railway.order`

The trait `Order` (`before(&self, other: Self) -> bool`), implemented for the
integer types, `char` and `String` (by bytes).

| Function | Result |
|----------|--------|
| `sorted(v: Vec<T>) -> Vec<T>` | In order; a stable merge sort |
| `is_sorted(v) -> bool` | |
| `least(v)`, `greatest(v)` | `Option<T>`, the first such value |
| `position(v, value) -> u64` | Where `value` belongs in the sorted `v` |

## `railway.random`

`random.seeded(seed: u64) -> Random` gives repeatable numbers, the same on every
platform: `next()`, `below(n)`, `between(low, high)`, `unit()` (an `f64`),
`flip()` and `order(n)` (a shuffled `0..n`). **Not for secrets, tokens or keys**:
the numbers can be predicted. Use the Depot package `random` for those.

## Limits

Railway holds what needs nothing from the operating system. Files, environment,
arguments, time, processes, sockets, HTTPS and JSON are packages on the Depot
([FREIGHT](FREIGHT.md)). See [KNOWN_ISSUES](../KNOWN_ISSUES.md).
