# Independently cached parsed modules (experimental)

The preceding arena experiment proved that independently parsed modules can be
rebased into one program AST: all 284 native cases and byte-identical emitted
IR for the full unmodified compiler. This follow-up adds a bounded, versioned
binary codec for syntax ASTs, keyed per fresh source and actual compiler /
project salt. The loader falls back to actual lexer/parser on a missing,
malformed, oversized, or unsupported record. Only successful lex/parse trees are
stored. Module resolution and name diagnostics are still fresh; checked
results and linked objects are not reused independently. Cache-disabled
requests retain the original shared-arena parser path.

The codec and raw record path are isolated staging work only. The initial native probe and integration checks are recorded below; no release validation has been completed. The record envelope is a checksum
for trusted local caches, not an authentication mechanism against a malicious
writer under the same uid. The decoder validates bounded varints, counts,
UTF-8, spans and arena reference ranges; further structural/cycle review,
fuzzing and performance work are required. The original cache directory's
existing descriptor-relative, owner-private, no-follow atomic storage is
reused. No record supplies a filesystem path.

Regenerate the explicit codec and rebase code with:

    python benches/incremental/generate-astcodec.py selfhost/src/ast.carriage selfhost/src/astcodec.carriage
    python benches/incremental/generate-astsplice.py selfhost/src/astsplice.carriage

The new integration test covers independent records across changed earlier
arena offsets, native executable checksums, corrupted valid-envelope payloads,
and fresh diagnostic parity. Run scripts/train_incremental_check.py after a
real bootstrap, both compiler backends, direct roundtrip and malformed probes,
and paired cold/edited/warm developer timing. Do not ship or close roadmap
items unless this design and actual performance/correctness gates hold.

## Verified first native-built probe (experimental)

The actual direct codec probe compiled using the exact 2.5.10 native compiler,
refused malformed/overlong varints, out-of-range references, a synthetic cyclic
AST and trailing data, and encoded/decoded/re-encoded all 150 selected real
compiler/test sources byte-for-byte. The actual native-built project tool
SHA256 db7ee676a103028e31eb8d7d15e887257047f7e6cdd259c1df7d40a0501fa98f
passed all 15 incremental regressions, including unchanged independent module
records after earlier arena offsets move and valid-envelope malformed records.

Probe fixtures and hashes are in probe-fixtures.json; run codec_probe.py
with source-root at this branch, fixtures-root at 2cc3e781, and the original
2.5.10 compiler. The stored template and fixture manifest reproduce the direct
probe. The first run was Linux x86-64 native. More fuzzing, both compiler
backends, real performance and release gates are still needed. Do not assume
that serializing an AST will be faster than parsing it: measure the warm
private-edit path and small/large modules before retaining this design.

## First timed cohorts

Two pinned CPUs, 3 measured runs and 1 warmup in rotating four-variant
cohorts, native target, release profile. Both fixtures compare against the
already verified 2.5.10 original graph cache.

| Fixture/core | Warm check before/after | Private-body check before/after |
|---|---:|---:|
| 48 modules × 12 functions CPU0 | 57.20 / 64.50 ms | 212.90 / 196.62 ms |
| 48 × 12 CPU8 | 59.36 / 61.57 ms | 213.45 / 169.38 ms |
| 24 × 80 CPU0 | 61.69 / 73.19 ms | 447.95 / 427.31 ms |
| 24 × 80 CPU8 | 63.11 / 62.59 ms | 437.96 / 378.09 ms |

The opt-in private-edit check improved about 5–21% versus the previous cache
in these cohorts. Uncached timing remains faster on some small edits; large
edited CPU8 is slightly faster than the uncached comparator, other cohorts
show mixed results. No-op varies and sometimes gets slower. These are
promising independent parsed-module results, not a claim of independent
checked modules or object reuse, not a universal speed claim and not a release.
Further reduce digest/serialization overhead and check cold/edited/test/build.
