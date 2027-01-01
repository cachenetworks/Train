//! Recursive-descent / Pratt parser for Train.
//!
//! The parser reports every error it finds and recovers at statement and item
//! boundaries, so one typo does not hide the rest of a file's problems.
#![forbid(unsafe_code)]

use train_ast::*;
mod advanced;
use advanced::Closure;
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

/// Parse one source file.
///
/// Nesting is limited to `MAX_DEPTH` levels, which bounds recursion, but
/// callers should still run the parser on a thread with a generous stack
/// (the driver uses 64 MiB; see `locomotive::with_compiler_stack`).
pub fn parse_source(file: FileId, src: &str) -> Parsed {
    parse_source_from(file, src, 0)
}

/// Parse with expression ids starting at `first_id`, so several files can
/// share one id space. On return, `expr_count` is the next unused id.
pub fn parse_source_from(file: FileId, src: &str, first_id: u32) -> Parsed {
    let (tokens, mut diagnostics) = lex(file, src);
    let mut p = Parser {
        tokens,
        pos: 0,
        src,
        file,
        diags: Vec::new(),
        next_id: first_id,
        depth: 0,
        no_struct: false,
        no_type_args: false,
        bounds: Vec::new(),
        in_trait: false,
        closures: vec![],
        tasks: vec![],
        in_async: false,
    };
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
    /// Set while parsing an `if`/`while` condition or `match` scrutinee,
    /// where `name {` starts the body, not a struct literal.
    no_struct: bool,
    /// Set while parsing the type after `as`, where `<` is a comparison.
    no_type_args: bool,
    /// Trait bounds read by the last `generic_params` call.
    bounds: Vec<Bound>,
    /// Inside a `trait` body, where methods are signatures ending in `;`.
    in_trait: bool,
    closures: Vec<Closure>,
    /// `spawn` handles in the current function: (handle, worker), in order.
    tasks: Vec<(String, String)>,
    /// Inside an `async fn` body, where `cancelled()` is the runtime query.
    in_async: bool,
}

/// Marker for "an error was already reported; unwind to a recovery point".
struct Bail;
type PResult<T> = Result<T, Bail>;

