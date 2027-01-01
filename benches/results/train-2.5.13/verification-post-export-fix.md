# 2.5.12 and 2.5.13: security correction and local verification

Exact corrected sources:

- 2.5.12: `dc3e107a76cb00cf5419fda6a86e6ce8bb6a7420`, tree `cd8408cd1e0d717f42db0a4ff5bf6047e8d1128e`.
- 2.5.13: `ee099381edd3db420c7b8f21ca6674791e53c09b`, tree `3f7bcccb86bd74c4b5ddf961131f4ad81f778bd7`.

Windows runtime calls GetEnvironmentVariableA and SetEnvironmentVariableA must be unavailable as user C export symbols. A Rust-reference C-library test found that the new runtime imports were not reserved in either frontend. The fix synchronizes their reserved lists, expands the existing compile-fail fixture, and regenerates each compiler seed. Actual corrected shared-library builds reject both names with T0085 and produce no output library. Rust C-library tests pass 3/3 on each version, including the previously failing test. The exact native-built frontend gives 24/24 expected T0085 diagnostics with exit status 1 for the extended export fixture; the native suite selector has no compile-fail cases by design. The clang suites include the fixture.

| Local check | 2.5.12 | 2.5.13 |
|---|---:|---:|
| Compiler suite, clang | 555/555 | 557/557 |
| Compiler suite, native | 284/284 | 286/286 |
| Installed tool checks, each build | 136/136 | 136/136 |
| Incremental, each build | 15/15 | 15/15 |
| Hash, guarded UTF-8 and cleanup | pass both | pass both |
| Focused memory and race checks | pass both | pass both |

Clang 19.1.7 and native no-clang compiler fixed points reproduce their respective exact current compiler seeds. Runtime seed unchanged. Valgrind lifetime cases, Helgrind task cancellation and DRD task stress pass on both versions and both backends. 2.5.13 also passes both new lending cases, five closure cases and assignment snapshot under Memcheck, on each backend. The two lending cases match the Rust reference in each AST/TIR debug/release combination (8 comparisons).

Installed binary SHA-256:

| Compiler | trainself | train |
|---|---|---|
| 2.5.12 clang | 5bfa58e30568748fbd18fbc22aa2f50278a33e316eb13774866b7bddea769b6c | cb13fe3d86123533ade6b232fe43faac628a2897aa86509a7f454a5350b5972d |
| 2.5.12 native | 21c86b0bec3b985e260b4c78422dd0619781177357a35c5fc0f8ec774358676f | 6d3aa145f636f3a2a3c9bf7a8e619731ba040787f417abae5d96152778533651 |
| 2.5.13 clang | 43d91b0615e320b1d064f25213980a9fe42542a9efd6bc0d9827b21dd1d9ef71 | 24a2576465f00de6bff84b9a64222b2924724c879cef99cdcb9d9b3892becb6a |
| 2.5.13 native | b49ff5066e0d8efec19973c81df6f7685720e9cf1c427a2bdb62a95f9b50bae4 | 5961a80327908a5f2045ac570e49b7433471a01bd2b786fdd44214fe75c31044 |

No claim of full hosted or full corrected Rust suite success, or performance improvement, at this checkpoint. The corrected Rust C-library tests and fmt passed. The superseded full Rust run detected the original regression. Exact hosted release gates and paired performance tests are still required.
