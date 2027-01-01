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

## Train 2.5.5 candidate: opt-in cache tradeoffs

The two `results/train-2.5.5-{uncached,incremental}-cpu0.json` receipts use
identical final candidate executables and the native backend, same CPU 0,
three measured trials plus one warmup, and the same distinct alternate
compiler binary for the toolchain-change scenario. All tickets ran and all
built executables printed independently expected outputs. Median milliseconds:

| Scenario | Check off/on | Test off/on | Build off/on |
|---|---:|---:|---:|
| Fresh project | 97.9 / 127.7 | 362.7 / 463.2 | 267.5 / 338.0 |
| No edit | 99.1 / 119.1 | 359.1 / 257.5 | 261.2 / 194.5 |
| Private body | 99.1 / 125.8 | 363.0 / 410.5 | 259.1 / 312.6 |
| Public signature | 99.6 / 121.9 | 353.1 / 414.0 | 252.1 / 313.3 |
| Transitive body | 99.8 / 122.8 | 375.5 / 441.8 | 258.3 / 318.4 |
| Manifest | 99.1 / 124.3 | 362.9 / 427.3 | 259.3 / 316.5 |
| Alternate compiler | 148.1 / 233.6 | 622.3 / 794.2 | 449.7 / 637.0 |

The initial whole-project cache improves no-edit build/test by 1.34x/1.39x,
respectively, but adds overhead to fresh checks, changed projects, and
compiler changes. The no-edit check is also slower. This is why the cache
is still opt-in; it is not a claim of fast per-module incremental builds.
The next step is lower-cost fingerprinting and independently checked module
and object reuse rather than enabling the current cache by default. The
full raw receipts include p95, individual samples and toolchain digests.

### Final corrected candidate repeat

The fixture was repeated with the final corrected compiler (source/seed
`01bd50fc5a7e15bd00faefc8539d989165b71029`), same CPU 0, actual two
source-built toolchain executables, identical hashes within the paired
flag-off/flag-on experiment, three timed trials and one warmup. Every
ticket and independently expected executable output was checked again.

| Scenario | Check off/on | Test off/on | Build off/on |
|---|---:|---:|---:|
| Fresh project | 99.3 / 124.3 | 362.8 / 436.0 | 275.1 / 310.2 |
| No edit | 101.0 / 108.3 | 356.9 / 260.1 | 261.6 / 167.2 |
| Private body | 101.1 / 129.4 | 351.8 / 429.4 | 258.0 / 314.0 |
| Public signature | 103.6 / 132.2 | 381.5 / 429.4 | 254.9 / 322.5 |
| Transitive body | 101.0 / 126.7 | 364.7 / 439.9 | 257.1 / 306.7 |
| Manifest | 100.0 / 123.1 | 362.5 / 441.4 | 260.5 / 322.8 |
| Alternate compiler | 145.2 / 230.4 | 604.2 / 751.7 | 446.2 / 613.4 |

Final no-edit build/test speedups are 1.57x/1.37x respectively. The
opt-in cache still has overhead for clean checks and changed projects;
no-edit check remains slightly slower. Remain opt-in while developing
lower-cost fingerprinting and independently reusable modules. Raw final
receipts: `results/train-2.5.5-final-uncached-cpu0.json` and
`results/train-2.5.5-final-incremental-cpu0.json`.

## Buffered fingerprint prototype (not a released compiler)

The experimental source at `d6bde073f042198eb746d29eec38bd8a21792f92`
keeps full SHA-256 of the actual executing image. It inlines ten constant
rotate expressions and reads 16 KiB at a time, processing full SHA blocks
without per-byte stdio or copies. It preserves incomplete-read/close error
handling and verifies independent known digests, exact padded executable
hashes, all ten cache regression tests and 39 Depot tests on both backends.
The new `fread` runtime import is reserved in both compiler checkers.

CPU 0, ten rotated measurements and two warmups, equivalent Linux ELF
images padded to 6,900,013 bytes (each independently hashed):

| Tool compiled with | Original | Inline rotations | Buffered + inline |
|---|---:|---:|---:|
| Native | 83.28 ms | 68.50 ms | 57.76 ms |
| Clang | 31.98 ms | 31.27 ms | 24.32 ms |

