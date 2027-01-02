# Language basics

Variables, types, arithmetic, text, functions and control flow.

Short examples leave out the `depart { }` around them. To try one in the
[playground](https://trainlang.xyz/#yard), press **Run** beside it on
[the website](https://trainlang.xyz/docs/guide/basics.html), or put it inside a
`depart` block yourself. An example that starts with `// error:` shows something
the compiler refuses, and `// panics` something that stops the program.

## A program

```train
// A line comment.
/* A block comment. /* They nest. */ */

depart {
    let name = "Ada";
    say("Hello, {name}!");
}
```

```text
Hello, Ada!
```

A program has exactly one `depart` block. Statements end with `;`, and blocks
use `{ }`. When `depart` ends, the program ends with exit status 0. `return;`
leaves it early.

## Variables

```train
let speed = 80;            // cannot change
let mut distance = 0;      // can change
distance += speed;
let limit: u8 = 200;       // with a type
say("{distance} of {limit}");
```

```text
80 of 200
```

A variable always has a value. Without `mut` it keeps that value:

```train
// error: T0022
let speed = 80;
speed = 90;
```

A second `let` with the same name makes a new variable that hides the first one.
It may have another type.

## Types

| Type | Values |
|---|---|
| `i8` `i16` `i32` `i64` | Whole numbers with a sign |
| `u8` `u16` `u32` `u64` | Whole numbers from 0 up |
| `f32` `f64` | Floating-point numbers |
| `bool` | `true` and `false` |
| `char` | One Unicode character: `'a'`, `'\n'`, `'\u{1F682}'` |
| `str` | Text written in the source: `"hello"` |
| `String` | Text made while the program runs |
| `()` | No value |

A whole number is an `i64` unless something else decides its type, and a number
with a point is an `f64`. `_` can separate digits: `1_000_000`.

Your own types are on the page [Structs and enums](structs-enums.md), and lists
and maps on [Collections](collections.md).

### Converting numbers

Train never converts a number silently. Use `as`:

```train
let small: u8 = 200;
let big = small as i64 * 2;
let half = big as f64 / 3.0;
say(big);
say(half as i64);          // cuts off the fraction
say('A' as u32);
let code: u8 = 66;
say(code as char);
```

```text
400
133
65
B
```

If the value does not fit, the program stops instead of giving a wrong number:

```train
// panics
let n: i64 = 300;
say(n as u8);
```

## Arithmetic

`+ - * / %` work on two values of the same type. Division of whole numbers cuts
off the fraction, and `%` is the remainder.

Every result is checked. Going past the end of a type, or dividing by zero,
stops the program with a message and exit status 101. This is the same in debug
and release builds.

```train
// panics
let mut n: u8 = 255;
n += 1;
```

```text
train: panic: attempt to add with overflow
```

Floating-point numbers follow IEEE 754 instead: they give infinity or NaN and
never stop the program.

Comparisons are `== != < <= > >=`, and logic is `&& || !`. `a < b < c` is an
error; write `a < b && b < c`.

## Text

Put a value in text with `{ }`. Any expression works. Write `{{` and `}}` for
the braces themselves.

```train
let wagons = 12;
say("{wagons} wagons, {wagons * 4} axles");
say("a brace: {{");
```

```text
12 wagons, 48 axles
a brace: {
```

`"..."` is a `str`, which never changes. A `String` can grow, and most functions
take one. `String.from` makes a `String` from a `str`:

```train
let mut line = String.from("all");
line.push(' ');
line.push_str("aboard");
say(line);
say(line.len());

let count = 3;
let report: String = "{count} trains";   // text with values, kept as a String
say(report);
```

```text
all aboard
10
3 trains
```

`len()` counts bytes, and a letter such as `é` takes more than one.
[Collections](collections.md#text) shows how to split, search and trim text.

## Functions

```train
fn area(width: i64, height: i64) -> i64 {
    width * height
}

fn greet(name: str) {
    say("Hello, {name}!");
}

depart {
    greet("Grace");
    say(area(3, 4));
}
```

```text
Hello, Grace!
12
```

- Every parameter has a type. `-> i64` is the type of the result.
- The last expression, without a `;`, is the result. `return x;` also works and
  can leave early.
- Functions can be written in any order and can call themselves.
- A parameter cannot change unless it is written `mut name: T`. The caller's
  value stays as it was either way.

## Decisions

```train
let speed = 95;

if speed > 120 {
    say("too fast");
} else if speed > 80 {
    say("fast");
} else {
    say("fine");
}

let word = if speed > 100 { "over" } else { "under" };
say(word);
```

```text
fast
under
```

The condition must be a `bool`; `if count` is an error, and `if count != 0` is
right. `if` gives a value when both branches do.

`match` compares a value with several patterns. It must cover every case, and `_`
covers the rest:

```train
fn name(day: i64) -> str {
    match day {
        6 => "Saturday",
        7 => "Sunday",
        _ => "a weekday",
    }
}

depart { say(name(7)); }
```

```text
Sunday
```

`match` is most useful with [enums](structs-enums.md#enums).

## Loops

```train
for i in 0..3 { say(i); }          // 0, 1, 2
for i in 1..=3 { say(i * 10); }    // 10, 20, 30

let mut left = 3;
while left > 0 { left -= 1; }

let mut n = 1;
loop {
    n *= 2;
    if n % 3 == 1 { continue; }    // the next round
    if n > 100 { break; }          // leave the loop
}
say(n);
```

```text
0
1
2
10
20
30
128
```

`for` also goes through the elements of an array or a `Vec`:

```train
for stop in ["York", "Leeds"] { say(stop); }
```

```text
York
Leeds
```

## Checking your assumptions

`assert` stops the program when a condition is false, and names the place. It is
what [tests](testing.md) are made of.

```train
let total = 2 + 2;
assert(total == 4);
```

Next: [Structs and enums](structs-enums.md)
