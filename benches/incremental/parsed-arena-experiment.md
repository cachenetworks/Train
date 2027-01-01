# Independent parser arena prerequisite (experimental)

This experiment parses each module into its own local AST, then explicitly
rebases every reference into the program's shared arena. It preserves actual
source spans, expression-id numbering, generic-name marks and loader diagnostic
order. It is a prerequisite for parsed-module serialization and independent
invalidation, not yet a cache. No source or diagnostic outcome is reused.

Built with the staged Train 2.5.10 native compiler
(742e5ab7ac0a64bbaaa210ab7c8f825288bff0cb6f05fa54b9a6de65e68b5eaf).
The experimental compiler SHA256 is
1f7f69f977c4ccfef10327714e81ac7df6d2a459e2fdaaba8ada603ac99535fd.
It emitted byte-identical LLVM IR for the entire unmodified 2.5.10 compiler
source, SHA256 669279c7968e64c90a21a8b2fc226cbe8a5a7aab57b99c450b5760fa6a241e68,
and passed all 284 native correctness cases. Further LLVM and differential
diagnostic, module-order, performance and malformed-record validation remain.

Reproduction: stage astsplice.carriage beside the compiler source and the
matching loader change; use the tested baseline trainself to compile the
experimental trainself.train with runtime fs.ll/fs_unix.ll/io.ll/cli.ll
links, then emit IR from the same unmodified compiler source with both
compilers and compare bytes. Run scripts/trainself_suite.py with both backends.
