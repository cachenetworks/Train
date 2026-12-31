# Developer latency fixture

This deterministic generator creates a chain of 48 modules with 12 functions
per module, a main program, and one ticket. Each measured command runs in an
isolated fresh project directory. For edit scenarios the same command first
runs once to populate any build state, then the requested change is made.

```sh
python3 benches/incremental/run.py --train /path/to/train \
  --alternate-train /path/to/other/train --backend native \
  --runs 3 --warmups 1 --report results/baseline.json
```

Pass `--flag=--incremental` only with a compiler that implements that flag. The
alternate toolchain must have a different binary hash. Without it, the report
explicitly skips the toolchain-change scenario. No timing is synthesized.

The scenarios are a fresh project (not cold OS page cache), no edit, a private
body rewrite with identical semantics, an unused public signature change, a
leaf body change affecting all transitive importers, manifest version change,
and a different compiler executable. Check, test, and build are timed
separately; tests must actually report success and each built executable is
run outside the timing interval to verify its independently computed output.
The ticket exercises the dependency chain and a helper; the built executable
verifies the exact transitive-change result. This fixture measures latency,
not cache correctness; use dedicated negative, corruption, invalidation,
diagnostic, and side-effect tests for the latter.

The report records every sample, median, nearest-rank p95, toolchain hashes,
backend, flags, and host/affinity metadata. For comparable timing, use the same
otherwise idle host, backend, options and fixture dimensions. Do not compare
results across different CPUs, backends or concurrent loads as if equivalent.

## Initial recorded baseline

`results/train-2.5.4-packaged-native-baseline.json` measures the exact 2.5.4
release candidate (source tree `27e48e29f2fc709ca127bdf11a8d547e81ed854b`,
CI commit `2c937b888132ef787dbe46de215427280159486c`) using the Linux packaged
project tool and its native backend. The alternate executable is the same
source rebuilt by the compiler's native bootstrap (both version 2.5.4,
distinct executable hashes), so that scenario measures a real compiler
identity change, not a version-upgrade speed comparison. The primary
compiler's clean check/test/build medians are 103 / 370 / 256 ms on one
pinned AMD EPYC core. The no-edit medians are 103 / 362 / 262 ms: there is
no measured warm-build speedup in the baseline. These are local wall-clock
measurements, not a portable prediction or a release gate.
