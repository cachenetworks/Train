fn main() {
    let mut checksum = 0u64;
    for _ in 0..500_000 {
        let mut line = String::new();
        for _ in 0..30 {
            line.push('é');
            line.push('€');
            line.push('🚂');
        }
        let bytes = line.as_bytes();
        checksum += bytes.len() as u64 + bytes[0] as u64 + bytes[bytes.len() - 1] as u64;
    }
    println!("{checksum}");
}