The exact 2.5.5 compiler built all six project tool variants from equivalent
source, all target the native backend when building the project. Five timed
trials and one warmup, rotated order; 48 modules x 12 functions, independently
verified tests and program output. Original-on and buffered-on (incremental
explicitly enabled) median milliseconds, with no-edit and private-body edit:

| Tool compiled with | Scenario | Check original / buffered | Build original / buffered | Test original / buffered |
|---|---|---:|---:|---:|
| Native | No edit | 195.85 / 186.79 | 304.83 / 277.94 | 434.06 / 433.81 |
| Native | Private edit | 238.21 / 207.63 | 610.37 / 627.84 | 756.43 / 727.84 |
| Clang | No edit | 104.05 / 100.16 | 175.19 / 161.39 | 257.99 / 255.06 |
| Clang | Private edit | 123.84 / 117.71 | 319.07 / 322.01 | 452.68 / 416.94 |

SHA image hashing improves 1.44x native and 1.31x clang; no-edit building
improves 1.10x/1.09x versus the earlier opt-in cache. Edited builds remain
slower with caching and the prototype does not claim general per-module
incrementality. See `results/train-cache-sha-prototype-cpu0.json` for all
individual measurements, inline-only and flag-off variants, and losses.
Final integrated compiler bootstrap and runtime/platform checks are required
before publishing this change.

## Table lookup and invariant-length prototype

A separate experimental iteration (source `94f17a740b4506094795a69226a2eb8ad8d7403f`)
compares a candidate name against the loader's existing checked buffer,
rather than constructing a new vector for every candidate. It retains
sentinel handling and exact (not prefix) matching. Immutable vector length
reads in several cache/loader helpers are hoisted. No pointer exposure or
bounds-check removal is involved.

Both native project tool binaries were compiled using the same verified
2.5.4 Linux trainself, identical buffered SHA runtime and the baseline source
`3eef0fff5c70bafa5e10310fed4cc976e4e0c20c` or candidate. Target native;
48 modules x 12 functions; CPU 0; one warmup and five rotated timed trials.
Independent program output and ticket results are checked. Median ms:

| Cache | Scenario | Check baseline / candidate | Test baseline / candidate | Build baseline / candidate |
|---|---|---:|---:|---:|
| Off | No edit | 158.84 / 156.74 | 641.51 / 600.75 | 481.85 / 467.13 |
| Off | Private edit | 150.74 / 151.86 | 649.99 / 634.19 | 470.43 / 467.48 |
| On | No edit | 187.59 / 190.33 | 415.99 / 424.48 | 292.58 / 303.71 |
| On | Private edit | 224.76 / 228.42 | 736.94 / 763.33 | 591.94 / 583.25 |

Mixed results: flag-off test sees a 1.07x gain in this cohort, but several
flag-on scenarios lose around 2–4%. Not an independently demonstrated
end-to-end improvement for incremental work. Keep experimental until
a combined follow-up and a repeat cohort verify the changes. Native
helper, 11 incremental, 39 Depot and no-follow cleanup checks passed.

Reproduce with:
```sh
taskset -c 0 python benches/incremental/compare_tools.py \
  --baseline /path/to/original/train --candidate /path/to/modified/train \
  --backend native --runs 5 --warmups 1 --report paired.json
```
Raw receipt: `results/train-cache-lookup-prototype-cpu0.json`.

The next guard-only source (`ef3894a1ca3fb8567b5db41383112f9bb3b7dfba`)
skips owned cache-key arguments and cache writes only when the cache is
off or no valid key exists. Enabled keys still include every input.
This avoids unnecessary by-value copies without changing normal caching.
Same exact experimental methodology, compared with the lookup-only tool:

| Cache | Scenario | Check baseline / guard | Test baseline / guard | Build baseline / guard |
|---|---|---:|---:|---:|
| Off | No edit | 154.69 / 152.64 | 637.30 / 648.24 | 465.17 / 482.10 |
| Off | Private edit | 152.34 / 154.86 | 627.30 / 629.40 | 492.14 / 462.26 |
| On | No edit | 193.08 / 191.00 | 430.54 / 427.65 | 301.47 / 296.94 |
| On | Private edit | 222.21 / 213.61 | 779.33 / 754.09 | 608.13 / 596.44 |

