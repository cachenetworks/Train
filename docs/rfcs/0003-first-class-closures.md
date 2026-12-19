# RFC 0003: First-class closures

- Status: Implemented (initial subset; see "Implemented scope")
- Author(s): Train maintainers

## Summary

Make functions and closures values with a function type `fn(A, B) -> R`, so
they can be passed, returned, stored in locals and called later. Closures
capture by copy (as today) or by explicit `move`, and capture environments
use the existing reference-counted heap model.

## Motivation

Today a closure is a local expression that the parser expands at each call
site (RFC 0002). It cannot be passed to another function, returned or
stored, and there is no way to write a higher-order function such as
`map(v, f)`. Railway's `vec` helpers cannot take a predicate or comparator.

## Design

### Types and syntax

```train
fn apply(f: fn(i64) -> i64, x: i64) -> i64 { f(x) }

fn adder(n: i64) -> fn(i64) -> i64 {
    |x: i64| x + n
}

depart {
    let add5 = adder(5);
    say(apply(add5, 10));        // 15
    say(apply(double, 4));       // a named function is a value too
}
fn double(x: i64) -> i64 { x * 2 }
```

- New type form `fn(T1, ..., Tn) -> R` (`-> R` omitted for `()`).
- A named free function used as a value has its function type.
- A closure literal in value position (an argument, return value or `let`
  whose name escapes the block) becomes a closure value. Local closures that
  are only called keep today's expansion, so existing programs do not change.
- Calling a value of function type `f(args)` is an indirect call.

### Captures and ownership

- **Copy capture (default).** Captured locals are copied into the
  environment when the closure is created (today's snapshot semantics).
  A heap capture (`String`, `Vec`) increments its reference count, so later
  writes to the original see copy-on-write and do not affect the closure.
- **Move capture.** `move |x| ...` moves captured locals into the
  environment. Later use of a moved local is a move error (T0080 family),
  reusing the TIR move checker.
- **No borrowed captures.** A closure cannot capture a `&`/`&mut` alias.
  Lexical loans would have to outlive the closure value, and Train has no
  lifetime annotations to express that. This is rejected with a new
  diagnostic.
- Closure bodies cannot assign to captured variables (no mutable captures).
  A body that needs state takes and returns it explicitly.

### Representation

A function value is two leaves: a code pointer and an environment pointer.
The environment is a heap buffer in the collections runtime holding the
captured leaves, reference-counted and freed by the existing frame cleanup.
Named functions and non-capturing closures use a null environment. Closure
bodies compile to functions taking the environment as a hidden first
parameter.

### Restrictions in the first version

- Function values cannot cross the worker ABI (`spawn`, `track`, signals) or
  C imports.
- No generic function values, and no trait-bound function parameters
  (`F: Fn(i64) -> i64`). Monomorphisation can be added later.
- No recursion through a closure's own binding.

## Safety and soundness impact

Environments contain only owned copies or moved values, never aliases, so a
closure cannot outlive data it refers to. Reference counting and
copy-on-write keep heap captures sound under the existing heap model. An
indirect call goes through a typed code pointer that only the compiler
creates, so no unsafety is exposed to users.

## Alternatives

- **Monomorphised closures only** (`F: Fn(...)` generics, no runtime
  representation). Zero-cost, but closures could not be stored in locals of a
  single type, returned from non-generic functions, or kept in collections.
- **Borrowing captures with inferred lifetimes.** More expressive, but needs
  lifetime annotations Train deliberately does not have.

## Unresolved questions

1. Is copy capture the right default, or should capture be move-only with
   explicit copies? Copying matches today's closures; move-only is more
   predictable for heap values.
2. Should closure values be comparable or printable? This draft says neither.
3. Do function values need a stable C ABI for callbacks into C (paired with
   RFC 0002's FFI), or is that a separate RFC?

## Decisions

1. **Copy capture is the default and the only mode in the first version.**
   It matches existing closures, and heap captures are cheap
   (reference-counted, copy-on-write). `move` captures are deferred until
   there is a need that copying cannot meet.
2. **Function values are neither comparable nor printable.** Identity
   comparison of closures is rarely meaningful and depends on the compiler's
   implementation.
3. **C callbacks are a separate RFC.** They need a stable ABI and lifetime
   rules for environments passed to C.

## Implemented scope

Function types, named functions as values (through generated thunks),
closure literals in value position, copy captures stored in a heap
environment managed by the frame collector, and indirect calls through
locals are implemented and covered by run-pass, compile-fail and Valgrind
memcheck tests. Not implemented: `move` captures, calls on arbitrary
callee expressions, module-qualified function values, and generic function
values. The earlier untyped `let f = |x| ...` local-expansion form keeps its
RFC 0002 behaviour.
