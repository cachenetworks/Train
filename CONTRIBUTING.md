# Contributing to Train

## Building and testing

    cargo build
    cargo test            # unit tests + end-to-end suite (needs a system linker)
    cargo fmt --check
    cargo clippy --all-targets -- -D warnings

Property-based tests (proptest) live in `crates/*/tests/props.rs`. They use a
fixed number of cases; the end-to-end property links one executable per case,
so keep its case count small. A failing case prints a minimal counterexample:
turn it into an ordinary regression test before fixing the bug.

## Adding a language test

- `tests/run-pass/NAME.train` plus `NAME.out`: the program must print exactly `NAME.out`.
- `tests/run-fail/NAME.train`: the first line is `// panic: <message prefix>`.
- `tests/compile-fail/NAME.train`: the first line is `// error: T00XX ...`, listing the codes in source order.

## Standards

- Every feature lands together with tests and a documentation update (SPECIFICATION, TODO, PROGRESS).
- New diagnostics get a new stable code in `docs/diagnostics/CODES.md`. Never reuse a code.
- Never mark a TODO item done without passing tests, and never disable a failing test to get green CI.
- Language changes need an RFC (`docs/rfcs/`).
- Keep the theme optional: every themed message needs a professional equivalent.
- Commits: imperative mood, with a short summary line.
