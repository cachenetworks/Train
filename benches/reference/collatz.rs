// Reference for benches/collatz.train. Build with: rustc -O -C overflow-checks=on
fn steps(start: u64) -> u64 {
    let mut n = start;
    let mut s: u64 = 0;
    while n != 1 {
        if n % 2 == 0 {
            n = n / 2;
        } else {
            n = 3 * n + 1;
        }
        s += 1;
    }
    s
}

fn main() {
    let limit: u64 = std::hint::black_box(1000000);
    let mut total: u64 = 0;
    let mut n: u64 = 1;
    while n <= limit {
        total += steps(n);
        n += 1;
    }
    println!("collatz checksum = {}", total);
}
