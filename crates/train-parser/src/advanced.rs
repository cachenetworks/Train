//! Hygienic lowering into existing checked expressions. Generated names
//! contain @, which cannot occur in a Train identifier.
use super::*;
use std::collections::HashMap;

#[derive(Clone)]
pub(super) struct Closure {
    pub name: String,
    params: Vec<(String, Option<TypeExpr>)>,
    body: Expr,
}
fn block(stmts: Vec<Stmt>, tail: Option<Expr>, span: Span) -> Block {
    Block { stmts, tail: tail.map(Box::new), span, unsafe_reason: None }
}
fn binding(name: String, ty: Option<TypeExpr>, init: Expr, mutable: bool, span: Span) -> Stmt {
    Stmt::Let { binding: Binding::Value, name, name_span: span, ty, init, mutable, span }
}
impl Parser<'_> {
    pub(super) fn advanced_error<V>(&mut self, span: Span, msg: &str) -> PResult<V> {
        self.diags.push(Diagnostic::error("T0084", msg, span));
        Err(Bail)
    }
    fn local(&mut self, name: &str, span: Span) -> Expr {
        self.new_expr(ExprKind::Ident(name.into()), span)
    }
    fn method(&mut self, receiver: Expr, name: &str, args: Vec<Expr>, span: Span) -> Expr {
        self.new_expr(
            ExprKind::MethodCall { receiver: Box::new(receiver), method: name.into(), method_span: span, args },
            span,
        )
    }
    fn arm(&mut self, ty: &str, variant: &str, bind: Option<String>, body: Expr, span: Span) -> Arm {
        let args = bind.map(|s| vec![self.new_pattern(if s == "_" { PatKind::Wild } else { PatKind::Ident(s) }, span)]);
        let path = vec![(ty.into(), span), (variant.into(), span)];
        let pattern = self.new_pattern(PatKind::Variant { path, args }, span);
        Arm { pattern, body, span }
    }
    /// `f(args)` for a function value `f` that has no name:
    /// `{ let @fn = f; @fn(args) }`.
    pub(super) fn call_value(&mut self, f: Expr, args: Vec<Expr>, span: Span) -> Expr {
        let callee_span = f.span;
        let init = binding("@fn".into(), None, f, false, callee_span);
        let call = self.new_expr(ExprKind::Call { callee: "@fn".into(), callee_span, args }, span);
        self.new_expr(ExprKind::Block(block(vec![init], Some(call), span)), span)
    }
    pub(super) fn propagate(&mut self, source: Expr, span: Span) -> Expr {
        let value = self.local("@ok", span);
        let ok = self.arm("Result", "Ok", Some("@ok".into()), value, span);
        let err = self.local("@err", span);
        let result = self.local("Result", span);
        let wrapped = self.method(result, "Err", vec![err], span);
        let ret = self.new_expr(ExprKind::Return(Some(Box::new(wrapped))), span);
        let error = self.arm("Result", "Err", Some("@err".into()), ret, span);
        self.new_expr(ExprKind::Match { scrutinee: Box::new(source), arms: vec![ok, error] }, span)
    }
    pub(super) fn iterator(&mut self, name: Option<String>, source: Expr, body: Block, span: Span) -> Expr {
        let init = binding("@iter".into(), None, source, true, span);
        let it = self.local("@iter", span);
        let next = self.method(it, "next", vec![], span);
        let action = self.new_expr(ExprKind::Block(body), span);
        let some = self.arm("Option", "Some", Some(name.unwrap_or_else(|| "_".into())), action, span);
        let stop = self.new_expr(ExprKind::Break, span);
        let none = self.arm("Option", "None", None, stop, span);
        let step = self.new_expr(ExprKind::Match { scrutinee: Box::new(next), arms: vec![some, none] }, span);
        let run = self.new_expr(ExprKind::Loop { body: block(vec![Stmt::Expr(step)], None, span) }, span);
        self.new_expr(ExprKind::Block(block(vec![init], Some(run), span)), span)
    }

    pub(super) fn closure(&mut self, name: String, span: Span) -> PResult<StmtOrTail> {
        let mut params = vec![];
        let mut names = HashMap::new();
        let prefix = format!("@closure{}.", span.start);
        if !self.eat(&T::OrOr) {
            self.expect(&T::Pipe, "to start closure parameters")?;
            loop {
                let (param, at) = self.ident("as a closure parameter")?;
                let ty = if self.eat(&T::Colon) { Some(self.type_expr()?) } else { None };
                let unique = format!("{prefix}{param}");
                if names.insert(param, unique.clone()).is_some() {
                    return self.advanced_error(at, "duplicate closure parameter");
                }
                params.push((unique, ty));
                if !self.eat(&T::Comma) {
                    break;
                }
            }
            self.expect(&T::Pipe, "to end closure parameters")?;
        }
        let mut body = self.expr()?;
        let mut captures = vec![];
        self.capture(&mut body, &prefix, &mut names, &mut captures, 0)?;
        self.expect(&T::Semi, "after a closure")?;
        self.closures.push(Closure { name, params, body });
        Ok(StmtOrTail::Many(captures))
    }
    fn capture(
        &mut self,
        e: &mut Expr,
        prefix: &str,
        names: &mut HashMap<String, String>,
        captures: &mut Vec<Stmt>,
        depth: u32,
    ) -> PResult<()> {
        if depth > MAX_DEPTH {
            return self.advanced_error(e.span, "closure expression too deep");
        }
        let mut visit = |child: &mut Expr| self.capture(child, prefix, names, captures, depth + 1);
        match &mut e.kind {
            ExprKind::Ident(n) => {
                if !names.contains_key(n) {
                    let unique = format!("{prefix}{n}");
                    let value = self.local(n, e.span);
                    captures.push(binding(unique.clone(), None, value, false, e.span));
                    names.insert(n.clone(), unique);
                }
                *n = names[n].clone();
            }
            ExprKind::Unary(_, x) | ExprKind::Cast { expr: x, .. } | ExprKind::Field { base: x, .. } => visit(x)?,
            ExprKind::Binary(_, a, b) | ExprKind::Index { base: a, index: b } => {
                visit(a)?;
                visit(b)?;
            }
            ExprKind::Call { args, .. } | ExprKind::ArrayLit(args) => {
                for a in args {
                    visit(a)?;
                }
            }
            ExprKind::MethodCall { receiver, args, .. } => {
                visit(receiver)?;
                for a in args {
                    visit(a)?;
                }
            }
            ExprKind::Str(parts) => {
                for p in parts {
                    if let StrPart::Expr(x) = p {
                        visit(x)?;
                    }
                }
            }
            ExprKind::Int(_) | ExprKind::Char(_) | ExprKind::Float(_) | ExprKind::Bool(_) => {}
            _ => return self.advanced_error(e.span, "closure bodies must be value expressions without control flow"),
        }
        Ok(())
    }
    pub(super) fn invoke(&mut self, index: usize, args: Vec<Expr>, span: Span) -> PResult<Expr> {
        let closure = &self.closures[index];
        if args.len() != closure.params.len() {
            return self.advanced_error(span, "wrong number of closure arguments");
        }
        let stmts =
            closure.params.iter().cloned().zip(args).map(|((n, t), arg)| binding(n, t, arg, false, span)).collect();
        let mut body = closure.body.clone();
        renumber_expr(&mut body, &mut self.next_id);
        Ok(self.new_expr(ExprKind::Block(block(stmts, Some(body), span)), span))
    }
}

