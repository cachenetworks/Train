fn main() {
    let mut total: i64 = 0;
    let mut r: i64 = 0;
    while r < 30000 {
        let a = [r; 4096];
        let mut b = [r; 4096];
        if a == b {
            total += a[2047];
        }
        b[4095] = r + 1;
        if a != b {
            total += b[4095];
        }
        r += 1;
    }
    println!("{total}");
}
