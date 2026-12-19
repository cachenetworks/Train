# RFC 0001: Ownership, lexical loans and frame storage

Status: Implemented in the working tree. Formal review pending.

## Summary

Preserve ordinary value copies, including snapshots of heap values. An
explicit transfer `let next = move current;` invalidates the whole source
until a whole assignment. Partial moves are unsupported. A join requires
initialization on every reachable path, including loop back edges.

## Motivation

Train already promises independent values on assignment. Explicit transfer
allows callers to opt into single-owner checking without changing old code.

## Design

`let r = &x;` grants shared access and `let w = &mut x;` grants exclusive
access to an entire named local. Use the alias directly. Its lifetime is the
declaring block. The owner must outlive the block, and shadowing never ends
a loan early. Shared loans permit other shared reads. Mutable loans require
a mutable owner. Aliases cannot be moved or reborrowed. Reading an alias in
a value context makes a value copy. No reference type can escape in a
return, aggregate, parameter or assignment. A loan of a projected place is
unsupported. Unsafe functions require a reason-bearing unsafe block at each
call site, including inside unsafe functions.

## Safety and soundness impact

Aliases lower to local identities, never machine addresses. A control-flow
analysis checks moves before native lowering. Collection allocations belong
to function frames. Scope exits and jumps use backward liveness to retain
needed buffers. On normal return, buffers reachable from the result or
mutable receiver survive in the caller. Other frame storage is reclaimed.
Panics terminate the process. Unsafe blocks do not disable any checks.

## Alternatives

Implicit moves would invalidate existing collection copy programs. First-class
references would require lifetime parameters and a new calling convention.

## Unresolved questions

Non-lexical loans, partial moves, user destructors and raw pointers are
*Proposed*. None are necessary for scoped aliases.
