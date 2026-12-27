//! Lexical analysis for Train source files.
//!
//! The lexer turns source text into a flat token stream. It never stops at
//! the first error: invalid input becomes a diagnostic plus a best-effort
//! token so the parser can keep going.
#![forbid(unsafe_code)]

use train_diagnostics::{Diagnostic, FileId, Span};

#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub enum Kw {
    // Familiar constructs.
    Fn,
    Let,
    Mut,
    If,
    Else,
    While,
    For,
    In,
    Loop,
    Break,
    Continue,
    Return,
    True,
    False,
    Struct,
    Enum,
    Impl,
    Trait,
    Match,
    Pub,
    As,
    Unsafe,
    Async,
    Await,
    // Railway constructs.
    Depart,
    Board,
    Carriage,
    Track,
}

impl Kw {
    pub fn lookup(s: &str) -> Option<Kw> {
        Some(match s {
            "fn" => Kw::Fn,
            "let" => Kw::Let,
            "mut" => Kw::Mut,
            "if" => Kw::If,
            "else" => Kw::Else,
            "while" => Kw::While,
            "for" => Kw::For,
            "in" => Kw::In,
            "loop" => Kw::Loop,
            "break" => Kw::Break,
            "continue" => Kw::Continue,
            "return" => Kw::Return,
            "true" => Kw::True,
            "false" => Kw::False,
            "struct" => Kw::Struct,
            "enum" => Kw::Enum,
            "impl" => Kw::Impl,
            "trait" => Kw::Trait,
            "match" => Kw::Match,
            "pub" => Kw::Pub,
            "as" => Kw::As,
            "unsafe" => Kw::Unsafe,
            "async" => Kw::Async,
            "await" => Kw::Await,
            "depart" => Kw::Depart,
            "board" => Kw::Board,
            "carriage" => Kw::Carriage,
            "track" => Kw::Track,
            _ => return None,
        })
    }

    pub fn as_str(self) -> &'static str {
        match self {
            Kw::Fn => "fn",
            Kw::Let => "let",
            Kw::Mut => "mut",
            Kw::If => "if",
            Kw::Else => "else",
            Kw::While => "while",
            Kw::For => "for",
            Kw::In => "in",
            Kw::Loop => "loop",
            Kw::Break => "break",
            Kw::Continue => "continue",
            Kw::Return => "return",
            Kw::True => "true",
            Kw::False => "false",
            Kw::Struct => "struct",
            Kw::Enum => "enum",
            Kw::Impl => "impl",
            Kw::Trait => "trait",
            Kw::Match => "match",
            Kw::Pub => "pub",
            Kw::As => "as",
            Kw::Unsafe => "unsafe",
            Kw::Async => "async",
            Kw::Await => "await",
            Kw::Depart => "depart",
            Kw::Board => "board",
            Kw::Carriage => "carriage",
            Kw::Track => "track",
        }
    }
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub enum TokenKind {
    Ident(String),
    Keyword(Kw),
    /// Integer literal value (underscores removed). Range is checked later
    /// against the literal's inferred type.
    Int(u128),
    /// Character literal: a Unicode scalar value, escapes decoded.
    Char(u32),
    /// Floating-point literal, as the bits of an `f64` (keeps `Eq`).
    Float(u64),
    /// String literal. Holds the raw text between the quotes; escapes and
    /// `{}` interpolation are decoded by the parser, which needs offsets.
    Str(String),
    LParen,
    RParen,
    LBrace,
    RBrace,
    LBracket,
    RBracket,
    Comma,
    Semi,
    Colon,
    ColonColon,
    Dot,
    /// `..` (exclusive range)
    DotDot,
    /// `..=` (inclusive range)
    DotDotEq,
    /// `...` (more arguments of a C import)
    Ellipsis,
    Arrow,
    FatArrow,
    Plus,
    Minus,
    Star,
    Slash,
    Percent,
    Eq,
    EqEq,
    Ne,
    Lt,
    Le,
    Gt,
    Ge,
    AndAnd,
    OrOr,
    Bang,
    Amp,
    PlusEq,
    MinusEq,
    StarEq,
    SlashEq,
    PercentEq,
    Pipe,
    Question,
    Eof,
}

