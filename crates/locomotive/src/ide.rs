//! Queries for editor tooling: hover types, definitions and outlines.
//!
//! Type names are rendered through thread-local tables filled by the type
//! checker, so call these on the thread that produced the [`Checked`].
use train_ast::{Block, Expr, ExprKind, ForIter, Item, Module, Stmt, StrPart};
use train_diagnostics::{FileId, Span};
use train_types::Resolved;

use crate::Checked;

/// An outline entry.
pub struct Symbol {
    pub name: String,
    /// `function`, `struct`, `enum`, `trait`, `method` or `depart`.
    pub kind: &'static str,
    pub span: Span,
    pub name_span: Span,
}

fn covers(s: Span, file: FileId, offset: u32) -> bool {
    s.file == file && s.start <= offset && offset <= s.end
}

fn walk_block<'a>(b: &'a Block, f: &mut dyn FnMut(&'a Expr)) {
    for s in &b.stmts {
        match s {
            Stmt::Let { init, .. } => walk(init, f),
            Stmt::Expr(x) => walk(x, f),
        }
    }
    if let Some(t) = &b.tail {
        walk(t, f);
    }
}

/// Calls `f` on `e` and every expression nested in it, outermost first.
fn walk<'a>(e: &'a Expr, f: &mut dyn FnMut(&'a Expr)) {
    f(e);
    let block = walk_block;
    match &e.kind {
        ExprKind::Str(parts) => {
            for p in parts {
                if let StrPart::Expr(x) = p {
                    walk(x, f);
                }
            }
        }
        ExprKind::Unary(_, x) | ExprKind::Cast { expr: x, .. } | ExprKind::Field { base: x, .. } => walk(x, f),
        ExprKind::ArrayRepeat { value: x, .. } => walk(x, f),
        ExprKind::Binary(_, a, b) | ExprKind::Index { base: a, index: b } => {
            walk(a, f);
            walk(b, f);
        }
        ExprKind::Assign { target, value, .. } => {
            walk(target, f);
            walk(value, f);
        }
        ExprKind::Call { args, .. } | ExprKind::ArrayLit(args) => args.iter().for_each(|a| walk(a, f)),
        ExprKind::MethodCall { receiver, args, .. } => {
            walk(receiver, f);
            args.iter().for_each(|a| walk(a, f));
        }
        ExprKind::StructLit { fields, .. } => fields.iter().for_each(|x| walk(&x.value, f)),
        ExprKind::Match { scrutinee, arms } => {
            walk(scrutinee, f);
            arms.iter().for_each(|a| walk(&a.body, f));
        }
        ExprKind::If { cond, then, else_ } => {
            walk(cond, f);
            block(then, f);
            if let Some(x) = else_ {
                walk(x, f);
            }
        }
        ExprKind::While { cond, body } => {
            walk(cond, f);
            block(body, f);
        }
        ExprKind::Loop { body } | ExprKind::Block(body) => block(body, f),
        ExprKind::For { iter, body, .. } => {
            match iter {
                ForIter::Range { start, end, .. } => {
                    walk(start, f);
                    walk(end, f);
                }
                ForIter::Array(x) => walk(x, f),
            }
            block(body, f);
        }
        ExprKind::Return(Some(x)) | ExprKind::Closure { body: x, .. } => walk(x, f),
        _ => {}
    }
}

fn bodies(m: &Module) -> Vec<&Block> {
    let mut out = Vec::new();
    for item in &m.items {
        match item {
            Item::Fn(f) => out.push(&f.body),
            Item::Impl(i) => out.extend(i.methods.iter().map(|f| &f.body)),
            Item::Trait(t) => out.extend(t.methods.iter().map(|f| &f.body)),
            Item::Depart { body, .. } => out.push(body),
            _ => {}
        }
    }
    out
}

/// How much an expression is passed over when another one has the same span:
/// a `track` group lowers each task to an argument binding, a launch and a
/// join that all carry the task's span. The join (the task's result) is what
/// the source says; the launch (`@start_w`, the handle) and the generated
/// locals (`@input..`, `@handle..`) only answer when nothing else does.
fn rank(e: &Expr) -> u8 {
    match &e.kind {
        ExprKind::Ident(n) if n.starts_with('@') => 2,
        ExprKind::Call { callee, .. } if callee.starts_with("@start_") => 1,
        _ => 0,
    }
}

/// The innermost expression of `all` at `offset`: the shortest span, then the
/// lowest [`rank`], then the outermost.
fn innermost<'a>(all: &[&'a Expr], file: FileId, offset: u32) -> Option<&'a Expr> {
    all.iter().copied().filter(|e| covers(e.span, file, offset)).min_by_key(|e| (e.span.end - e.span.start, rank(e)))
}

