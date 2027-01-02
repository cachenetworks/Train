# Ways to write Train

Train has one language with a few spellings. If you come from JavaScript, Go,
Python or C, you can start with what you know. The program that comes out is the
same, with the same types and checks.

These docs use the first column, and so does most Train code.

| Standard | Also accepted |
|---|---|
| `fn add(x: i64) -> i64 { }` | `function add(x: i64): i64 { }` |
| | `func add(x i64) i64 { }` |
| | `def add(x: i64) -> i64 { }` |
| | `i64 add(i64 x) { }` |
| | `add :: proc(x: i64) -> i64 { }` |
| `let x = 1;` | `const x = 1;` |
| `let mut x = 1;` | `var x = 1;` |
| | `x := 1;` |
| | `i64 x = 1;` |
| `x += 1;` | `x++;` |
| `value?` | `value or_return` |

You can mix them in one file:

```train
function add(a: i64, b: i64): i64 { return a + b; }
func twice(n i64) i64 { return n * 2; }
i64 square(i64 n) { return n * n; }

depart {
    var total = add(1, 2);
    total++;
    const result = square(twice(total));
    say(result);
}
```

```text
64
```

## Compact style

```train
quotient :: proc(a, b: i64) -> Result<i64, str> {
    if b == 0 { return Result.Err("division by zero"); }
    Result.Ok(a / b)
}

average :: proc(total, count, scale: i64) -> Result<i64, str> {
    mean := quotient(total, count) or_return;
    Result.Ok(mean * scale)
}

depart {
    match average(90, 3, 2) {
        Ok(value) => say(value),
        Err(reason) => say(reason),
    }
}
```

```text
60
```

- `a, b: i64` gives both parameters the same type.
- `:=` always makes a new variable. Use `=` to change one.

## What stays the same

Only the spelling changes. Blocks use `{ }` in every style, there is no
indentation syntax, `const` is an ordinary variable that does not change, and
numbers are never converted silently. Code from another language does not run
unchanged. `train fmt` keeps the spelling you chose.

Next: [Troubleshooting](troubleshooting.md)
