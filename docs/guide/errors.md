# Handling errors

Train has no exceptions and no null. A function that can fail says so in its
type, and the caller has to deal with it. Mistakes in the program itself stop it
at once.

| Situation | Use |
|---|---|
| There may be no value | `Option<T>` |
| It can fail, and the caller should know why | `Result<T, E>` |
| The program has a bug | `assert`, or the built-in checks |

## A value that may be missing

`Option<T>` is either `Option.Some(value)` or `Option.None`.

```train
fn first_even(v: Vec<i64>) -> Option<i64> {
    for n in v {
        if n % 2 == 0 { return Option.Some(n); }
    }
    Option.None
}

depart {
    match first_even(Vec.from([3, 7, 8, 10])) {
        Option.Some(n) => say("found {n}"),
        Option.None => say("none"),
    }
}
```

```text
found 8
```

You cannot use the value without checking, because an `Option<i64>` is not an
`i64`.

## An operation that can fail

`Result<T, E>` is `Result.Ok(value)` or `Result.Err(error)`. You choose the type
of the error. An enum is a good choice when the caller acts on it, and a
`String` is enough when it is only shown.

```train
board railway.text;

enum AgeError {
    NotANumber,
    OutOfRange(i64),
}

fn parse_age(input: String) -> Result<i64, AgeError> {
    match text.to_i64(text.trim(input)) {
        Option.None => Result.Err(AgeError.NotANumber),
        Option.Some(n) => if n < 0 || n > 150 {
            Result.Err(AgeError.OutOfRange(n))
        } else {
            Result.Ok(n)
        },
    }
}

fn show(input: str) {
    match parse_age(String.from(input)) {
        Result.Ok(age) => say("age {age}"),
        Result.Err(AgeError.NotANumber) => say("that is not a number"),
        Result.Err(AgeError.OutOfRange(n)) => say("{n} is not an age"),
    }
}

depart {
    show(" 42 ");
    show("abc");
    show("900");
}
```

```text
age 42
that is not a number
900 is not an age
```

## Passing errors on with `?`

`?` takes the value out of an `Ok`. On an `Err` it returns that error from the
current function straight away.

```train
fn half(n: i64) -> Result<i64, String> {
    if n % 2 != 0 { return Result.Err("{n} is odd"); }
    Result.Ok(n / 2)
}

fn eighth(n: i64) -> Result<i64, String> {
    let a = half(n)?;
    let b = half(a)?;
    half(b)
}

depart {
    for n in [40, 12] {
        match eighth(n) {
            Result.Ok(x) => say("{n} / 8 = {x}"),
            Result.Err(why) => say("{n}: {why}"),
        }
    }
}
```

```text
40 / 8 = 5
12: 3 is odd
```

- `?` works in functions that return a `Result` with the same error type. Errors
  are never converted for you: use `match` to turn one kind into another.
- `?` is not for `Option`, and not for `depart`, which returns nothing. Use
  `match` there.
- `or_return` is another way to [write `?`](syntax-styles.md#compact-style).

## When the program stops

A *panic* stops the whole program, prints a message to standard error and ends
with exit status 101. These cause one:

- a whole number that does not fit its type, or division by zero;
- an index outside an array, `Vec` or `String`;
- `pop()` on an empty `Vec`;
- `as` with a value that does not fit;
- `assert(false)`;
- calling functions too deeply (`stack overflow`).

```train
// panics
let stops = Vec.from(["York", "Leeds"]);
let i = 5;
say(stops[i]);
```

A panic cannot be caught, and nothing after it runs. Use `Result` for anything
that can go wrong in normal use, such as bad input, a missing file or a failed
request.

## Errors from packages

Packages for the operating system often return a small struct with an `ok`
field instead of a `Result`:

```train
board fs;

depart {
    let file = fs.read_text(String.from("no-such-file.txt"));
    if !file.ok {
        say("cannot read the file");
        return;
    }
    say(file.text);
}
```

```text
cannot read the file
```

`fs` is a Depot package: run `train add fs` first. See
[Packages](packages.md).

Next: [Collections and text](collections.md)