/// Every expression in `file`, outermost first within each body.
fn exprs(checked: &Checked, file: FileId) -> Vec<&Expr> {
    let mut out = Vec::new();
    for m in checked.modules().iter().filter(|m| m.file == file) {
        for b in bodies(m) {
            walk_block(b, &mut |e| out.push(e));
        }
    }
    out
}

impl Checked {
    /// The innermost expression at `offset` and its type.
    pub fn type_at(&self, file: FileId, offset: u32) -> Option<(Span, String)> {
        let info = &self.program.as_ref()?.1;
        innermost(&exprs(self, file), file, offset)
            .and_then(|e| Some((e.span, info.expr_types.get(e.id.0 as usize).copied().flatten()?.to_string())))
    }

    /// Where the function, method or local variable used at `offset` is
    /// declared.
    pub fn definition_at(&self, file: FileId, offset: u32) -> Option<Span> {
        let (modules, info) = self.program.as_ref()?;
        let all = exprs(self, file);
        let e = innermost(&all, file, offset)?;
        match &e.kind {
            ExprKind::Ident(_) => {
                let local = info.ident_locals.get(&e.id)?;
                // A `let` records its local under the initialiser's id.
                let lets = modules.iter().filter(|m| m.file == file).flat_map(bodies);
                let mut found = None;
                for b in lets {
                    let mut stack = vec![b];
                    while let Some(b) = stack.pop() {
                        for s in &b.stmts {
                            if let Stmt::Let { init, name_span, .. } = s {
                                // A scoped alias (`let a = &x;`) records `x`'s local too: the
                                // first `let` is the declaration.
                                if found.is_none() && info.let_locals.get(&init.id) == Some(local) {
                                    found = Some(*name_span);
                                }
                            }
                        }
                        // Nested blocks, also those of the block's tail (a loop or
                        // `if` that ends a body holds `let`s too).
                        let nested = b.stmts.iter().map(|s| match s {
                            Stmt::Let { init, .. } => init,
                            Stmt::Expr(x) => x,
                        });
                        for x in nested.chain(b.tail.as_deref()) {
                            walk(x, &mut |e| match &e.kind {
                                ExprKind::If { then, .. } => stack.push(then),
                                ExprKind::While { body, .. }
                                | ExprKind::Loop { body }
                                | ExprKind::Block(body)
                                | ExprKind::For { body, .. } => stack.push(body),
                                _ => {}
                            });
                        }
                    }
                }
                found
            }
            ExprKind::Call { .. } | ExprKind::MethodCall { .. } => {
                let key = match info.resolved.get(&e.id)? {
                    Resolved::Fn(k) | Resolved::Method(k, _) => k,
                    _ => return None,
                };
                // A call of a generic function resolves to its instance, `key<args>`:
                // the declaration is the generic one.
                let key = &key.split('<').next().unwrap_or(key).to_string();
                self.fn_spans().into_iter().find(|(k, _)| k == key).map(|(_, s)| s)
            }
            _ => None,
        }
    }

    /// `(qualified key, name span)` for every declared function and method.
    fn fn_spans(&self) -> Vec<(String, Span)> {
        let mut out = Vec::new();
        for m in self.modules() {
            for item in &m.items {
                match item {
                    Item::Fn(f) => out.push((format!("{}.{}", m.name, f.name), f.name_span)),
                    Item::Impl(i) => {
                        for f in &i.methods {
                            out.push((format!("{}.{}.{}", m.name, i.ty.name, f.name), f.name_span));
                        }
                    }
                    _ => {}
                }
            }
        }
        out
    }

    /// Top-level declarations of `file`, in source order.
    pub fn symbols(&self, file: FileId) -> Vec<Symbol> {
        let mut out = Vec::new();
        for m in self.modules().iter().filter(|m| m.file == file) {
            for item in &m.items {
                let (name, kind, span, name_span) = match item {
                    Item::Fn(f) => (f.name.clone(), "function", f.span, f.name_span),
                    Item::Struct(s) => (s.name.clone(), "struct", s.span, s.name_span),
                    Item::Enum(e) => (e.name.clone(), "enum", e.span, e.name_span),
                    Item::Trait(t) => (t.name.clone(), "trait", t.span, t.name_span),
                    Item::Impl(i) => {
                        for f in &i.methods {
                            let name = format!("{}.{}", i.ty.name, f.name);
                            out.push(Symbol { name, kind: "method", span: f.span, name_span: f.name_span });
                        }
                        continue;
                    }
                    Item::Depart { span, .. } => ("depart".into(), "depart", *span, *span),
                    _ => continue,
                };
                out.push(Symbol { name, kind, span, name_span });
            }
        }
        out
    }
}

