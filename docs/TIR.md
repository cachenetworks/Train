# TIR: Train Intermediate Representation

**Status:** *Proposed design.* Nothing in this document is implemented. The
compiler still lowers the typed AST straight to Cranelift (DECISIONS D-003).
TIR must exist before the ownership and borrow checker (ROADMAP v0.3.0), and
this document is the plan for building it.

## 1. Why a new IR

Code generation today walks the typed AST. That works while every value is
plain data copied by value (D-009), but the next stages need things the AST
cannot express directly:

| Need | Why the AST is a poor fit |
|---|---|
| Moves and drops (owned `String`, collections, D-014) | Where a value is moved, and where it must be destroyed, depends on control flow. Drops must run on every exit path, including `break`, `return` and early returns from `match` arms. |
| Borrow checking (`&T`, `&mut T`) | Liveness and conflicting-borrow analysis are dataflow problems over a control-flow graph, as in Rust's non-lexical lifetimes. |
| Explicit runtime checks | Overflow, bounds and conversion checks are hidden inside codegen. Optimisations and diagnostics both want to see them. |
| A smaller backend | Cranelift lowering should be a mechanical translation of a few constructs, not 40 expression kinds. |
| Optimisation and testing | A textual, typed CFG can be dumped (`trainc --emit tir`), diffed and unit-tested. |

## 2. Position in the pipeline

```
source -> lexer -> parser -> AST -> type checker (TypeInfo, monomorphised instances)
       -> TIR builder -> [ownership/move check] -> [borrow check] -> [drop elaboration]
       -> [TIR optimisations] -> Cranelift lowering -> object -> linker
```

TIR is built **after monomorphisation**. Every type in TIR is concrete: no
`Ty::Param` and no generic templates. Each generic function, method or type
instance (D-015, D-016) becomes its own TIR body. This keeps every TIR
analysis free of generics, as in Rust's MIR after monomorphisation.

## 3. Structure

A TIR **program** is a list of bodies plus the type tables from `TypeInfo`.
A **body** (one per function, method instance and `depart`) has:

- **Locals** `_0 .. _n`, each with a concrete `Ty` and a debug name. `_0` is
  the return place and `_1 .. _k` are the parameters (`self` first). The
  others are `let` bindings, pattern bindings, `for` variables and
  temporaries.
- **Basic blocks** `bb0 .. bbm`. Each holds a list of statements and ends in
  exactly one terminator. `bb0` is the entry.
- A **span** on every statement and terminator, used for diagnostics, panic
  messages and debug info. This replaces today's per-expression source
  locations.

### 3.1 Places

A place is a local plus a list of projections:

```
place      = local { projection }
projection = .field(i)          -- struct field i
           | .variant(v).field(i)  -- payload field i of enum variant v (after a tag check)
           | [index_local]      -- array element; the bounds check is a separate Assert
```

The projection forms correspond to today's codegen `Place` (local, static
offset, dynamic index). In TIR they are explicit and typed.

### 3.2 Operands and rvalues

```
operand = copy place | move place | const value
rvalue  = use operand
        | binary op operand operand        -- unchecked; checks are separate Asserts
        | checked_binary op operand operand -- yields (value, overflowed: bool)
        | unary op operand
        | cast kind operand Ty             -- int/int, int/float, float/int, char
        | aggregate kind [operands]        -- struct, enum variant, array literal
        | repeat operand n                 -- [v; n]
        | discriminant place               -- enum tag
        | len place                        -- array length (a constant today)
        | ref place | ref_mut place        -- v0.3.0, once references exist
```

Before ownership lands, every operand on today's types is a `copy`. The TIR
builder decides between `copy` and `move` using one type property, `is_copy`:
scalars, `str` and aggregates made only of Copy types are Copy, and `String`
and other owning types are not.

### 3.3 Statements

```
assign place = rvalue
storage_live local / storage_dead local   -- scope boundaries, for borrow and drop analysis
nop
```

### 3.4 Terminators

```
goto bb
switch_int operand [value -> bb]* otherwise bb   -- if, while, match on tags, integer and char patterns
call fn(operands) -> place, next bb             -- direct calls only (monomorphised)
return
assert cond, message, next bb                   -- overflow, bounds, conversions, user assert
drop place, next bb                             -- inserted by drop elaboration (v0.3.0)
unreachable                                      -- exhaustive match fallthrough, after `!`
```

A `&mut self` call today returns the updated receiver (D-009). In TIR it is
an ordinary call whose extra result is assigned back to the receiver place.
Once references exist, it becomes a call taking `ref_mut place`, with no
copy-out. Everything after the call site in the CFG stays the same.

Runtime checks become explicit `assert` terminators:

```
_5 = checked_add(copy _1, copy _2)
assert !_5.1, "attempt to add with overflow", bb3
bb3: _3 = copy _5.0
```

