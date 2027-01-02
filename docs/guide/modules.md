# Modules

A module is a file. Train calls it a *carriage*, and you *board* it to use it.

## Your own modules

```train
// src/signals.carriage
carriage signals;

pub struct Light { pub name: String, green: bool }

impl Light {
    pub fn new(name: String) -> Light { Light { name: name, green: false } }
    pub fn switch(&mut self) { self.green = !self.green; }
    pub fn text(&self) -> String { "{self.name} is {word(self.green)}" }
}

fn word(green: bool) -> String {
    if green { String.from("green") } else { String.from("red") }
}
```

```train
// src/main.train
board signals;

depart {
    let mut north = signals.Light.new(String.from("North"));
    north.switch();
    say(north.text());
}
```

```text
North is green
```

- The file `signals.carriage` starts with `carriage signals;`.
- `board signals;` goes in every file that uses it. Everything in it is then
  reached through its name: `signals.Light`.
- Other files see only what is marked `pub`. Fields, methods and functions are
  private without it: here `word` and `green` are.

## Folders

`board engine.boiler;` loads `engine/boiler.carriage`, which starts with
`carriage engine.boiler;`. You use it through the last part of the name:

```train
// src/engine/boiler.carriage
carriage engine.boiler;

pub fn heat(degrees: i64) -> i64 { degrees + 10 }
```

```train
// src/main.train
board engine.boiler;

depart { say(boiler.heat(90)); }
```

```text
100
```

Two modules may board each other.

## The standard library

Railway modules start with `railway.` and come with Train:

| Module | For |
|---|---|
| `railway.math` | `gcd`, `pow`, `isqrt`, `clamp` and others |
| `railway.text` | Splitting, searching, trimming and converting text |
| `railway.vec`, `railway.order` | Totals, searching and sorting |
| `railway.map`, `railway.set`, `railway.deque` | Collections |
| `railway.hash` | Keys for maps and sets |
| `railway.random` | Repeatable random numbers, not for secrets |

Anything that needs the operating system, such as files, time and the network,
is a [package](packages.md). Every function is in the
[Railway reference](../RAILWAY.md).

## One module, several systems

Put `NAME.windows.carriage`, `NAME.macos.carriage` or `NAME.linux.carriage`
beside `NAME.carriage`. The compiler uses the one for the system it builds for,
and `NAME.carriage` when there is none. The variant replaces the whole file, so
give it the same public functions. This is useful mostly for
[calling C](c-interop.md).

Next: [Packages](packages.md)