Mixed low-single-digit differences; in this cohort uncached private build
improved 1.06x while uncached no-edit build slowed about 4%. Twelve
incremental tests, including newly added closer-file/platform resolution
changes without editing the boarding file, 39 Depot cases and link-safe
cleanup passed. Raw receipt:
`results/train-cache-disabled-guard-cpu0.json`.

## Bounded full-stream source-file reader prototype

The source at `8522f784bc62ab66444d8592c5a4250cf288c25a` adds a 16 KiB
file buffer (separate from stdin), used only for complete source-file
reads. It preserves the unbuffered short-head read API, clears state on
close/open, refuses stream errors, and caps each refill by the caller's
remaining source budget. The legacy C shim retains its unbuffered
implementation of the bounded ABI. The Train helper's original size
limit plus one rejection byte remains unchanged.

Independent fixture: 2,097,169 deterministic bytes, read four times;
every run checks exact count 8,388,676 and sum 1,069,555,084. Same
verified released Train 2.5.4 compiler, native and Debian clang 19.1.7
backends, CPU0, two warmups and ten alternating measured trials:

| Backend | Baseline file read | Bounded buffered read | Speedup |
|---|---:|---:|---:|
| Native | 30.58 ms | 28.83 ms | 1.06x |
| Clang | 28.13 ms | 21.69 ms | 1.30x |

This measures the actual file shim and checked loop on warmed local files,
not whole-compilation throughput or cold-storage performance. Both built
project tools passed twelve incremental, 39 Depot, no-follow cleanup;
both native and clang checked the deterministic binary file boundaries,
3-byte budget exhaustion/reopen/missing/directory, SHA-256 vectors and
13 actual image fingerprints per backend with zero live values. Legacy
C shim compiled with warnings treated as errors. Reproducible fixture
and runner: `file_read.train` and `compare_file_io.py`; raw results:
`results/train-source-file-io-prototype-cpu0.json`.

Whole-project latency was also measured on native- and clang-built project
tools (same released compiler, same buffered-hash and guard source, only
the bounded file-reader change differs). Target native, CPU0, 48 modules
x 12 functions, five rotated trials plus one warmup, both cache modes,
independent executable output and ticket checks. Median milliseconds:

| Tool | Cache | Scenario | Check before / after | Test before / after | Build before / after |
|---|---|---|---:|---:|---:|
| Native | Off | No edit | 151.88 / 150.22 | 613.54 / 603.89 | 476.23 / 473.70 |
| Native | Off | Private edit | 159.64 / 160.15 | 640.96 / 611.99 | 469.85 / 466.83 |
| Native | On | No edit | 185.92 / 186.78 | 410.68 / 411.03 | 291.23 / 288.41 |
| Native | On | Private edit | 219.94 / 220.84 | 739.60 / 760.44 | 599.23 / 597.71 |
| Clang | Off | No edit | 110.67 / 106.11 | 365.74 / 380.71 | 263.14 / 255.99 |
| Clang | Off | Private edit | 106.88 / 107.42 | 375.55 / 360.02 | 257.62 / 271.03 |
| Clang | On | No edit | 103.34 / 104.16 | 267.18 / 261.45 | 162.12 / 164.25 |
| Clang | On | Private edit | 124.72 / 127.54 | 415.90 / 411.70 | 319.68 / 308.23 |

Mixed changes within roughly 5%; no reliable general end-to-end speed
claim from this cohort. The isolated file-reading gain is real for the
tested workload, but multiple compiler phases dominate actual builds.
Every sample and both tool identities are in
`results/train-file-io-native-tool-cpu0.json` and
`results/train-file-io-clang-tool-cpu0.json`.

### Experimental LLVM frontend reuse (not a released claim)

On the existing trusted Linux x86-64 opt-in cache path, `--backend clang
--incremental` also enables positive whole-project checks and release IR
reuse. Backend, release profile, flags, compiler image, all resolved source
and package fingerprints, and speculative-IR mode are distinct cache inputs.
Debug-info builds, library outputs, explicit LLVM profiles, other platforms
and default/no-incremental mode remain uncached. Every successful clang build
still invokes clang and links against fresh runtime and native inputs; neither
external object files nor test outcomes are cached. This is **not** independent
parsed/checked module reuse or general clang object reuse. The regression
suite checks cache namespaces, untouched debug cache, error parity, ticket
rebuilds, and a real tracing clang wrapper confirming every link call.