impl TokenKind {
    pub fn describe(&self) -> String {
        match self {
            TokenKind::Ident(n) => format!("identifier `{n}`"),
            TokenKind::Keyword(k) => format!("keyword `{}`", k.as_str()),
            TokenKind::Int(_) => "integer literal".into(),
            TokenKind::Char(_) => "character literal".into(),
            TokenKind::Float(_) => "float literal".into(),
            TokenKind::Str(_) => "string literal".into(),
            TokenKind::Eof => "end of file".into(),
            other => format!("`{}`", other.symbol()),
        }
    }

    pub fn symbol(&self) -> &'static str {
        match self {
            TokenKind::LParen => "(",
            TokenKind::RParen => ")",
            TokenKind::LBrace => "{",
            TokenKind::RBrace => "}",
            TokenKind::LBracket => "[",
            TokenKind::RBracket => "]",
            TokenKind::Comma => ",",
            TokenKind::Semi => ";",
            TokenKind::Colon => ":",
            TokenKind::ColonColon => "::",
            TokenKind::Dot => ".",
            TokenKind::DotDot => "..",
            TokenKind::DotDotEq => "..=",
            TokenKind::Ellipsis => "...",
            TokenKind::Arrow => "->",
            TokenKind::FatArrow => "=>",
            TokenKind::Plus => "+",
            TokenKind::Minus => "-",
            TokenKind::Star => "*",
            TokenKind::Slash => "/",
            TokenKind::Percent => "%",
            TokenKind::Eq => "=",
            TokenKind::EqEq => "==",
            TokenKind::Ne => "!=",
            TokenKind::Lt => "<",
            TokenKind::Le => "<=",
            TokenKind::Gt => ">",
            TokenKind::Ge => ">=",
            TokenKind::AndAnd => "&&",
            TokenKind::OrOr => "||",
            TokenKind::Bang => "!",
            TokenKind::Amp => "&",
            TokenKind::PlusEq => "+=",
            TokenKind::MinusEq => "-=",
            TokenKind::StarEq => "*=",
            TokenKind::SlashEq => "/=",
            TokenKind::PercentEq => "%=",
            TokenKind::Pipe => "|",
            TokenKind::Question => "?",
            TokenKind::Keyword(k) => k.as_str(),
            _ => "",
        }
    }
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Token {
    pub kind: TokenKind,
    pub span: Span,
}

/// Maximum source size accepted, to bound memory use on hostile input.
pub const MAX_SOURCE_BYTES: usize = 64 * 1024 * 1024;

pub fn lex(file: FileId, src: &str) -> (Vec<Token>, Vec<Diagnostic>) {
    let mut lx = Lexer { file, src, bytes: src.as_bytes(), pos: 0, tokens: Vec::new(), diags: Vec::new() };
    if src.len() > MAX_SOURCE_BYTES {
        lx.diags.push(
            Diagnostic::error("T0006", "source file is too large", Span::new(file, 0, 0))
                .note(format!("the limit is {MAX_SOURCE_BYTES} bytes")),
        );
        lx.tokens.push(Token { kind: TokenKind::Eof, span: Span::new(file, 0, 0) });
        return (lx.tokens, lx.diags);
    }
    lx.run();
    (lx.tokens, lx.diags)
}

struct Lexer<'a> {
    file: FileId,
    src: &'a str,
    bytes: &'a [u8],
    pos: usize,
    tokens: Vec<Token>,
    diags: Vec<Diagnostic>,
}

