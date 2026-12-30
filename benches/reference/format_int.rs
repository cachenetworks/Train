fn main() {
    let mut total = 0u64;
    for i in 0..1_000_000i64 {
        let reading = i64::MAX - i;
        let negative = i64::MIN + i;
        let bits = u64::MAX - i as u64;
        let record = format!("{i},{reading},{negative},{bits}");
        let bytes = record.as_bytes();
        total += bytes.len() as u64 + bytes[0] as u64 + bytes[bytes.len() - 1] as u64;
    }
    println!("{total}");
}
