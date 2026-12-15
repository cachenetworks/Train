# Train RFCs

Significant language or tooling changes need an RFC before they are implemented.

1. Copy `0000-template.md` to `NNNN-short-name.md`.
2. Open a pull request. Discussion happens on the PR.
3. Once it is accepted, add an entry to [DECISIONS.md](../../DECISIONS.md) and
   tasks to [TODO.md](../../TODO.md).

An RFC is required for new syntax, type-system or ownership rules, changes to
runtime semantics such as overflow or panics, diagnostic code meanings, and
on-disk formats such as manifests and lockfiles.