This makes the panic paths visible to the borrow checker and to optimisation:
an assert whose condition is constant-folded to true can be removed.

## 4. Lowering from the typed AST

The builder visits expressions with a target "destination place" and a current
block, in the style of rustc's MIR builder:

| AST | TIR |
|---|---|
| `let x = e;` | `storage_live _x`, then lower `e` into `_x` |
| block | lower statements; `storage_dead` for its locals at the end (and on every exit edge) |
| `if c { a } else { b }` | lower `c` to a temp, `switch_int`, two arms writing the destination, join block |
| `while` / `loop` / `for` | header, body and exit blocks. `break` and `continue` are `goto`s through a loop-scope stack that also records which locals to `storage_dead` |
| `for x in a..b` | counter local, compare, `assert`-free increment (as today: `<` then `+1`, with no overflow at the end of `..=`) |
| `for x in array` | copy the array to a temp, then an index loop with `len` |
| `match` | evaluate the scrutinee to a place, then a decision tree of `switch_int` on `discriminant` and literals. Bindings are assigned from `.variant(v).field(i)` projections |
| `a && b` / `a \|\| b` | short-circuit blocks |
| `return e` | assign `_0`, `storage_dead` everything in scope, `goto` the single return block |
| `say` / interpolation | calls to runtime print functions, one per part |
| `assert(c)` | `assert c, "assertion failed at file:line:col", next` |

Short-circuiting, loops and `match` all produce real CFG edges, so the
analyses that need them come for free.

## 5. Analyses planned on TIR (v0.3.0)

1. **Move checking**: a forward dataflow of "maybe moved" bits per place. A
   use of a maybe-moved place is the planned `T0042` error ("use after move",
   in the reserved T0040–T0059 range).
2. **Borrow checking**: liveness of references plus conflict detection
   between `ref`/`ref_mut` and writes. This is a non-lexical-lifetimes
   design, intentionally simpler than Polonius, with no two-phase borrows at
   first.
3. **Drop elaboration**: insert `drop` terminators at `storage_dead` points for
   owning locals that are initialised, using drop flags where initialisation
   is only partial or conditional. This is what makes an owned `String` and
   growable collections sound.
4. **Definite initialisation**: the same dataflow as moves. It replaces the
   AST-level "binding must be initialised" rule once deferred initialisation
   exists.

## 6. Lowering TIR to Cranelift

- Locals that are never projected through a dynamic index become Cranelift
  `Variable`s, flattened into leaves as today (D-010). Locals that contain
  arrays get stack slots (D-012). The representation decisions stay the same
  and simply move to the TIR → Cranelift step.
- Each TIR block maps to one Cranelift block. `switch_int` maps to
  `brif`/`br_table`, and `assert` maps to `brif` into a shared cold panic block
  per message.
- Calls, enum layout and the runtime helpers are unchanged.
- Spans give `set_srcloc`, so `-g` keeps working (§3).

## 7. Text format and testing

`trainc --emit tir file.train` prints bodies like:

```
fn main.add(_1: i64, _2: i64) -> i64 {
    let _3: (i64, bool);
    bb0: {
        _3 = checked_add(copy _1, copy _2);                  // a.train:2:5
        assert(!copy _3.1, "attempt to add with overflow") -> bb1;
    }
    bb1: {
        _0 = copy _3.0;
        return;
    }
}
```

Tests in `crates/train-tir/tests/` would hold:
- golden TIR dumps for small programs;
- a TIR validator (every block has one terminator, types match, no use
  before `storage_live`), run on every test program;
- a differential test: the full `tests/run-pass` suite must give the same
  output through the TIR backend as through the current AST backend while
  both exist.

## 8. Migration plan

1. Add a `train-tir` crate with the data structures, the printer and the
   validator.
2. Build TIR for the full current language and validate it on every test
   program, still generating code from the AST.
3. Add the TIR → Cranelift backend behind `--backend tir`, and run the
   differential test until the outputs are identical.
4. Make TIR the default backend and remove AST codegen.
5. v0.3.0: add moves, references, borrow checking and drop elaboration on TIR,
   then the owned `String`.

## 9. Alternatives considered

- **Keep lowering from the AST and add ownership checks on the AST.** Drops
  on every exit path and non-lexical borrows need a CFG anyway. Rust tried
  AST-based borrow checking and replaced it with MIR borrow checking.
- **SSA as the TIR form.** Places with projections are easier to analyse for
  borrows than SSA values, and Cranelift already performs SSA construction.
  TIR therefore stays place-based, like MIR. Analyses can build SSA views
  if they need them.
- **Generic TIR, monomorphised later.** This would allow checking generic code
  once. Train already checks generic bodies opaquely in the type checker
  (D-015), so TIR does not need to, and staying concrete is simpler.
