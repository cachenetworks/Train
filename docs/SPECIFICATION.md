# Train Language Specification

**Status:** draft, tracking compiler v0.1.1. This document describes what is
**implemented**. Material marked *Proposed* is design intent only. The compiler
rejects proposed features with diagnostic `T0013`.

The concrete syntax is in [GRAMMAR.md](GRAMMAR.md).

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
looks for `NAME.carriage` in the boarding file's directory, then in any extra
search directories (`train test` adds the project's `src/`). A missing module
is `T0032`. Boarding the same module twice in one file is `T0025`. The entry
module cannot be boarded. Modules may board each other in cycles: they hold
only functions, so there is no initialisation order to resolve.

### 1.3 Namespaces and visibility

Each module has its own function namespace. Inside a module, `f(...)` calls
that module's `f`. Another module's function is called as `NAME.f(...)`, which
requires `board NAME;` in the calling file (`T0032`) and that `f` is declared
`pub fn` (`T0033`). Built-ins (`say`, `assert`) are only reachable unqualified.

## 2. Lexical structure

- Source text is UTF-8. Files larger than 64 MiB are rejected (`T0006`).
- Whitespace separates tokens and is otherwise insignificant.
- Comments: `// line` and `/* block */`. Block comments nest.
- Identifiers: `[A-Za-z_][A-Za-z0-9_]*`, excluding reserved keywords.
- Integer literals: decimal digits with optional `_` separators. A literal has
  no type of its own. Its type is inferred from context, and is `i64` when the
  context does not decide. A literal that does not fit its inferred type is
  an error (`T0027`). `-N` is checked as one value, so `-128` is a valid `i8`.
- String literals: `"..."` with escapes `\n \t \r \0 \\ \" \{ \}`, and `{expr}`
  interpolation (§6.3). `{{` and `}}` produce literal braces.

### 2.1 Reserved keywords

Implemented: `fn let mut if else while loop break continue return true false depart carriage board pub`.

Reserved for future use (using them gives `T0013`): `struct enum impl match for in as
unsafe async await track signal emit listen station couple halt`.

`say` and `assert` are **not** keywords. They are built-in functions in the
prelude (§7), and user code may not redefine them (`T0025`).

## 3. Types

| Type | Meaning | Size |
|---|---|---|
| `i8` `i16` `i32` `i64` | two's-complement signed integers | 1, 2, 4, 8 bytes |
| `u8` `u16` `u32` `u64` | unsigned integers | 1, 2, 4, 8 bytes |
| `bool` | `true` or `false` | 1 byte (0 or 1) |
| `str` | immutable, statically allocated UTF-8 string literal | pointer (8 bytes) |
| `()` | unit: the type of expressions that produce no value | 0 |
| `!` | never: expressions that do not complete (`return`, `break`, `continue`, a `loop` with no `break`) | — |

`!` coerces to every type. All current types are *Copy*: using a value never
moves it, so the ownership rules (§9) do not yet restrict any program.

**No implicit conversions.** Values of different integer types cannot be mixed
(`T0021`, `T0028`). *Proposed:* explicit `as` conversions and checked
conversion functions.

*Proposed:* `i128`, `u128`, `isize`, `usize`, `f32`, `f64`, `char`, `String`,
arrays, slices, tuples, structs, enums, references, generics, traits, closures,
`Option`, `Result`.

## 4. Variables

```train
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

```train
fn name(p1: T1, p2: T2) -> R { body }
```

Omitting `-> R` means `-> ()`. The function's value is the block's tail
expression, or the value of an explicit `return expr;`. A non-unit function
whose body can complete without producing a value is an error (`T0021`).
Arguments are passed by value and evaluated left to right. The number of
arguments must match (`T0023`).

## 6. Expressions

### 6.1 Operators (highest precedence first)

| Precedence | Operators | Associativity | Operands |
|---|---|---|---|
| 6 | unary `-` `!` | prefix | `-`: signed integers. `!`: `bool` |
| 5 | `*` `/` `%` | left | same integer type |
| 4 | `+` `-` | left | same integer type |
| 3 | `==` `!=` `<` `<=` `>` `>=` | none (chaining is `T0010`) | same integer type. `==` and `!=` also accept `bool` |
| 2 | `&&` | left, short-circuit | `bool` |
| 1 | `\|\|` | left, short-circuit | `bool` |
| 0 | `=` `+=` `-=` `*=` `/=` `%=` | right | target must be a mutable variable |

Assignment expressions have type `()`.

### 6.2 Integer arithmetic semantics

Integer arithmetic is **checked in every build profile**. The following
operations *panic* (§8) instead of producing a wrapped or undefined result:

- `+`, `-`, `*`, unary `-`: a result outside the type's range.
- `/`, `%`: a divisor of zero, and `MIN / -1` or `MIN % -1` for signed types.

Division truncates toward zero. The sign of `%` follows the dividend
(`-17 % 5 == -2`).

*Proposed:* explicit wrapping, saturating and checked operations in the
standard library.

### 6.3 String interpolation

`"text {expr} more"` evaluates each `{expr}` left to right and displays it.
Integers display in decimal, `bool` as `true` or `false`, and `str` as its
contents. Interpolated strings currently may only appear directly as the
argument of `say` (`T0031`), because there is no owned string type yet.

### 6.4 Blocks and control flow

- `{ stmts; tail }` is an expression whose value is `tail`, or `()`.
- `if c { } else { }` is an expression. Without `else` it must have type `()`.
  Both arms must have the same type unless one is `!`. The condition must be
  `bool`. There is no truthiness.
- `while c { }` has type `()`.
- `loop { }` has type `!` unless its body contains `break`, in which case it is `()`.
- `break` and `continue` apply to the innermost loop. Outside a loop they are `T0029`.

## 7. Built-in functions

| Function | Behaviour |
|---|---|
| `say(x)` | Writes `x` to standard output followed by `\n`. `x` may be an integer, `bool`, `str` or interpolated string. Output is unbuffered. |
| `assert(c)` | If `c` is `false`, panics with `assertion failed at <file>:<line>:<col>`. |

## 8. Panics

A panic writes `train: panic: <message>` to standard error and terminates the
process with exit status **101**. Panics do not unwind and run no cleanup.

## 9. Ownership and memory safety

*Proposed design (Phase 4):* single ownership with moves, shared `&T` and
exclusive `&mut T` borrows, inferred lifetimes, and deterministic destruction.

**Current guarantee:** all values are fixed-size Copy scalars or pointers to
immutable static data. There are no references, heap allocations or unsafe
operations in the language, so a type-correct v0.1 program cannot perform an
out-of-bounds, dangling or aliased memory access. This argument rests on the
small language surface. It is not the output of a verified borrow checker, and
it will no longer hold once references are added.

## 10. Implementation-defined behaviour

- On Windows, standard output is written in CRT text mode, so `\n` appears as `\r\n`.
- Stack overflow from deep recursion is not detected by Train. The operating
  system terminates the process.
