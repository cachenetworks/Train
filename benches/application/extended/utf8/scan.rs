// Checked arithmetic and bounds; same byte scanner as the Train workload.
const DATA: &str = include_str!("input.tsv");
fn scan(s: &[u8]) -> u64 {
    let mut i = 0;
    let mut h = 0u64;
    let mut rows = 0;
    while i < s.len() {
        let mut id = 0u64;
        let mut digits = 0;
        while i < s.len() && s[i].is_ascii_digit() {
            id = id * 10 + u64::from(s[i]) - 48;
            digits += 1;
            assert!(digits <= 6);
            i += 1;
        }
        assert!(digits > 0 && i < s.len() && s[i] == 9);
        i += 1;

        let mut text_hash = 0u64;
        let mut count = 0u64;
        while i < s.len() && s[i] != 9 {
            let leading = u64::from(s[i]);
            let mut code = leading;
            let mut width = 1;
            let minimum;
            if leading >= 128 {
                if (194..=223).contains(&leading) {
                    code = leading - 192;
                    width = 2;
                    minimum = 128;
                } else if (224..=239).contains(&leading) {
                    code = leading - 224;
                    width = 3;
                    minimum = 2048;
                } else {
                    assert!((240..=244).contains(&leading));
                    code = leading - 240;
                    width = 4;
                    minimum = 65536;
                }
                assert!(i + width <= s.len());
                for k in 1..width {
                    let part = u64::from(s[i + k]);
                    assert!((128..=191).contains(&part));
                    code = code * 64 + part - 128;
                }
                assert!(code >= minimum && code <= 1114111 && !(55296..=57343).contains(&code));
            }
            assert!(code != 10 && code != 13);
            i += width;
            count += 1;
            text_hash = (text_hash * 31 + code) % 1000000007;
        }
        assert!(i < s.len() && s[i] == 9 && count > 0);
        i += 1;

        let mut amount = 0u64;
        digits = 0;
        while i < s.len() && s[i].is_ascii_digit() {
            amount = amount * 10 + u64::from(s[i]) - 48;
            digits += 1;
            assert!(digits <= 5);
            i += 1;
        }
        assert!(digits > 0 && i < s.len() && s[i] == 10);
        i += 1;
        h = (h * 131 + id * 7 + amount * 13 + text_hash + count * 29) % 1000000007;
        rows += 1;
    }
    assert_eq!(rows, 2048);
    h
}

fn main() {
    let mut total = 0;
    #[cfg(owned_scan)]
    let corpus = DATA.to_owned();
    for _ in 0..64 {
        #[cfg(owned_scan)]
        let owned = std::hint::black_box(corpus.clone());
        #[cfg(owned_scan)]
        let data = owned.as_bytes();
        #[cfg(not(owned_scan))]
        let data = DATA.as_bytes();
        total = (total + scan(std::hint::black_box(data))) % 1000000007;
    }
    println!("131072 {total}");
}