impl Parser<'_> {
    pub(super) fn signal(&mut self) -> PResult<Option<Item>> {
        let start = self.bump().span;
        let (name, name_span) = self.ident("as a signal name")?;
        self.expect(&T::Colon, "after the signal name")?;
        let ty = self.type_expr()?;
        let end = self.expect(&T::Semi, "after a signal declaration")?;
        let span = start.to(end);
        Ok(Some(Item::Fn(FnDecl {
            kind: FunctionKind::Signal,
            public: false,
            exported: false,
            variadic: false,
            unsafe_fn: false,
            name,
            name_span,
            generics: vec![],
            bounds: vec![],
            receiver: None,
            params: vec![],
            ret: Some(ty),
            body: block(vec![], None, span),
            span,
        })))
    }
    pub(super) fn internal_call(&mut self, callee: String, args: Vec<Expr>, span: Span) -> Expr {
        self.new_expr(ExprKind::Call { callee, callee_span: span, args }, span)
    }
    fn job(&mut self) -> PResult<(String, Vec<Expr>)> {
        let (name, _) = self.ident("as an async function name")?;
        Ok((name, self.args()?))
    }
    /// A closure literal in value position: `|a: i64, b| body`.
    pub(super) fn closure_value(&mut self) -> PResult<Expr> {
        let start = self.span();
        let mut params = Vec::new();
        if !self.eat(&T::OrOr) {
            self.expect(&T::Pipe, "to start closure parameters")?;
            while !self.at(&T::Pipe) {
                let (name, span) = self.ident("as a closure parameter")?;
                if params.iter().any(|p: &ClosureParam| p.name == name) {
                    return self.advanced_error(span, "duplicate closure parameter");
                }
                let ty = if self.eat(&T::Colon) { Some(self.type_expr()?) } else { None };
                params.push(ClosureParam { name, ty, span });
                if !self.eat(&T::Comma) {
                    break;
                }
            }
            self.expect(&T::Pipe, "to end closure parameters")?;
        }
        let body = self.expr()?;
        let span = start.to(body.span);
        Ok(self.new_expr(ExprKind::Closure { params, body: Box::new(body) }, span))
    }
    pub(super) fn at_spawn(&self) -> bool {
        matches!(self.peek(), T::Ident(n) if n == "spawn")
            && matches!(self.peek_at(1), T::Ident(_))
            && matches!(self.peek_at(2), T::LParen)
    }
    /// `let handle = spawn worker(args);` starts a worker and keeps its handle.
    pub(super) fn spawn(&mut self, handle: String, handle_span: Span, start: Span) -> PResult<StmtOrTail> {
        self.bump();
        let (worker, args) = self.job()?;
        self.expect(&T::Semi, "after `spawn`")?;
        let span = start.to(self.prev_span());
        let launch = self.internal_call(format!("@start_{worker}"), args, span);
        self.tasks.push((handle.clone(), worker));
        // The handle keeps its own span, so a lint on it (L0001) points at
        // the name and its fix renames only the name.
        let mut stmt = binding(handle, None, launch, false, span);
        if let Stmt::Let { name_span, .. } = &mut stmt {
            *name_span = handle_span;
        }
        Ok(StmtOrTail::Stmt(stmt))
    }
    fn task_of(&mut self, handle: &str, at: Span) -> PResult<String> {
        match self.tasks.iter().rev().find(|(h, _)| h == handle) {
            Some((_, worker)) => Ok(worker.clone()),
            None => self.advanced_error(at, "not a task handle from `spawn`"),
        }
    }
    /// `cancel handle;` requests cooperative cancellation and waits.
    pub(super) fn cancel(&mut self) -> PResult<StmtOrTail> {
        let start = self.bump().span;
        let (handle, at) = self.ident("as the task to cancel")?;
        let worker = self.task_of(&handle, at)?;
        self.expect(&T::Semi, "after `cancel`")?;
        let span = start.to(self.prev_span());
        let task = self.local(&handle, at);
        Ok(StmtOrTail::Stmt(Stmt::Expr(self.internal_call(format!("@cancel_{worker}"), vec![task], span))))
    }
    pub(super) fn await_job(&mut self) -> PResult<Expr> {
        let start = self.bump().span;
        // `await handle` joins a spawned task; `await worker(args)` runs one.
        if matches!(self.peek(), T::Ident(_)) && !matches!(self.peek_at(1), T::LParen) {
            let (handle, at) = self.ident("as the task to await")?;
            let worker = self.task_of(&handle, at)?;
            let task = self.local(&handle, at);
            return Ok(self.internal_call(format!("@join_{worker}"), vec![task], start.to(at)));
        }
        let (name, args) = self.job()?;
        let span = start.to(self.prev_span());
        let handle = self.internal_call(format!("@start_{name}"), args, span);
        Ok(self.internal_call(format!("@join_{name}"), vec![handle], span))
    }
    // Evaluate every argument before the first spawn. No user control flow
    // occurs between spawning the workers and joining every handle exactly once.
    pub(super) fn track(&mut self) -> PResult<StmtOrTail> {
        let start = self.bump().span;
        self.expect(&T::LBrace, "after track")?;
        let mut inputs = vec![];
        let mut starts = vec![];
        let mut joins = vec![];
        while !self.at(&T::RBrace) {
            let begin = self.expect(&T::Keyword(Kw::Let), "to bind a task result")?;
            let (result, at) = self.ident("as the task result")?;
            if self.closures.iter().any(|c| c.name == result) {
                return self.advanced_error(at, "cannot shadow an active closure");
            }
            self.expect(&T::Eq, "after the task result")?;
            let (name, args) = self.job()?;
            let end = self.expect(&T::Semi, "after a task")?;
            let span = begin.to(end);
            let handle = format!("@handle{}", begin.start);
            let mut values = vec![];
            for (i, arg) in args.into_iter().enumerate() {
                // The checker supplies the worker parameter's expected type for
                // this private binding, preserving contextual literal inference.
                let input = format!("@input:{name}:{i}:{}", begin.start);
                inputs.push(binding(input.clone(), None, arg, false, span));
                values.push(self.local(&input, span));
            }
            let launch = self.internal_call(format!("@start_{name}"), values, span);
            starts.push(binding(handle.clone(), None, launch, false, span));
            let task = self.local(&handle, span);
            let join = self.internal_call(format!("@join_{name}"), vec![task], span);
            // The result keeps its own name span (as a `spawn` handle does),
            // so a lint on it points at the name and its fix renames only it.
            let mut bound = binding(result, None, join, false, span);
            if let Stmt::Let { name_span, .. } = &mut bound {
                *name_span = at;
            }
            joins.push(bound);
        }
        self.bump();
        if starts.is_empty() {
            return self.advanced_error(start, "a track group requires at least one worker");
        }
        inputs.extend(starts);
        inputs.extend(joins);
        Ok(StmtOrTail::Many(inputs))
    }
}