### Experimental import graph replay (not yet released)

The trusted Linux local cache can now save a bounded, checksummed hint of the
import names and graph edges discovered by a successful frontend. On a
subsequent request the hint is only used to replay import names through the
ordinary resolver, reading every newly resolved source. A cached positive
check/IR result is returned ONLY when the existing content-addressed key
matches the fresh resolved paths, names, complete source bytes, core, flags,
and project/toolchain context. Missing or newly shadowing files, source
changes, corrupt hints and absent positive records all fall back to the
ordinary parser. No cached filename is interpreted as a filesystem path.
The v2 key also binds exact dependency indices and starts (including diagnostic order). There is no independently cached parsed or checked AST yet; no test result or
external object is cached. A miss may repeat source reads and must be measured.

The actual native-built project tool passed 14 incremental regression checks,
including valid-checksum malformed hints (truncated, huge, invalid edge/path,
and incomplete graph), graph symlink recovery, change diagnostics, new closer
and platform-specific file resolution, package/transitive changes, and fresh
LLVM linking. A warm exact hit leaves the graph record unchanged.

#### Initial paired release-profile timings, CPU 0

Native-built baseline (trusted LLVM frontend cache prototype) and graph
replay prototype each ran the same 48-module × 12-function fixture,
3 measured + 1 warmup rotated runs. The LLVM target used Debian clang
19.1.7. Every build executed and checked its result; every test actually ran.

| warm opt-in, target | check before/after ms | test before/after ms | build before/after ms |
|---|---:|---:|---:|
| Native, no edit | 174.21 / 58.43 | 399.90 / 164.99 | 260.04 / 154.18 |
| LLVM, no edit | 170.35 / 56.07 | 887.52 / 639.90 | 750.34 / 692.53 |
| Native, private edit | 204.59 / 213.59 | 751.99 / 699.40 | 533.77 / 522.51 |
| LLVM, private edit | 199.66 / 201.21 | 977.32 / 1008.49 | 781.45 / 836.88 |

The no-edit graph path is promising (about 3× for check) while changed
workloads have mixed overhead, especially LLVM builds. Both cache-disabled
variants and every individual sample are in the raw JSON. These are initial
prototype measurements from one pinned CPU, not a released claim. Additional
graph-edge binding passed all 14 checks, including a valid-checksum duplicate
edge that would otherwise replay the same file set. The benchmark above is
for the first source/test commit a9f37a3f8beed381099fc180eccec7c7ddbc732d.

#### Independent paired repeat with graph-edge binding, CPU 8

Same 48-module × 12-function release-profile fixture, 3 measured + 1
warmup, same paired toolchain comparison. Baseline SHA256
f1c17872c7098eb8e5ae66d3fda5c4168e1fdb5ccbcabf8b509750a7637ad6b8;
edge-bound candidate SHA256
144e2d4cf17c7c917470510ae53977734be74de20738cea0ca621fc06f99017f.
The exact source/test commit is f98b5c50d33d2a894dcdfd3d6b984c3b589fe010.

| warm opt-in, target | check before/after ms | test before/after ms | build before/after ms |
|---|---:|---:|---:|
| Native, no edit | 168.83 / 55.45 | 400.27 / 164.15 | 263.06 / 155.05 |
| LLVM, no edit | 170.62 / 59.15 | 876.90 / 669.66 | 742.79 / 624.86 |
| Native, private edit | 202.96 / 204.26 | 701.43 / 676.03 | 518.51 / 540.27 |
| LLVM, private edit | 202.83 / 221.09 | 1023.00 / 941.79 | 815.68 / 850.89 |

No-edit check gain repeated (3.04× native, 2.88× LLVM); native tests
2.44× and builds 1.70×. All 14 incremental checks passed again,
including the duplicate-edge attack. Edits retain mixed costs,
up to about 9% in this small cohort, so default-off remains important.
This remains whole-project reuse, not independently cached checked
modules or external objects. All raw measurements, including cache-disabled
variants, are in results/train-graph-v2-paired-{native,clang}-cpu8.json.
