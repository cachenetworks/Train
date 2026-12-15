//! Recursive-descent / Pratt parser for Train.
//!
//! The parser reports every error it finds and recovers at statement and item
//! boundaries, so one typo does not hide the rest of a file's problems.

use train_ast::*;
use train_diagnostics::{Diagnostic, FileId, Span};
use train_lexer::{lex, Kw, Token, TokenKind as T};

/// Nesting limit for expressions and blocks, protecting the compiler's stack
/// from pathological input.
const MAX_DEPTH: u32 = 128;

pub struct Parsed {
    pub program: Program,
    pub diagnostics: Vec<Diagnostic>,
    /// Number of expression ids handed out; ids are `0..expr_count`.
    pub expr_count: u32,
}

pub fn parse_source(file: FileId, src: &str) -> Parsed {
    parse_source_from(file, src, 0)
}

/// Parse with expression ids starting at `first_id`, so several files can
/// share one id space. On return, `expr_count` is the next unused id.
pub fn parse_source_from(file: FileId, src: &str, first_id: u32) -> Parsed {
    let (tokens, mut diagnostics) = lex(file, src);
    let mut p = Parser { tokens, pos: 0, src, file, diags: Vec::new(), next_id: first_id, depth: 0 };
    let program = p.program();
    diagnostics.append(&mut p.diags);
    Parsed { program, diagnostics, expr_count: p.next_id }
}

struct Parser<'a> {
    tokens: Vec<Token>,
    pos: usize,
    src: &'a str,
    file: FileId,
    diags: Vec<Diagnostic>,
    next_id: u32,
    depth: u32,
}

/// Marker for "an error was already reported; unwind to a recovery point".
struct Bail;
type PResult<T> = Result<T, Bail>;

/// Railway keywords and familiar keywords that are reserved but not yet
/// implemented. Using them produces T0013 rather than a confusing parse error.
fn unimplemented_feature(k: Kw) -> Option<&'static str> {
    Some(match k {
        Kw::Struct => "structures (`struct`)",
        Kw::Enum => "enumerations (`enum`)",
        Kw::Impl => "`impl` blocks",
        Kw::Match => "pattern matching (`match`)",
        Kw::For => "`for` loops",
        Kw::Track => "structured concurrency (`track`)",
        Kw::Signal | Kw::Emit | Kw::Listen => "typed signals",
        Kw::Station => "services (`station`)",
        Kw::Couple => "interface composition (`couple`)",
        Kw::Halt => "controlled termination (`halt`)",
        Kw::Async | Kw::Await => "async and await",
        Kw::Unsafe => "unsafe blocks",
        Kw::As => "`as` conversions",
        _ => return None,
    })
}

