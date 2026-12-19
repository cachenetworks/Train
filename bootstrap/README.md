# Train bootstrap compilers

## Self-hosting native subset

[compiler.train](self/compiler.train) contains the scanner, parser, symbol
table, type checks and C emitter. The verified target is Linux x86-64,
including Debian WSL. Run these commands from the repository root with
Python 3, a C compiler supporting GCC overflow builtins and a Linux Train
seed. The first command builds that seed from Rust.

```sh
cargo build --release --bin trainc
python3 -B bootstrap/self/build.py --seed target/release/trainc -o target/train-self
python3 -B bootstrap/self/build.py --compiler target/train-self tests/bootstrap/self/main.train --module tests/bootstrap/self/arithmetic.carriage -o target/train-self-demo
target/train-self-demo
```

The example prints 48 and 14. For a single-file program omit --module.
The driver reads the input file, pipes it to the compiler, invokes cc in a
temporary directory and installs the executable only after success. The
raw compiler writes C to stdout and diagnostics to stderr. Discard partial
output on failure. The C translation requires -DGENERATED and the forced
include bootstrap/self/rt.h.

### Rebuild verification

1. trainc builds the seed from compiler.train, rt.carriage and the C runtime.
2. The seed translates compiler.train. cc builds the successor.
3. The successor translates the same source. cc builds the next compiler.
4. The driver compares both translations and both executable files byte for
   byte, using generated.c in both builds to keep ELF file metadata stable.

Only step 1 invokes trainc. To rebuild with an existing successor use
`python3 -B bootstrap/self/build.py --compiler target/train-self bootstrap/self/compiler.train -o target/next`
and compare with `cmp target/train-self target/next` on the same toolchain.
The runtime ABI is implemented by rt.h. The seed uses rt.carriage bindings,
and the successor recognizes those same runtime calls as intrinsics.
The comparison covers compiler.train with a fixed runtime, driver and cc.
It does not establish parity with all features of the Rust compiler.

Run `python3 -B bootstrap/self/verify.py target/release/trainc` for the
fixed point, lexer unit checks, diagnostics, runtime failures and native
comparisons. Linux x86-64 cargo test invokes this suite. See the
[subset specification](../docs/SPECIFICATION.md#self-hosting-native-subset).

## Earlier bytecode interpreter

Run from the repository root in PowerShell with the Rust toolchain installed.

```powershell
cargo run --bin trainc -- bootstrap/main.train --release -o target/stage1.exe
Get-Content -Raw tests/bootstrap/math.train | target/stage1.exe
cargo test -p locomotive --test bootstrap
```

On Linux use the same build command with -o target/stage1 and run
`target/stage1 < tests/bootstrap/math.train`.

The executable reads until EOF. It prints 14, 6, 4, -3 and 7 on separate
lines for the example. Once built it runs without invoking Rust or trainc.
The [grammar](../docs/GRAMMAR.md#experimental-bootstrap-subset) lists the
accepted syntax. See [limits](../docs/SPECIFICATION.md#experimental-bootstrap-interpreter).
