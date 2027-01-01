//! Inspector: style and correctness lints over a parsed Train module.
//!
//! Lints are warnings, never errors. Some carry a [`Fix`] that `train repair`
//! may apply; the driver re-checks the program after applying fixes and keeps
//! them only if the result still compiles.
#![forbid(unsafe_code)]
use train_ast::{BinOp, Binding, Block, Expr, ExprKind, FnDecl, ForIter, Item, PatKind, Pattern, Stmt, StrPart};
use train_diagnostics::{Diagnostic, Span};

/// A textual replacement of `span` (byte offsets in its file).
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Fix {
    pub span: Span,
    pub replacement: String,
}

#[derive(Clone, Debug)]
pub struct Lint {
    pub diagnostic: Diagnostic,
    pub fix: Option<Fix>,
}

/// Lint one module's items. `text` is the module's source.
pub fn lint(items: &[Item], text: &str) -> Vec<Lint> {
    let mut l = Linter { text, out: Vec::new(), vars: Vec::new(), scopes: Vec::new() };
    for item in items {
        l.item(item);
    }
    l.out.sort_by_key(|x| (x.diagnostic.span.start, x.diagnostic.code));
    l.out
}

struct Var {
    name: String,
    name_span: Span,
    let_span: Span,
    mutable: bool,
    linted: bool,
    used: bool,
    mutated: bool,
}

struct Linter<'a> {
    text: &'a str,
    out: Vec<Lint>,
    vars: Vec<Var>,
    scopes: Vec<Vec<usize>>,
}

fn is_snake(s: &str) -> bool {
    let s = s.trim_start_matches('_');
    s.chars().all(|c| c.is_ascii_lowercase() || c.is_ascii_digit() || c == '_')
}

fn is_camel(s: &str) -> bool {
    s.chars().next().is_some_and(|c| c.is_ascii_uppercase()) && !s.contains('_')
}

fn to_snake(s: &str) -> String {
    let mut out = String::new();
    for (i, c) in s.chars().enumerate() {
        if c.is_ascii_uppercase() {
            if i > 0 && !out.ends_with('_') {
                out.push('_');
            }
            out.push(c.to_ascii_lowercase());
        } else {
            out.push(c);
        }
    }
    out
}

/// Synthetic names introduced by parser desugaring are never reported.
fn user_name(s: &str) -> bool {
    !s.is_empty() && s.chars().all(|c| c.is_alphanumeric() || c == '_')
}

/// The local an assignment or method call ultimately writes through.
fn root(e: &Expr) -> Option<&str> {
    match &e.kind {
        ExprKind::Ident(n) => Some(n),
        ExprKind::Field { base, .. } | ExprKind::Index { base, .. } => root(base),
        _ => None,
    }
}

