//! Rail: the Train source formatter.
//!
//! Rail works on the token stream, so comments survive untouched. It fixes
//! indentation (four spaces per open block), spacing between tokens and
//! blank lines, and keeps the author's choice of where lines break, except
//! that a block written across lines gets one statement per line.
//!
//! Every result is verified: it must lex to the same tokens and the same
//! comments as the input, or [`format`] returns an error instead.
#![forbid(unsafe_code)]
use train_diagnostics::FileId;
use train_lexer::{lex, Kw, Token, TokenKind as K};

const INDENT: &str = "    ";

/// Format `src`. Fails if `src` does not lex, or (a Rail bug) if the result
/// would not be token-for-token equivalent to the input.
pub fn format(src: &str) -> Result<String, String> {
    let (tokens, diags) = lex(FileId(0), src);
    if let Some(d) = diags.first() {
        return Err(format!("{}: {}", d.code, d.message));
    }
    let out = Printer::new(src, &tokens).run();
    verify(src, &out)?;
    Ok(out)
}

fn verify(before: &str, after: &str) -> Result<(), String> {
    let kinds = |s: &str| lex(FileId(0), s).0.into_iter().map(|t| t.kind).collect::<Vec<_>>();
    let comments = |s: &str| {
        let toks = lex(FileId(0), s).0;
        let mut out = Vec::new();
        let mut end = 0;
        for t in &toks {
            for item in gap(&s[end..t.span.start as usize]) {
                if let Gap::Comment(c) = item {
                    out.push(c.trim_end().to_string());
                }
            }
            end = t.span.end as usize;
        }
        out
    };
    if kinds(before) != kinds(after) || comments(before) != comments(after) {
        return Err("internal formatter error: output differs from input; the file was left unchanged".into());
    }
    Ok(())
}

#[derive(Debug, PartialEq)]
enum Gap<'a> {
    /// Number of line breaks.
    Lines(usize),
    Comment(&'a str),
}

/// Split the text between two tokens into line breaks and comments.
fn gap(s: &str) -> Vec<Gap<'_>> {
    let b = s.as_bytes();
    let mut out = Vec::new();
    let mut i = 0;
    let mut lines = 0;
    while i < b.len() {
        match b[i] {
            b'\n' => {
                lines += 1;
                i += 1;
            }
            // A `#` between tokens can only be the file's `#!` line.
            c if c == b'#' || c == b'/' && b.get(i + 1) == Some(&b'/') => {
                let end = s[i..].find('\n').map_or(b.len(), |n| i + n);
                out.push(Gap::Lines(std::mem::take(&mut lines)));
                out.push(Gap::Comment(&s[i..end]));
                i = end;
            }
            b'/' if b.get(i + 1) == Some(&b'*') => {
                let start = i;
                let mut depth = 0;
                while i < b.len() {
                    if b[i] == b'/' && b.get(i + 1) == Some(&b'*') {
                        depth += 1;
                        i += 2;
                    } else if b[i] == b'*' && b.get(i + 1) == Some(&b'/') {
                        depth -= 1;
                        i += 2;
                        if depth == 0 {
                            break;
                        }
                    } else {
                        i += 1;
                    }
                }
                out.push(Gap::Lines(std::mem::take(&mut lines)));
                out.push(Gap::Comment(&s[start..i]));
            }
            _ => i += 1,
        }
    }
    out.push(Gap::Lines(lines));
    out
}

#[derive(Clone, Copy)]
struct Frame {
    brace: bool,
    /// The opener was followed by a line break, so contents are indented.
    broke: bool,
}

struct Printer<'a> {
    src: &'a str,
    tokens: &'a [Token],
    out: String,
    frames: Vec<Frame>,
    /// The last thing written was a line comment, so a break must follow.
    need_break: bool,
}

fn is_operand_end(k: &K) -> bool {
    matches!(
        k,
        K::Ident(_)
            | K::Int(_)
            | K::Char(_)
            | K::Float(_)
            | K::Str(_)
            | K::RParen
            | K::RBracket
            | K::RBrace
            | K::Question
    ) || matches!(k, K::Keyword(Kw::True | Kw::False))
}

impl<'a> Printer<'a> {
    fn new(src: &'a str, tokens: &'a [Token]) -> Self {
        Printer { src, tokens, out: String::new(), frames: Vec::new(), need_break: false }
    }

