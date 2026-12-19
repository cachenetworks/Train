# Train, self-hosted

A port of the Train compiler (`trainc`) into Train itself, built by the Rust
`trainc` and intended to grow to full language and tooling parity, then compile
itself. This replaces the narrow `bootstrap/self` subset: instead of a bounded
arithmetic-plus-collections subset driven by a flat integer runtime, this is an
ordinary Freight project written in the full language.

## Status

**Stage 1 — Lexer (in progress).** `src/token.carriage` defines the token
kinds and `src/lexer.carriage` turns a byte buffer into a token stream with
best-effort recovery, mirroring `crates/train-lexer`. `train depart` (or
`trainc src/main.train`) builds a native demo that lexes a sample program and
prints its tokens.

Later stages follow the Rust compiler's shape: parser/AST, type checker,
ownership, lowering, and a C emitter, each validated against `trainc` before it
is relied upon.

## Why a byte buffer, not a file

The full language does not yet expose file I/O or per-byte access to a
`String`, so the lexer consumes a `Vec<i64>` of source bytes supplied by the
caller. A later stage adds a small runtime shim (as `bootstrap/self` does) to
read a real file. See the limitations in [KNOWN_ISSUES](../KNOWN_ISSUES.md).

## Build and run

```
trainc selfhost/src/main.train -o demo
./demo
```

## Scope and limitations (Stage 1)

- Source is assumed ASCII outside comments. Token *text* for identifiers and
  strings is reconstructed byte-by-byte, so a multi-byte UTF-8 byte inside a
  string or identifier is not reassembled into one scalar as `trainc` does.
  Token *boundaries* are still correct.
- Integer literals are held as `u64`, not `u128`; a literal above `u64::MAX`
  is reported here rather than carried for a later range check.
- Float literals keep their cleaned source text; the exact `f64` bit pattern
  `trainc` stores is not decoded yet.
