# Collections and text

| Type | Use it for | From |
|---|---|---|
| `[T; N]` | A fixed number of values | built in |
| `Vec<T>` | A list that grows | built in |
| `Map<K, V>` | Looking values up by key | `railway.map` |
| `Set<T>` | Values without duplicates | `railway.set` |
| `Deque<T>` | A queue, or a list with two ends | `railway.deque` |
| `String` | Text | built in, and `railway.text` |

Railway is the standard library and comes with Train. `board railway.map;` at
the top of a file makes a module available.

All of these are values. Assigning or passing one gives an independent copy, and
changing the copy leaves the original alone. The data itself is copied only when
one of them changes.

## Arrays

```train
let primes: [u32; 4] = [2, 3, 5, 7];
let mut grid = [[0; 3]; 3];        // 3 rows of 3 zeros
grid[1][2] = 9;
say(primes[3]);
say(grid[1][2]);
say(primes.len());
```

```text
7
9
4
```

The length is part of the type and has to be a number in the source. An array
holds at most 4096 numbers in total. Use a `Vec` for more.

## Vec

```train
let mut stops = Vec.from(["York", "Leeds"]);
stops.push("Hull");
stops[0] = "Selby";
for s in stops { say(s); }
say(stops.len());
say(stops.pop());

let mut empty: Vec<i64> = Vec.new();   // the type is needed here
empty.push(1);
```

```text
Selby
Leeds
Hull
3
Hull
```

| | |
|---|---|
| `Vec.new()`, `Vec.from([a, b])` | An empty list, a list from an array |
| `v.push(x)`, `v.pop()` | Add at the end, take from the end |
| `v[i]`, `v[i] = x` | Read, replace |
| `v.len()` | The number of elements, a `u64` |
| `v.slice(from, to)` | A read-only part, up to but not including `to` |

Every index is checked. To go through the positions, count with a `u64`:

```train
let names = Vec.from(["a", "b", "c"]);
for i in 0..names.len() { say("{i}: {names[i]}"); }
```

```text
0: a
1: b
2: c
```

### Sorting and searching

`railway.order` sorts any type that has an order: whole numbers, `char` and
`String`.

```train
board railway.order;
board railway.vec;

depart {
    let v = Vec.from([5, 3, 9, 1]);
    say(vec.sum(v));
    say(order.sorted(v)[0]);
    say(vec.contains(v, 9));
    match vec.index_of(v, 9) {
        Option.Some(i) => say("at {i}"),
        Option.None => say("not there"),
    }
}
```

```text
18
1
true
at 2
```

To sort your own type, say which value comes first:

```train
board railway.order;

struct Stop { name: str, minute: u32 }

impl order.Order for Stop {
    fn before(&self, other: Self) -> bool { self.minute < other.minute }
}

depart {
    let stops = Vec.from([
        Stop { name: "Hull", minute: 55 },
        Stop { name: "York", minute: 10 },
    ]);
    for s in order.sorted(stops) { say("{s.minute} {s.name}"); }
}
```

```text
10 York
55 Hull
```

## Map

```train
board railway.map;
board railway.text;

depart {
    let mut count: map.Map<String, u32> = map.new();
    for word in text.split(String.from("red blue red"), String.from(" ")) {
        count.insert(word, count.get_or(word, 0) + 1);
    }
    for word in count.keys() { say("{word}: {count.get_or(word, 0)}"); }

    match count.get(String.from("green")) {
        Option.Some(n) => say(n),
        Option.None => say("no green"),
    }
}
```

```text
red: 2
blue: 1
no green
```

`insert` and `remove` return the old value as an `Option`. Keys can be text,
`char`, `bool` and most whole number types. For a key of your own type, implement
`hash.Key`; see [Railway](../RAILWAY.md#railwayhash).

## Set and Deque

```train
board railway.set;
board railway.deque;

depart {
    let mut seen: set.Set<i64> = set.new();
    for n in [1, 2, 2, 3, 1] {
        if !seen.insert(n) { say("{n} again"); }
    }

    let mut queue: deque.Deque<str> = deque.new();
    queue.push_back("first");
    queue.push_back("second");
    match queue.pop_front() {
        Option.Some(job) => say(job),
        Option.None => say("nothing to do"),
    }
}
```

```text
2 again
1 again
first
```

## Text

`railway.text` has the usual functions for a `String`:

```train
board railway.text;

depart {
    let line = String.from("  name = Ada Lovelace  ");
    let parts = text.split(text.trim(line), String.from(" = "));
    say(parts[1]);
    say(text.upper_ascii(parts[0]));
    say(text.contains(line, String.from("Ada")));
    say(text.join(Vec.from([String.from("a"), String.from("b")]), String.from("-")));
    say(text.replace(parts[1], String.from("Ada"), String.from("Countess")));
}
```

```text
Ada Lovelace
NAME
true
a-b
Countess Lovelace
```

Positions in text are counted in bytes. `s.slice(0, 3)` is the first three
bytes, and it stops the program if that cuts a character in two. To work with
characters, turn the text into a `Vec<char>`:

```train
board railway.text;

depart {
    let word = String.from("café");
    say(word.len());
    say(text.char_count(word));
    say(text.chars(word)[3]);
}
```

```text
5
4
é
```

Numbers and text:

```train
board railway.text;

depart {
    match text.to_i64(String.from("42")) {
        Option.Some(n) => say(n + 1),
        Option.None => say("not a number"),
    }
    let back: String = "{42}";
    say(back.len());
}
```

```text
43
2
```

Every function is listed in the [Railway reference](../RAILWAY.md).

Next: [Ownership and safety](ownership.md)
