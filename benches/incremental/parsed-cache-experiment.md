# Independently cached parsed modules (experimental, not yet verified)

The preceding arena experiment proved that independently parsed modules can be
rebased into one program AST: all 284 native cases and byte-identical emitted
IR for the full unmodified compiler. This follow-up adds a bounded, versioned
binary codec for syntax ASTs, keyed per fresh source and actual compiler /
project salt. The loader falls back to actual lexer/parser on a missing,
malformed, oversized, or unsupported record. Only successful lex/parse trees are
stored. Module resolution and name diagnostics are still fresh; checked
results and linked objects are not reused independently. Cache-disabled
requests retain the original shared-arena parser path.

The newly added codec and raw record path are **not compiled or validated
yet**. They are isolated staging work only. The record envelope is a checksum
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
