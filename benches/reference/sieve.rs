// Reference for benches/sieve.train. Build with: rustc -O -C overflow-checks=on
// Indexing is bounds-checked, as in Train.
fn main() {
    let rounds: u64 = std::hint::black_box(20000);
    let mut checksum: u64 = 0;
    let mut round: u64 = 0;
    while round < rounds {
        let mut composite = [false; 4096];
        let mut count: u64 = 0;
        let mut i: u64 = 2;
        while i < 4096 {
            if !composite[i as usize] {
                count += 1;
                let mut j = i * i;
                while j < 4096 {
                    composite[j as usize] = true;
                    j += i;
                }
            }
            i += 1;
        }
        checksum += count + round % 7;
        round += 1;
    }
    println!("sieve checksum = {}", checksum);
}
