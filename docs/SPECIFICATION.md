# Train Language Specification

**Status:** compiler v2.0.0. This document describes what is
**implemented**. Material marked *Proposed* is design intent only. The compiler
rejects proposed features with diagnostic `T0013`.

The concrete syntax is in [GRAMMAR.md](GRAMMAR.md).

Redirected standard output may be buffered up to 64 KiB. Train flushes
pending output before foreign calls, on normal exit and on Train panic.
Terminal output and programs with native workers use direct writes.

## 1. Programs and modules

A program has an **entry file** (`.train`) containing exactly one `depart`
block, plus any number of **carriages** (modules, `.carriage` files). `depart`
is the entry point. When it finishes, the process exits with status `0`. A
`return;` inside `depart` ends the program early with status `0`.

Items may appear in any order. Functions may call functions declared later and
may be recursive.

### 1.1 Carriages

A file `NAME.carriage` defines the module `NAME`. Its first item must be
`carriage NAME;` (`T0034`). A carriage may not contain `depart` (`T0036`).

### 1.2 Boarding

`board NAME;` makes module `NAME` available in the current file. The compiler
looks for `NAME.carriage` in the boarding file's directory, then in the entry
file's directory, then in any extra search directories (`train test` adds the
project's `src/`).

Module paths may be nested: `board engine.boiler;` loads
`engine/boiler.carriage`, which must declare `carriage engine.boiler;`. The
module is referred to by its last segment: `boiler.heat()`, `boiler.Boiler`.
Two boarded modules with the same last segment are `T0025`. A missing module
is `T0032`. Boarding the same module twice in one file is `T0025`. The entry
module cannot be boarded. Modules may board each other in cycles: they hold
only functions, so there is no initialisation order to resolve.

#### Platform variants

A carriage may have a variant for one platform beside it: `NAME.windows.carriage`,
`NAME.macos.carriage` or `NAME.linux.carriage`. Wherever `board` would load
`NAME.carriage`, the compiler loads the variant for the platform it is
building for when that file exists, and `NAME.carriage` otherwise. The
variant is the whole module: `NAME.carriage` is not read, need not compile on
that platform and need not exist. A variant declares the same name
(`carriage NAME;`) and is expected to offer the same public items, but the
compiler does not compare the files. This applies to a project's own
carriages and to carriages of packages (`src/lib.windows.carriage` is a
package's entry on Windows); it does not apply to the entry file, to tickets
or to Railway. The platform is the one the compiler runs on; `trainc
--target` and `trainself --platform` choose another.

A variant exists so that a module can import different C functions on
different systems. Code that does not need that should stay in one file.

### 1.3 Namespaces and visibility

Each module has its own function namespace. Inside a module, `f(...)` calls
that module's `f`. Another module's function is called as `NAME.f(...)`, which
requires `board NAME;` in the calling file (`T0032`) and that `f` is declared
`pub fn` (`T0033`). Built-ins (`say`, `assert`) are only reachable unqualified.
Types and traits follow the same rule: what the entry file or another carriage
declares is not visible in a carriage under its bare name, and a declaration
in one module never changes the meaning of a name in another. The prelude's
`Option` and `Result` are visible everywhere; a module that declares a type of
the same name hides them in that module only. A local variable or a type
parameter hides a module's function or type of the same name. A function
declares each parameter name once (`T0025`), apart from `_`.


### Standard library modules

`board railway.<name>;` boards a module of the Railway standard library,
which `trainc` reads at compile time from an external directory (`--railway`,
`TRAIN_RAILWAY`, or an installed `railway/` directory; see RAILWAY.md). Names
beginning with `railway.` never resolve to project files. A Railway module that
does not exist in that directory is error T0032; an unavailable, incompatible or
disabled (`--no-railway`) Railway is error T0089. The
available modules and functions are listed in [RAILWAY.md](RAILWAY.md).
`Option`, `Result` and the methods of `String` that are written in Train come
from the core library's prelude, which is loaded the same way (`--core`,
`TRAIN_CORE`) unless `--no-core` is given (9.6, 9.7).

## 2. Lexical structure

- Source text is UTF-8. Files larger than 64 MiB are rejected (`T0006`).
- Whitespace separates tokens and is otherwise insignificant.
- Comments: `// line` and `/* block */`. Block comments nest.
- A file may start with a `#!` line, such as `#!/usr/bin/env train`, which is
  skipped. It must be the first bytes of the file; elsewhere `#` is `T0001`.
- Identifiers: `[A-Za-z_][A-Za-z0-9_]*`, excluding reserved keywords.
- Integer literals: decimal digits with optional `_` separators. A literal has
  no type of its own. Its type is inferred from context, and is `i64` when the
  context does not decide. A literal that does not fit its inferred type is
  an error (`T0027`). `-N` is checked as one value, so `-128` is a valid `i8`.
- Float literals: digits with a fraction (`1.5`) and/or an exponent (`2e10`,
  `1.5e-3`). A `.` starts a fraction only before a digit, so `0..5` is a range.
  A float literal is `f64` unless the context expects `f32`. An integer
  literal is never a float (`let x: f64 = 1;` is `T0021`).
- Character literals: `'a'`, holding one Unicode scalar value or one escape:
  `\n \t \r \0 \\ \' \"` or `\u{1F682}` (1 to 6 hex digits, not a surrogate).
  Anything else is `T0008`.
- String literals: `"..."` with escapes `\n \t \r \0 \\ \" \{ \}`, and `{expr}`
  interpolation (§6.3). `{{` and `}}` produce literal braces.

### 2.1 Reserved keywords

Implemented: `fn let mut if else while loop for in break continue return true
false depart carriage board pub struct enum impl trait match as unsafe async await track`.

**Contextual keywords:** `signal`, `emit`, `listen` and `extern` have special
meaning in declaration or expression positions. `iter` is contextual in a
`for` iterable. `station`, `couple` and `halt` remain ordinary identifiers. `self`
is an identifier with a special meaning as a method's first parameter (§5.1).

`say` and `assert` are **not** keywords. They are built-in functions in the
prelude (§7), and user code may not redefine them (`T0025`).

## 3. Types

| Type | Meaning | Size |
|---|---|---|
| `i8` `i16` `i32` `i64` | two's-complement signed integers | 1, 2, 4, 8 bytes |
| `u8` `u16` `u32` `u64` | unsigned integers | 1, 2, 4, 8 bytes |
| `f32` `f64` | IEEE 754 binary32 and binary64 floats | 4, 8 bytes |
| `bool` | `true` or `false` | 1 byte (0 or 1) |
| `char` | a Unicode scalar value (`U+0000` to `U+10FFFF`, no surrogates) | 4 bytes |
| `str` | immutable, statically allocated UTF-8 string literal | pointer (8 bytes) |
| `()` | unit: the type of expressions that produce no value | 0 |
| `!` | never: expressions that do not complete (`return`, `break`, `continue`, a `loop` with no `break`) | — |
| `struct` types | named records (§3.1) | sum of fields |
| `enum` types | tagged unions (§3.2) | tag + largest payload |
| `[T; N]` | fixed-size arrays (§3.4) | `N` × size of `T` |

