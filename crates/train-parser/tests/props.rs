//! Property-based tests for the parser.
//!
//! The parser is recursive, so every case runs on a thread with a 64 MiB
//! stack, as the compiler driver does (`locomotive::with_compiler_stack`).

use proptest::prelude::*;
use train_diagnostics::FileId;
use train_parser::parse_source;

fn on_big_stack<T: Send + 'static>(f: impl FnOnce() -> T + Send + 'static) -> T {
    std::thread::Builder::new().stack_size(64 * 1024 * 1024).spawn(f).unwrap().join().unwrap()
}

const SOUP: &[&str] = &[
    "fn", "let", "mut", "if", "else", "while", "for", "in", "match", "return", "depart", "struct", "enum", "impl",
    "trait", "board", "carriage", "x", "y", "T", "i64", "bool", "1", "42", "'c'", "\"s{x}\"", "(", ")", "{", "}", "[",
    "]", ",", ";", ":", "::", ".", "..", "..=", "->", "=>", "+", "-", "*", "/", "%", "=", "==", "!=", "<", "<=", ">",
    ">=", "&&", "||", "!", "&", "+=", "?", "as",
];

/// A well-formed integer expression over `+ - *` with parentheses.
fn int_expr() -> impl Strategy<Value = String> {
    let leaf = (0u32..1000).prop_map(|n| n.to_string());
    leaf.prop_recursive(6, 64, 2, |inner| {
        prop_oneof![
            (inner.clone(), prop::sample::select(&["+", "-", "*"][..]), inner.clone())
                .prop_map(|(a, op, b)| format!("{a} {op} {b}")),
            inner.clone().prop_map(|e| format!("({e})")),
            inner.prop_map(|e| format!("-{e}")),
        ]
    })
}

proptest! {
    #![proptest_config(ProptestConfig::with_cases(256))]

    #[test]
    fn never_panics_on_arbitrary_strings(src in any::<String>()) {
        on_big_stack(move || { let _ = parse_source(FileId(0), &src); });
    }

    #[test]
    fn never_panics_on_token_soup(toks in prop::collection::vec(prop::sample::select(SOUP), 0..80)) {
        let src = toks.join(" ");
        on_big_stack(move || { let _ = parse_source(FileId(0), &src); });
    }

    #[test]
    fn never_panics_on_token_soup_in_depart(toks in prop::collection::vec(prop::sample::select(SOUP), 0..80)) {
        let src = format!("depart {{ {} }}", toks.join(" "));
        on_big_stack(move || { let _ = parse_source(FileId(0), &src); });
    }

    #[test]
    fn well_formed_int_exprs_parse_cleanly(e in int_expr()) {
        let src = format!("depart {{ let x: i64 = {e}; say(x); }}");
        let diags = on_big_stack({
            let src = src.clone();
            move || parse_source(FileId(0), &src).diagnostics.iter().map(|d| d.code.to_string()).collect::<Vec<_>>()
        });
        prop_assert!(diags.is_empty(), "{:?}: {:?}", src, diags);
    }
}
