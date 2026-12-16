//! Property-based tests for the lexer.

use proptest::prelude::*;
use train_diagnostics::FileId;
use train_lexer::{lex, Kw, TokenKind as T};

const PUNCT: &[T] = &[
    T::LParen,
    T::RParen,
    T::LBrace,
    T::RBrace,
    T::LBracket,
    T::RBracket,
    T::Comma,
    T::Semi,
    T::Colon,
    T::ColonColon,
    T::Dot,
    T::DotDot,
    T::DotDotEq,
    T::Arrow,
    T::FatArrow,
    T::Plus,
    T::Minus,
    T::Star,
    T::Slash,
    T::Percent,
    T::Eq,
    T::EqEq,
    T::Ne,
    T::Lt,
    T::Le,
    T::Gt,
    T::Ge,
    T::AndAnd,
    T::OrOr,
    T::Bang,
    T::Amp,
    T::PlusEq,
    T::MinusEq,
    T::StarEq,
    T::SlashEq,
    T::PercentEq,
    T::Question,
];

const KEYWORDS: &[&str] = &["fn", "let", "mut", "if", "else", "while", "return", "depart", "board", "trait"];

/// One valid token: its source text and the kind the lexer must produce.
fn token() -> impl Strategy<Value = (String, T)> {
    prop_oneof![
        "[a-z][a-z0-9_]{0,8}"
            .prop_filter_map("keyword", |s| Kw::lookup(&s).is_none().then(|| (s.clone(), T::Ident(s)))),
        prop::sample::select(KEYWORDS)
            .prop_filter_map("not a keyword", |k| Kw::lookup(k).map(|kw| (k.to_string(), T::Keyword(kw)))),
        any::<u64>().prop_map(|n| (n.to_string(), T::Int(n as u128))),
        prop::sample::select(PUNCT).prop_map(|p| (p.symbol().to_string(), p.clone())),
    ]
}

proptest! {
    #![proptest_config(ProptestConfig::with_cases(512))]

    #[test]
    fn never_panics_and_spans_are_sane(src in any::<String>()) {
        let (tokens, _) = lex(FileId(0), &src);
        let mut prev = 0u32;
        for t in &tokens {
            prop_assert!(t.span.start <= t.span.end);
            prop_assert!(t.span.end as usize <= src.len());
            prop_assert!(t.span.start >= prev, "spans go backwards: {:?}", tokens);
            prop_assert!(src.is_char_boundary(t.span.start as usize));
            prop_assert!(src.is_char_boundary(t.span.end as usize));
            prev = t.span.start;
        }
    }

    #[test]
    fn never_panics_on_ascii_soup(src in "[ -~\t\n]{0,64}") {
        let (tokens, _) = lex(FileId(0), &src);
        for t in &tokens {
            prop_assert!(t.span.end as usize <= src.len());
        }
    }

    #[test]
    fn valid_tokens_round_trip(toks in prop::collection::vec(token(), 0..32)) {
        let src = toks.iter().map(|(s, _)| s.as_str()).collect::<Vec<_>>().join(" ");
        let (tokens, diags) = lex(FileId(0), &src);
        prop_assert!(diags.is_empty(), "{:?}: {:?}", src, diags);
        let got: Vec<T> = tokens.into_iter().map(|t| t.kind).filter(|k| *k != T::Eof).collect();
        let want: Vec<T> = toks.into_iter().map(|(_, k)| k).collect();
        prop_assert_eq!(got, want, "{:?}", src);
    }
}
