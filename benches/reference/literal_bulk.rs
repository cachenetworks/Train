fn main() {
    let mut checksum = 0u64;
    for r in 0..500_000 {
        let mut message = String::from(std::hint::black_box("Train telemetry 🚂 é€: The quick brown fox jumps over the lazy dog. [0123456789] "));
        if r % 2 == 0 {
            message.push('A');
        } else {
            message.push('B');
        }
        let bytes = message.as_bytes();
        checksum += bytes.len() as u64 + bytes[0] as u64 + bytes[bytes.len() - 1] as u64;
    }
    println!("{checksum}");
}
