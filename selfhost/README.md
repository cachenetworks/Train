# Train frontend

Build from the repository root with a freshly built stage-zero trainc.
On Linux use the following commands.

```sh
cc -c selfhost/runtime/input.c -o input.o
trainc selfhost/src/main.train --link input.o -o frontend
./frontend < tests/run-pass/scalar_cast.train
```

In a Windows developer command prompt use the following commands.

```bat
cl /nologo /MT /c selfhost/runtime/input.c /Foinput.obj
trainc selfhost/src/main.train --link input.obj -o frontend.exe
frontend.exe < tests/run-pass/scalar_cast.train
```

The parser prints S-expressions on success or byte diagnostics on failure
(exit 1, or 102 for input errors). It accepts UTF-8 text with ASCII identifiers.
String interpolation remains raw. Integers are limited to u64 and floats
retain their spelling. This frontend does not type-check, check loans or
generate executables. Run train test from selfhost for the Train tickets.
The Cargo selfhost integration test builds and links the shim automatically.

## LLVM backend

`src/compile_llvm.train` reads source on stdin and prints LLVM IR;
`src/compile_paths_llvm.train` reads an entry path (loading boarded carriages).
Both use `src/llvm.carriage`, a port of `emit.carriage` (see D-065).

```sh
cc -c selfhost/runtime/input.c -o input.o
cc -c selfhost/runtime/files.c -o files.o
trainc selfhost/src/compile_paths_llvm.train --link input.o --link files.o -o llvmc
clang -c selfhost/runtime/rt_export.c -o rt.o        # add -DTRAIN_STATS for leak counts
echo -n program.train | TRAIN_RAILWAY=railway ./llvmc > program.ll
clang -Wno-override-module program.ll rt.o -o program
```

Tests: `cargo test -p locomotive --test selfhost_llvm` (skips without clang;
`TRAIN_CLANG` selects it) and the ignored `selfhost_llvm_fixed_point`.
