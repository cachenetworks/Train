# Diagnostic Codes

Codes are stable: once a code is published, its meaning never changes. Retired
codes are never reused.

| Code | Stage | Meaning |
|---|---|---|
| T0001 | lexer | Unexpected character |
| T0002 | lexer | Unterminated string literal |
| T0003 | lexer | Unterminated block comment |
| T0004 | lexer | Invalid or too-large integer literal |
| T0005 | parser | Unknown escape sequence in a string |
| T0006 | lexer/loader | Source file too large, or too many modules |
| T0007 | parser | Nesting too deep |
| T0008 | lexer | Invalid character literal |
| T0010 | parser | Unexpected token (expected X, found Y), including chained comparisons |
| T0011 | parser | Malformed string interpolation |
| T0012 | checker | Missing or duplicate `depart` entry point |
| T0013 | parser | Reserved feature or unsafe block missing a safety reason |
| T0020 | checker | Unknown name |
| T0021 | checker | Type mismatch |
| T0022 | checker | Assignment to an immutable variable |
| T0023 | checker | Wrong number of arguments |
| T0024 | checker | Unknown type |
| T0025 | checker | Duplicate definition, or redefinition of a built-in |
| T0027 | checker | Integer literal out of range for its type |
| T0028 | checker | Operator not applicable to operand types |
| T0029 | checker | `break`/`continue` outside a loop |
| T0030 | checker | Invalid assignment target |
| T0031 | checker | Interpolation needs `say` or an expected `String` type |
| T0032 | loader/checker | Module or type path not found, not boarded, or not boardable |
| T0033 | checker | Use of a private function, method or type from another module |
| T0034 | loader | Missing, mismatched, misplaced or duplicate `carriage` declaration |
| T0036 | checker | `depart` inside a carriage |
| T0037 | checker | Recursive type has infinite size |
| T0038 | checker | Struct literal with a missing, unknown or duplicate field |
| T0039 | checker | No such field, method, variant or associated function |
| T0060 | checker | `match` is not exhaustive |
| T0061 | checker | Pattern cannot match the scrutinee type, or unsupported nested pattern |
| T0062 | checker | `impl` on a built-in type or a type from another carriage |
| T0063 | checker | `&mut self` method called on a temporary |
| T0064 | checker | `self` parameter outside an `impl` block |
| T0065 | checker | Array or type holds more than 4096 scalar values |
| T0066 | checker | Indexing or iterating over a value that is not an array (or range) |
| T0067 | checker | Literal array index out of bounds |
| T0068 | checker | Element type of an empty array literal cannot be inferred |
| T0069 | checker | Unsupported `as` conversion |
| T0070 | checker | Type parameter of a generic call cannot be inferred |
| T0071 | checker | Too many generic instantiations (polymorphic recursion) |
| T0072 | checker | Wrong number of type arguments |
| T0073 | checker | `impl Trait for Type` does not match the trait |
| T0074 | checker | Type does not implement a required trait bound |
| T0080 | TIR | Read or partial write after a possible transfer |
| T0081 | checker | Conflicting loan, mutation or transfer |
| T0082 | checker | Invalid alias binding, reborrow or transfer of an alias or receiver |
| T0083 | checker | Unsafe call outside a reason-bearing unsafe block |
| T0084 | parser | Unsupported advanced syntax, invalid closure arity or shadowing |
| T0085 | checker | Invalid native declaration, worker or signal type, or conflicting C signature |
| T0086 | checker | Direct async call or unresolved worker or signal |
| T0087 | checker | Task handle not awaited or cancelled exactly once on every path, or used as a value |
| T0088 | checker | Invalid closure value: untyped parameter, write to or alias capture, or `return` without a known result type |
| T0089 | loader | Core library or Railway missing, unreadable, incompatible with this compiler, or disabled by `--no-railway` |
| T0090 | checker | Raw storage primitive (`Raw.alloc`, ...) used outside the core library without `--unstable-raw` |
| T0091 | checker | `Option` or `Result` used under `--no-core` in a carriage that does not declare it (also through `?` and `iter(...)`) |

T0040-T0059 remain reserved; ownership diagnostics use T0080-T0083.

## Output formats

- Themed (default): `DERAILED [T0021]: ...` with a "Suggested repair" section.
- Professional (`--professional` / `trainc --style professional`): `error [T0021]: ...`.
- JSON (`--message-format json`): one object per line, with the fields
  `severity code message file span{start,end} line column end_line end_column label notes help`.
- Colour is enabled for terminals and disabled by `--color never` or `NO_COLOR`.

## Inspector lints (warnings)

Reported by `train lint`. Fixes marked *yes* are applied by `train repair`.
Names starting with `_` are exempt from L0001.

| Code | Lint | Fix |
|------|------|-----|
| L0001 | `let` binding is never read | yes: prefix the name with `_` |
| L0002 | `let mut` binding is never assigned, borrowed `&mut` or method-called | yes: remove `mut` |
| L0003 | Function or variable name is not snake_case | no |
| L0004 | Struct, enum, variant or trait name is not UpperCamelCase | no |
| L0005 | `==`/`!=` comparison against `true` or `false` | yes, for simple operands: `x` or `!x` |