impl Linter<'_> {
    fn warn(&mut self, code: &'static str, msg: String, span: Span, help: String, fix: Option<Fix>) {
        let diagnostic = Diagnostic::warning(code, msg, span).help(help);
        self.out.push(Lint { diagnostic, fix });
    }

    fn src(&self, s: Span) -> &str {
        self.text.get(s.start as usize..s.end as usize).unwrap_or("")
    }

    fn item(&mut self, item: &Item) {
        match item {
            Item::Fn(f) => self.function(f),
            Item::Impl(i) => i.methods.iter().for_each(|f| self.function(f)),
            Item::Trait(t) => {
                self.type_name("trait", &t.name, t.name_span);
                for (f, has_body) in t.methods.iter().zip(&t.defaults) {
                    if *has_body {
                        self.function(f);
                    }
                }
            }
            Item::Struct(s) => self.type_name("struct", &s.name, s.name_span),
            Item::Enum(e) => {
                self.type_name("enum", &e.name, e.name_span);
                for v in &e.variants {
                    if user_name(&v.name) && !is_camel(&v.name) {
                        self.warn(
                            "L0004",
                            format!("variant `{}` should be UpperCamelCase", v.name),
                            v.span,
                            "rename the variant, for example `Ready` or `TimedOut`".into(),
                            None,
                        );
                    }
                }
            }
            Item::Depart { body, .. } => self.scoped_block(body, &[]),
            Item::Carriage { .. } | Item::Board { .. } => {}
        }
    }

    fn type_name(&mut self, what: &str, name: &str, span: Span) {
        if user_name(name) && !is_camel(name) {
            self.warn(
                "L0004",
                format!("{what} `{name}` should be UpperCamelCase"),
                span,
                "type names start with a capital letter and contain no underscores".into(),
                None,
            );
        }
    }

    fn function(&mut self, f: &FnDecl) {
        if user_name(&f.name) && !is_snake(&f.name) {
            self.warn(
                "L0003",
                format!("function `{}` should be snake_case", f.name),
                f.name_span,
                format!("rename it to `{}`", to_snake(&f.name)),
                None,
            );
        }
        let params: Vec<_> = f.params.iter().map(|p| (p.name.clone(), p.span)).collect();
        self.scoped_block(&f.body, &params);
    }

    fn scoped_block(&mut self, b: &Block, bound: &[(String, Span)]) {
        self.scopes.push(Vec::new());
        for (name, span) in bound {
            self.bind_quiet(name, *span);
        }
        self.block_inner(b);
        self.pop_scope();
    }

    fn bind_quiet(&mut self, name: &str, span: Span) {
        self.vars.push(Var {
            name: name.to_string(),
            name_span: span,
            let_span: span,
            mutable: true,
            linted: false,
            used: true,
            mutated: true,
        });
        let id = self.vars.len() - 1;
        self.scopes.last_mut().expect("scope").push(id);
    }

    fn lookup(&mut self, name: &str) -> Option<&mut Var> {
        for scope in self.scopes.iter().rev() {
            for &id in scope.iter().rev() {
                if self.vars[id].name == name {
                    return Some(&mut self.vars[id]);
                }
            }
        }
        None
    }

    fn pop_scope(&mut self) {
        let ids = self.scopes.pop().unwrap_or_default();
        for id in ids {
            let v = &self.vars[id];
            if !v.linted {
                continue;
            }
            let (name, name_span, let_span) = (v.name.clone(), v.name_span, v.let_span);
            let (used, mutable, mutated) = (v.used, v.mutable, v.mutated);
            if !used && !name.starts_with('_') {
                let fix = Fix { span: name_span, replacement: format!("_{name}") };
                self.warn(
                    "L0001",
                    format!("variable `{name}` is never used"),
                    name_span,
                    format!("remove it, or rename it to `_{name}` to keep it on purpose"),
                    Some(fix),
                );
            }
            if mutable && !mutated {
                let head = let_span.start as usize..name_span.start as usize;
                // Keep alternate-syntax advice and fixes faithful to the spelling.
                let prefix = self.text.get(head.clone()).unwrap_or("");
                if prefix.starts_with("var") {
                    self.warn(
                        "L0002",
                        format!("variable `{name}` is mutable but never changed"),
                        name_span,
                        "replace `var` with `const`".into(),
                        Some(Fix {
                            span: Span::new(name_span.file, head.start, head.start + 3),
                            replacement: "const".into(),
                        }),
                    );
                } else if !prefix.starts_with("let") {
                    self.warn(
                        "L0002",
                        format!("variable `{name}` is mutable but never changed"),
                        name_span,
                        "use an immutable `let` binding".into(),
                        None,
                    );
                } else {
                    // Remove `mut` and the whitespace after it: `let mut x` → `let x`.
                    let fix = self.text.get(head.clone()).and_then(|h| h.find("mut")).and_then(|at| {
                        let start = head.start + at;
                        let rest = &self.text[start + 3..head.end];
                        let gap = rest.len() - rest.trim_start().len();
                        let ok = gap > 0 && self.text[..start].ends_with(char::is_whitespace);
                        ok.then(|| Fix {
                            span: Span::new(name_span.file, start, start + 3 + gap),
                            replacement: String::new(),
                        })
                    });
                    self.warn(
                        "L0002",
                        format!("variable `{name}` is declared `mut` but never changed"),
                        name_span,
                        "remove `mut`".into(),
                        fix,
                    );
                }
            }
            if user_name(&name) && !is_snake(&name) {
                self.warn(
                    "L0003",
                    format!("variable `{name}` should be snake_case"),
                    name_span,
                    format!("rename it to `{}`", to_snake(&name)),
                    None,
                );
            }
        }
    }

    fn block_inner(&mut self, b: &Block) {
        for s in &b.stmts {
            match s {
                Stmt::Let { binding, name, name_span, mutable, init, span, .. } => {
                    self.expr(init);
                    if *binding == Binding::Exclusive {
                        if let Some(r) = root(init).map(str::to_string) {
                            if let Some(v) = self.lookup(&r) {
                                v.mutated = true;
                            }
                        }
                    }
                    let linted = user_name(name);
                    self.vars.push(Var {
                        name: name.clone(),
                        name_span: *name_span,
                        let_span: *span,
                        mutable: *mutable,
                        linted,
                        used: false,
                        mutated: false,
                    });
                    let id = self.vars.len() - 1;
                    self.scopes.last_mut().expect("scope").push(id);
                }
                Stmt::Expr(e) => self.expr(e),
            }
        }
        if let Some(t) = &b.tail {
            self.expr(t);
        }
    }

    fn pattern(&mut self, p: &Pattern) {
        match &p.kind {
            PatKind::Ident(n) => self.bind_quiet(n, p.span),
            PatKind::Variant { args: Some(args), .. } => args.iter().for_each(|a| self.pattern(a)),
            _ => {}
        }
    }

    fn mark_written(&mut self, target: &Expr) {
        if let Some(r) = root(target).map(str::to_string) {
            if let Some(v) = self.lookup(&r) {
                v.mutated = true;
                v.used = true;
            }
        }
    }

    fn expr(&mut self, e: &Expr) {
        match &e.kind {
            ExprKind::Int(_) | ExprKind::Char(_) | ExprKind::Float(_) | ExprKind::Bool(_) => {}
            ExprKind::Break | ExprKind::Continue | ExprKind::Error => {}
            ExprKind::Str(parts) => {
                for p in parts {
                    if let StrPart::Expr(x) = p {
                        self.expr(x);
                    }
                }
            }
            ExprKind::Ident(n) => {
                if let Some(v) = self.lookup(n) {
                    v.used = true;
                }
            }
            ExprKind::Unary(_, x) | ExprKind::Cast { expr: x, .. } | ExprKind::Field { base: x, .. } => self.expr(x),
            ExprKind::Binary(op, a, b) => {
                self.bool_compare(e, *op, a, b);
                self.expr(a);
                self.expr(b);
            }
            ExprKind::Assign { target, value, .. } => {
                self.expr(value);
                self.mark_written(target);
                self.expr(target);
            }
            ExprKind::Call { callee, args, .. } => {
                // Calling a local function value reads it.
                if let Some(v) = self.lookup(callee) {
                    v.used = true;
                }
                args.iter().for_each(|a| self.expr(a));
            }
            ExprKind::ArrayLit(args) => args.iter().for_each(|a| self.expr(a)),
            ExprKind::MethodCall { receiver, args, .. } => {
                // Methods may take `mut self`; treat every call as a write.
                self.mark_written(receiver);
                self.expr(receiver);
                args.iter().for_each(|a| self.expr(a));
            }
            ExprKind::StructLit { fields, .. } => fields.iter().for_each(|f| self.expr(&f.value)),
            ExprKind::Match { scrutinee, arms } => {
                self.expr(scrutinee);
                for arm in arms {
                    self.scopes.push(Vec::new());
                    self.pattern(&arm.pattern);
                    self.expr(&arm.body);
                    self.pop_scope();
                }
            }
            ExprKind::If { cond, then, else_ } => {
                self.expr(cond);
                self.scoped_block(then, &[]);
                if let Some(x) = else_ {
                    self.expr(x);
                }
            }
            ExprKind::While { cond, body } => {
                self.expr(cond);
                self.scoped_block(body, &[]);
            }
            ExprKind::Loop { body } | ExprKind::Block(body) => self.scoped_block(body, &[]),
            ExprKind::For { name, name_span, iter, body } => {
                match iter {
                    ForIter::Range { start, end, .. } => {
                        self.expr(start);
                        self.expr(end);
                    }
                    ForIter::Array(x) => self.expr(x),
                }
                let bound: Vec<_> = name.iter().map(|n| (n.clone(), *name_span)).collect();
                self.scoped_block(body, &bound);
            }
            ExprKind::ArrayRepeat { value, .. } => self.expr(value),
            ExprKind::Closure { params, body } => {
                self.scopes.push(Vec::new());
                for p in params {
                    self.bind_quiet(&p.name, p.span);
                }
                self.expr(body);
                self.pop_scope();
            }
            ExprKind::Index { base, index } => {
                self.expr(base);
                self.expr(index);
            }
            ExprKind::Return(x) => {
                if let Some(x) = x {
                    self.expr(x);
                }
            }
        }
    }

    /// `x == true` → `x`, `x == false` → `!x` (and the `!=` forms).
    fn bool_compare(&mut self, whole: &Expr, op: BinOp, a: &Expr, b: &Expr) {
        if !matches!(op, BinOp::Eq | BinOp::Ne) {
            return;
        }
        let (other, lit) = match (&a.kind, &b.kind) {
            (_, ExprKind::Bool(v)) => (a, *v),
            (ExprKind::Bool(v), _) => (b, *v),
            _ => return,
        };
        let keep = (op == BinOp::Eq) == lit;
        let simple = matches!(
            other.kind,
            ExprKind::Ident(_) | ExprKind::Call { .. } | ExprKind::MethodCall { .. } | ExprKind::Field { .. }
        );
        let text = self.src(other.span).to_string();
        let full = self.src(whole.span);
        // Only rewrite when the span is exactly `other <op> literal` (or the
        // mirror), so parentheses around either side are never split.
        let exact = full.starts_with(&text) && full.ends_with(if lit { "true" } else { "false" })
            || full.ends_with(&text) && full.starts_with(if lit { "true" } else { "false" });
        let fix = (simple && !text.is_empty() && exact)
            .then(|| Fix { span: whole.span, replacement: if keep { text.clone() } else { format!("!{text}") } });
        let suggestion = if keep { format!("`{text}`") } else { format!("`!{text}`") };
        self.warn(
            "L0005",
            format!("comparison with `{lit}` is redundant"),
            whole.span,
            format!("write {suggestion}"),
            fix,
        );
    }
}

#[cfg(test)]
mod tests;
