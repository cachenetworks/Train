#!/usr/bin/env python3
"""Independent dictionary-based oracle. No probing, pool or binary search."""
CAP = 8192
ROUNDS = 12
QUERIES = 32768

def expected():
    h = hits = misses = 0
    for r in range(ROUNDS):
        records = {}
        for i in range(CAP):
            id = (i * 53 + r * 17) % CAP
            key = id * 7 + 3
            assert key not in records
            records[key] = ((id * 48271 + r * 1117 + 17) % 1000003,
                            (id * 17 + r * 101) % 65536, i)
        for i in range(QUERIES):
            key = ((i * 19 + r * 41) % CAP) * 7 + 3 + (i % 4 == 0)
            if key in records:
                value, stamp, seq = records[key]
                hits += 1
                h = (h * 131 + key * 3 + value * 7 + stamp * 11 + seq * 13) % 1000000007
            else:
                misses += 1
                h = (h * 131 + key + 97) % 1000000007
    return f"{hits} {misses} {h}"

if __name__ == "__main__":
    print(expected())