#[cfg(test)]
mod tests {
    use std::path::Path;

    fn check(src: &str) -> crate::Checked {
        let c = crate::check_source(Path::new("ide.train"), src.to_string());
        assert_eq!(c.error_count(), 0);
        c
    }

    #[test]
    fn hover_reports_innermost_type() {
        let src = "fn half(x: f64) -> f64 { x / 2.0 }\ndepart { let n: u8 = 3; say(half(1.5) + 1.0); say(n); }";
        let c = check(src);
        let file = train_diagnostics::FileId(0);
        let at = |s: &str| src.find(s).unwrap() as u32;
        assert_eq!(c.type_at(file, at("half(1.5)")).unwrap().1, "f64");
        assert_eq!(c.type_at(file, at("n); }")).unwrap().1, "u8");
    }

    #[test]
    fn definitions_of_functions_and_locals() {
        let src = "fn twice(x: i64) -> i64 { x * 2 }\ndepart { let total = twice(4); say(total); }";
        let c = check(src);
        let file = train_diagnostics::FileId(0);
        let def = c.definition_at(file, src.find("twice(4)").unwrap() as u32).unwrap();
        assert_eq!(&src[def.start as usize..def.end as usize], "twice");
        assert_eq!(def.start as usize, src.find("twice").unwrap());
        let def = c.definition_at(file, src.rfind("total").unwrap() as u32).unwrap();
        assert_eq!(def.start as usize, src.find("total").unwrap());
    }

    #[test]
    fn definitions_of_generic_calls() {
        let src = "fn id<T>(a: T) -> T { a }\nstruct W<T> { v: T }\nimpl<T> W<T> { fn get(self) -> T { self.v } }\ndepart { let x = id(3); let w = W { v: 2 }; say(x + w.get()); }";
        let c = check(src);
        let file = train_diagnostics::FileId(0);
        let def = c.definition_at(file, src.find("id(3)").unwrap() as u32).unwrap();
        assert_eq!(&src[def.start as usize..def.end as usize], "id");
        assert_eq!(def.start as usize, src.find("id").unwrap());
        let def = c.definition_at(file, src.find("get()").unwrap() as u32).unwrap();
        assert_eq!(&src[def.start as usize..def.end as usize], "get");
    }

    #[test]
    fn definition_of_an_aliased_local_is_its_declaration() {
        let src = "depart { let mut n = 1; { let a = &n; let b = &n; assert(a == b); } n = 2; }";
        let c = check(src);
        let file = train_diagnostics::FileId(0);
        let def = c.definition_at(file, src.find("&n").unwrap() as u32 + 1).unwrap();
        assert_eq!(def.start as usize, src.find("n =").unwrap());
    }

    #[test]
    fn hover_in_a_track_group_is_the_task_result() {
        let src = "async fn half(x: f64) -> f64 { x / 2.0 }\ndepart { track { let h = half(1.5); } say(h); }";
        let c = check(src);
        let file = train_diagnostics::FileId(0);
        let (span, ty) = c.type_at(file, src.find("half(1.5)").unwrap() as u32).unwrap();
        assert_eq!(ty, "f64");
        assert_eq!(&src[span.start as usize..span.end as usize], "let h = half(1.5);");
    }

    #[test]
    fn definition_of_a_local_declared_in_a_trailing_loop() {
        let src = "async fn sq(n: i64) -> i64 { n * n }\nfn f(n: i64) -> i64 { match n { 1 => { let v = n + 1; v }, _ => 0 } }\ndepart { say(f(1)); for i in 0..2 { let t = spawn sq(i); say(await t); } }";
        let c = check(src);
        let file = train_diagnostics::FileId(0);
        let def = c.definition_at(file, src.find("await t").unwrap() as u32 + 6).unwrap();
        assert_eq!(def.start as usize, src.find("t = spawn").unwrap());
        let def = c.definition_at(file, src.find("v }").unwrap() as u32).unwrap();
        assert_eq!(def.start as usize, src.find("v = n").unwrap());
    }

    #[test]
    fn outline() {
        let c = check("struct P { x: i64 }\nimpl P { fn get(self) -> i64 { self.x } }\nfn f() {}\ndepart { f(); }");
        let names: Vec<_> = c.symbols(train_diagnostics::FileId(0)).into_iter().map(|s| (s.kind, s.name)).collect();
        assert_eq!(
            names,
            [("struct", "P".into()), ("method", "P.get".into()), ("function", "f".into()), ("depart", "depart".into())]
        );
    }
}
