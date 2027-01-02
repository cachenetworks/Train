# Closures and iterators

## Closures

A closure is a small function written where you need it. It can use the
variables around it.

```train
let rate = 3;
let price = |km: i64| km * rate + 2;
say(price(10));
```

```text
32
```

It remembers the values from the moment it was made. Changing `rate` later does
not change `price`, and a closure cannot change the variables it uses.

## Functions as values

The type of a function value is `fn(A, B) -> R`. Pass a closure, or the name of
a function:

```train
fn apply(f: fn(i64) -> i64, x: i64) -> i64 { f(x) }
fn double(x: i64) -> i64 { x * 2 }
fn adder(n: i64) -> fn(i64) -> i64 { |x| x + n }

depart {
    say(apply(double, 4));
    say(apply(|x| x * x, 9));
    let add5 = adder(5);
    say(add5(10));
}
```

```text
8
81
15
```

A longer body goes in braces. Here is a function that transforms every element
of a list:

```train
fn map_all(v: Vec<i64>, f: fn(i64) -> i64) -> Vec<i64> {
    let mut out: Vec<i64> = Vec.new();
    for x in v { out.push(f(x)); }
    out
}

depart {
    let tidy = map_all(Vec.from([-5, 20, 300]), |x| {
        if x < 0 { return 0; }
        if x > 100 { return 100; }
        x
    });
    for x in tidy { say(x); }
}
```

```text
0
20
100
```

To call a function kept in a struct, give it a name first, because `s.f(1)`
would call a method:

```train
struct Rule { check: fn(i64) -> bool }

depart {
    let rule = Rule { check: |n| n > 10 };
    let check = rule.check;
    say(check(12));
}
```

```text
true
```

> [!NOTE]
> A closure in a plain `let` without a type, like `price` above, is for short
> expressions. For a body with statements, pass it straight to a function or
> give the variable a type: `let f: fn(i64) -> i64 = |x| { ... };`.

## Your own iterators

A type with a `next` method that returns an `Option` can be used in a `for` loop
through `iter(...)`:

```train
struct Countdown { left: i64 }

impl Countdown {
    fn next(&mut self) -> Option<i64> {
        if self.left == 0 { return Option.None; }
        self.left -= 1;
        Option.Some(self.left + 1)
    }
}

depart {
    for n in iter(Countdown { left: 3 }) { say(n); }
    say("Departed!");
}
```

```text
3
2
1
Departed!
```

The loop works on its own copy of the value.

Next: [Concurrency](concurrency.md)
