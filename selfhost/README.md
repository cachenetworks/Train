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