`!` coerces to every type. All current types, including structs, enums and
arrays, have **value semantics**: assigning or passing a value copies it. The explicit transfer and scoped alias forms in section 9 impose additional
checks. `move` is contextual at the start of a binding initializer.

### 3.1 Structs

```train
pub struct Locomotive {
    name: str,
    speed: u32,
}
```

A struct literal must initialise every field exactly once, in any order
(`Locomotive { speed: 0, name: "Rocket" }`, `T0038`). `value.field` reads a
field (`T0039` if there is none). A field can be assigned when the root variable
is mutable: `loco.speed = 10`, `train.engine.speed += 5` (`T0022` otherwise).
Fields are private to the struct's carriage unless declared `pub name: T`.
Reading, assigning or initialising a private field from another module is
`T0033`. A struct may not contain itself by
value, directly or indirectly (`T0037`).

### 3.2 Enums

```train
enum Cargo {
    Empty,
    Coal(u32),
    Passengers(u16, bool),
}
```

Variants without fields are written `Cargo.Empty`. Variants with fields are
constructed like calls: `Cargo.Coal(250)`. Using the wrong form, or the wrong
number of fields, is `T0023`. Enums are inspected with `match` (§6.5).

### 3.2a Generic structs and enums

```train
enum Option<T> {
    None,
    Some(T),
}

struct Pair<A, B> {
    first: A,
    second: B,
}

let a = Option.Some(5);                  // Option<i64>
let b: Option<u8> = Option.None;         // the annotation decides T
let p = Pair { first: 1, second: "one" };  // Pair<i64, str>
```

A struct or enum may declare type parameters. A generic type is used with
type arguments, `Option<u8>` or `Pair<i32, bool>`. A missing or wrong number
of arguments is `T0072`. In expressions, the arguments are inferred: from the
expected type first, then from the field or variant values. A value with
nothing to infer from, such as a bare `Option.None`, is `T0070`.

Each distinct set of arguments creates a separate concrete type
(monomorphisation), with the usual size limit (`T0065`). Generic types may
nest (`Option<Option<u8>>`), appear in arrays, and be the parameters and
results of generic functions (`fn get<T>(o: Option<T>, d: T) -> T`). Patterns
may name the generic type without arguments: `Option.Some(x)`.

Methods are added to a generic type with `impl<T> Name<T> { ... }`, naming the
type's parameters once each, in order. Specialised blocks such as
`impl Name<i32>` are not supported yet (`T0013`). Inside the block, `self` has
type `Name<T>`. Calling a method on a `Name<u8>` value instantiates it with
`T = u8`, and associated functions (`Name.new(x)`) infer `T` from their
arguments or the expected type.

The parameters of an inherent block may be bounded, `impl<K: Key, V> Map<K, V>`
(§5.0a). The bounds hold inside that block only. Its methods are called on
instances whose arguments implement the bounds (`T0074` otherwise), and a type
may have several blocks with different bounds. The prelude provides `Option<T>` and `Result<T, E>`; a module may declare
its own types with these names.

### 3.3 Type paths and visibility

Types live in their module's namespace. Another module's type is named
`module.Type`, both in type positions (`fn f(t: yard.Train)`) and in expressions
(`yard.Train.new()`, `yard.Weather.Rain(3)`, `yard.Train { ... }`). This
requires `board module;` and `pub struct` / `pub enum` (`T0033`). A local
variable shadows a type of the same name in expressions.

### 3.4 Arrays

```train
let primes: [u32; 4] = [2, 3, 5, 7];
let mut grid: [[u32; 3]; 3] = [[0; 3]; 3];   // [value; count] repeats a value
grid[1][2] = primes[3];
for p in primes { say(p); }
for i in 0..grid.len() { grid[i][0] = 1; }
```

`[T; N]` holds exactly `N` values of type `T`. `N` is an integer literal. An
array literal `[a, b, c]` takes its element type from the expected type when
there is one (`let a: [u8; 3] = [1, 2, 3]`), otherwise from its first element.
`[]` needs an expected type (`T0068`). `[value; N]` evaluates `value` once and
copies it `N` times.

- **Indexing:** `a[i]` accepts an index of any integer type. An index outside
  `0..N` (including a negative one) **panics** with `index out of bounds: the
  length is N`. A literal index that is out of bounds is a compile-time error
  (`T0067`). Indexing a non-array is `T0066`.
- **Element assignment:** `a[i] = v`, `a[i] += v` and `s.items[i].x = v` need
  the root variable to be mutable (`T0022`). `&mut self` methods may be called
  on an element (`trains[i].accelerate(5)`).
- **Length:** `a.len()` returns the length as a `u64` constant.
- **Size limit:** a single value may hold at most 4096 scalar values (for
  example `[u64; 4096]`, or `[Point; 2048]` for a two-field `Point`). Larger
  types are `T0065`.

Arrays cannot be displayed with `say` yet.

**No implicit conversions.** Values of different integer types cannot be mixed
(`T0021`, `T0028`). Convert explicitly with `as` (§6.6).

### Owned strings and sequences

`String.new()` creates an empty UTF-8 string. `String.from(text)` copies a
`str`. On a mutable string, `push(c)` appends a character and `push_str(s)`
appends a `str` or `String`. The length is measured in bytes. Indexing a
string is an error. `s.slice(start, end)` returns an owned substring; it
panics with `slice out of bounds` unless `start <= end <= s.len()`, and with
`invalid UTF-8 boundary` if either byte offset splits a character.
`s.byte(i)` returns byte `i` of the string as a `u8`, counted from 0; it
panics with `byte index out of bounds` unless `i < s.len()`. A character
that is not ASCII takes several bytes. `slice` and `byte` are methods of the
core library (9.7); the others are built into the compiler.

`Vec.from(array)` copies the elements of an array. `Vec.new()` requires an
expected element type, as in `let mut v: Vec<i64> = Vec.new();`. A mutable
vector accepts `push(value)` and `pop()`. Popping an empty vector panics.
`v.slice(start, end)` produces a read-only snapshot of type `Slice<T>`.
Both sequences support checked indexing and iteration in element order.
Writes through a slice are rejected. Iteration observes the initial sequence.

For all three types, `len()` returns a `u64`. Slice operations use half-open
bounds and panic unless `start <= end <= len()`. Assignments preserve value
semantics. Mutating a copy leaves the source unchanged.

*Proposed:* `i128`, `u128`, `isize`, `usize`, tuples, first-class references
and first-class closures.

## 4. Variables

```text
let name = expr;          // immutable
let mut name = expr;      // mutable
let name: T = expr;       // with annotation
```

A binding must be initialised. Its scope runs from the end of the `let`
statement to the end of the enclosing block. A later `let` with the same name
*shadows* the earlier one. Assigning to an immutable binding is `T0022`.
Function parameters are immutable unless written `mut name: T`. Binding a value
of type `()` is an error.

## 5. Functions

```text
fn name(p1: T1, p2: T2) -> R { body }
```

