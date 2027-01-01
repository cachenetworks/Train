# Compact contextual syntax (candidate)

This independent Train design adds an optional, compact name-first surface
notation inspired by the readability of Odin-style declarations. It does not
import or implement Odin's grammar, ABI, standard library or type system.
The existing Train syntax remains canonical and fully supported.

```train
quotient :: proc(a, b: f32) -> Result<f32, str> {
    if b == 0.0 { return Result.Err("zero divisor"); }
    Result.Ok(a / b)
}

calculate :: proc() -> Result<f32, str> {
    first := quotient(18.0, 3.0) or_return;
    second := quotient(first, 2.0) or_return;
    Result.Ok(first + second)
}

depart {
    match calculate() { Ok(value) => say(value), Err(reason) => say(reason) }
}
```

- `name :: proc(...)` lowers to an ordinary `fn name(...)`. `pub`, existing
  receiver syntax, generics after `proc`, `async` and type checking retain
  Train semantics. `proc`, `signal` and other identifiers remain valid names
  where they were before. `::` is still not a module path separator.
- Grouped parameters `a, b: T` lower to two parameter nodes with the same
  type; each has its own name and source span. A group has at most 32 names
  and a shared type of at most 256 source bytes, bounding parser expansion.
- `name := value;` lowers to `let mut name = value;`. It is a new inferred,
  block-scoped binding (including Train's normal shadowing rules), not an
  assignment when the name already exists. For assignment use `=`.
- `result or_return` lowers to the same checked `Result` match/early return
  as `result?`. It evaluates its operand once, returns the original error
  unchanged and preserves explicit Train return type checking. It does not
  change the handling of `Option`, nor support generic tuples, named return
  slots, Python indentation or Odin's multi-return semantics. `or_return`
  remains an ordinary identifier by itself; in particular an identifier
  following a block-like statement is never consumed as the postfix alias.
- `depart`, `board`, `.`, Train fixed-width types, checked arithmetic, explicit
  borrowing/moves, and braces/semicolons retain existing meanings. Formatters
  preserve/render the new compact spellings. REPL recognition is contextual.

All implementations are within Train's two existing frontends and checked AST.
Before publication require exact compiler bootstraps, both backends and
reference diagnostics, program output and safety equivalence; no unsupported
language feature may be advertised as implemented.
