# Ownership and borrow diagnostics: trainc inventory and self-host coverage

Reference: `crates/train-types/src/lib.rs` (loans, reservations, aliases) and
`crates/train-tir/src/ownership.rs` (flow-sensitive move analysis over the
TIR control-flow graph). Semantics: [RFC 0001](rfcs/0001-ownership.md).

Train ownership is explicit. Ordinary `let b = a;` copies (collections are
snapshotted). Only `let b = move a;` transfers, whole variables only; partial
moves do not exist, so there is no "move out of a field" diagnostic. Aliases
are scoped loans, `let r = &x;` and `let w = &mut x;`.

"Self-host" is `selfhost/src/check.carriage`. Coverage is for the constructs
the checker's ownership pass covers (scalars, structs, enums, String, Vec, match, if,
while, loop, for-range); methods, closures, slices and tasks are checked by the
later additions (D-054, D-059, D-080, D-088) and are listed at the end.

## T0080 use of possibly moved value

| Rule | trainc site | Self-host |
| --- | --- | --- |
| Reading a moved variable (any expression, including field and index reads, string interpolation, method receivers) | tir ownership `Read` | implemented |
| A second `move` of a moved variable | tir ownership | implemented |
| `&x` / `&mut x` of a moved variable | tir ownership | implemented |
| Compound assignment `x += 1` on a moved variable | tir ownership | implemented |
| Field or element assignment `p.f = v`, `v[i] = e` on a moved variable (no partial re-initialisation) | tir ownership | implemented |
| Whole assignment `x = e` re-initialises | tir ownership | implemented |
| Branch merge (`if`/`else`, `match` arms): possibly moved if moved on any path that falls through | tir ownership join | implemented (arms are independent, merged exactly) |
| Diverging branches (`return`, `break`, `continue`) do not flow into the merge | CFG | implemented |
| Loop back edges, `continue` and zero iterations | CFG | implemented (two passes plus `continue` states) |
| State after a loop includes every `break` state | CFG | implemented |
| Moved function parameters | tir ownership | implemented |

## T0081 conflicting borrow

| Rule | trainc site | Self-host |
| --- | --- | --- |
| Access to an owner during an exclusive loan | types `Ident` | implemented |
| `move` or `&mut` of an owner that has a loan | types `block` | implemented |
| `&mut` of an immutable owner | types `block` | implemented |
| Write (`x = e`, `x += e`, `p.f = e`, `v[i] = e`) to a mutable owner with a live loan | `check_write_loan` | implemented |
| Writing an immutable owner reports T0022 only, not T0081 | `check_write_loan` | implemented |
| Mutating method receiver reservation: arguments cannot write or mutate the receiver (`v.push(v.pop())`) | `reserve_receiver` | implemented for the built-in `String`/`Vec` mutators |
| Mutating method on a loaned owner | `reserve_receiver` | implemented |
| `move` / `&mut` of a reserved owner (block expression in an argument) | types `block` | implemented |

## T0082 unsupported ownership form

| Rule | trainc site | Self-host |
| --- | --- | --- |
| `move self` | types `block` | implemented |
| Moving or re-borrowing an alias | types `block` | implemented |
| Alias with `mut` or a type annotation | types `block` | implemented |

## Constructs added after the first inventory

| Code | Rule | Reason |
| --- | --- | --- |
| T0088 | closure captures an alias; closure writes a captured variable | implemented (closure checking, D-054) |
| T0087 | task handle misuse | implemented: a port of trainc's TIR validation (D-088) |
| T0030 | write through a `Slice` | implemented (`compile-fail/slice_write`) |

Known gaps are listed in KNOWN_ISSUES.md.
