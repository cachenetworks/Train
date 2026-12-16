//! End-to-end property: random `i64` arithmetic compiled by Locomotive
//! agrees with Rust's checked arithmetic, and overflow panics (exit 101).
//!
//! Each case links an executable, so the case count is kept small.

use std::process::Command;

use locomotive::OptLevel;
use proptest::prelude::*;

#[derive(Clone, Debug)]
enum E {
    Lit(i64),
    Neg(Box<E>),
    Bin(Box<E>, char, Box<E>),
}

impl E {
    fn src(&self) -> String {
        match self {
            E::Lit(n) => n.to_string(),
            E::Neg(e) => format!("-({})", e.src()),
            E::Bin(a, op, b) => format!("({} {op} {})", a.src(), b.src()),
        }
    }

    /// `None` means the program must panic (overflow or division by zero).
    fn eval(&self) -> Option<i64> {
        match self {
            E::Lit(n) => Some(*n),
            E::Neg(e) => e.eval()?.checked_neg(),
            E::Bin(a, op, b) => {
                let (a, b) = (a.eval()?, b.eval()?);
                match op {
                    '+' => a.checked_add(b),
                    '-' => a.checked_sub(b),
                    '*' => a.checked_mul(b),
                    // Truncating division; remainder takes the dividend's sign.
                    '/' => a.checked_div(b),
                    '%' => a.checked_rem(b),
                    _ => unreachable!(),
                }
            }
        }
    }
}

fn expr() -> impl Strategy<Value = E> {
    let leaf = prop_oneof![
        (-20i64..=20).prop_map(E::Lit),
        prop::sample::select(&[1_000_000_007i64, 4_000_000_000, 3_037_000_500, i64::MAX][..]).prop_map(E::Lit),
    ];
    leaf.prop_recursive(5, 32, 2, |inner| {
        prop_oneof![
            4 => (inner.clone(), prop::sample::select(&['+', '-', '*', '/', '%'][..]), inner.clone())
                .prop_map(|(a, op, b)| E::Bin(Box::new(a), op, Box::new(b))),
            1 => inner.prop_map(|e| E::Neg(Box::new(e))),
        ]
    })
}

proptest! {
    #![proptest_config(ProptestConfig { cases: 24, failure_persistence: None, ..ProptestConfig::default() })]

    #[test]
    fn arithmetic_matches_rust(e in expr()) {
        let src = format!("depart {{\n    let x: i64 = {};\n    say(x);\n}}\n", e.src());
        let work = std::env::temp_dir().join(format!("train-props-{}", std::process::id()));
        std::fs::create_dir_all(&work).unwrap();
        let path = work.join("arith.train");
        std::fs::write(&path, &src).unwrap();
        let checked = locomotive::check_file(&path).unwrap();
        prop_assert_eq!(checked.error_count(), 0, "{}", src);
        let exe = work.join(locomotive::exe_name("arith"));
        locomotive::build_executable(&checked, OptLevel::Debug, &work.join("obj"), &exe).unwrap();
        let out = Command::new(&exe).output().unwrap();
        let stdout = String::from_utf8_lossy(&out.stdout).replace("\r\n", "\n");
        match e.eval() {
            Some(v) => {
                prop_assert!(out.status.success(), "{}: {}", src, String::from_utf8_lossy(&out.stderr));
                prop_assert_eq!(stdout, format!("{v}\n"), "{}", src);
            }
            None => prop_assert_eq!(out.status.code(), Some(101), "{} printed {:?}", src, stdout),
        }
    }
}
