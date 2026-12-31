#!/usr/bin/env python3
"""Generate a synthetic, deterministic multilingual event corpus and Python oracle."""
from pathlib import Path
import json

ROWS = 2048
REPEATS = 64
MOD = 1_000_000_007
LABELS = ("sensor alpha", "café météo", "東京 温度", "🚂 départ", "القطار", "हरित", "βeta Δ", "São Paulo", "𐍈 混合")
BASE = Path(__file__).resolve().parent

def corpus():
    return "".join(f"{(i * 7919 + 103) % 999983}\t{LABELS[i % len(LABELS)]} event-{i % 101}\t{(i * 48271 + 17) % 100000}\n" for i in range(ROWS))

def expected(data):
    rows = data.splitlines()
    assert len(rows) == ROWS
    h = 0
    for row in rows:
        a, label, b = row.split("\t")
        text_hash = 0
        for char in label:
            text_hash = (text_hash * 31 + ord(char)) % MOD
        h = (h * 131 + 7 * int(a) + 13 * int(b) + text_hash + len(label) * 29) % MOD
    return f"{len(rows) * REPEATS} {h * REPEATS % MOD}"

def write_corpus(directory):
    directory = Path(directory)
    directory.mkdir(parents=True, exist_ok=True)
    data = corpus()
    (directory / "input.tsv").write_bytes(data.encode("utf-8"))
    # Train's String literal uses JSON-compatible newline/tab escapes; preserve
    # actual non-ASCII characters so both programs read identical UTF-8 bytes.
    text = json.dumps(data, ensure_ascii=False).replace("{", "{{").replace("}", "}}")
    (directory / "input.train").write_text("fn corpus() -> String { String.from(" + text + ") }\n", encoding="utf-8")
    return expected(data)

def main():
    print(write_corpus(BASE))

if __name__ == "__main__":
    main()
