include!("input.rs");
fn scan(s: &[u8]) -> u64 {
    let n=s.len(); let mut i=0; let mut total=0u64;
    while i<n {
        let b=s[i];
        if b==34 {
            i+=1;
            while i<n && s[i]!=34 {
                if s[i]==92 { i+=1; }
                total+=s[i] as u64;
                i+=1;
            }
            i+=1;
        } else if b>=48 && b<=57 {
            let mut number=0u64;
            while i<n && s[i]>=48 && s[i]<=57 {
                number=number*10+(s[i] as u64-48);
                i+=1;
            }
            total+=number;
        } else { i+=1; }
    }
    total
}
fn main() {
    let mut total=0u64;
    for _ in 0..500 { total+=scan(std::hint::black_box(DATA.as_bytes())); }
    println!("{}",total);
}
