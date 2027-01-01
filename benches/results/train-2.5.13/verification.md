# Train 2.5.13 local correctness receipt

Source tested: `6a6a89a686dd58466526fda6a0c0227b5af8afbb` (tree `080365f8c9f65ac22dd477fb8417038b89f0298a`). No release claim; hosted gates and paired performance verification remain mandatory.

- Compiler seed SHA-256: `8d58c6e55093265a956c44f8c23aa9b5fcae9ce5a4061154a9fbb0ce6fa9da85` (18,728,513 bytes). The runtime seed is unchanged from 2.5.12: `ccfefac8a357f4c2234e08028a33ab82b2de6b027be763d87d824caa4594efef`.
- Debian clang 19.1.7 bootstrap reaches identical regenerated IR; no-clang native bootstrap reaches identical executable bytes and reproduces both seeds.
- Native trainself SHA-256 `2ec023e9453757fc6f249105c83c069083e4186163c1ca6479a87c474ca5771e`.
- Clang trainself SHA-256 `6d67f644d366c00b076a4e601232430f682d504abb5b734baa1e2528115617ad`.
- Native train SHA-256 `51bac017240c315d607ea455042bc65894f9d78c982d13b45aa4d2a3eaf6e1bf`; clang train SHA-256 `2ddb109e64cdf2fc838d7974933f69f5832852ab63acdd1446454c964c1f68ba`.
- `trainself_suite.py`: native 286/286, clang 557/557. `trainself_tool_check.py`: 136/136 per installed toolchain. `train_incremental_check.py`: 15/15 per toolchain.
- Both installed toolchains pass cache hash, UTF-8 guarded runtime copy and symlink-safe cleanup regressions.
- Both backends pass Valgrind 3.24.0 memcheck positives and the negative control: 2 lending cases, lifetimes, 5 closure cases, assignment RHS snapshot; Helgrind task_cancel_owned and DRD tasks_stress pass with the tool's fault control.
- The new lending and alias-escape cases agree with the Rust 1.101.0 reference in both AST and TIR debug and release (8 executable comparisons).
- Cargo fmt and Clippy all targets pass. Full Cargo test is still under execution at this checkpoint.
- The vector-read benchmark's emitted IR keeps the final owner drop but eliminates the per-call vector copy and the callee's per-call vector free. No runtime speed claim until paired timing is complete.
