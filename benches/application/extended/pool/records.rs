#[derive(Clone, Copy, Default)]
struct Record { key: u64, value: u64, stamp: u64, sequence: u64 }

fn slot_for(table: &[usize], records: &[Record], key: u64) -> usize {
    let size = table.len();
    let mut at = ((key * key + key * 17 + 31337) % size as u64) as usize;
    while table[at] != 0 {
        if records[table[at] - 1].key == key { return at; }
        at = (at + 1) % size;
    }
    at
}

fn lookup(table: &[usize], records: &[Record], key: u64) -> usize {
    table[slot_for(table, records, key)]
}

fn sorted_lookup(sorted: &[usize], records: &[Record], key: u64) -> usize {
    let mut lo = 0;
    let mut hi = sorted.len();
    while lo < hi {
        let mid = lo + (hi - lo) / 2;
        let entry = sorted[mid];
        let found = records[entry - 1].key;
        if found < key { lo = mid + 1; }
        else { hi = mid; }
    }
    if lo < sorted.len() && records[sorted[lo] - 1].key == key {
        return sorted[lo];
    }
    0
}

fn main() {
    let cap = 8192u64;
    let size = 16384;
    let rounds = 12u64;
    let queries = 32768u64;
    let mut records = Vec::new();
    let mut table = Vec::new();
    let mut sorted = Vec::new();
    for _ in 0..cap { records.push(Record::default()); sorted.push(0); }
    for _ in 0..size { table.push(0); }
    let mut h = 0u64;
    let mut hits = 0u64;
    let mut misses = 0u64;

    for round in 0..rounds {
        for at in &mut table { *at = 0; }
        for i in 0..cap {
            let id = (i * 53 + round * 17) % cap;
            let slot = ((i * 73 + round * 19) % cap) as usize;
            let key = id * 7 + 3;
            let payload = (id * 48271 + round * 1117 + 17) % 1000003;
            let stamp = (id * 17 + round * 101) % 65536;
            records[slot] = Record { key, value: payload, stamp, sequence: i };
            let at = slot_for(&table, &records, key);
            assert_eq!(table[at], 0);
            table[at] = slot + 1;
        }
        for i in 0..cap {
            let entry = lookup(&table, &records, i * 7 + 3);
            assert_ne!(entry, 0);
            sorted[i as usize] = entry;
        }
        for i in 0..queries {
            let id = (i * 19 + round * 41) % cap;
            let mut key = id * 7 + 3;
            if i % 4 == 0 { key += 1; }
            let a = lookup(&table, &records, key);
            let b = sorted_lookup(&sorted, &records, key);
            assert_eq!(a, b);
            if a != 0 {
                let r = records[a - 1];
                hits += 1;
                h = (h * 131 + r.key * 3 + r.value * 7 + r.stamp * 11 + r.sequence * 13) % 1000000007;
            } else {
                misses += 1;
                h = (h * 131 + key + 97) % 1000000007;
            }
        }
    }
    println!("{hits} {misses} {h}");
}
