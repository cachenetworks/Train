# Ownership and safety

Train frees memory for you, without a garbage collector, and most programs never
think about it. This page explains what is copied, how to hand a value over, and
how to work on a value in place.

## Values are copied

Assigning a value or passing it to a function gives an independent copy:

```train
fn add_stop(mut v: Vec<i64>) -> u64 { v.push(4); v.len() }

depart {
    let stops = Vec.from([1, 2, 3]);
    say(add_stop(stops));
    say(stops.len());
}
```

```text
4
3
```

This is cheaper than it looks. A `Vec` or `String` shares its data until one of
the copies changes.

To change a caller's value, return the new one, or write a `&mut self`
[method](structs-enums.md#methods).

## Handing a value over

`move` gives a value to a new name and ends the old one:

```train
let draft = String.from("report");
let final_text = move draft;
say(final_text);
```

Using the old name afterwards is an error when you compile:

```train
// error: T0080
let draft = String.from("report");
let final_text = move draft;
say(draft);
```

You never have to write `move`. It is a way to say, and let the compiler check,
that nothing uses the old name any more.

## Working in place

`&` makes a second name for a variable without copying. `&mut` makes one that
can change it:

```train
let mut total = 3;
{
    let view = &total;
    say(view);
}
{
    let t = &mut total;
    t += 4;
}
say(total);
```

```text
3
7
```

These rules keep it safe:

- There can be many `&` names at once, or one `&mut` name, but not both.
- While a `&mut` name exists, the original cannot be used.
- A loan lasts until the end of its block. Put it in its own `{ }` to end it
  early.

```train
// error: T0081
let mut total = 3;
let t = &mut total;
total = 5;
t += 1;
```

References cannot be stored in a struct, passed to a function or returned.

## What the compiler and the program check

| Checked when you compile | Checked while it runs |
|---|---|
| Types, and that nothing converts silently | Results that do not fit their type |
| Use of a value after `move` | Index outside a list or text |
| Two names changing one value | Conversions with `as` |
| A `match` that misses a case | Division by zero |
| Tasks that are never awaited | Stack overflow |

The checks that run stay on in release builds.

## `unsafe`

Only calls that the compiler cannot check need `unsafe`. In practice that means
calling C and reading memory through a `Ptr`. You have to write down why the
call is right:

```train
unsafe extern "C" fn abs(x: i32) -> i32;

depart {
    say(unsafe("abs accepts any value but the smallest i32") { abs(-42) });
}
```

```text
42
```

Everything else inside the block is still checked. [Calling C](c-interop.md) has
the details, and the [specification](../SPECIFICATION.md#9-ownership-and-memory-safety)
has the exact rules.

Next: [Generics and traits](generics-traits.md)
