use std::thread;
const SAMPLES:u64=2000000;
const SEEDS:[u64;4]=[17,31,53,89];
fn analyse(seed:u64)->u64 {
    let (mut state,mut filtered,mut sum,mut alarms)=(seed,0,0,0);
    for _ in 0..SAMPLES {
        state=(state*109+1021)%65536;
        let calibrated=(state*113+37)/128;
        filtered=(filtered*7+calibrated)/8;
        let deviation=if calibrated>filtered {calibrated-filtered} else {filtered-calibrated};
        if deviation>14000 {alarms+=1;}
        sum+=deviation+filtered;
    }
    sum+alarms*1000003+filtered
}
fn main() {
    #[cfg(workers_one)]
    let total=thread::spawn(|| SEEDS.into_iter().map(analyse).sum::<u64>()).join().unwrap();
    #[cfg(not(workers_one))]
    let total=SEEDS.into_iter().map(|seed|thread::spawn(move || analyse(seed))).collect::<Vec<_>>().into_iter().map(|h|h.join().unwrap()).sum::<u64>();
    println!("{total}");
}
