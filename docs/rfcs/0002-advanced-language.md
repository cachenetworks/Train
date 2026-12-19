# RFC 0002: Advanced language features

Status: Implemented (initial subset; unreleased)

## Summary and motivation

Extend the existing checked language with local closures, user iterators,
fallible expressions, structured tasks, typed queues and scalar C imports.

## Design

A local expression closure captures values at declaration. The compiler
expands direct calls into hygienic blocks. Iteration over `iter(value)`
repeatedly invokes `next()` on a private mutable copy until Option.None.
Postfix `?` matches a Result once and returns an Err from the enclosing
function. Option and Result are shared generic prelude enums.

An async function is a native scalar worker. Structured track groups
evaluate inputs first, start siblings and join all before exposing results.
Immediate await starts and joins one worker. Signals are typed FIFO queues.
Unsafe C imports require the existing reason-bearing call boundary.
Fixed-width numeric imports include narrow integers; `bool` crosses as C
`_Bool` and `str` arguments as NUL-terminated `const char*`. Explicit object and static
archive paths may be configured in the CLI or project manifest; the linker
resolves the symbols. No automatic library discovery or ABI verification is
performed.

## Safety and soundness impact

Worker frames are thread-local. No pointer, heap value or task handle crosses
the worker ABI. Only fixed-width scalar payloads cross queues. C declarations
are trusted ABI contracts. The programmer must match the linked symbol.
Panics use immediate process termination (`_Exit`) to avoid running exit
handlers concurrently from different workers.

## Alternatives and unresolved questions

Task handles (`spawn`, `await h`, `cancel h`) with exactly-once checking and
cooperative cancellation are implemented. Escaping closures, handles stored
in data structures, preemptive cancellation and aggregate C layout remain
*Proposed*. See [specification section 11](../SPECIFICATION.md#11-advanced-language-unreleased)
for exact restrictions and [known issues](../../KNOWN_ISSUES.md) for follow-ups.
