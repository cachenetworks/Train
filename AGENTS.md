# Instructions for AI Development Agents

1. Read PROGRESS.md, TODO.md, KNOWN_ISSUES.md and DECISIONS.md before changing anything.
2. Pick the highest-priority unchecked TODO item whose dependencies are done (see ROADMAP.md).
3. Implement it with tests (unit tests plus `tests/` end-to-end cases).
4. Run `cargo fmt`, `cargo clippy --all-targets -- -D warnings` and `cargo test`. All must pass.
5. Update SPECIFICATION/GRAMMAR (only for implemented behaviour), TODO, PROGRESS, CHANGELOG and KNOWN_ISSUES.
6. Record significant design choices in DECISIONS.md.

Rules:
- Never claim unimplemented functionality works. Mark proposals as *Proposed*.
- Never suppress or delete failing tests.
- Never weaken safety to ship a feature. Reject unsupported constructs with a diagnostic instead.
- Never fabricate benchmark numbers.
- Do not rewrite git history or delete user work.
