# Architecture

## Pipeline (v0.1)

```
source ──► train-lexer ──► train-parser ──► train-types ──► train-codegen ──► system linker ──► executable
 (UTF-8)    tokens          AST + ExprIds    TypeInfo         object file      link.exe / cc
                 └──────────── diagnostics (train-diagnostics) ──────────────┘
```

| Crate | Responsibility |
|---|---|
| `train-diagnostics` | `SourceMap`, `Span`, `Diagnostic`, and the themed, professional and JSON renderers |
| `train-lexer` | Tokens, keywords, literals, comments. Reports errors and keeps lexing |
| `train-ast` | Syntax tree. Every expression has an `ExprId` for side tables |
| `train-parser` | Recursive descent plus Pratt expressions, string interpolation, error recovery, depth limits |
| `train-types` | Name resolution, scopes, literal inference, type checking, mutability and control-flow typing. Produces `TypeInfo` |
| `train-codegen` | Lowers the typed AST to Cranelift IR and writes an object file. Generates the runtime helpers (print, panic) as IR |
| `locomotive` | Driver library plus the `trainc` binary: module loading, check, emit, link |
| `train-cli` | The `train` binary: projects, manifests, build profiles, tests |

## Modules

The driver loads the entry file, then follows `board` declarations to find
`.carriage` files, parsing each into a `Module` that shares one `ExprId`
space. The checker collects every module's signatures first, then checks the
bodies with per-module namespaces. It records each call's resolved target as
the qualified name `module.function`. Codegen emits one object for the whole
program and mangles symbols as `train_<module>__<function>`.

## Key properties

- **Errors never stop a stage early.** The lexer and parser recover at
  statement and item boundaries. The checker uses an `Error` type to suppress
  cascading errors. Type checking runs only on a cleanly parsed tree, and
  codegen only on an error-free program.
- **Bounded resources.** Input size is capped at 64 MiB. Nesting depth is
  capped at 128, and the compiler runs on a thread with a 64 MiB stack.
- **No runtime library.** The generated object imports only `write`
  (`_write` on Windows) and `exit` from the C runtime. On Windows it links
  against the static CRT, so executables need no DLLs beyond the OS.

## Ownership and storage

The checker resolves lexical aliases and unsafe call boundaries. The
[typed CFG](TIR.md) checks explicit moves before emission and computes
live collection roots for the native runtime. The [audit](MEMORY_SAFETY_AUDIT.md)
describes validation and remaining limits.
