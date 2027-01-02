# Structs and enums

A struct keeps several values together. An enum is a value that is one of
several kinds.

## Structs

```train
struct Engine {
    name: str,
    speed: u32,
}

depart {
    let mut e = Engine { name: "Rocket", speed: 30 };
    e.speed += 17;
    say("{e.name} runs at {e.speed} km/h");
}
```

```text
Rocket runs at 47 km/h
```

Give every field a value when you make a struct. To change a field, the variable
must be `mut`.

Assigning or passing a struct copies it, so the two are independent:

```train
struct Point { x: i64, y: i64 }

depart {
    let a = Point { x: 1, y: 2 };
    let mut b = a;
    b.x = 100;
    say("{a.x} {b.x}");
}
```

```text
1 100
```

`==` compares every field. It is not available for structs, enums and arrays
that contain text; compare the text fields one by one.

## Methods

Methods go in an `impl` block, in the same file as the type.

```train
struct Counter { value: i64, step: i64 }

impl Counter {
    fn new(step: i64) -> Counter { Counter { value: 0, step: step } }   // called on the type
    fn next(&mut self) -> i64 { self.value += self.step; self.value }   // changes the value
    fn is_done(&self, limit: i64) -> bool { self.value >= limit }       // only reads it
}

depart {
    let mut c = Counter.new(5);
    while !c.is_done(12) { say(c.next()); }
}
```

```text
5
10
15
```

| First parameter | Meaning |
|---|---|
| none | Belongs to the type: `Counter.new(5)` |
| `&self` | Reads the value |
| `&mut self` | May change the value, so the variable must be `mut` |
| `self` | Takes a copy of the value |

`Self` is a short name for the type inside its `impl` block.

## Enums

```train
enum Cargo {
    Empty,
    Coal(u32),
    Passengers(u32, bool),
}

fn describe(c: Cargo) -> String {
    match c {
        Cargo.Empty => String.from("nothing"),
        Cargo.Coal(tons) => "{tons} t of coal",
        Cargo.Passengers(n, true) => "{n} people, first class",
        Cargo.Passengers(n, false) => "{n} people",
    }
}

depart {
    say(describe(Cargo.Empty));
    say(describe(Cargo.Coal(250)));
    say(describe(Cargo.Passengers(80, true)));
}
```

```text
nothing
250 t of coal
80 people, first class
```

Each kind is a *variant*, which can carry values. `match` takes them out again.

### `match` covers everything

If you forget a variant, the program does not compile. When you add a variant
later, the compiler shows every `match` that needs it.

```train
// error: T0060
enum Signal { Green, Yellow, Red }

fn go(s: Signal) -> bool {
    match s {
        Signal.Green => true,
        Signal.Red => false,
    }
}
```

### Patterns

| Pattern | Matches |
|---|---|
| `Cargo.Coal(tons)` | That variant, naming its value. `Coal(tons)` also works |
| `42`, `-1`, `true` | That value |
| `name` | Anything, and names it |
| `_` | Anything |

Patterns can be nested: `Some(Cargo.Coal(t))`. The first pattern that fits is
used.

> [!NOTE]
> A name that is also a variant without values, such as `Red`, matches that
> variant. Write `Signal.Red` when you want to be sure which one is meant.

## Types with a parameter

A struct or enum can work for any type:

```train
struct Pair<A, B> { first: A, second: B }

impl<A, B> Pair<A, B> {
    fn swapped(&self) -> Pair<B, A> { Pair { first: self.second, second: self.first } }
}

depart {
    let p = Pair { first: 1, second: "one" };
    let q = p.swapped();
    say("{q.first} {q.second}");
}
```

```text
one 1
```

`Option<T>` and `Result<T, E>` are enums of this kind that every program has.
They are on the next page. [Generics and traits](generics-traits.md) has more.

Next: [Handling errors](errors.md)
