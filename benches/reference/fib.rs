// Reference for benches/fib.train. Build with: rustc -O -C overflow-checks=on
fn fib(n: u64) -> u64 {
    if n < 2 { n } else { fib(n - 1) + fib(n - 2) }
}

fn main() {
    let n = std::hint::black_box(35);
    println!("fib(35) = {}", fib(n));
}