impl Parser<'_> {
    // ---- token helpers -------------------------------------------------

    fn peek(&self) -> &T {
        &self.tokens[self.pos].kind
    }

    fn peek_at(&self, n: usize) -> &T {
        &self.tokens[(self.pos + n).min(self.tokens.len() - 1)].kind
    }

    fn span(&self) -> Span {
        self.tokens[self.pos].span
    }

    fn prev_span(&self) -> Span {
        self.tokens[self.pos.saturating_sub(1)].span
    }

    fn bump(&mut self) -> Token {
        let t = self.tokens[self.pos].clone();
        if self.pos < self.tokens.len() - 1 {
            self.pos += 1;
        }
        t
    }

    fn at(&self, k: &T) -> bool {
        self.peek() == k
    }

    fn at_kw(&self, k: Kw) -> bool {
        *self.peek() == T::Keyword(k)
    }

    fn eat(&mut self, k: &T) -> bool {
        if self.at(k) {
            self.bump();
            true
        } else {
            false
        }
    }

    fn expect(&mut self, k: &T, context: &str) -> PResult<Span> {
        if self.at(k) {
            return Ok(self.bump().span);
        }
        self.error_expected(&format!("`{}`", k.symbol()), context);
        Err(Bail)
    }

    fn error_expected(&mut self, what: &str, context: &str) {
        let found = self.peek().describe();
        // Point just after the previous token when a terminator is missing.
        let span = if matches!(self.peek(), T::Eof) || what == "`;`" {
            let p = self.prev_span();
            Span { file: p.file, start: p.end, end: p.end + 1 }
        } else {
            self.span()
        };
        let mut d = Diagnostic::error("T0010", format!("expected {what} {context}, found {found}"), span)
            .label(format!("expected {what} here"));
        if what == "`;`" {
            d = d.help("Statements end with a semicolon.");
        }
        self.diags.push(d);
    }

    fn ident(&mut self, context: &str) -> PResult<(String, Span)> {
        if let T::Ident(name) = self.peek().clone() {
            let span = self.bump().span;
            return Ok((name, span));
        }
        self.error_expected("an identifier", context);
        Err(Bail)
    }

    fn new_expr(&mut self, kind: ExprKind, span: Span) -> Expr {
        let id = ExprId(self.next_id);
        self.next_id += 1;
        Expr { id, kind, span }
    }

    fn unimplemented(&mut self, k: Kw, span: Span) {
        let what = unimplemented_feature(k).unwrap_or("this feature");
        self.diags.push(
            Diagnostic::error("T0013", format!("{what} not implemented yet"), span)
                .label("reserved for a future version")
                .note("see ROADMAP.md for when this feature is planned"),
        );
    }

    /// Skip a balanced region until `;` or a closing `}` at depth zero.
    fn skip_construct(&mut self) {
        let mut depth = 0i32;
        loop {
            match self.peek() {
                T::Eof => return,
                T::LBrace => depth += 1,
                T::RBrace => {
                    depth -= 1;
                    if depth <= 0 {
                        self.bump();
                        if depth < 0 {
                            // We consumed a brace belonging to an outer block;
                            // step back so the caller sees it.
                            self.pos -= 1;
                        }
                        return;
                    }
                }
                T::Semi if depth == 0 => {
                    self.bump();
                    return;
                }
                _ => {}
            }
            self.bump();
        }
    }

    // ---- items ---------------------------------------------------------

    fn program(&mut self) -> Program {
        let mut items = Vec::new();
        while !self.at(&T::Eof) {
            let start = self.pos;
            match self.item() {
                Ok(Some(item)) => items.push(item),
                Ok(None) => {}
                Err(Bail) => self.recover_item(),
            }
            if self.pos == start {
                self.bump();
            }
        }
        Program { items }
    }

    fn recover_item(&mut self) {
        while !matches!(self.peek(), T::Eof | T::Keyword(Kw::Fn | Kw::Depart | Kw::Pub | Kw::Board | Kw::Carriage)) {
            if self.at(&T::LBrace) {
                self.skip_construct();
            } else {
                self.bump();
            }
        }
    }

    fn item(&mut self) -> PResult<Option<Item>> {
        match self.peek().clone() {
            T::Keyword(Kw::Fn) => Ok(Some(Item::Fn(self.fn_decl(false)?))),
            T::Keyword(Kw::Pub) => {
                let pub_span = self.bump().span;
                if !self.at_kw(Kw::Fn) {
                    self.error_expected("`fn`", "after `pub`");
                    return Err(Bail);
                }
                let mut f = self.fn_decl(true)?;
                f.span = pub_span.to(f.span);
                Ok(Some(Item::Fn(f)))
            }
            T::Keyword(kw @ (Kw::Board | Kw::Carriage)) => {
                let start = self.bump().span;
                let (name, _) = self.ident(&format!("after `{}`", kw.as_str()))?;
                self.expect(&T::Semi, &format!("after the `{}` declaration", kw.as_str()))?;
                let span = start.to(self.prev_span());
                Ok(Some(if kw == Kw::Board { Item::Board { name, span } } else { Item::Carriage { name, span } }))
            }
            T::Keyword(Kw::Depart) => {
                let start = self.bump().span;
                let body = self.block()?;
                let span = start.to(body.span);
                Ok(Some(Item::Depart { body, span }))
            }
            T::Keyword(k) if unimplemented_feature(k).is_some() => {
                let span = self.span();
                self.unimplemented(k, span);
                self.skip_construct();
                Ok(None)
            }
            _ => {
                self.error_expected("`fn`, `board` or `depart`", "at the top level");
                Err(Bail)
            }
        }
    }

    fn fn_decl(&mut self, public: bool) -> PResult<FnDecl> {
        let start = self.bump().span;
        let (name, name_span) = self.ident("after `fn`")?;
        self.expect(&T::LParen, "to start the parameter list")?;
        let mut params = Vec::new();
        while !self.at(&T::RParen) {
            let pstart = self.span();
            let mutable = self.eat(&T::Keyword(Kw::Mut));
            let (pname, _) = self.ident("for a parameter name")?;
            self.expect(&T::Colon, "after the parameter name")?;
            let ty = self.type_expr()?;
            params.push(Param { name: pname, mutable, ty, span: pstart.to(self.prev_span()) });
            if !self.eat(&T::Comma) {
                break;
            }
        }
        self.expect(&T::RParen, "to close the parameter list")?;
        let ret = if self.eat(&T::Arrow) { Some(self.type_expr()?) } else { None };
        let body = self.block()?;
        let span = start.to(body.span);
        Ok(FnDecl { public, name, name_span, params, ret, body, span })
    }

    fn type_expr(&mut self) -> PResult<TypeExpr> {
        if self.at(&T::Amp) {
            let span = self.span();
            self.diags.push(
                Diagnostic::error("T0013", "reference types not implemented yet", span)
                    .label("borrowing arrives with the ownership checker")
                    .note("see ROADMAP.md (v0.3.0 Safety Inspection)"),
            );
            return Err(Bail);
        }
        let (name, span) = self.ident("for a type")?;
        Ok(TypeExpr { name, span })
    }

    // ---- blocks and statements -----------------------------------------

    fn block(&mut self) -> PResult<Block> {
        let start = self.expect(&T::LBrace, "to start a block")?;
        self.depth += 1;
        if self.depth > MAX_DEPTH {
            self.diags.push(
                Diagnostic::error("T0007", "nesting is too deep", start)
                    .note(format!("the limit is {MAX_DEPTH} levels")),
            );
            self.depth -= 1;
            return Err(Bail);
        }
        let mut stmts = Vec::new();
        let mut tail = None;
        while !matches!(self.peek(), T::RBrace | T::Eof) {
            let before = self.pos;
            match self.stmt() {
                Ok(StmtOrTail::Stmt(s)) => stmts.push(s),
                Ok(StmtOrTail::Tail(e)) => {
                    if self.at(&T::RBrace) {
                        tail = Some(Box::new(e));
                    } else {
                        // A block-like expression in the middle of a block.
                        stmts.push(Stmt::Expr(e));
                    }
                }
                Err(Bail) => self.recover_stmt(),
            }
            if self.pos == before {
                self.bump();
            }
        }
        self.depth -= 1;
        let end = self.expect(&T::RBrace, "to close the block")?;
        Ok(Block { stmts, tail, span: start.to(end) })
    }

    fn recover_stmt(&mut self) {
        loop {
            match self.peek() {
                T::Eof | T::RBrace => return,
                T::Semi => {
                    self.bump();
                    return;
                }
                T::LBrace => self.skip_construct(),
                T::Keyword(Kw::Let) => return,
                _ => {
                    self.bump();
                }
            }
        }
    }

    fn stmt(&mut self) -> PResult<StmtOrTail> {
        if self.at_kw(Kw::Let) {
            let start = self.bump().span;
            let mutable = self.eat(&T::Keyword(Kw::Mut));
            let (name, name_span) = self.ident("after `let`")?;
            let ty = if self.eat(&T::Colon) { Some(self.type_expr()?) } else { None };
            self.expect(&T::Eq, "in a `let` binding")?;
            let init = self.expr()?;
            self.expect(&T::Semi, "after the `let` binding")?;
            return Ok(StmtOrTail::Stmt(Stmt::Let {
                name,
                name_span,
                mutable,
                ty,
                init,
                span: start.to(self.prev_span()),
            }));
        }
        let e = self.expr()?;
        if self.eat(&T::Semi) {
            return Ok(StmtOrTail::Stmt(Stmt::Expr(e)));
        }
        if self.at(&T::RBrace) || e.is_block_like() {
            return Ok(StmtOrTail::Tail(e));
        }
        self.error_expected("`;`", "after the expression");
        Err(Bail)
    }

    // ---- expressions ---------------------------------------------------

    fn expr(&mut self) -> PResult<Expr> {
        self.depth += 1;
        let r = if self.depth > MAX_DEPTH {
            let span = self.span();
            self.diags.push(
                Diagnostic::error("T0007", "expression is nested too deeply", span)
                    .note(format!("the limit is {MAX_DEPTH} levels")),
            );
            Err(Bail)
        } else {
            self.assignment()
        };
        self.depth -= 1;
        r
    }

    fn assignment(&mut self) -> PResult<Expr> {
        let lhs = self.binary(0)?;
        let op = match self.peek() {
            T::Eq => None,
            T::PlusEq => Some(BinOp::Add),
            T::MinusEq => Some(BinOp::Sub),
            T::StarEq => Some(BinOp::Mul),
            T::SlashEq => Some(BinOp::Div),
            T::PercentEq => Some(BinOp::Rem),
            _ => return Ok(lhs),
        };
        self.bump();
        let value = self.expr()?;
        let span = lhs.span.to(value.span);
        Ok(self.new_expr(ExprKind::Assign { op, target: Box::new(lhs), value: Box::new(value) }, span))
    }

    fn binop_info(&self) -> Option<(BinOp, u8)> {
        Some(match self.peek() {
            T::OrOr => (BinOp::Or, 1),
            T::AndAnd => (BinOp::And, 2),
            T::EqEq => (BinOp::Eq, 3),
            T::Ne => (BinOp::Ne, 3),
            T::Lt => (BinOp::Lt, 3),
            T::Le => (BinOp::Le, 3),
            T::Gt => (BinOp::Gt, 3),
            T::Ge => (BinOp::Ge, 3),
            T::Plus => (BinOp::Add, 4),
            T::Minus => (BinOp::Sub, 4),
            T::Star => (BinOp::Mul, 5),
            T::Slash => (BinOp::Div, 5),
            T::Percent => (BinOp::Rem, 5),
            _ => return None,
        })
    }

    fn binary(&mut self, min_prec: u8) -> PResult<Expr> {
        let mut lhs = self.unary()?;
        while let Some((op, prec)) = self.binop_info() {
            if prec <= min_prec {
                break;
            }
            self.bump();
            let rhs = self.binary(prec)?;
            // Comparisons do not chain: `a < b < c` is rejected.
            if op.is_comparison() {
                if let Some((next, _)) = self.binop_info().filter(|(o, _)| o.is_comparison()) {
                    let span = self.span();
                    self.diags.push(
                        Diagnostic::error(
                            "T0010",
                            format!(
                                "comparison operators cannot be chained (`{}` then `{}`)",
                                op.symbol(),
                                next.symbol()
                            ),
                            span,
                        )
                        .label("second comparison")
                        .help("Split it with `&&`, for example `a < b && b < c`."),
                    );
                    return Err(Bail);
                }
            }
            let span = lhs.span.to(rhs.span);
            lhs = self.new_expr(ExprKind::Binary(op, Box::new(lhs), Box::new(rhs)), span);
        }
        Ok(lhs)
    }

    fn unary(&mut self) -> PResult<Expr> {
        let op = match self.peek() {
            T::Minus => UnOp::Neg,
            T::Bang => UnOp::Not,
            _ => return self.primary(),
        };
        let start = self.bump().span;
        self.depth += 1;
        if self.depth > MAX_DEPTH {
            self.diags.push(Diagnostic::error("T0007", "expression is nested too deeply", start));
            self.depth -= 1;
            return Err(Bail);
        }
        let inner = self.unary();
        self.depth -= 1;
        let inner = inner?;
        let span = start.to(inner.span);
        Ok(self.new_expr(ExprKind::Unary(op, Box::new(inner)), span))
    }

    fn primary(&mut self) -> PResult<Expr> {
        let tok = self.peek().clone();
        let span = self.span();
        match tok {
            T::Int(v) => {
                self.bump();
                Ok(self.new_expr(ExprKind::Int(v), span))
            }
            T::Keyword(Kw::True) | T::Keyword(Kw::False) => {
                self.bump();
                Ok(self.new_expr(ExprKind::Bool(tok == T::Keyword(Kw::True)), span))
            }
            T::Str(raw) => {
                self.bump();
                let parts = self.string_parts(&raw, span);
                Ok(self.new_expr(ExprKind::Str(parts), span))
            }
            T::Ident(name) => {
                self.bump();
                if self.at(&T::LParen) {
                    self.call(None, name, span, span)
                } else if self.at(&T::Dot)
                    && matches!(self.peek_at(1), T::Ident(_))
                    && matches!(self.peek_at(2), T::LParen)
                {
                    // `module.function(...)`
                    self.bump();
                    let (callee, callee_span) = self.ident("after `.`")?;
                    self.call(Some((name, span)), callee, callee_span, span)
                } else if matches!(self.peek(), T::Dot | T::ColonColon) && matches!(self.peek_at(1), T::Ident(_)) {
                    let s = self.span();
                    self.diags.push(
                        Diagnostic::error("T0013", "paths, fields and method calls not implemented yet", s)
                            .label("only `module.function(...)` calls are supported")
                            .note("see ROADMAP.md"),
                    );
                    Err(Bail)
                } else {
                    Ok(self.new_expr(ExprKind::Ident(name), span))
                }
            }
            T::LParen => {
                self.bump();
                let mut e = self.expr()?;
                let end = self.expect(&T::RParen, "to close the parenthesis")?;
                e.span = span.to(end);
                Ok(e)
            }
            T::LBrace => {
                let b = self.block()?;
                let s = b.span;
                Ok(self.new_expr(ExprKind::Block(b), s))
            }
            T::Keyword(Kw::If) => self.if_expr(),
            T::Keyword(Kw::While) => {
                self.bump();
                let cond = self.expr()?;
                let body = self.block()?;
                let s = span.to(body.span);
                Ok(self.new_expr(ExprKind::While { cond: Box::new(cond), body }, s))
            }
            T::Keyword(Kw::Loop) => {
                self.bump();
                let body = self.block()?;
                let s = span.to(body.span);
                Ok(self.new_expr(ExprKind::Loop { body }, s))
            }
            T::Keyword(Kw::Break) => {
                self.bump();
                Ok(self.new_expr(ExprKind::Break, span))
            }
            T::Keyword(Kw::Continue) => {
                self.bump();
                Ok(self.new_expr(ExprKind::Continue, span))
            }
            T::Keyword(Kw::Return) => {
                self.bump();
                let value =
                    if matches!(self.peek(), T::Semi | T::RBrace) { None } else { Some(Box::new(self.expr()?)) };
                let s = value.as_ref().map_or(span, |v| span.to(v.span));
                Ok(self.new_expr(ExprKind::Return(value), s))
            }
            T::Keyword(k) if unimplemented_feature(k).is_some() => {
                self.unimplemented(k, span);
                Err(Bail)
            }
            _ => {
                self.error_expected("an expression", "here");
                Err(Bail)
            }
        }
    }

    /// Parse an argument list; the current token is `(`.
    fn call(
        &mut self,
        module: Option<(String, Span)>,
        callee: String,
        callee_span: Span,
        start: Span,
    ) -> PResult<Expr> {
        self.expect(&T::LParen, "to start the argument list")?;
        let mut args = Vec::new();
        while !self.at(&T::RParen) {
            args.push(self.expr()?);
            if !self.eat(&T::Comma) {
                break;
            }
        }
        let end = self.expect(&T::RParen, "to close the argument list")?;
        Ok(self.new_expr(ExprKind::Call { module, callee, callee_span, args }, start.to(end)))
    }

    fn if_expr(&mut self) -> PResult<Expr> {
        let start = self.bump().span;
        let cond = self.expr()?;
        let then = self.block()?;
        let mut end = then.span;
        let else_ = if self.eat(&T::Keyword(Kw::Else)) {
            let e = if self.at_kw(Kw::If) {
                self.if_expr()?
            } else {
                let b = self.block()?;
                let s = b.span;
                self.new_expr(ExprKind::Block(b), s)
            };
            end = e.span;
            Some(Box::new(e))
        } else {
            None
        };
        Ok(self.new_expr(ExprKind::If { cond: Box::new(cond), then, else_ }, start.to(end)))
    }

    // ---- string literals -----------------------------------------------

    /// Decode escapes and split `{expr}` interpolation holes.
    fn string_parts(&mut self, raw: &str, tok_span: Span) -> Vec<StrPart> {
        let base = tok_span.start as usize + 1;
        let mut parts = Vec::new();
        let mut lit = String::new();
        let mut chars = raw.char_indices().peekable();
        while let Some((i, c)) = chars.next() {
            match c {
                '\\' => {
                    let esc = chars.next();
                    let decoded = match esc.map(|(_, e)| e) {
                        Some('n') => '\n',
                        Some('t') => '\t',
                        Some('r') => '\r',
                        Some('0') => '\0',
                        Some('\\') => '\\',
                        Some('"') => '"',
                        Some('{') => '{',
                        Some('}') => '}',
                        other => {
                            let len = 1 + other.map_or(0, |e| e.len_utf8());
                            self.diags.push(
                                Diagnostic::error(
                                    "T0005",
                                    "unknown escape sequence",
                                    Span::new(self.file, base + i, base + i + len),
                                )
                                .help("Supported escapes: \\n \\t \\r \\0 \\\\ \\\" \\{ \\}"),
                            );
                            continue;
                        }
                    };
                    lit.push(decoded);
                }
                '{' if chars.peek().map(|&(_, c)| c) == Some('{') => {
                    chars.next();
                    lit.push('{');
                }
                '}' if chars.peek().map(|&(_, c)| c) == Some('}') => {
                    chars.next();
                    lit.push('}');
                }
                '}' => {
                    self.diags.push(
                        Diagnostic::error(
                            "T0011",
                            "unmatched `}` in string literal",
                            Span::new(self.file, base + i, base + i + 1),
                        )
                        .help("Write `}}` for a literal closing brace."),
                    );
                }
                '{' => {
                    let hole_start = i + 1;
                    let mut depth = 1;
                    let mut end = None;
                    for (j, c) in chars.by_ref() {
                        match c {
                            '{' => depth += 1,
                            '}' => {
                                depth -= 1;
                                if depth == 0 {
                                    end = Some(j);
                                    break;
                                }
                            }
                            _ => {}
                        }
                    }
                    let Some(end) = end else {
                        self.diags.push(
                            Diagnostic::error(
                                "T0011",
                                "unclosed `{` in string literal",
                                Span::new(self.file, base + i, base + i + 1),
                            )
                            .help("Close the interpolation with `}`, or write `{{` for a literal brace."),
                        );
                        break;
                    };
                    if !lit.is_empty() {
                        parts.push(StrPart::Lit(std::mem::take(&mut lit)));
                    }
                    if let Some(e) = self.interpolation(&raw[hole_start..end], base + hole_start) {
                        parts.push(StrPart::Expr(e));
                    }
                }
                c => lit.push(c),
            }
        }
        if !lit.is_empty() || parts.is_empty() {
            parts.push(StrPart::Lit(lit));
        }
        parts
    }

    fn interpolation(&mut self, text: &str, offset: usize) -> Option<Expr> {
        let span = Span::new(self.file, offset, offset + text.len());
        if text.trim().is_empty() {
            self.diags.push(
                Diagnostic::error("T0011", "empty interpolation `{}`", span)
                    .help("Put an expression inside the braces, or write `{{}}` for literal braces."),
            );
            return None;
        }
        if text.contains('"') {
            self.diags.push(Diagnostic::error("T0011", "string literals are not allowed inside interpolations", span));
            return None;
        }
        let (mut tokens, mut diags) = lex(self.file, text);
        for t in &mut tokens {
            t.span.start += offset as u32;
            t.span.end += offset as u32;
        }
        for d in &mut diags {
            d.span.start += offset as u32;
            d.span.end += offset as u32;
        }
        self.diags.append(&mut diags);
        let mut sub = Parser {
            tokens,
            pos: 0,
            src: self.src,
            file: self.file,
            diags: Vec::new(),
            next_id: self.next_id,
            depth: self.depth,
        };
        let result = sub.expr();
        if result.is_ok() && !sub.at(&T::Eof) {
            sub.error_expected("`}`", "to end the interpolation");
        }
        self.next_id = sub.next_id;
        self.diags.append(&mut sub.diags);
        result.ok()
    }
}

enum StmtOrTail {
    Stmt(Stmt),
    Tail(Expr),
}

#[cfg(test)]
mod tests;
