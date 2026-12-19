# Security Policy

## Reporting a vulnerability

Do not open a public issue. Report it privately through GitHub's
"Report a vulnerability" (Security Advisories) on this repository. We aim to
acknowledge reports within 7 days.

## Scope

Examples of what counts:
- Compiler crashes, hangs or unbounded resource use on any input.
- Miscompilation: generated code that behaves differently from the specification.
- Programs accepted by the compiler that perform memory-unsafe operations.

## Current safety status (honest)

Train v0.1 has **no borrow checker**. Its memory safety rests on the language
having no references, heap values or `unsafe` yet (SPECIFICATION §9). Train is
not "unhackable" and makes no claim of freedom from all undefined behaviour. The
compiler bounds input size (64 MiB) and nesting depth (128), and its frontend
recovers from errors without panicking. Fuzzing is planned but not yet in place.

`train` never runs package scripts. Dependencies are local directories only;
their code is compiled into your program with the same checks as your own.
`freight.lock` records a SHA-256 checksum of each package. A Depot package whose
contents differ from its locked checksum is rejected even without `--locked`,
because published versions never change.