Omitting `-> R` means `-> ()`. The function's value is the block's tail
expression, or the value of an explicit `return expr;`. A non-unit function
whose body can complete without producing a value is an error (`T0021`).
Arguments are passed by value and evaluated left to right. The number of
arguments must match (`T0023`).

### 5.0 Generic functions

```train
fn pick<T>(first: bool, a: T, b: T) -> T {
    if first { a } else { b }
}

let n: u8 = pick(true, 200, 7);     // T = u8
let s = pick(false, "left", "right"); // T = str
```

A function may declare type parameters in `<...>` after its name. They can be
used anywhere a type can, including inside array types (`[T; 3]`).

- **Inference:** type arguments are inferred at each call, first from the
  expected result type, then from the arguments in order. A parameter that
  cannot be inferred is `T0070`. Conflicting arguments (`pick(true, 1, false)`)
  are `T0021`. There is no syntax for explicit type arguments yet.
- **Checking:** the body is checked once with each type parameter as an
  opaque type, whether or not the function is called. An opaque type supports
  only being bound, passed, returned, stored in arrays and matched with `_`
  or a binding, plus the methods of its trait bounds (§5.0a). It has no
  operators (`T0028`) or fields, and cannot be displayed.
- **Compilation:** each distinct set of type arguments produces a separate,
  fully typed copy of the function (monomorphisation). A program may create at
  most 1000 copies (`T0071`), which stops generic functions that call
  themselves with ever larger types.
- Methods may have their own type parameters (`fn tag<T>(&self, v: T)`),
  inferred at each call like a function's. Generic structs and enums, and
  `impl` blocks on them, are described in §3.2a.

### 5.0a Traits

```train
struct Wagon { id: u32, cargo: u64 }
trait Refuel { fn refuel(&mut self, amount: u64); }

pub trait Describe {
    fn code(&self) -> u32;
    fn weight(&self, loaded: bool) -> u64;
}

impl Describe for Wagon {
    fn code(&self) -> u32 { 2000 + self.id }
    fn weight(&self, loaded: bool) -> u64 { if loaded { 20 + self.cargo } else { 20 } }
}

fn report<T: Describe + Refuel>(mut item: T) -> u64 { item.refuel(5); item.weight(true) }
```

A trait declares methods taking `self`, `&self` or `&mut self`. A method is
either a signature ending in `;` or has a **default body**. A default body is
checked once, where it is written, with `Self` as an opaque type that has the
trait's methods. Each `impl` that does not override a default method gets its
own copy, specialised to the implementing type.

**`Self`** names the implementing type in trait signatures and bodies, and
the target type inside an `impl` block (`fn new() -> Self`, `Self { .. }`,
`Self.new()`). Outside those it is `T0024`. `impl Trait for Type` must provide every method without a default, with
the same signatures after replacing `Self` (`T0073`), and no others. Built-in
scalar types (`i32`, `f64`, `bool`, `char`, `str` and so on) and `String` may
implement traits (`impl Describe for u8`), although they still cannot have inherent
`impl` blocks (`T0062`). A type implements a trait at most
once (`T0025`). Generic types implement traits with
`impl<T> Trait for Name<T>`, which covers every instance. Trait methods also
become ordinary public methods of the type, so they share its method namespace.

