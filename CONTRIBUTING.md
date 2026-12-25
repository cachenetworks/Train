# Contributing to Train

## Building and testing

    cargo build
    cargo test            # unit tests + end-to-end suite (needs a system linker)
    scripts/test_parallel.sh   # the same test binaries, several at a time; logs in target/test-parallel
    cargo fmt --check
    cargo clippy --all-targets -- -D warnings

Property-based tests (proptest) live in `crates/*/tests/props.rs`. They use a
fixed number of cases; the end-to-end property links one executable per case,
so keep its case count small. A failing case prints a minimal counterexample:
turn it into an ordinary regression test before fixing the bug.

Without Rust, with an installed Train-written toolchain (what the Linux CI
workflow `toolchain-linux.yml` does first):

    python3 scripts/trainself_bootstrap.py --install DIR      # after a change to selfhost/: --update too
    python3 scripts/trainself_suite.py DIR/trainself          # every program of tests/, via clang
    python3 scripts/trainself_suite.py DIR/trainself --backend native --tool memcheck

The last form runs the produced programs under Valgrind (`memcheck`,
`helgrind` or `drd`). A program that ends with live heap objects fails.
`scripts/perf_check.py DIR/trainself` compares instruction counts with
`benches/instructions.json`; after a deliberate change record new ones with
`--update`, using the clang version named in that file.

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

## Fuzzing

`scripts/differential_fuzz.py` writes random valid programs and compares what
every compiler makes of them. No Rust is needed without `--trainc`:

    python3 scripts/differential_fuzz.py DIR/trainself --trainc target/release/trainc --count 300 --seed 7 --minimise

Use a new `--seed` each time. A failing program is kept in
`target/differential-fuzz/`; add the shortened one to `tests/run-pass/` with the fix.

`fuzz/` is a [cargo-fuzz](https://github.com/rust-fuzz/cargo-fuzz) crate. It is excluded from the main workspace, so `cargo build`/`cargo test` at the root ignore it. Targets:

- `lex`: arbitrary bytes (lossy UTF-8) into `train_lexer::lex`.
- `parse`: `train_parser::parse_source`, on a 64 MiB stack thread like the compiler driver.
- `check`: parse, then `train_types::check` when parsing reported no diagnostics.

You need nightly Rust and cargo-fuzz:

```sh
rustup toolchain install nightly
cargo install cargo-fuzz
cargo +nightly fuzz list
cargo +nightly fuzz run parse -- -max_total_time=60
cargo +nightly fuzz run lex   -- -max_total_time=60
cargo +nightly fuzz run check -- -max_total_time=60
```

Seed inputs are in `fuzz/corpus/<target>/seed_*.train`. New corpus entries and `fuzz/artifacts/` are git-ignored. To reproduce a crash: `cargo +nightly fuzz run <target> fuzz/artifacts/<target>/<crash-file>`. Fix the bug, then add a regression test to the crate that failed.

You can type-check the harness on stable with `cargo check --manifest-path fuzz/Cargo.toml`.

## Checking Linux from Windows

With a WSL distro that has `cc`:

```
cargo build --release --bin trainc
python scripts/cross_check_linux.py
```

This cross-compiles every `tests/run-pass` program for
`x86_64-unknown-linux-gnu`, links and runs it under WSL, and compares the output.
