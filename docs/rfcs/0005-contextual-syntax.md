# Contextual alternative syntax (candidate implementation)

Train keeps its canonical syntax; alternative spellings are parsed to the
same typed AST. They do not select a different language, runtime, memory
model, or safety policy. Existing identifier spellings remain legal.

| Familiar style | Example | Canonical equivalent |
| --- | --- | --- |
| Rust / Train | `fn add(x: i64) -> i64 { x + 1 }` | unchanged |
| JavaScript / TypeScript | `function add(x: i64): i64 { x + 1 }` | `fn add(x: i64) -> i64 { x + 1 }` |
| Python-inspired | `def add(x: i64) -> i64 { x + 1 }` | same |
| Go-inspired | `func add(x i64) i64 { x + 1 }` | same |
| C-family-inspired | `i64 add(i64 x) { return x + 1; }` | `fn add(x: i64) -> i64 { return x + 1; }` |
| C-family local | `i64 x = 1;` | `let mut x: i64 = 1;` |
| JS-style local | `var x = 1;` | `let mut x = 1;` |
| Immutable local | `const x = 1;` | `let x = 1;` |

`const` is a normal immutable binding, not a compile-time constant or a
promise of deep immutability. `var` is block-scoped, not JavaScript hoisting.
Type-first spelling starts with a simple existing Train scalar/str type, not
C's platform-dependent integer aliases. It does not introduce implicit casts,
C pointers, Python indentation, Go inference, JavaScript dynamic typing, or
new operator semantics. Existing explicit moves, borrow rules, checked
arithmetic and bounds checks stay unchanged. Use `fn`, `let` and `let mut`
for canonical examples and documentation. Formatters should preserve the
author's chosen spellings. Mix spellings within a file if desired.

Before release: validate both frontends and diagnostic parity, both native
and LLVM backends, formatter/linter/LSP, safety failure cases, old identifier
usage, full test suites, compiler fixed-points and hosted platform gates.

### Additional familiar spellings in the candidate

- TypeScript-style `function add(x: i64): i64 { return x + 1; }`.
- Go-style `func add(x i64) i64 { return x + 1; }`. In a `func`
  declaration, uncolonized parameters are name-first (Go order). Colon
  parameters and the original arrow return remain accepted.
- C-family postfix `x++;` and `x--;` on a named local. They are checked
  compound-assignment statements, exactly `x += 1;` and `x -= 1;`, not
  expressions returning the old/new value. `a--b` and `--a` keep their
  existing subtraction/double-negation meanings. The formatter emits compact
  postfix pairs, without changing ordinary minus expressions.

Syntax alternatives do not create a second type system or runtime. For an
identical five-style program, both backends must return the same independently
computed result; LLVM IR must be byte-identical (see
`scripts/train_syntax_equivalence_check.py`). The examples are all Train,
not source compatibility with another language.
