#[derive(Clone, Copy)]
struct Record { stamp: u64, customer: u64, amount: u64, sequence: u64 }
fn before(a: Record, b: Record) -> bool {
    if a.stamp != b.stamp { return a.stamp < b.stamp; }
    a.customer < b.customer
}
fn sorted(mut from: Vec<Record>) -> Vec<Record> {
    let n = from.len();
    let mut run = 1usize;
    while run < n {
        let mut to = Vec::new();
        let mut start = 0usize;
        while start < n {
            let mid = (start + run).min(n);
            let end = (mid + run).min(n);
            let (mut a, mut b) = (start, mid);
            while a < mid || b < end {
                if b == end || (a < mid && !before(from[b], from[a])) {
                    to.push(from[a]); a += 1;
                } else {
                    to.push(from[b]); b += 1;
                }
            }
            start = end;
        }
        from = to;
        run *= 2;
    }
    from
}
fn main() {
    let n = 250000u64;
    let mut records = Vec::new();
    let mut state = 12345u64;
    for i in 0..n {
        state = (state * 48271) % 2147483647;
        let stamp = state % 4096;
        state = (state * 48271) % 2147483647;
        let customer = state % 97;
        state = (state * 48271) % 2147483647;
        let amount = state % 100000;
        records.push(Record{stamp,customer,amount,sequence:i});
    }
    let output = sorted(records);
    let (mut checksum, mut violations, mut idx)=(0u64,0u64,0usize);
    while idx < output.len() {
        let r=output[idx];
        if idx>0 {
            let p=output[idx-1];
            if before(r,p)||(r.stamp==p.stamp&&r.customer==p.customer&&r.sequence<p.sequence) {
                violations+=1;
            }
        }
        checksum=(checksum*131+r.stamp*7+r.customer*11+r.amount*13+r.sequence)%1000000007;
        idx+=1;
    }
    println!("{} {} {}",idx,checksum,violations);
}