impl Lexer<'_> {
    fn peek(&self, ahead: usize) -> u8 {
        self.bytes.get(self.pos + ahead).copied().unwrap_or(0)
    }

    fn span(&self, start: usize) -> Span {
        Span::new(self.file, start, self.pos)
    }

    fn push(&mut self, kind: TokenKind, start: usize) {
        let span = self.span(start);
        self.tokens.push(Token { kind, span });
    }

    fn run(&mut self) {
        // `#!/usr/bin/env train`: the line that makes a Unix script.
        if self.bytes.starts_with(b"#!") {
            self.pos = self.bytes.iter().position(|&b| b == b'\n').unwrap_or(self.bytes.len());
        }
        while self.pos < self.bytes.len() {
            let start = self.pos;
            let c = self.bytes[self.pos];
            match c {
                b' ' | b'\t' | b'\r' | b'\n' => self.pos += 1,
                b'/' if self.peek(1) == b'/' => {
                    while self.pos < self.bytes.len() && self.bytes[self.pos] != b'\n' {
                        self.pos += 1;
                    }
                }
                b'/' if self.peek(1) == b'*' => self.block_comment(),
                b'"' => self.string(),
                b'\'' => self.char_lit(),
                b'0'..=b'9' => self.number(),
                b'a'..=b'z' | b'A'..=b'Z' | b'_' => {
                    while matches!(self.peek(0), b'a'..=b'z' | b'A'..=b'Z' | b'_' | b'0'..=b'9') {
                        self.pos += 1;
                    }
                    let text = &self.src[start..self.pos];
                    let kind = match Kw::lookup(text) {
                        Some(k) => TokenKind::Keyword(k),
                        None => TokenKind::Ident(text.to_string()),
                    };
                    self.push(kind, start);
                }
                _ => self.punct(),
            }
        }
        let end = self.bytes.len();
        self.tokens.push(Token { kind: TokenKind::Eof, span: Span::new(self.file, end, end) });
    }

    fn block_comment(&mut self) {
        let start = self.pos;
        self.pos += 2;
        let mut depth = 1;
        while self.pos < self.bytes.len() {
            if self.peek(0) == b'/' && self.peek(1) == b'*' {
                depth += 1;
                self.pos += 2;
            } else if self.peek(0) == b'*' && self.peek(1) == b'/' {
                depth -= 1;
                self.pos += 2;
                if depth == 0 {
                    return;
                }
            } else {
                self.pos += 1;
            }
        }
        self.diags.push(
            Diagnostic::error("T0003", "unterminated block comment", Span::new(self.file, start, start + 2))
                .label("comment starts here")
                .help("Close the comment with `*/`. Block comments nest."),
        );
    }

    fn char_lit(&mut self) {
        let start = self.pos;
        self.pos += 1;
        let rest = &self.src[self.pos..];
        let mut chars = rest.chars();
        let (value, used) = match chars.next() {
            Some('\\') => match chars.next() {
                Some('n') => (Some('\n' as u32), 2),
                Some('t') => (Some('\t' as u32), 2),
                Some('r') => (Some('\r' as u32), 2),
                Some('0') => (Some(0), 2),
                Some('\\') => (Some('\\' as u32), 2),
                Some('\'') => (Some('\'' as u32), 2),
                Some('"') => (Some('"' as u32), 2),
                Some('u') => {
                    // `\u{1F682}`: one to six hex digits naming a scalar value.
                    let body = &rest[2..];
                    match body.strip_prefix('{').and_then(|b| b.find('}').map(|end| &b[..end])) {
                        Some(hex) if (1..=6).contains(&hex.len()) => {
                            let v = u32::from_str_radix(hex, 16).ok().filter(|&v| char::from_u32(v).is_some());
                            (v, 2 + hex.len() + 2)
                        }
                        _ => (None, 2),
                    }
                }
                Some(c) => (None, 1 + c.len_utf8()),
                None => (None, 1),
            },
            Some('\'') | Some('\n') | None => (None, 0),
            Some(c) => (Some(c as u32), c.len_utf8()),
        };
        self.pos += used;
        if let (Some(v), b'\'') = (value, self.peek(0)) {
            self.pos += 1;
            self.push(TokenKind::Char(v), start);
            return;
        }
        // Skip to a closing quote on this line to resynchronise.
        while !matches!(self.peek(0), b'\'' | b'\n' | 0) {
            self.pos += 1;
        }
        if self.peek(0) == b'\'' {
            self.pos += 1;
        }
        self.diags.push(
            Diagnostic::error("T0008", "invalid character literal", self.span(start))
                .label("expected exactly one character or escape between `'` quotes")
                .help("Escapes are \\n \\t \\r \\0 \\\\ \\' \\\" and \\u{...}. Use double quotes for strings."),
        );
        self.push(TokenKind::Char(0), start);
    }

    fn string(&mut self) {
        let start = self.pos;
        self.pos += 1;
        loop {
            match self.peek(0) {
                0 if self.pos >= self.bytes.len() => {
                    self.diags.push(
                        Diagnostic::error(
                            "T0002",
                            "unterminated string literal",
                            Span::new(self.file, start, start + 1),
                        )
                        .label("string starts here")
                        .help("Add a closing `\"`."),
                    );
                    let raw = self.src[start + 1..].to_string();
                    self.push(TokenKind::Str(raw), start);
                    return;
                }
                b'\\' => self.pos += 2.min(self.bytes.len() - self.pos),
                b'"' => {
                    let raw = self.src[start + 1..self.pos].to_string();
                    self.pos += 1;
                    self.push(TokenKind::Str(raw), start);
                    return;
                }
                _ => self.pos += 1,
            }
        }
    }

    fn number(&mut self) {
        let start = self.pos;
        let digits = |l: &mut Self| {
            while matches!(l.peek(0), b'0'..=b'9' | b'_') {
                l.pos += 1;
            }
        };
        digits(self);
        // A fraction needs a digit after `.`, so `0..5` stays a range.
        let mut float = false;
        if self.peek(0) == b'.' && self.peek(1).is_ascii_digit() {
            self.pos += 1;
            digits(self);
            float = true;
        }
        if matches!(self.peek(0), b'e' | b'E')
            && (self.peek(1).is_ascii_digit() || matches!(self.peek(1), b'+' | b'-') && self.peek(2).is_ascii_digit())
        {
            self.pos += if self.peek(1).is_ascii_digit() { 1 } else { 2 };
            digits(self);
            float = true;
        }
        while matches!(self.peek(0), b'0'..=b'9' | b'_' | b'a'..=b'z' | b'A'..=b'Z') {
            self.pos += 1;
        }
        let text = &self.src[start..self.pos];
        if float {
            let clean: String = text.chars().filter(|&c| c != '_').collect();
            let value = match clean.parse::<f64>() {
                Ok(v) if v.is_finite() => v,
                Ok(_) => {
                    self.diags.push(Diagnostic::error("T0004", "float literal is too large", self.span(start)));
                    0.0
                }
                Err(_) => {
                    self.diags.push(
                        Diagnostic::error("T0004", "invalid float literal", self.span(start))
                            .note("write floats as `1.5`, `2e10` or `1.5e-3`; type suffixes are not supported"),
                    );
                    0.0
                }
            };
            self.push(TokenKind::Float(value.to_bits()), start);
            return;
        }
        let digits: String = text.chars().filter(|&c| c != '_').collect();
        let value = match digits.parse::<u128>() {
            Ok(v) => v,
            Err(_) => {
                let msg = if digits.chars().all(|c| c.is_ascii_digit()) {
                    "integer literal is too large"
                } else {
                    "invalid integer literal"
                };
                self.diags.push(
                    Diagnostic::error("T0004", msg, self.span(start))
                        .note("only decimal integer literals are supported in this version"),
                );
                0
            }
        };
        self.push(TokenKind::Int(value), start);
    }

    fn punct(&mut self) {
        use TokenKind::*;
        let start = self.pos;
        let two = (self.peek(0), self.peek(1));
        let (kind, len) = match two {
            (b'.', b'.') if self.peek(2) == b'=' => (DotDotEq, 3),
            (b'.', b'.') if self.peek(2) == b'.' => (Ellipsis, 3),
            (b'.', b'.') => (DotDot, 2),
            (b':', b':') => (ColonColon, 2),
            (b'-', b'>') => (Arrow, 2),
            (b'=', b'>') => (FatArrow, 2),
            (b'=', b'=') => (EqEq, 2),
            (b'!', b'=') => (Ne, 2),
            (b'<', b'=') => (Le, 2),
            (b'>', b'=') => (Ge, 2),
            (b'&', b'&') => (AndAnd, 2),
            (b'|', b'|') => (OrOr, 2),
            (b'+', b'=') => (PlusEq, 2),
            (b'-', b'=') => (MinusEq, 2),
            (b'*', b'=') => (StarEq, 2),
            (b'/', b'=') => (SlashEq, 2),
            (b'%', b'=') => (PercentEq, 2),
            (b'(', _) => (LParen, 1),
            (b')', _) => (RParen, 1),
            (b'{', _) => (LBrace, 1),
            (b'}', _) => (RBrace, 1),
            (b'[', _) => (LBracket, 1),
            (b']', _) => (RBracket, 1),
            (b',', _) => (Comma, 1),
            (b';', _) => (Semi, 1),
            (b':', _) => (Colon, 1),
            (b'.', _) => (Dot, 1),
            (b'+', _) => (Plus, 1),
            (b'-', _) => (Minus, 1),
            (b'*', _) => (Star, 1),
            (b'/', _) => (Slash, 1),
            (b'%', _) => (Percent, 1),
            (b'=', _) => (Eq, 1),
            (b'<', _) => (Lt, 1),
            (b'>', _) => (Gt, 1),
            (b'!', _) => (Bang, 1),
            (b'&', _) => (Amp, 1),
            (b'|', _) => (Pipe, 1),
            (b'?', _) => (Question, 1),
            _ => {
                let ch = self.src[start..].chars().next().unwrap();
                self.pos += ch.len_utf8();
                self.diags.push(
                    Diagnostic::error(
                        "T0001",
                        format!("unexpected character `{}`", ch.escape_default()),
                        self.span(start),
                    )
                    .label("not valid here"),
                );
                return;
            }
        };
        self.pos += len;
        self.push(kind, start);
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn kinds(src: &str) -> Vec<TokenKind> {
        let (toks, diags) = lex(FileId(0), src);
        assert!(diags.is_empty(), "{diags:?}");
        toks.into_iter().map(|t| t.kind).collect()
    }

    #[test]
    fn keywords_idents_and_say_is_not_reserved() {
        use TokenKind::*;
        assert_eq!(
            kinds("depart { say(x); }"),
            vec![
                Keyword(Kw::Depart),
                LBrace,
                Ident("say".into()),
                LParen,
                Ident("x".into()),
                RParen,
                Semi,
                RBrace,
                Eof
            ]
        );
    }

    #[test]
    fn numbers_strings_and_operators() {
        use TokenKind::*;
        assert_eq!(
            kinds("1_000 += \"a{b}\\\"\" -> == !="),
            vec![Int(1000), PlusEq, Str("a{b}\\\"".into()), Arrow, EqEq, Ne, Eof]
        );
    }

    #[test]
    fn comments_nest() {
        assert_eq!(kinds("/* a /* b */ c */ // x\n1"), vec![TokenKind::Int(1), TokenKind::Eof]);
    }

    #[test]
    fn spans_are_byte_offsets() {
        let (toks, _) = lex(FileId(0), "let  abc");
        assert_eq!((toks[1].span.start, toks[1].span.end), (5, 8));
    }

    #[test]
    fn errors_are_reported_and_lexing_continues() {
        let (toks, diags) = lex(FileId(0), "a @ b \"open");
        assert_eq!(diags.iter().map(|d| d.code).collect::<Vec<_>>(), vec!["T0001", "T0002"]);
        assert!(matches!(toks.last().unwrap().kind, TokenKind::Eof));
        assert!(toks.iter().any(|t| t.kind == TokenKind::Ident("b".into())));
    }

    #[test]
    fn a_script_line_is_skipped_at_the_start_only() {
        for src in ["#!/usr/bin/env train\nx", "#!\nx", "#! \"open\r\nx"] {
            let (toks, diags) = lex(FileId(0), src);
            assert!(diags.is_empty(), "{diags:?}");
            assert_eq!(toks[0].kind, TokenKind::Ident("x".into()), "{src}");
            assert_eq!(toks[0].span.start as usize, src.len() - 1, "{src}");
        }
        assert_eq!(lex(FileId(0), "#!").0.len(), 1);
        for src in ["\n#!x", " #!x", "#x", "x\n#!x"] {
            assert_eq!(lex(FileId(0), src).1[0].code, "T0001", "{src}");
        }
    }

    #[test]
    fn huge_literal_is_an_error() {
        let (_, diags) = lex(FileId(0), "999999999999999999999999999999999999999999");
        assert_eq!(diags[0].code, "T0004");
    }

    #[test]
    fn char_literals_and_ranges() {
        let (toks, diags) = lex(FileId(0), r"'a' '\n' '\u{1F682}' 'é' '\'' 0..=9 a..b");
        assert!(diags.is_empty(), "{diags:?}");
        let kinds: Vec<_> = toks.into_iter().map(|t| t.kind).collect();
        assert_eq!(
            kinds,
            vec![
                TokenKind::Char('a' as u32),
                TokenKind::Char(10),
                TokenKind::Char(0x1F682),
                TokenKind::Char('é' as u32),
                TokenKind::Char('\'' as u32),
                TokenKind::Int(0),
                TokenKind::DotDotEq,
                TokenKind::Int(9),
                TokenKind::Ident("a".into()),
                TokenKind::DotDot,
                TokenKind::Ident("b".into()),
                TokenKind::Eof,
            ]
        );
        for bad in ["'ab'", "''", r"'\q'", r"'\u{D800}'", "'a"] {
            let (_, diags) = lex(FileId(0), bad);
            assert_eq!(diags.iter().map(|d| d.code).collect::<Vec<_>>(), vec!["T0008"], "{bad}");
        }
    }
}