    fn text(&self, t: &Token) -> &'a str {
        &self.src[t.span.start as usize..t.span.end as usize]
    }

    fn depth(&self) -> usize {
        let broken = self.frames.iter().filter(|f| f.broke).count();
        let continuation = self.frames.last().is_some_and(|f| !f.brace && !f.broke);
        broken + continuation as usize
    }

    fn newline(&mut self, blank: bool) {
        while self.out.ends_with(' ') {
            self.out.pop();
        }
        if self.out.is_empty() {
            return;
        }
        if !self.out.ends_with('\n') {
            self.out.push('\n');
        }
        if blank && !self.out.ends_with("\n\n") {
            self.out.push('\n');
        }
        for _ in 0..self.depth() {
            self.out.push_str(INDENT);
        }
        self.need_break = false;
    }

    fn at_line_start(&self) -> bool {
        self.out.is_empty() || self.out.trim_end_matches(' ').ends_with('\n')
    }

    fn run(mut self) -> String {
        let mut prev: Option<&Token> = None;
        let mut before: Option<K> = None;
        let closers = self.match_closers();
        let mut end = 0;
        for (i, t) in self.tokens.iter().enumerate() {
            let pieces = gap(&self.src[end..t.span.start as usize]);
            let is_eof = t.kind == K::Eof;
            let mut trailing_lines = 0;
            // A comment written on this line keeps the token beside it.
            let mut beside_comment = false;
            for p in &pieces {
                match p {
                    Gap::Lines(n) => {
                        trailing_lines = *n;
                        beside_comment &= *n == 0;
                    }
                    Gap::Comment(c) => {
                        if trailing_lines > 0 || self.need_break {
                            let after_open = prev.is_some_and(|p| matches!(p.kind, K::LBrace));
                            self.newline(trailing_lines > 1 && !after_open);
                        } else if !self.at_line_start() {
                            self.out.push(' ');
                        }
                        self.out.push_str(c.trim_end());
                        self.need_break = c.starts_with("//") || c.starts_with("#!");
                        beside_comment = true;
                        trailing_lines = 0;
                    }
                }
            }
            if is_eof {
                break;
            }
            // A closer leaves its frame first; in a broken frame it starts its own line.
            let mut forced = self.need_break || !beside_comment && prev.is_some_and(|p| self.breaks_after(p, t));
            if matches!(t.kind, K::RBrace | K::RParen | K::RBracket) {
                forced |= self.frames.pop().is_some_and(|f| f.broke);
            }
            if !self.out.is_empty() && (trailing_lines > 0 || forced) {
                let blank = trailing_lines > 1
                    && !matches!(t.kind, K::RBrace)
                    && !prev.is_some_and(|p| matches!(p.kind, K::LBrace));
                self.newline(blank);
            } else if let Some(p) = prev {
                let ordinary = (beside_comment || !self.postfix_operator(i)) && self.space(before, p, t, end);
                let spaced = if beside_comment { ordinary } else { self.compact_space(i).unwrap_or(ordinary) };
                if !self.at_line_start() && spaced {
                    self.out.push(' ');
                }
            }
            self.out.push_str(self.text(t));
            if matches!(t.kind, K::LBrace | K::LParen | K::LBracket) {
                let next = &self.tokens[i + 1];
                let closes_immediately = matches!(next.kind, K::RBrace | K::RParen | K::RBracket);
                // A brace block written across lines is expanded; other
                // brackets break only where the author broke after the opener.
                let until = match (t.kind == K::LBrace, closers.get(&i)) {
                    (true, Some(&j)) => self.tokens[j].span.start,
                    _ => next.span.start,
                };
                let broke = self.src[t.span.end as usize..until as usize].contains('\n') && !closes_immediately;
                self.frames.push(Frame { brace: t.kind == K::LBrace, broke });
            }
            before = prev.map(|p| p.kind.clone());
            prev = Some(t);
            end = t.span.end as usize;
        }
        while self.out.ends_with([' ', '\n']) {
            self.out.pop();
        }
        self.out.push('\n');
        self.out
    }

    // Keep short bindings and name-first procedure definitions readable.
    fn compact_space(&self, i: usize) -> Option<bool> {
        let at = |n: usize| self.tokens.get(n).map(|t| &t.kind);
        if i > 0 && matches!(at(i - 1), Some(K::Ident(_))) && at(i) == Some(&K::Colon) && at(i + 1) == Some(&K::Eq) {
            return Some(true);
        }
        if i > 1 && matches!(at(i - 2), Some(K::Ident(_))) && at(i - 1) == Some(&K::Colon) && at(i) == Some(&K::Eq) {
            return Some(false);
        }
        if i > 0
            && matches!(at(i - 1), Some(K::Ident(_)))
            && at(i) == Some(&K::ColonColon)
            && matches!(at(i + 1), Some(K::Ident(n)) if n == "proc")
        {
            return Some(true);
        }
        if i > 1
            && matches!(at(i - 2), Some(K::Ident(_)))
            && at(i - 1) == Some(&K::ColonColon)
            && matches!(at(i), Some(K::Ident(n)) if n == "proc")
        {
            return Some(true);
        }
        None
    }

    // Token-level recognition of `name++/--;` only; never alter `a--b`.
    fn postfix_operator(&self, i: usize) -> bool {
        let k = &self.tokens[i].kind;
        if !matches!(k, K::Plus | K::Minus) {
            return false;
        }
        let at = |n: usize| self.tokens.get(n).map(|t| &t.kind);
        (i > 0 && matches!(at(i - 1), Some(K::Ident(_))) && at(i + 1) == Some(k) && at(i + 2) == Some(&K::Semi))
            || (i > 1 && matches!(at(i - 2), Some(K::Ident(_))) && at(i - 1) == Some(k) && at(i + 1) == Some(&K::Semi))
    }

    /// Index of each opening bracket's matching closer.
    fn match_closers(&self) -> std::collections::HashMap<usize, usize> {
        let mut open = Vec::new();
        let mut out = std::collections::HashMap::new();
        for (i, t) in self.tokens.iter().enumerate() {
            match t.kind {
                K::LBrace | K::LParen | K::LBracket => open.push(i),
                K::RBrace | K::RParen | K::RBracket => {
                    if let Some(o) = open.pop() {
                        out.insert(o, i);
                    }
                }
                _ => {}
            }
        }
        out
    }

    /// Lines break after `{` and after each `;` in a block written across
    /// several lines.
    fn breaks_after(&self, prev: &Token, next: &Token) -> bool {
        let top = self.frames.last();
        match prev.kind {
            K::LBrace => top.is_some_and(|f| f.broke) && next.kind != K::RBrace,
            K::Semi => top.is_some_and(|f| f.brace && f.broke),
            K::RBrace => {
                top.is_some_and(|f| f.brace && f.broke)
                    && !matches!(
                        next.kind,
                        K::Keyword(Kw::Else) | K::Semi | K::Comma | K::RParen | K::Dot | K::RBrace | K::Question
                    )
            }
            _ => false,
        }
    }

    /// Whether a space separates `prev` and `next`; `before` precedes `prev`.
    fn space(&self, before: Option<K>, prev: &Token, next: &Token, prev_end: usize) -> bool {
        let source_space = prev_end < next.span.start as usize;
        match (&prev.kind, &next.kind) {
            (_, K::Comma | K::Semi | K::RParen | K::RBracket | K::Dot | K::Question | K::Colon | K::ColonColon) => {
                false
            }
            (K::LParen | K::LBracket | K::Dot | K::ColonColon | K::Amp | K::Bang, _) => false,
            (_, K::DotDot | K::DotDotEq) | (K::DotDot | K::DotDotEq, _) => false,
            (K::LBrace, K::RBrace) => false,
            // Calls and indexing hug their callee.
            (p, K::LParen | K::LBracket) if is_operand_end(p) => false,
            // `unsafe("reason") { ... }` reads as one construct.
            (K::Keyword(Kw::Unsafe), K::LParen) => false,
            // Generic angle brackets, closure pipes: keep the author's choice.
            (K::Lt | K::Gt | K::Pipe | K::OrOr, _) | (_, K::Lt | K::Gt | K::Pipe | K::OrOr) => source_space,
            // Unary minus: no space after it.
            (K::Minus, _) => before.as_ref().is_some_and(is_operand_end),
            _ => true,
        }
    }
}

#[cfg(test)]
mod tests;