/// Railway keywords and familiar keywords that are reserved but not yet
/// implemented. Using them produces T0013 rather than a confusing parse error.
fn unimplemented_feature(k: Kw) -> Option<&'static str> {
    Some(match k {
        Kw::Track => "structured concurrency (`track`)",
        Kw::Async | Kw::Await => "async and await",
        Kw::Unsafe => "unsafe blocks",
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

    // Contextual spellings: existing identifiers remain legal everywhere
    // else. Prefix types are limited to simple, fixed-width Train types.
    fn fn_intro(&self, ahead: usize) -> bool {
        matches!(self.peek_at(ahead), T::Keyword(Kw::Fn))
            || matches!(self.peek_at(ahead), T::Ident(n) if matches!(n.as_str(), "function" | "func" | "def"))
            || self.name_first_fn(ahead)
    }

    fn name_first_fn(&self, ahead: usize) -> bool {
        matches!(self.peek_at(ahead), T::Ident(_))
            && matches!(self.peek_at(ahead + 1), T::ColonColon)
            && matches!(self.peek_at(ahead + 2), T::Ident(n) if n == "proc")
            && matches!(self.peek_at(ahead + 3), T::LParen | T::Lt)
    }

    fn short_binding(&self) -> bool {
        matches!(self.peek(), T::Ident(_)) && matches!(self.peek_at(1), T::Colon) && matches!(self.peek_at(2), T::Eq)
    }

    fn prefix_type(&self) -> bool {
        matches!(self.peek(), T::Ident(n) if matches!(n.as_str(), "i8" | "i16" | "i32" | "i64" | "u8" | "u16" | "u32" | "u64" | "f32" | "f64" | "bool" | "char" | "str"))
            && matches!(self.peek_at(1), T::Ident(_))
    }

    fn prefix_fn(&self) -> bool {
        self.prefix_type() && matches!(self.peek_at(2), T::LParen)
    }

    fn binding_intro(&self) -> bool {
        self.at_kw(Kw::Let)
            || self.short_binding()
            || (matches!(self.peek(), T::Ident(n) if n == "var" || n == "const")
                && matches!(self.peek_at(1), T::Ident(_)))
            || (self.prefix_type() && matches!(self.peek_at(2), T::Eq))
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
        if k == Kw::Unsafe {
            self.diags.push(
                Diagnostic::error("T0013", "unsafe blocks require a safety reason", span)
                    .help(r#"Use `unsafe("reason") { ... }` to authorize an unsafe call."#),
            );
            return;
        }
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
        while !self.fn_intro(0)
            && !self.prefix_fn()
            && !matches!(
                self.peek(),
                T::Eof
                    | T::Keyword(
                        Kw::Fn
                            | Kw::Depart
                            | Kw::Pub
                            | Kw::Board
                            | Kw::Carriage
                            | Kw::Struct
                            | Kw::Enum
                            | Kw::Impl
                            | Kw::Trait
                    )
            )
        {
            if self.at(&T::LBrace) {
                self.skip_construct();
            } else {
                self.bump();
            }
        }
    }

    fn item(&mut self) -> PResult<Option<Item>> {
        // `spawn` handles are function-local.
        self.tasks.clear();
        match self.peek().clone() {
            T::Keyword(Kw::Async) if self.fn_intro(1) => {
                self.bump();
                self.in_async = true;
                let f = self.fn_decl(false);
                self.in_async = false;
                let mut f = f?;
                f.kind = FunctionKind::Async;
                Ok(Some(Item::Fn(f)))
            }
            T::Keyword(Kw::Unsafe) if matches!(self.peek_at(1),T::Ident(n) if n=="extern") => {
                self.bump();
                self.c_import(false)
            }
            T::Ident(n) if n == "signal" && !self.name_first_fn(0) => self.signal(),
            T::Keyword(Kw::Unsafe) if self.fn_intro(1) => {
                self.bump();
                let mut f = self.fn_decl(false)?;
                f.unsafe_fn = true;
                Ok(Some(Item::Fn(f)))
            }
            _ if self.fn_intro(0) || self.prefix_fn() => Ok(Some(Item::Fn(self.fn_decl(false)?))),
            T::Keyword(Kw::Pub) => {
                let pub_span = self.bump().span;
                match self.peek() {
                    _ if self.fn_intro(0) || self.prefix_fn() || self.at_kw(Kw::Unsafe) => {
                        let unsafe_fn = self.eat(&T::Keyword(Kw::Unsafe));
                        if unsafe_fn && matches!(self.peek(), T::Ident(n) if n == "extern") {
                            return self.c_import(true);
                        }
                        if !self.fn_intro(0) && (unsafe_fn || !self.prefix_fn()) {
                            self.error_expected("`fn`", "after `pub unsafe`");
                            return Err(Bail);
                        }
                        let mut f = self.fn_decl(true)?;
                        f.unsafe_fn = unsafe_fn;
                        f.span = pub_span.to(f.span);
                        Ok(Some(Item::Fn(f)))
                    }
                    T::Ident(n) if n == "extern" => {
                        self.bump();
                        if !matches!(self.peek(),T::Str(abi) if abi=="C") {
                            return self.advanced_error(self.span(), "only the C ABI is supported");
                        }
                        self.bump();
                        if self.at_c_type() {
                            return self.c_struct(true, pub_span);
                        }
                        if !self.at_kw(Kw::Fn) {
                            self.error_expected("fn", "in a C export");
                            return Err(Bail);
                        }
                        let mut f = self.fn_decl(true)?;
                        f.exported = true;
                        f.span = pub_span.to(f.span);
                        Ok(Some(Item::Fn(f)))
                    }
                    T::Keyword(Kw::Struct) => Ok(Some(Item::Struct(self.struct_decl(true, pub_span)?))),
                    T::Keyword(Kw::Enum) => Ok(Some(Item::Enum(self.enum_decl(true, pub_span)?))),
                    T::Keyword(Kw::Trait) => Ok(Some(Item::Trait(self.trait_decl(true, pub_span)?))),
                    _ => {
                        self.error_expected("`fn`, `struct`, `enum` or `trait`", "after `pub`");
                        Err(Bail)
                    }
                }
            }
            T::Ident(n) if n == "extern" && matches!(self.peek_at(1), T::Str(_)) => {
                let start = self.bump().span;
                if !matches!(self.peek(),T::Str(abi) if abi=="C") {
                    return self.advanced_error(self.span(), "only the C ABI is supported");
                }
                self.bump();
                if !self.at_c_type() {
                    self.error_expected("`struct`", "in a C type");
                    return Err(Bail);
                }
                self.c_struct(false, start)
            }
            T::Keyword(Kw::Struct) => {
                let s = self.span();
                Ok(Some(Item::Struct(self.struct_decl(false, s)?)))
            }
            T::Keyword(Kw::Enum) => {
                let s = self.span();
                Ok(Some(Item::Enum(self.enum_decl(false, s)?)))
            }
            T::Keyword(Kw::Impl) => Ok(Some(Item::Impl(self.impl_block()?))),
            T::Keyword(Kw::Trait) => {
                let s = self.span();
                Ok(Some(Item::Trait(self.trait_decl(false, s)?)))
            }
            T::Keyword(kw @ (Kw::Board | Kw::Carriage)) => {
                let start = self.bump().span;
                // A module path: `engine` or `engine.boiler`.
                let (mut name, _) = self.ident(&format!("after `{}`", kw.as_str()))?;
                while self.eat(&T::Dot) {
                    let (part, _) = self.ident("after `.` in a module path")?;
                    name = format!("{name}.{part}");
                }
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
                self.error_expected(
                    "an item (`fn`, `struct`, `enum`, `impl`, `board` or `depart`)",
                    "at the top level",
                );
                Err(Bail)
            }
        }
    }

    fn fn_decl(&mut self, public: bool) -> PResult<FnDecl> {
        self.parse_fn(public, false)
    }
    fn parse_fn(&mut self, public: bool, foreign: bool) -> PResult<FnDecl> {
        let start = self.span();
        let name_first = self.name_first_fn(0);
        let go_style = !name_first && matches!(self.peek(), T::Ident(n) if n == "func");
        let ts_style = !name_first && matches!(self.peek(), T::Ident(n) if n == "function");
        let prefix_ret = if !foreign && self.prefix_fn() {
            Some(self.type_expr()?)
        } else {
            if !name_first {
                self.bump();
            }
            None
        };
        let (name, name_span) = self.ident("after `fn`")?;
        if name_first {
            self.expect(&T::ColonColon, "after the procedure name")?;
            self.bump(); // contextual `proc`, already verified by lookahead
        }
        let generics = self.generic_params()?;
        let bounds = std::mem::take(&mut self.bounds);
        self.expect(&T::LParen, "to start the parameter list")?;
        let receiver = self.receiver()?;
        if receiver.is_some() && !self.at(&T::RParen) {
            self.expect(&T::Comma, "after the `self` parameter")?;
        }
        let mut params = Vec::new();
        let mut variadic = false;
        while !self.at(&T::RParen) {
            // C needs a named parameter to find the others.
            if foreign && !params.is_empty() && self.eat(&T::Ellipsis) {
                variadic = true;
                break;
            }
            let pstart = self.span();
            let mutable = self.eat(&T::Keyword(Kw::Mut));
            if name_first {
                // Only the name-first form permits grouped parameters.
                let (name, _) = self.ident("for a parameter name")?;
                let mut names = vec![(name, pstart)];
                while self.eat(&T::Comma) {
                    let at = self.span();
                    if names.len() >= 32 {
                        return self.advanced_error(at, "a grouped parameter declaration is limited to 32 names");
                    }
                    let (name, _) = self.ident("for a parameter name")?;
                    names.push((name, at));
                }
                self.expect(&T::Colon, "after the parameter name")?;
                let ty = self.type_expr()?;
                // The reference AST clones written types for each parameter.
                // Bound the amplification of a compact declaration.
                if names.len() > 1 && ty.span.end - ty.span.start > 256 {
                    return self.advanced_error(ty.span, "a grouped parameter type is limited to 256 source bytes");
                }
                let end = self.prev_span();
                for (pname, at) in names {
                    let span = at.to(end);
                    if pname != "_" && params.iter().any(|p: &Param| p.name == pname) {
                        self.diags.push(Diagnostic::error(
                            "T0025",
                            format!("parameter `{pname}` is declared twice"),
                            span,
                        ));
                    }
                    params.push(Param { name: pname, mutable, ty: ty.clone(), span });
                }
                if !self.eat(&T::Comma) {
                    break;
                }
                continue;
            }
            let (pname, ty) = if !go_style && self.prefix_type() {
                let ty = self.type_expr()?;
                (self.ident("for a parameter name")?.0, ty)
            } else {
                let (pname, _) = self.ident("for a parameter name")?;
                if !go_style || self.at(&T::Colon) {
                    self.expect(&T::Colon, "after the parameter name")?;
                }
                (pname, self.type_expr()?)
            };
            let span = pstart.to(self.prev_span());
            if pname != "_" && params.iter().any(|p: &Param| p.name == pname) {
                self.diags.push(Diagnostic::error("T0025", format!("parameter `{pname}` is declared twice"), span));
            }
            params.push(Param { name: pname, mutable, ty, span });
            if !self.eat(&T::Comma) {
                break;
            }
        }
        self.expect(&T::RParen, "to close the parameter list")?;
        let ret = if prefix_ret.is_some() {
            prefix_ret
        } else if self.eat(&T::Arrow)
            || (ts_style && self.eat(&T::Colon))
            || (go_style && matches!(self.peek(), T::Ident(_) | T::LBracket | T::Keyword(Kw::Fn)))
        {
            Some(self.type_expr()?)
        } else {
            None
        };
        if foreign && !self.at(&T::Semi) {
            return self.advanced_error(self.span(), "a C import ends with a semicolon");
        }
        let body = if (foreign || self.in_trait) && self.at(&T::Semi) {
            let span = self.bump().span;
            Block { unsafe_reason: None, stmts: Vec::new(), tail: None, span }
        } else {
            self.block()?
        };
        let span = start.to(body.span);
        Ok(FnDecl {
            kind: FunctionKind::Train,
            unsafe_fn: false,
            public,
            exported: false,
            variadic,
            name,
            name_span,
            generics,
            bounds,
            receiver,
            params,
            ret,
            body,
            span,
        })
    }

    /// Optional `<T, U>` after a function or type name.
    fn generic_params(&mut self) -> PResult<Vec<(String, Span)>> {
        let mut generics = Vec::new();
        self.bounds.clear();
        if self.eat(&T::Lt) {
            while !self.at(&T::Gt) {
                let (name, span) = self.ident("for a type parameter")?;
                if self.eat(&T::Colon) {
                    // `T: A + m.B`
                    loop {
                        let (first, fspan) = self.ident("for a trait bound")?;
                        let (trait_module, trait_name, bspan) = if self.eat(&T::Dot) {
                            let (n, nspan) = self.ident("after `.`")?;
                            (Some((first, fspan)), n, fspan.to(nspan))
                        } else {
                            (None, first, fspan)
                        };
                        self.bounds.push(Bound { param: name.clone(), trait_module, trait_name, span: bspan });
                        if !self.eat(&T::Plus) {
                            break;
                        }
                    }
                }
                generics.push((name, span));
                if !self.eat(&T::Comma) {
                    break;
                }
            }
            self.expect(&T::Gt, "to close the type parameters")?;
        }
        Ok(generics)
    }

    /// Type parameters of a type, which take no bounds yet.
    fn unbounded_generic_params(&mut self) -> PResult<Vec<(String, Span)>> {
        let g = self.generic_params()?;
        let bounds = std::mem::take(&mut self.bounds);
        self.reject_bounds(&bounds);
        Ok(g)
    }

    fn reject_bounds(&mut self, bounds: &[Bound]) {
        if let Some(b) = bounds.first() {
            self.diags.push(
                Diagnostic::error("T0013", "trait bounds here are not implemented yet", b.span)
                    .label("bound on a type's parameter")
                    .help("Put the bound on the functions or methods that need it."),
            );
        }
    }

    /// `<A, B>` after a type name.
    fn type_args(&mut self) -> PResult<Vec<TypeExpr>> {
        self.bump();
        let mut args = Vec::new();
        while !matches!(self.peek(), T::Gt | T::Ge) {
            args.push(self.type_expr()?);
            if !self.eat(&T::Comma) {
                break;
            }
        }
        match self.peek() {
            T::Gt => {
                self.bump();
            }
            // `let x: Option<u8>= ...`: split `>=` into `>` and `=`.
            T::Ge => {
                let t = &mut self.tokens[self.pos];
                t.kind = T::Eq;
                t.span.start += 1;
            }
            _ => {
                self.error_expected("`>`", "to close the type arguments");
                return Err(Bail);
            }
        }
        Ok(args)
    }

    /// `self`, `&self` or `&mut self` at the start of a parameter list.
    fn receiver(&mut self) -> PResult<Option<(Receiver, Span)>> {
        let is_self = |t: &T| matches!(t, T::Ident(n) if n == "self");
        let start = self.span();
        if is_self(self.peek()) {
            self.bump();
            return Ok(Some((Receiver::Value, start)));
        }
        if self.at(&T::Amp) && is_self(self.peek_at(1)) {
            self.bump();
            self.bump();
            return Ok(Some((Receiver::Ref, start.to(self.prev_span()))));
        }
        if self.at(&T::Amp) && *self.peek_at(1) == T::Keyword(Kw::Mut) && is_self(self.peek_at(2)) {
            self.bump();
            self.bump();
            self.bump();
            return Ok(Some((Receiver::RefMut, start.to(self.prev_span()))));
        }
        Ok(None)
    }

    /// `extern "C" fn name(..) -> T;` after `unsafe`.
    fn c_import(&mut self, public: bool) -> PResult<Option<Item>> {
        self.bump();
        if !matches!(self.peek(),T::Str(abi) if abi=="C") {
            return self.advanced_error(self.span(), "only the C ABI is supported");
        }
        self.bump();
        if !self.at_kw(Kw::Fn) {
            self.error_expected("fn", "in a C import");
            return Err(Bail);
        }
        let mut f = self.parse_fn(public, true)?;
        f.unsafe_fn = true;
        f.kind = FunctionKind::Foreign;
        Ok(Some(Item::Fn(f)))
    }

    /// `struct` or `union`, which is a word only here.
    fn at_c_type(&self) -> bool {
        self.at_kw(Kw::Struct) || matches!(self.peek(), T::Ident(n) if n == "union")
    }

    /// `struct` or `union` after `extern "C"`.
    fn c_struct(&mut self, public: bool, start: Span) -> PResult<Option<Item>> {
        let union = !self.at_kw(Kw::Struct);
        let s = self.struct_decl(public, start)?;
        Ok(Some(Item::Struct(StructDecl { extern_c: true, union, ..s })))
    }

    fn struct_decl(&mut self, public: bool, start: Span) -> PResult<StructDecl> {
        self.bump();
        let (name, name_span) = self.ident("after `struct`")?;
        let generics = self.unbounded_generic_params()?;
        self.expect(&T::LBrace, "to start the field list")?;
        let mut fields = Vec::new();
        while !self.at(&T::RBrace) {
            let public = self.eat(&T::Keyword(Kw::Pub));
            let (fname, fspan) = self.ident("for a field name")?;
            self.expect(&T::Colon, "after the field name")?;
            let ty = self.type_expr()?;
            fields.push(FieldDecl { public, name: fname, ty, span: fspan.to(self.prev_span()) });
            if !self.eat(&T::Comma) {
                break;
            }
        }
        let end = self.expect(&T::RBrace, "to close the field list")?;
        Ok(StructDecl { public, extern_c: false, union: false, name, name_span, generics, fields, span: start.to(end) })
    }

    fn enum_decl(&mut self, public: bool, start: Span) -> PResult<EnumDecl> {
        self.bump();
        let (name, name_span) = self.ident("after `enum`")?;
        let generics = self.unbounded_generic_params()?;
        self.expect(&T::LBrace, "to start the variant list")?;
        let mut variants = Vec::new();
        while !self.at(&T::RBrace) {
            let (vname, vspan) = self.ident("for a variant name")?;
            let mut fields = Vec::new();
            if self.eat(&T::LParen) {
                while !self.at(&T::RParen) {
                    fields.push(self.type_expr()?);
                    if !self.eat(&T::Comma) {
                        break;
                    }
                }
                self.expect(&T::RParen, "to close the variant's fields")?;
            }
            variants.push(VariantDecl { name: vname, fields, span: vspan.to(self.prev_span()) });
            if !self.eat(&T::Comma) {
                break;
            }
        }
        let end = self.expect(&T::RBrace, "to close the variant list")?;
        Ok(EnumDecl { public, name, name_span, generics, variants, span: start.to(end) })
    }

    fn impl_block(&mut self) -> PResult<ImplBlock> {
        let start = self.bump().span;
        let generics = self.generic_params()?;
        let mut bounds = std::mem::take(&mut self.bounds);
        let first = self.type_expr()?;
        let (trait_, ty) =
            if self.eat(&T::Keyword(Kw::For)) { (Some(first), self.type_expr()?) } else { (None, first) };
        if trait_.is_some() {
            // It would make the trait implemented for some instances only.
            self.reject_bounds(&bounds);
            bounds.clear();
        }
        self.expect(&T::LBrace, "to start the `impl` block")?;
        let mut methods = Vec::new();
        while !matches!(self.peek(), T::RBrace | T::Eof) {
            let fstart = self.span();
            let public = self.eat(&T::Keyword(Kw::Pub));
            // A call through a trait bound could not see the obligation.
            let unsafe_fn = trait_.is_none() && self.eat(&T::Keyword(Kw::Unsafe));
            if !self.fn_intro(0) && (unsafe_fn || !self.prefix_fn()) {
                self.error_expected("`fn`", "inside an `impl` block");
                return Err(Bail);
            }
            let mut f = self.fn_decl(public)?;
            f.unsafe_fn = unsafe_fn;
            f.span = fstart.to(f.span);
            methods.push(f);
        }
        let end = self.expect(&T::RBrace, "to close the `impl` block")?;
        Ok(ImplBlock { generics, bounds, trait_, ty, methods, span: start.to(end) })
    }

    fn trait_decl(&mut self, public: bool, start: Span) -> PResult<TraitDecl> {
        self.bump();
        let (name, name_span) = self.ident("after `trait`")?;
        self.expect(&T::LBrace, "to start the trait body")?;
        let saved = std::mem::replace(&mut self.in_trait, true);
        let result = (|| {
            let mut methods = Vec::new();
            let mut defaults = Vec::new();
            while !matches!(self.peek(), T::RBrace | T::Eof) {
                if !self.fn_intro(0) && !self.prefix_fn() {
                    self.error_expected("`fn`", "inside a trait");
                    return Err(Bail);
                }
                methods.push(self.fn_decl(true)?);
                // A signature ends with `;`, a default method with its body's `}`.
                defaults.push(self.tokens[self.pos - 1].kind == T::RBrace);
            }
            let end = self.expect(&T::RBrace, "to close the trait")?;
            Ok((methods, defaults, end))
        })();
        self.in_trait = saved;
        let (methods, defaults, end) = result?;
        Ok(TraitDecl { public, name, name_span, methods, defaults, span: start.to(end) })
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
        if self.at_kw(Kw::Fn) {
            let start = self.bump().span;
            self.expect(&T::LParen, "after `fn` in a function type")?;
            let mut args = Vec::new();
            while !self.at(&T::RParen) {
                args.push(self.type_expr()?);
                if !self.eat(&T::Comma) {
                    break;
                }
            }
            let close = self.expect(&T::RParen, "to close the parameter types")?;
            let ret = if self.eat(&T::Arrow) {
                self.type_expr()?
            } else {
                TypeExpr { module: None, name: "()".into(), array: None, args: Vec::new(), span: close }
            };
            let span = start.to(ret.span);
            args.push(ret);
            return Ok(TypeExpr { module: None, name: "fn".into(), array: None, args, span });
        }
        if self.at(&T::LBracket) {
            let start = self.bump().span;
            let elem = self.type_expr()?;
            self.expect(&T::Semi, "between the element type and the length")?;
            let (len, len_span) = self.array_len("for the array length")?;
            let end = self.expect(&T::RBracket, "to close the array type")?;
            return Ok(TypeExpr {
                module: None,
                name: String::new(),
                array: Some(Box::new(ArrayTypeExpr { elem, len, len_span })),
                args: Vec::new(),
                span: start.to(end),
            });
        }
        let (first, span) = self.ident("for a type")?;
        let (module, name, mut span) = if self.at(&T::Dot) && matches!(self.peek_at(1), T::Ident(_)) {
            self.bump();
            let (name, nspan) = self.ident("after `.`")?;
            (Some((first, span)), name, span.to(nspan))
        } else {
            (None, first, span)
        };
        let args = if !self.no_type_args && self.at(&T::Lt) {
            let a = self.type_args()?;
            span = span.to(self.prev_span());
            a
        } else {
            Vec::new()
        };
        Ok(TypeExpr { module, name, array: None, args, span })
    }

    /// An array length: an integer literal.
    fn array_len(&mut self, context: &str) -> PResult<(u128, Span)> {
        if let T::Int(v) = *self.peek() {
            return Ok((v, self.bump().span));
        }
        let found = self.peek().describe();
        let span = self.span();
        self.diags.push(
            Diagnostic::error("T0010", format!("expected an integer literal {context}, found {found}"), span)
                .label("array lengths must be integer literals")
                .note("constant expressions are not supported yet"),
        );
        Err(Bail)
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
        let saved_closures = self.closures.len();
        // Inside the braces a struct literal cannot be mistaken for a body.
        let saved_no_struct = std::mem::replace(&mut self.no_struct, false);
        let mut stmts = Vec::new();
        let mut tail = None;
        while !matches!(self.peek(), T::RBrace | T::Eof) {
            let before = self.pos;
            match self.stmt() {
                Ok(StmtOrTail::Many(group)) => stmts.extend(group),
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
        self.no_struct = saved_no_struct;
        self.closures.truncate(saved_closures);
        let end = self.expect(&T::RBrace, "to close the block")?;
        Ok(Block { unsafe_reason: None, stmts, tail, span: start.to(end) })
    }

    fn recover_stmt(&mut self) {
        // `;` inside brackets or parentheses (`[u8; 4]`) does not end the statement.
        let mut nesting = 0u32;
        loop {
            match self.peek() {
                T::Eof | T::RBrace => return,
                T::LBracket | T::LParen => {
                    nesting += 1;
                    self.bump();
                }
                T::RBracket | T::RParen => {
                    nesting = nesting.saturating_sub(1);
                    self.bump();
                }
                T::Semi if nesting > 0 => {
                    self.bump();
                }
                T::Semi => {
                    self.bump();
                    return;
                }
                T::LBrace => self.skip_construct(),
                _ if self.binding_intro() => return,
                _ => {
                    self.bump();
                }
            }
        }
    }

    fn stmt(&mut self) -> PResult<StmtOrTail> {
        if self.at_kw(Kw::Track) {
            return self.track();
        }
        if matches!(self.peek(), T::Ident(n) if n == "cancel")
            && matches!(self.peek_at(1), T::Ident(_))
            && matches!(self.peek_at(2), T::Semi)
        {
            return self.cancel();
        }
        if self.binding_intro() {
            let start = self.span();
            let short = self.short_binding();
            let typed = self.prefix_type() && matches!(self.peek_at(2), T::Eq);
            let (mutable, prefix_ty) = if short {
                (true, None)
            } else if typed {
                (true, Some(self.type_expr()?))
            } else {
                let is_var = matches!(self.peek(), T::Ident(n) if n == "var");
                let is_let = self.at_kw(Kw::Let);
                self.bump();
                (is_var || (is_let && self.eat(&T::Keyword(Kw::Mut))), None)
            };
            let (name, name_span) = self.ident("after `let`")?;
            let ty = if short {
                self.expect(&T::Colon, "in a short binding")?;
                None
            } else if prefix_ty.is_some() {
                prefix_ty
            } else if self.eat(&T::Colon) {
                Some(self.type_expr()?)
            } else {
                None
            };
            self.expect(&T::Eq, "in a `let` binding")?;
            if self.closures.iter().any(|c| c.name == name) {
                return self.advanced_error(name_span, "cannot shadow an active closure");
            }
            if self.at_spawn() {
                if mutable || ty.is_some() {
                    // Report it and keep the handle, so a later `await` or
                    // `cancel` of it is not reported a second time.
                    self.diags.push(Diagnostic::error(
                        "T0084",
                        "task handles use `let name = spawn worker(...)` without a type or mut",
                        start,
                    ));
                }
                return self.spawn(name, name_span, start);
            }
            if (self.at(&T::Pipe) || self.at(&T::OrOr)) && !mutable && ty.is_none() {
                return self.closure(name, start);
            }
            let binding = if self.eat(&T::Amp) {
                if self.eat(&T::Keyword(Kw::Mut)) {
                    Binding::Exclusive
                } else {
                    Binding::Shared
                }
            } else if matches!(self.peek(),T::Ident(n) if n=="move") && matches!(self.peek_at(1), T::Ident(_)) {
                self.bump();
                Binding::Move
            } else {
                Binding::Value
            };
            let init = if binding == Binding::Value {
                self.expr()?
            } else {
                let (source, span) = self.ident("as the source of a move or borrow")?;
                if self.closures.iter().any(|c| c.name == source) {
                    return self.advanced_error(span, "local closures cannot be moved or borrowed as values");
                }
                self.new_expr(ExprKind::Ident(source), span)
            };
            self.expect(&T::Semi, "after the `let` binding")?;
            return Ok(StmtOrTail::Stmt(Stmt::Let {
                binding,
                name,
                name_span,
                mutable,
                ty,
                init,
                span: start.to(self.prev_span()),
            }));
        }
        if matches!(self.peek(), T::Ident(_)) && matches!(self.peek_at(3), T::Semi) {
            let op = match (self.peek_at(1), self.peek_at(2)) {
                (T::Plus, T::Plus) => Some(BinOp::Add),
                (T::Minus, T::Minus) => Some(BinOp::Sub),
                _ => None,
            };
            if let Some(op) = op {
                let target = self.primary()?;
                let first = self.bump().span;
                let last = self.bump().span;
                let value = self.new_expr(ExprKind::Int(1), first.to(last));
                let span = target.span.to(last);
                let assigned = self.new_expr(
                    ExprKind::Assign { op: Some(op), target: Box::new(target), value: Box::new(value) },
                    span,
                );
                self.expect(&T::Semi, "after the expression")?;
                return Ok(StmtOrTail::Stmt(Stmt::Expr(assigned)));
            }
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
        let mut lhs = self.cast()?;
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

    /// `unary { "as" type }`: binds tighter than binary operators, looser than prefix ones.
    fn cast(&mut self) -> PResult<Expr> {
        let mut e = self.unary()?;
        while self.eat(&T::Keyword(Kw::As)) {
            let saved = std::mem::replace(&mut self.no_type_args, true);
            let ty = self.type_expr();
            self.no_type_args = saved;
            let ty = ty?;
            let span = e.span.to(ty.span);
            e = self.new_expr(ExprKind::Cast { expr: Box::new(e), ty }, span);
        }
        Ok(e)
    }

    fn unary(&mut self) -> PResult<Expr> {
        let op = match self.peek() {
            T::Minus => UnOp::Neg,
            T::Bang => UnOp::Not,
            _ => return self.postfix(),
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

    /// Does `{` here start a struct literal (`{}` or `{ name: ...`)?
    fn struct_lit_ahead(&self) -> bool {
        !self.no_struct
            && self.at(&T::LBrace)
            && (matches!(self.peek_at(1), T::RBrace)
                || matches!(self.peek_at(1), T::Ident(_)) && matches!(self.peek_at(2), T::Colon))
    }

    /// Field accesses, method calls and indexing: `a.b`, `a.b(...)`, `a[i]`, chained.
    fn postfix(&mut self) -> PResult<Expr> {
        let mut e = self.primary()?;
        loop {
            if self.at(&T::LBracket) {
                self.bump();
                let saved = std::mem::replace(&mut self.no_struct, false);
                let index = self.expr();
                self.no_struct = saved;
                let index = index?;
                let end = self.expect(&T::RBracket, "to close the index")?;
                let span = e.span.to(end);
                e = self.new_expr(ExprKind::Index { base: Box::new(e), index: Box::new(index) }, span);
                continue;
            }
            if self.eat(&T::Question)
                || (!e.is_block_like() && matches!(self.peek(), T::Ident(n) if n == "or_return") && {
                    self.bump();
                    true
                })
            {
                let span = e.span.to(self.prev_span());
                e = self.propagate(e, span);
                continue;
            }
            // Only after these: a block before `(` ends its statement.
            if self.at(&T::LParen)
                && matches!(e.kind, ExprKind::Index { .. } | ExprKind::Call { .. } | ExprKind::MethodCall { .. })
            {
                let args = self.args()?;
                let span = e.span.to(self.prev_span());
                e = self.call_value(e, args, span);
                continue;
            }
            if !self.at(&T::Dot) {
                break;
            }
            self.bump();
            let (name, name_span) = self.ident("after `.`")?;
            if self.at(&T::LParen) {
                let args = self.args()?;
                let span = e.span.to(self.prev_span());
                e = self.new_expr(
                    ExprKind::MethodCall { receiver: Box::new(e), method: name, method_span: name_span, args },
                    span,
                );
            } else if self.struct_lit_ahead() && matches!(e.kind, ExprKind::Ident(_)) {
                // `module.Type { ... }`
                let ExprKind::Ident(module) = e.kind else { unreachable!() };
                e = self.struct_lit(Some((module, e.span)), name, name_span, e.span)?;
            } else {
                let span = e.span.to(name_span);
                e = self.new_expr(ExprKind::Field { base: Box::new(e), name, name_span }, span);
            }
        }
        if self.at(&T::ColonColon) {
            let span = self.span();
            self.diags.push(
                Diagnostic::error("T0010", "`::` is only used in a name-first procedure declaration", span)
                    .label("unexpected `::`")
                    .help("Use `.` for paths, e.g. `database.connect()` or `Signal.Green`."),
            );
            return Err(Bail);
        }
        Ok(e)
    }

    fn struct_lit(
        &mut self,
        module: Option<(String, Span)>,
        name: String,
        name_span: Span,
        start: Span,
    ) -> PResult<Expr> {
        self.expect(&T::LBrace, "to start the struct literal")?;
        let saved = std::mem::replace(&mut self.no_struct, false);
        let mut fields = Vec::new();
        let result = (|| {
            while !self.at(&T::RBrace) {
                let (fname, fspan) = self.ident("for a field name")?;
                self.expect(&T::Colon, "after the field name")?;
                let value = self.expr()?;
                fields.push(FieldInit { name: fname, span: fspan, value });
                if !self.eat(&T::Comma) {
                    break;
                }
            }
            self.expect(&T::RBrace, "to close the struct literal")
        })();
        self.no_struct = saved;
        let end = result?;
        Ok(self.new_expr(ExprKind::StructLit { module, name, name_span, fields }, start.to(end)))
    }

    fn args(&mut self) -> PResult<Vec<Expr>> {
        self.expect(&T::LParen, "to start the argument list")?;
        let saved = std::mem::replace(&mut self.no_struct, false);
        let mut args = Vec::new();
        let result = (|| {
            while !self.at(&T::RParen) {
                args.push(self.expr()?);
                if !self.eat(&T::Comma) {
                    break;
                }
            }
            self.expect(&T::RParen, "to close the argument list")
        })();
        self.no_struct = saved;
        result?;
        Ok(args)
    }

    /// Parse an expression in a position where `{` begins a block.
    fn cond_expr(&mut self) -> PResult<Expr> {
        let saved = std::mem::replace(&mut self.no_struct, true);
        let r = self.expr();
        self.no_struct = saved;
        r
    }

    fn primary(&mut self) -> PResult<Expr> {
        let tok = self.peek().clone();
        let span = self.span();
        match tok {
            T::Keyword(Kw::Await) => self.await_job(),
            T::Pipe | T::OrOr => self.closure_value(),
            T::Ident(ref n)
                if n == "cancelled"
                    && self.in_async
                    && matches!(self.peek_at(1), T::LParen)
                    && matches!(self.peek_at(2), T::RParen) =>
            {
                self.bump();
                self.bump();
                self.bump();
                let s = span.to(self.prev_span());
                Ok(self.internal_call("@cancelled".into(), Vec::new(), s))
            }
            T::Ident(ref n) if (n == "emit" || n == "listen") && matches!(self.peek_at(1), T::Ident(_)) => {
                self.bump();
                let (channel, _) = self.ident("as a signal name")?;
                let args = self.args()?;
                let s = span.to(self.prev_span());
                Ok(self.internal_call(format!("@{n}_{channel}"), args, s))
            }
            T::Int(v) => {
                self.bump();
                Ok(self.new_expr(ExprKind::Int(v), span))
            }
            T::Char(v) => {
                self.bump();
                Ok(self.new_expr(ExprKind::Char(v), span))
            }
            T::Float(bits) => {
                self.bump();
                Ok(self.new_expr(ExprKind::Float(f64::from_bits(bits)), span))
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
                    let args = self.args()?;
                    let end = self.prev_span();
                    if let Some(index) = self.closures.iter().rposition(|c| c.name == name) {
                        return self.invoke(index, args, span.to(end));
                    }
                    Ok(self.new_expr(ExprKind::Call { callee: name, callee_span: span, args }, span.to(end)))
                } else if self.closures.iter().any(|c| c.name == name) {
                    self.advanced_error(span, "a local closure must be called directly")
                } else if self.struct_lit_ahead() {
                    self.struct_lit(None, name, span, span)
                } else {
                    Ok(self.new_expr(ExprKind::Ident(name), span))
                }
            }
            T::LParen => {
                self.bump();
                let saved = std::mem::replace(&mut self.no_struct, false);
                let e = self.expr();
                self.no_struct = saved;
                let mut e = e?;
                let end = self.expect(&T::RParen, "to close the parenthesis")?;
                e.span = span.to(end);
                Ok(e)
            }
            T::Keyword(Kw::Unsafe) if matches!(self.peek_at(1), T::LParen) => {
                self.bump();
                self.bump();
                let T::Str(reason) = self.peek().clone() else {
                    self.error_expected("a string literal", "as the safety reason");
                    return Err(Bail);
                };
                if reason.trim().is_empty() || reason.contains(['{', '}']) {
                    self.error_expected("a nonempty literal", "as the safety reason");
                    return Err(Bail);
                }
                self.bump();
                self.expect(&T::RParen, "after the safety reason")?;
                let mut b = self.block()?;
                b.unsafe_reason = Some(reason);
                let s = span.to(b.span);
                Ok(self.new_expr(ExprKind::Block(b), s))
            }
            T::LBrace => {
                let b = self.block()?;
                let s = b.span;
                Ok(self.new_expr(ExprKind::Block(b), s))
            }
            T::Keyword(Kw::If) => self.if_expr(),
            T::Keyword(Kw::Match) => self.match_expr(),
            T::Keyword(Kw::While) => {
                self.bump();
                let cond = self.cond_expr()?;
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
            T::Keyword(Kw::For) => self.for_expr(),
            T::LBracket => self.array_expr(),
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

    fn for_expr(&mut self) -> PResult<Expr> {
        let start = self.bump().span;
        let (name, name_span) = self.ident("after `for`")?;
        if self.closures.iter().any(|c| c.name == name) {
            return self.advanced_error(name_span, "cannot shadow an active closure");
        }
        let name = if name == "_" { None } else { Some(name) };
        self.expect(&T::Keyword(Kw::In), "after the loop variable")?;
        let first = self.cond_expr()?;
        let iter = if self.at(&T::DotDot) || self.at(&T::DotDotEq) {
            let inclusive = self.bump().kind == T::DotDotEq;
            let end = self.cond_expr()?;
            ForIter::Range { start: Box::new(first), end: Box::new(end), inclusive }
        } else {
            ForIter::Array(Box::new(first))
        };
        let body = self.block()?;
        let s = start.to(body.span);
        if let ForIter::Array(ref source) = iter {
            if matches!(&source.kind,ExprKind::Call{callee,..} if callee=="iter") {
                let ForIter::Array(source) = iter else { unreachable!() };
                let ExprKind::Call { mut args, .. } = source.kind else { unreachable!() };
                if args.len() != 1 {
                    return self.advanced_error(s, "iter expects one iterator value");
                }
                return Ok(self.iterator(name, args.remove(0), body, s));
            }
        }
        Ok(self.new_expr(ExprKind::For { name, name_span, iter, body }, s))
    }

    /// `[a, b, c]` or `[value; count]`.
    fn array_expr(&mut self) -> PResult<Expr> {
        let start = self.bump().span;
        let saved = std::mem::replace(&mut self.no_struct, false);
        let result = (|| {
            let mut elems = Vec::new();
            while !self.at(&T::RBracket) {
                elems.push(self.expr()?);
                if elems.len() == 1 && self.eat(&T::Semi) {
                    let (count, count_span) = self.array_len("for the repeat count")?;
                    let end = self.expect(&T::RBracket, "to close the array")?;
                    let value = Box::new(elems.pop().unwrap());
                    return Ok((ExprKind::ArrayRepeat { value, count, count_span }, end));
                }
                if !self.eat(&T::Comma) {
                    break;
                }
            }
            let end = self.expect(&T::RBracket, "to close the array")?;
            Ok((ExprKind::ArrayLit(elems), end))
        })();
        self.no_struct = saved;
        let (kind, end) = result?;
        Ok(self.new_expr(kind, start.to(end)))
    }

    fn match_expr(&mut self) -> PResult<Expr> {
        let start = self.bump().span;
        let scrutinee = self.cond_expr()?;
        self.expect(&T::LBrace, "to start the `match` arms")?;
        let saved = std::mem::replace(&mut self.no_struct, false);
        let mut arms = Vec::new();
        let result = (|| {
            while !matches!(self.peek(), T::RBrace | T::Eof) {
                let pattern = self.pattern()?;
                self.expect(&T::FatArrow, "after the pattern")?;
                let body = self.expr()?;
                let span = pattern.span.to(body.span);
                let block_like = body.is_block_like();
                arms.push(Arm { pattern, body, span });
                if !self.eat(&T::Comma) && !block_like && !self.at(&T::RBrace) {
                    self.error_expected("`,`", "after the match arm");
                    return Err(Bail);
                }
            }
            self.expect(&T::RBrace, "to close the `match`")
        })();
        self.no_struct = saved;
        let end = result?;
        Ok(self.new_expr(ExprKind::Match { scrutinee: Box::new(scrutinee), arms }, start.to(end)))
    }

    fn new_pattern(&mut self, kind: PatKind, span: Span) -> Pattern {
        let id = ExprId(self.next_id);
        self.next_id += 1;
        Pattern { id, kind, span }
    }

    fn pattern(&mut self) -> PResult<Pattern> {
        let start = self.span();
        match self.peek().clone() {
            T::Ident(n) if n == "_" => {
                self.bump();
                Ok(self.new_pattern(PatKind::Wild, start))
            }
            T::Keyword(k @ (Kw::True | Kw::False)) => {
                self.bump();
                Ok(self.new_pattern(PatKind::Bool(k == Kw::True), start))
            }
            T::Int(value) => {
                self.bump();
                Ok(self.new_pattern(PatKind::Int { negative: false, value }, start))
            }
            T::Char(value) => {
                self.bump();
                Ok(self.new_pattern(PatKind::Char(value), start))
            }
            T::Minus if matches!(self.peek_at(1), T::Int(_)) => {
                self.bump();
                let T::Int(value) = self.bump().kind else { unreachable!() };
                Ok(self.new_pattern(PatKind::Int { negative: true, value }, start.to(self.prev_span())))
            }
            T::Ident(first) => {
                self.bump();
                let mut path = vec![(first, start)];
                while self.at(&T::Dot) {
                    self.bump();
                    path.push(self.ident("in the pattern path")?);
                }
                let args = if self.at(&T::LParen) {
                    self.bump();
                    let mut args = Vec::new();
                    while !self.at(&T::RParen) {
                        args.push(self.pattern()?);
                        if !self.eat(&T::Comma) {
                            break;
                        }
                    }
                    self.expect(&T::RParen, "to close the pattern")?;
                    Some(args)
                } else {
                    None
                };
                let span = start.to(self.prev_span());
                if path.len() == 1 && args.is_none() {
                    let (name, _) = path.pop().unwrap();
                    if self.closures.iter().any(|c| c.name == name) {
                        return self.advanced_error(span, "cannot shadow an active closure in a pattern");
                    }
                    return Ok(self.new_pattern(PatKind::Ident(name), span));
                }
                Ok(self.new_pattern(PatKind::Variant { path, args }, span))
            }
            _ => {
                self.error_expected("a pattern", "in the match arm");
                Err(Bail)
            }
        }
    }

    fn if_expr(&mut self) -> PResult<Expr> {
        let start = self.bump().span;
        let cond = self.cond_expr()?;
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
            no_struct: false,
            no_type_args: false,
            bounds: Vec::new(),
            in_trait: false,
            closures: self.closures.clone(),
            tasks: self.tasks.clone(),
            in_async: self.in_async,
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
    Many(Vec<Stmt>),
    Stmt(Stmt),
    Tail(Expr),
}

#[cfg(test)]
mod tests;
