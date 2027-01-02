# Generics and traits

Generics let one function or type work for many types. Traits say what those
types must be able to do.

## Generic functions

```train
fn pick<T>(first: bool, a: T, b: T) -> T {
    if first { a } else { b }
}

depart {
    say(pick(true, 1, 2));
    say(pick(false, "left", "right"));
}
```

```text
1
right
```

`T` is worked out from the arguments, or from the type you expect. There is no
syntax for naming it in the call; give the variable a type instead:

```train
fn empty<T>() -> Vec<T> { Vec.new() }

depart {
    let names: Vec<String> = empty();
    say(names.len());
}
```

```text
0
```

The compiler makes a separate copy of the function for every type it is used
with, so there is no cost while the program runs.

## Traits

A trait is a list of methods that a type can provide.

```train
trait Describe {
    fn name(&self) -> String;
    fn label(&self) -> String { "<{self.name()}>" }     // a default
}

struct Engine { id: u32 }
struct Wagon { cargo: str }

impl Describe for Engine {
    fn name(&self) -> String { "engine {self.id}" }
}

impl Describe for Wagon {
    fn name(&self) -> String { "wagon of {self.cargo}" }
    fn label(&self) -> String { "[{self.name()}]" }
}

fn show<T: Describe>(item: T) { say(item.label()); }

depart {
    show(Engine { id: 7 });
    show(Wagon { cargo: "coal" });
}
```

```text
<engine 7>
[wagon of coal]
```

- `T: Describe` accepts only types that implement `Describe`. Ask for several
  with `T: Describe + Order`.
- Inside a generic function, a `T` can do only what its traits say. Without one
  it can be stored, passed on and returned.
- `Self` is the type that implements the trait.
- Built-in types such as `i64` and `String` can implement your traits too.

```train
trait Double { fn double(&self) -> Self; }
impl Double for i64 { fn double(&self) -> i64 { self * 2 } }

depart {
    let n: i64 = 21;
    say(n.double());
}
```

```text
42
```

## Generic types

```train
struct Stack<T> { items: Vec<T> }

impl<T> Stack<T> {
    fn new() -> Stack<T> { Stack { items: Vec.new() } }
    fn push(&mut self, x: T) { self.items.push(x); }
    fn pop(&mut self) -> Option<T> {
        if self.items.len() == 0 { return Option.None; }
        Option.Some(self.items.pop())
    }
}

depart {
    let mut s: Stack<i64> = Stack.new();
    s.push(1);
    s.push(2);
    match s.pop() {
        Option.Some(n) => say(n),
        Option.None => say("empty"),
    }
}
```

```text
2
```

Add bounds to an `impl` block when its methods need them: `impl<K: hash.Key, V>
Map<K, V>`.

## Traits in the standard library

| Trait | Method | Gives you |
|---|---|---|
| `order.Order` | `before(&self, other: Self) -> bool` | `order.sorted`, `least`, `greatest` |
| `hash.Key` | `hash(&self) -> u64`, `same(&self, other: Self) -> bool` | Keys of `Map` and `Set` |

There is an example of `Order` under
[Sorting](collections.md#sorting-and-searching).

## Not available yet

Associated types, trait functions without `self`, methods with their own type
parameters in a trait, and bounds on struct and enum declarations. The compiler
says so when you use one. See [Known issues](../../KNOWN_ISSUES.md).

Next: [Closures and iterators](closures-iterators.md)