A function or method type parameter may be bounded: `<T: A + B>`, where each
bound names a trait (`m.Trait` for another module's `pub trait`). Inside the
body, a value of type `T` can call the methods its bounds declare (`T0039`
otherwise). At each call, the inferred type must implement every bound
(`T0074`). The parameters of an inherent `impl` block may be bounded the same
way (§3.2a).

Traits belong to the module that declares them. Two modules may each declare a
trait of one name; they are different traits.

Not implemented yet (`T0013`): trait functions without `self`, generic trait
methods, associated types, and bounds on the parameters of structs, enums and
trait implementations (`impl<T: A> Trait for Name<T>`). Trait impls for arrays
are not supported.

### 5.1 Methods and associated functions

```train
struct Locomotive { name: str, speed: u32 }

impl Locomotive {
    fn new(name: str) -> Locomotive { Locomotive { name: name, speed: 0 } }  // associated
    fn get_speed(&self) -> u32 { self.speed }                               // method
    fn accelerate(&mut self, by: u32) { self.speed += by; }                 // mutating method
}
```

An `impl` block must be in the module that declares the type (`T0062`), and
cannot target built-in types. Inside it:

- A function without `self` is an **associated function**, called as
  `Type.name(...)`.
- `self`, `&self` and `&mut self` declare a **method**, called as
  `value.name(...)`. `self` is an immutable local inside `self` and `&self`
  methods, and a mutable one inside `&mut self` methods.
- A `&mut self` method may only be called on a mutable place: a `let mut`
  variable, a field or element path rooted at one (`yard.trains[2]`), or
  `self` inside another `&mut self` method. Calling it on an immutable variable is `T0022`, and on a temporary
  is `T0063`.

**Semantics (v0.1.3):** the receiver is passed by value. A `&mut self` method
returns its final `self`, and the caller writes it back into the place it was
called on. A mutable receiver reserves the whole owner during argument
evaluation. Other reads are allowed. Competing writes, transfers and
exclusive loans are rejected.

`self` outside an `impl` is `T0064`. Methods need `pub` to be called from other
modules.

## 6. Expressions

### 6.1 Operators (highest precedence first)

| Precedence | Operators | Associativity | Operands |
|---|---|---|---|
| 7 | unary `-` `!` | prefix | `-`: signed integers. `!`: `bool` |
| 6 | `as` | left | see §6.6 |
| 5 | `*` `/` `%` | left | same integer type |
| 4 | `+` `-` | left | same integer type |
| 3 | `==` `!=` `<` `<=` `>` `>=` | none (chaining is `T0010`) | same integer type. `==` and `!=` also accept `bool`, and structs, enums and arrays that contain no `str` |
| 2 | `&&` | left, short-circuit | `bool` |
| 1 | `\|\|` | left, short-circuit | `bool` |
| 0 | `=` `+=` `-=` `*=` `/=` `%=` | right | target must be a mutable variable, or a field or element of one |

Operands, arguments, elements, fields and the holes of a string are evaluated from
left to right, and each keeps the value it had then: with `n` at 1,
`n + { n = 5; 1 }` is 2. An index is evaluated before the collection it indexes is
read. Assignment expressions have type `()`. The right-hand side is evaluated before
any index expressions in the target, and the target is read after it.

`==` on structs, enums and arrays compares every part, an enum's variant first.
Floats inside them compare as numbers: NaN differs from itself and `0.0 == -0.0`.

### 6.2 Integer arithmetic semantics

Integer arithmetic is **checked in every build profile**. The following
operations *panic* (§8) instead of producing a wrapped or undefined result:

- `+`, `-`, `*`, unary `-`: a result outside the type's range.
- `/`, `%`: a divisor of zero, and `MIN / -1` or `MIN % -1` for signed types.

Division truncates toward zero. The sign of `%` follows the dividend
(`-17 % 5 == -2`).

**Floats** follow IEEE 754 and never panic. Overflow gives an infinity, and
`0.0 / 0.0` gives NaN. `+ - * /`, unary `-`, comparisons and `==` are
available. Comparisons with NaN are false, except `!=`. `%` is not defined for
floats (`T0028`). Mixing `f32` and `f64` requires `as`.

*Proposed:* explicit wrapping, saturating and checked operations in the
standard library.

**Equality of aggregates:** two structs are equal when all fields are equal;
two enum values when they are the same variant with equal fields; two arrays
when all elements are equal. Two `str` values or two `String` values
compare by content. Aggregates containing strings are rejected (`T0028`).

### 6.3 String interpolation

`"text {expr} more"` evaluates each `{expr}` left to right and displays it.
Integers display in decimal, `bool` as `true` or `false`, and `str` as its
contents. Interpolation works directly in `say`, or where a `String`
is expected, as in `let text: String = "count {n}";`. Untyped stored
interpolation is rejected (`T0031`).

### 6.4 Blocks and control flow

- `{ stmts; tail }` is an expression whose value is `tail`, or `()`.
- `if c { } else { }` is an expression. Without `else` it must have type `()`.
  Both arms must have the same type unless one is `!`. The condition must be
  `bool`. There is no truthiness.
- `while c { }` has type `()`.
- `loop { }` has type `!` unless its body contains `break`, in which case it is `()`.
- `for name in start..end { }` runs `name` from `start` up to but excluding
  `end`. `start..=end` includes `end`, and stops there without computing
  `end + 1`, so `0..=255` over `u8` cannot overflow. Both bounds must have the
  same integer type (`T0028`), defaulting to `i64`. They are evaluated once,
  before the first iteration. An empty range runs zero times.
- `for name in array { }` iterates over a copy of the array's elements, in
  order. Iterating anything else is `T0066`.
- The `for` variable is immutable and scoped to the body. `_` discards it. A
  `for` loop has type `()`.
- `break` and `continue` apply to the innermost loop. Outside a loop they are `T0029`.

### 6.5 `match`

```train
enum Cargo {
    Empty,
    Coal(u32),
    Passengers(u32, bool),
}

fn load(cargo: Cargo) -> u32 {
    match cargo {
        Cargo.Empty => 0,
        Coal(tons) => tons,
        Passengers(n, true) => n,
        _ => 1,
    }
}
```

`match` evaluates its scrutinee once and runs the first arm whose pattern
matches. All arms must have the same type (`!` arms excepted). Patterns:

| Pattern | Matches |
|---|---|
| `_` | anything |
| `name` | a **unit variant** of the scrutinee's enum if one is called `name`, otherwise anything, binding it to `name` |
| `Variant(p, ...)`, `Enum.Variant`, `Enum.Variant(p, ...)`, `module.Enum.Variant(...)` | that variant, with fields matching the sub-patterns |
| `42`, `-1` | an equal integer |
| `true`, `false` | that boolean |

Sub-patterns inside a variant may be any pattern, including further variants
(`Some(Some(n))`, `Signal(Red, true)`). A pattern that cannot match the
scrutinee's type is `T0061`.

**Exhaustiveness:** a `match` must cover every value (`T0060`). Enum variants
and `bool` values are tracked through any depth of nesting, including
combinations of fields (`A(true, X)`, `A(false, _)`). Integers and `str` need a `_` or binding arm.

### 6.6 Conversions with `as`

`expr as T` converts an integer, float, `bool` or `char` to the integer type
`T`. A float converts by truncating toward zero, and panics if the result does
not fit or the value is NaN. An integer or float converts to `f32` or `f64`,
rounding to the nearest representable value. `f32` and `f64` convert to each
other.
`bool` converts to `0` or `1`, and `char` to its scalar value. A `u8`
converts to `char` (`65 as u8 as char` is `'A'`). A `u32` converts to `char` if it is a Unicode scalar. Surrogates and values above U+10FFFF panic. No other type converts to `char`. Integer conversions are **checked**: if the value does
not fit in `T` (for example `256 as u8` or `-1 as u64`), the program panics
with ``value out of range for `T` in `as` conversion``. A literal that cannot
fit is a compile-time error (`T0027`). Other conversions are `T0069`. `as`
binds tighter than binary operators and looser than prefix ones:
`-a as i32 * b` is `((-a) as i32) * b`.

*Proposed:* explicit wrapping and saturating conversion functions.

## 7. Built-in functions

| Function | Behaviour |
|---|---|
| `say(x)` | Writes `x` to standard output followed by `\n`. `x` may be an integer, float, `bool`, `char`, `str`, `String` or interpolated string. All parts are evaluated first and then written as one line, so the lines of two tasks do not mix. |
| `assert(c)` | If `c` is `false`, panics with `assertion failed at <file>:<line>:<col>`. |

## 8. Panics

A panic writes `train: panic: <message>` to standard error and terminates the
process with exit status **101**. Panics do not unwind and run no cleanup.
Termination uses C `_Exit` so concurrent worker panics cannot run process-exit
handlers simultaneously. Generated panic diagnostics use a single write.

A stack overflow is the panic `stack overflow`. In a library, or in a program
cross-linked for another target, it ends the process with the system's own signal.

## 9. Ownership and memory safety

### 9.1 Transfers

`let b = move a;` transfers a named local to a new binding. This applies
even to scalars. The source cannot be read, borrowed, moved again, or
partially written until a whole assignment initializes it. Reassignment
requires a mutable source. Every path reaching a read must initialize it,
including paths through loops. Ordinary bindings and arguments copy values.
The compiler checks concrete function bodies after monomorphisation.

### 9.2 Scoped loans

```train
depart {
    let mut n = 3;
    { let r = &n; say(r); }
    { let w = &mut n; w += 4; }
    say(n);
}
```

An alias names the original storage directly. Shared loans allow reads
and other shared loans. Exclusive loans require a mutable owner and
prevent direct owner access. The loan lasts until the end of the declaring
block, even if a new variable shadows the alias. A loan covers the whole
local. Reading the alias into a result, argument or field copies its value.
Aliases have no independent reference type. Neither moving nor reborrowing
an alias is supported. `self` cannot be transferred.

### 9.3 Unsafe calls

An `unsafe fn`, at the top level or in an `impl` block without a trait, declares a
caller obligation. Its calls require
an enclosing `unsafe("reason") { ... }` expression with a nonempty literal
reason without braces. This applies inside unsafe functions too. A block
authorizes calls only in that lexical region. Bounds, arithmetic, move and
borrow checks remain active. The only unchecked operations are C imports
(11.6), using the memory a `Ptr` points at (11.6) and the raw storage
primitives (9.5). The compiler cannot verify the truth of the given reason.

### 9.4 Storage lifetime

Collection writes allocate replacement buffers. TIR tracks live values
backward across control flow. The runtime reclaims unreachable frame
buffers at grouped local scope ends, unconditional jumps and normal
returns. Live results and mutable receiver updates survive in the caller.
A matching integer bit pattern can conservatively retain a buffer until
a later cleanup. Normal exit releases remaining program buffers. Panic
terminates without unwinding. User-defined destructors, first-class
references, partial moves and non-lexical loans are *Proposed*.

See [RFC 0001](rfcs/0001-ownership.md) and the
[memory-safety audit](MEMORY_SAFETY_AUDIT.md).

### 9.5 Raw storage primitives

Built-in operations read, write, allocate and free memory by address
([RFC 0004](rfcs/0004-raw-storage-and-no-core.md)). An address is a `u64`.

| Call | Result | Meaning |
|---|---|---|
| `Raw.alloc(bytes: u64)` | `u64` | Address of a new block of at least `bytes` bytes (one byte when `bytes` is 0), every byte zero, aligned for a 64-bit word. Panics with `allocation failed` when the memory cannot be had |
| `Raw.free(addr: u64)` | `()` | Releases a block that `Raw.alloc` returned |
| `Raw.read8(addr: u64)` | `u8` | The byte at `addr` |
| `Raw.write8(addr: u64, value: u8)` | `()` | Stores a byte |
| `Raw.read64(addr: u64)` | `u64` | The 64-bit word at `addr`, in the machine's byte order |
| `Raw.write64(addr: u64, value: u64)` | `()` | Stores a 64-bit word |
| `Raw.copy(to: u64, from: u64, bytes: u64)` | `()` | Copies `bytes` bytes; the two ranges may overlap |
| `Raw.secret()` | `u64` | A random number from the operating system, never 0 and the same for the whole run |
| `Raw.string_addr(s: String)` | `u64` | Address of the first byte of `s`. The string is not copied or moved |
| `Raw.string_byte(s: String, i: u64)` | `u8` | Checked byte at index `i`; the string is not copied or moved |
| `Raw.string_from(addr: u64, bytes: u64)` | `String` | A new `String` holding a copy of the `bytes` bytes at `addr` |
| `Raw.panic("message")` | never | Stops the program like a failed built-in check: prints `train: panic: message` and exits with status 101. The argument must be a string literal without interpolation (T0021) |

`Raw` is a built-in namespace, not a type or a value: only the call form
`Raw.name(arguments)` exists. A local variable, a type or a boarded carriage
named `Raw` takes precedence, so `Raw.alloc(...)` then means what it meant
before. Arguments are evaluated left to right and checked against the
parameter types above (T0021, T0023); an unknown name is T0039.

The primitives are reserved for the core library. In any other carriage a
call is error T0090, inside or outside `unsafe`:

```train
// error: T0090
depart {
    let p = unsafe("an unsafe block is not enough") { Raw.alloc(8) };
}
```

The switch `--unstable-raw` (`trainc`, `trainself` and `train`) lifts that
restriction for every carriage of the program. It is unstable: it exists for
experiments and for the compiler's own tests, cannot be requested from source
text or a manifest. With or without the
switch, a call must be inside an `unsafe("reason") { ... }` block (T0083
otherwise), and a closure body cannot contain one. `Raw.panic` is the
exception: it touches no memory and needs no `unsafe` block.

```text
depart {
    let p = unsafe("a fresh block of two words") { Raw.alloc(16) };
    unsafe("both offsets are inside the block") {
        Raw.write64(p, 7);
        Raw.write8(p + 8, 255);
    };
    say(unsafe("written above") { Raw.read64(p) });   // 7
    unsafe("allocated above, not used again") { Raw.free(p); };
}
```

Only argument types are checked. Inside the `unsafe` block the program
promises that every address read or written lies in a live block from
`Raw.alloc`, that a word is read or written only at a multiple of 8, and that
a block is freed once and not used afterwards. Otherwise the behaviour is
undefined. Address arithmetic is ordinary `u64` arithmetic and panics on
overflow.

A block is not owned by any value: it is not freed when a variable goes out of
scope, and copying a struct that holds an address copies the address, not the
block. `String`, `Vec`, `Slice` and every other value keep their checked
ownership. Typed access (`read`/`write` of an arbitrary `T`) and
`size_of`/`align_of` do not exist, and nothing yields the address of a `Vec`,
a slice or any other value.

`Raw.string_addr`, `Raw.string_byte` and `Raw.string_from` are the operations that meet a
`String`. `Raw.string_byte` checks the index before loading and never exposes an address. The address `Raw.string_addr(s)` returns is good for reading
`s.len()` bytes until `s` is next changed, moved or dropped; the program
promises not to use it after that and never to write through it (the bytes
may be shared with copies of `s`). `Raw.string_from` copies, so the new
`String` is an ordinary owned value; the program promises that the bytes are
readable and are valid UTF-8.

### 9.6 Compiling without the core prelude

`--no-core` (`trainc`, `trainself` and `train`) compiles a program without the core
library: its directory is not looked for and `prelude.carriage` is not read,
so `Option` and `Result` are not declared. Everything else in this
specification is unchanged; no check is relaxed.

A carriage may declare its own `Option` or `Result`, as it may in an ordinary
build, and `?` and `iter(...)` loops then use those. Any other use of either
name in a carriage that does not declare it is error T0091: in a type, as
`Option.Some(...)` or `Result.Err(...)`, in a pattern, through `?` (which
matches on `Result`) and through `for x in iter(v)` (which matches on
`Option`). When a program has T0091 errors, only they are reported.

Under `--no-core` a `String` also has only the operations the compiler builds
in (`new`, `from`, `len`, `push`, `push_str`). Any other method or associated
function of `String` is error T0091, since the core library would have
declared it:

```text
// error: T0091   (with --no-core)
depart {
    let s = String.from("carriage");
    say(s.slice(0, 3));
}
```

### 9.7 The core library

The core library is one carriage, `prelude.carriage` in the core directory,
that every program is compiled with. It may hold `struct`, `enum`, `fn` and
inherent `impl` items. Anything else (a trait, a trait implementation, a
`native`, `async` or `signal` declaration, `board`, `depart`) is error T0093
and is left out.

What a program sees of it:

- its `pub` structs and enums, in every carriage, without `board` and without
  a qualifier. A carriage that declares a type of the same name uses its own;
- the `pub` methods and associated functions of those types;
- the `pub` methods and associated functions it declares for `String`.

Its functions and its types that are not `pub` are its own: a program cannot
name them, and they never clash with a program's names. Calling a method that
is not `pub` from outside is error T0033.

The core library is the one place where `impl String { ... }` is allowed
(elsewhere T0062), and where the raw storage primitives may be used without
`--unstable-raw` (9.5). An `impl` block for `Vec<T>`, `Slice<T>` or another
built-in type is T0013 there as anywhere else.

The compiler's own operations of `String` are `new`, `from`, `len`, `push` and
`push_str`. They always come first: a core library that declares a method
with one of these names is rejected with T0092, so a call never changes
meaning depending on the core library in use. `Vec` (`new`, `from`, `len`,
`push`, `pop`, `slice`) and `Slice` (`len`) are entirely built in.

Core code that a program does not reach is not compiled into it.

The stock core library declares `Option<T>`, `Result<T, E>`,
`String.slice` and `String.byte`.

## 10. Implementation-defined behaviour

- `say` ends a line with `\n` on every system. On Windows a program puts standard output and
  standard error into binary mode when it starts; a library leaves them as its host has them.
- Floats display as the shortest C `%g` form that reads back as the same value
  (`0.1`, `3`, `1e+21`, `2.5e-08`), with `NaN`, `inf` and `-inf` for special
  values. An `f32` uses `f32` precision (`0.33333334`). Formatting uses the C
  library (`__stdio_common_vsprintf` on Windows, `strfromd` elsewhere, which
  needs glibc 2.25 or later).
- Stack overflow from deep recursion is a panic (section 8).

## 11. Advanced language

### 11.1 Local expression closures

```train
depart {
    let mut offset = 3;
    let add = |x: i64| x + offset;
    offset = 9;
    assert(add(1) == 4);
}
```

Declare a closure with immutable `let` and no binding type annotation.
Parameters may be annotated or inferred at each call. Use `||` for zero
parameters. Free value identifiers are captured as snapshots at declaration.
Direct calls evaluate arguments once and expand into checked local bindings
and the expression. Captures are immutable. Active closure names cannot be
shadowed by ordinary local, loop, pattern or task-result bindings or used as
first-class values (`T0084`). Scope ends at the declaring block.
Bodies support literals, identifiers, arithmetic, comparisons, casts,
fields, indexing, array literals, calls and value-receiver method calls.
Block/control-flow bodies, struct literals, qualified static receivers,
nested closure calls and `?` in closure bodies are unsupported. Closures that
escape their block are written as function values (below); mutable captures
are *Proposed*.

#### Function values

```train
fn apply(f: fn(i64) -> i64, x: i64) -> i64 { f(x) }
fn adder(n: i64) -> fn(i64) -> i64 { |x| x + n }
fn double(x: i64) -> i64 { x * 2 }
depart {
    let add5 = adder(5);
    say(apply(add5, 10));        // 15
    say(apply(double, 4));       // 8
}
```

`fn(T1, ..., Tn) -> R` is the type of function values (`-> R` is omitted for
`()`). A function value is created by:

- naming a concrete, safe, free function of the current module (not a method,
  generic, `async`, signal or C import); or
- a closure literal in value position: a function argument, a returned value,
  a `let` with a type annotation, a struct field or any other expression
  that is not the initializer of an unannotated `let`.

Closure parameter types come from annotations or from the expected function
type; a parameter with neither is T0088. The body is checked as its own
function: `break` and `continue` cannot leave it, `unsafe` blocks around it
do not apply inside it, and `return` (including `?`) needs a known result
type. Calling a local of function type, `f(args)`, calls the value; such a
local shadows a function of the same name. An element or the result of a call
can be called directly, `fs[0](1)` and `pick(3)(4)`; the function value is
evaluated before the arguments. One in a struct field must be bound to a local
first, because `s.f(1)` calls a method.

A closure captures, by copy, every outer local it reads, at the moment it is
created. Heap values (`String`, `Vec`) are shared copy-on-write, so later
changes to the original are not seen by the closure. Captured variables are
read-only inside the closure (T0088), and borrowed `&`/`&mut` aliases cannot
be captured (T0088). Function values cannot be compared or displayed, and
cannot cross worker, signal or C boundaries. The capture environment is
reclaimed by the same deterministic frame cleanup as other heap values.

### 11.2 Custom iterators

`for item in iter(value) { ... }` evaluates `value` once and calls `next()`
repeatedly on a private mutable copy. The method returns `Option<T>` with
`Some(item)` for a value or `None` to terminate. The loop supports `_`,
`break` and `continue`. Ordinary range, array, vector and slice forms are
unchanged. `iter(...)` in this position does not call a function named `iter`.

### 11.3 Fallible values

The prelude is the core library's `prelude.carriage`, read from the `core/`
directory at compile time (an unavailable or incompatible core library is
`T0089`). The stock one supplies `enum Option<T> { None, Some(T) }` and
`enum Result<T, E> { Ok(T), Err(E) }`. Module-local declarations with these
names take precedence. Postfix `?` evaluates a Result expression once. An
`Ok` yields its payload and `Err` reconstructs the error and returns from
the current function. The enclosing function must return a compatible
Result; no automatic error conversion occurs. Both variant names resolve
in the current module. Ordinary match and return checks apply.

```train
fn double(n: i64) -> Result<i64, i64> {
    let r: Result<i64, i64> = Result.Ok(n);
    Result.Ok(r? * 2)
}
```

### 11.4 Structured workers

```train
async fn square(n: i64) -> i64 { n * n }
depart {
    track {
        let a = square(4);
        let b = square(5);
    }
    assert(a + b == 41);
    assert(await square(7) == 49);
}
```

Workers are module-local concrete free functions with at most 64 parameters
and a result, each of a scalar type (integers, floats, `bool` or `char`). All
task arguments in a nonempty `track`
group are evaluated before any worker starts. All workers start on native
OS threads before the first join. Results are joined in declaration order
and become immutable locals in the enclosing block. `await worker(arg)`
starts and joins one worker. Ordinary calls to workers are rejected
(`T0086`). Heap values, references and native handles cannot cross this
ABI.

#### Task handles and cancellation

```train
async fn spin(limit: i64) -> i64 {
    let mut n = 0;
    while n < limit {
        if cancelled() { return -1; }
        n += 1;
    }
    n
}
depart {
    let a = spawn spin(10);
    let b = spawn spin(9223372036854775807);
    cancel b;
    say(await a);
}
```

`let h = spawn worker(args);` evaluates the arguments, starts the worker and
binds a task handle. The handle is used only by `await h`, which joins the
worker and yields its result, or by `cancel h;`, which sets the worker's
cancellation flag, waits for it to finish and discards its result. On every
path through the function, each handle must be awaited or cancelled exactly
once, and it must not be read, copied into other values, passed, returned or
overwritten. Violations are T0087. `await` or `cancel` of a name that is not
a `spawn` handle in the same function is T0084.

Cancellation is cooperative. Inside an `async fn`, `cancelled()` returns
whether the running worker has been asked to stop; it is always `false` on the
main thread. A worker that never checks keeps running until it returns, and
`cancel` waits for it. Cancelling a worker does not cancel tasks that worker
spawned.

### 11.5 Typed signals

Declare a module-local queue with `signal messages: i64;`. Send with
`emit messages(42)` and receive with `listen messages()`. Payloads may be
`bool`, `i32`, `u32`, `i64`, `u64`, `f32` or `f64`. Each signal is a
synchronized FIFO shared by workers in the process. Receive blocks until
a message arrives; a missing producer can deadlock. Queues are unbounded
and unconsumed messages are released on normal process exit. Floating-point
payloads retain their bit representation. Concurrent output can interleave.

### 11.6 C imports

```train
unsafe extern "C" fn abs(x: i32) -> i32;
depart {
    say(unsafe("C abs accepts this representable magnitude") { abs(-42) });
}
```

Imports are concrete free-function declarations ending in a semicolon, private to
their carriage unless marked `pub`. The scalar ABI supports `i8`, `u8`, `i16`, `u16`, `i32`, `u32`,
`i64`, `u64`, `f32`, `f64`, `bool` (C `_Bool`) and `Ptr<T>` arguments and results, or no
result; C structs are described below. A `str` argument is passed as a NUL-terminated `const char*` to the
literal's bytes; an embedded `\0` ends the C string early, and the callee must
not write through or keep the pointer. `str` results are rejected: declare
`Ptr<u8>` and copy the text (below). The narrow
integer ABI uses signed or unsigned extension as appropriate. Calls require a reason-bearing
unsafe block. Reserved runtime symbols are rejected. Several carriages of
one program may import the same symbol when their declarations agree in
parameter and result types; declarations that disagree are rejected
(`T0085`), and so is a second import of a symbol in the same carriage
(`T0025`). The programmer must ensure the linked
symbol has the declared ABI and obeys its contract. Imports resolve through
the platform linker. `trainc --link PATH` may be repeated when building an
executable. Paths are supplied to the linker in argument order after Train's
objects. Windows accepts `.obj`, `.o` and `.lib`; Unix accepts `.o` and `.a`.
Inputs must exist and be built for the target. On Windows every executable
is also linked with the system's socket library (`ws2_32`), so that imports
of socket functions resolve without a linker option. `trainc --link-lib NAME`
links a system library by name (`-lNAME` on Unix, `NAME.lib` with MSVC);
names use letters, digits, `_`, `-`, `.` and `+`. The compiler cannot verify the
foreign ABI. This option is incompatible with `--check` and object or TIR output.

#### Pointers

```train
unsafe extern "C" fn getenv(name: str) -> Ptr<u8>;

depart {
    let home = unsafe("getenv returns null or a C string") { getenv("HOME").text() };
    match home {
        Option.Some(path) => say(path),
        Option.None => say("not set"),
    }
}
```

`Ptr<T>` of the core library is an address: C's `T *`. `T` is a fixed-width
number, `bool`, another `Ptr` or an `extern "C"` struct or union (below); anything else
is `T0085`. A pointer is a plain
value. It owns nothing, nothing frees its memory, and nothing knows whether the
memory is still there. `Ptr<u8>` serves as `char *` and as `void *`.

| Safe | |
|---|---|
| `Ptr.null()`, `Ptr.from_addr(n)` | The type comes from where the value goes |
| `Ptr.alloc(n)` | A new block for `n` values, every byte zero |
| `p.addr()`, `p.is_null()`, `p == q` | The address as a `u64`, and comparisons |
| `p.offset(n)` | The address `n` values further on, or back |
| `p.cast()` | The same address as another pointer type |
| `s.to_c()` | A `Ptr<u8>` to a copy of the `String` with a NUL after it |

| In an `unsafe` block | |
|---|---|
| `p.read()`, `p.write(v)` | The value at the address. Null is the panic `null pointer` |
| `p.text()` | `Option<String>`: a copy of the C string at the address. `None` for null and for bytes that are not UTF-8 |
| `p.free()` | Releases a block of `Ptr.alloc` or `to_c`; not memory from C |

#### Structs

```train
extern "C" struct Point { x: i32, y: f64, next: Ptr<Point> }

extern "C" struct Handle {}   // only C knows what is inside
```

An `extern "C" struct` is a Train struct whose layout in memory is the one C
gives a `struct` with these fields in this order, padding included. The fields
are types that a `Ptr` can point at, or arrays of them, which lie inside the struct as in
C. The struct has no type parameters (`T0085`). `p.read()` copies a whole struct out of memory and `p.write(v)` a whole one in;
the padding is not written. One without fields stands for a type that a library
keeps to itself: it is only of use behind a `Ptr`.

An import takes and returns these structs, and unions, by value (D-121):
`unsafe extern "C" fn scale(p: Point, by: f64) -> Point;`. The limits: not a struct
without fields, not in an import with `...`, not in a callback, and not in an export; there a
`Ptr` does it (`T0085`). With `trainself` such a call needs clang, so
`--backend native` refuses it. `trainc` makes it on x86-64 only.

#### Unions

```train
extern "C" union Data { number: i32, real: f64, at: Ptr<u8> }
extern "C" struct Event { kind: u32, data: Data }
```

The members of an `extern "C" union` start at the same byte, and it is as large and
as aligned as C makes it. `union` is a word only after `extern "C"`. A value is made from
exactly one member, `Data { real: 1.5 }` (`T0038`); bytes outside that member are zero.
Reading another member gives what C reads from the same bytes, and needs no
`unsafe`: members are plain values, any nonzero byte is a true `bool`, and an address
only matters when a `Ptr` is used. A member cannot be changed on its own
(`T0085`); assign a whole value.

#### Callbacks

```train
unsafe extern "C" fn qsort(base: Ptr<i32>, n: u64, size: u64, order: fn(Ptr<i32>, Ptr<i32>) -> i32);

pub extern "C" fn rising(a: Ptr<i32>, b: Ptr<i32>) -> i32 {
    unsafe("qsort passes two elements") { if a.read() < b.read() { -1 } else { 1 } }
}
```

A parameter of a function type in an import is a C function pointer. Its own
parameters and result are types an import can have, other than `str` and function
types. The argument is the name of a `pub extern "C" fn` (11.7) of the same
carriage: nothing else has a C entry point, so a closure, a variable or another
function is `T0085`. State reaches the callback through a `Ptr` that C hands on.

#### Variable arguments

```train
unsafe extern "C" fn snprintf(to: Ptr<u8>, size: u64, format: str, ...) -> i32;
```

An import whose last parameter is `...` takes more arguments after the named ones: numbers,
`bool`, `Ptr` and literal text (a `String` goes through `to_c()`). C receives
an integer or `bool` as a 64-bit value extended from its type, of which it reads the part that its format
names, and an `f32` as a `double`. There is at least one named parameter and at
most 8; neither they nor the result are floats, structs or functions; a call has at most 16
arguments (`T0085`). Nothing compares the arguments with the format: `%s` with a
number is undefined behaviour, as in C.

#### Bindings from a header

`pub unsafe extern "C" fn` lets other carriages call the import; the call needs its
`unsafe` block there too. `train bind zlib.h > src/zlib.carriage` writes such a
carriage from a C header, which clang reads; what follows `--` goes to clang
(`-- -Iinclude`). It holds what the header itself declares, not what other headers
it includes declare, and the types these functions need from anywhere.

- `char *` and `void *` are `Ptr<u8>`; an enum is `i32`, and its constants are functions
  (`RED()`). A name that is a word of Train gets a `_`.
- A struct with bit fields, packing or its own alignment is written without fields, so
  only a `Ptr` to it can be used.
- A comment names each function that has no import, and why: a struct whose layout
  Train cannot repeat passed by value, `long double`, a function pointer as the result, or a function that the header
  itself defines. Macros are not translated.
- The sizes are those of the platform where it ran: `long` has 32 bits on Windows. Use
  platform variants of the carriage (`zlib.windows.carriage`) when that matters.

Projects and tickets can supply the same inputs in `manifest.freight`:

```text
freight {
    name: "example"
    version: "0.1.0"
    native { fixture: "native code/fixture.lib" }
}
```

Relative paths resolve from the project root, and aliases determine link order
lexicographically. Absolute paths are also allowed. Automatic library
discovery remains *Proposed*.

### 11.7 C exports and shared libraries

```train
pub extern "C" fn area(w: i32, h: i32) -> i32 { w * h }
```

A `pub extern "C" fn` is an ordinary function, which other carriages can call,
that C can call too. Its C symbol is its name without the carriage. It is a
free function without type parameters; parameters are `i8` to `i64`, `u8` to
`u64`, `f32`, `f64`, `bool` or `Ptr<T>` (11.6), and so is the result, if there is one. Text and
other values that own memory cannot cross. The symbol is an ASCII name that is
not a word of C or C++, `main`, a type or limit of `stdint.h` (no name ends in
`_t`, or starts with `INT` or `UINT`), or a name the runtimes use (`malloc`,
or one that starts with `_`, `rt_` or `train_`, for example). A program exports a
symbol once and does not import it as well. Violations are `T0085`, and an ABI
other than `"C"` is `T0084`.

A **shared library** holds the exported functions of its entry file and of every
carriage and package it boards, and shows no other symbol. It has no `depart`
that runs, and needs none. `trainc lib.train --emit lib [--header FILE]` and
`trainself lib.train --shared [--header FILE]` write `liblib.so`,
`liblib.dylib` or `lib.dll`; `train assemble --lib` builds `src/lib.carriage`
of a project to `build/<profile>/` with a C header beside it. A library that
exports nothing is an error. The native back end (`--backend native`) does not
make libraries.

Any thread of the host may call an exported function, several at once. Nothing
has to be started or stopped. A panic in the library ends the whole process
with status 101, as in a Train program.

## Experimental bootstrap interpreter

The separate [Train compiler prototype](../bootstrap/main.train) accepts
the [bootstrap subset](GRAMMAR.md#experimental-bootstrap-subset). It
reads one program from standard input and compiles the entire stream to
in-memory postfix bytecode before executing it. Integer literals range from
0 through 9223372036854775807. All operations use checked i64 semantics.
Division truncates toward zero. A binding becomes visible after its
initializer and can shadow an earlier binding. Each say prints one number.
Syntax errors go to stdout followed by an assertion panic (exit 101).
Positions count bytes from zero after the C runtime's input translation.
The input limit is 4096 bytes and recursive expression depth is limited to
48, counting nested operands as well as parentheses. This prototype is
outside the stable language compatibility guarantee.

## Self-hosting native subset

The experimental compiler in bootstrap/self accepts the
[native subset grammar](GRAMMAR.md#self-hosting-native-subset).
It emits C for Linux x86-64. The default trainc remains unchanged.

- ASCII names are case-sensitive. Comments can nest inside block comments.
  Diagnostics use one-based lines and zero-based half-open byte spans
  relative to the current file. A span identifies the token at detection.
- Scalar types are `bool`, `i8`, `i16`, `i32`, `i64`, `u8`, `u16`, `u32` and
  `u64`. Functions take up to eight scalar parameters, return one scalar and
  end with an explicit return.
  Calls can target the current function or earlier declarations.
  Arguments and binary operands evaluate left to right. Checked arithmetic,
  including division and remainder, terminates with status 101 on failure at
  the type's width. Unsigned underflow is an overflow.
  Comparisons produce conditions. Conditions and integers cannot substitute
  for one another. Branches and loops introduce lexical scopes.
- `bool` has the literals `true` and `false`, the operators `&&`, `||`, `!`,
  `==` and `!=`, and can be a condition, parameter, return value or local.
  `&&` and `||` short-circuit.
- Integers and bools never convert implicitly. `as` converts between integer
  types, and casting a `bool` to an integer type yields 0 or 1. An
  out-of-range `as` terminates with status 101. Casting to `bool` is rejected.
  Unsigned negation is rejected. Mismatched operand, argument, return and
  assignment types are rejected with `type mismatch [T0021]`.
- A literal takes the type expected by its context and is range checked
  against that type. A literal written as the left operand of a binary operator
  takes i64, so `0 - x` with an i32 `x` is rejected. Bind the left operand to
  a local of the right type first, such as `let zero: i32 = 0;`.
- Locals infer their type from the initializer, so `let x = y;` takes the type
  of `y`. A bool local needs an explicit `: bool` annotation, and `let x = 1 < 2;`
  is rejected. Fixed arrays of scalars can be mutable and are initialized with
  a repeated value or a list. Lengths are decimal constants from 1 to 4096. Indexing checks
  both bounds. Assignment requires mutability. Arrays cannot be passed or
  returned.
- A single board declaration selects either the rt runtime or one explicit
  carriage file. A carriage declares its name and exports pub functions.
  The driver supplies the module path explicitly. Module calls in the
  entry file require qualification. Runtime calls use the signatures in
  bootstrap/self/rt.carriage. Only designated parameters accept literal
  strings. The runtime includes bounded word storage and stream I/O.
- Owned values use the value semantics of the owned sequences section, with
  the limits below. `String` and `Vec<T>` (`T` a scalar, including `bool`)
  can be locals, parameters and returns. A plain literal is `str`. A literal
  with `{expr}` interpolation is a `String` where a `String` is expected, as in
  `let s: String = "n = {n}";`, and is rejected elsewhere (`T0031`).
  `String.new()`, `String.from(text)`, `Vec.new()` (which needs a `Vec<T>`
  expected type) and `Vec.from(a)` for a fixed array local or `Vec.from([a, b])`
  create values. The element type of a literal list comes from the expected
  type or the first element. `len()` returns a `u64` on both types. On a
  mutable String, `push_str(text)` appends a `str` or `String`. On a mutable
  Vec, `push(x)` appends an element and `pop()` returns the last one. Popping
  an empty Vec panics with `pop from empty vector`. `v[i]` reads an element,
  and `v[i] = x` or `v[i] += x` writes one. Indexes of any integer type are
  checked and out of range panics with `index out of bounds`. Writes need
  `mut`. `say` prints a String and `==` and `!=` compare two Strings.
  Bindings, arguments, returns and assignments copy owned values.
  Unsupported and rejected with a diagnostic: `slice`, `for` over a String or
  Vec, `push` of a character, indexing a String, method calls on a call result,
  compound assignment to a String, owned array elements, `say` of a Vec, and
  the `move` keyword, which is an undefined name.
- Owned values are never freed before the process exits, and the subset does
  not implement the ownership and borrow checks of §9. Allocation failure
  terminates with status 101 and `train: panic: allocation failed`.
- Combined input occupies at most 199900 bytes including an EOF slot per
  file. Block and expression parsing share a nesting budget of 64. Runtime
  recursion and local arrays use the native stack. Unsupported constructs
  are outside the subset and the 1.x compatibility guarantee.

## Contextual surface spellings

Train supports the alternative spellings in [the grammar](GRAMMAR.md#contextual-alternative-syntax). They are simply alternate representations of the same declarations, bindings and checked assignments. They introduce no different runtime, type inference, ownership, or arithmetic behavior. Existing identifiers remain available in ordinary identifier contexts. The canonical Train syntax continues to be used in standard library examples.
