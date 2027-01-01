//! Lowering from the type-checked AST to TIR.

use std::collections::HashMap;

use train_ast::{
    BinOp, Block as AstBlock, Expr, ExprKind, FnDecl, ForIter, Item, Module, PatKind, Pattern, Receiver, Stmt, StrPart,
    UnOp,
};
use train_diagnostics::Span;
use train_types::{qualified, Builtin, BuiltinOp, LocalId, RawOp, Resolved, Ty, TypeInfo};

use crate::*;

/// Turns a span into `(path, line, column)` for `assert` messages.
pub type LocateFn<'a> = &'a dyn Fn(Span) -> (String, u32, u32);

/// Every concrete function body: free functions and methods that are not
/// generic, the checker's instances, and `depart`.
fn user_fns<'a>(modules: &'a [Module], info: &'a TypeInfo) -> Vec<(String, String, &'a FnDecl)> {
    let mut out = Vec::new();
    for m in modules {
        for item in &m.items {
            match item {
                Item::Fn(f)
                    if f.generics.is_empty()
                        && matches!(f.kind, train_ast::FunctionKind::Train | train_ast::FunctionKind::Async) =>
                {
                    out.push((qualified(&m.name, &f.name), format!("train_{}__{}", m.name, f.name), f))
                }
                // Built-in types' trait methods and trait default methods are
                // in `info.instances`.
                Item::Impl(b)
                    if b.generics.is_empty() && !(b.ty.module.is_none() && Ty::from_name(&b.ty.name).is_some()) =>
                {
                    for f in b.methods.iter().filter(|f| f.generics.is_empty()) {
                        out.push((
                            qualified(&m.name, &format!("{}.{}", b.ty.name, f.name)),
                            format!("train_{}__{}__{}", m.name, b.ty.name, f.name),
                            f,
                        ));
                    }
                }
                _ => {}
            }
        }
    }
    out.extend(info.instances.iter().map(|i| (i.key.clone(), i.symbol.clone(), &i.decl)));
    out
}

/// Build TIR for a checked program.
pub fn build_program(modules: &[Module], info: &TypeInfo, locate: LocateFn) -> Program {
    let mut program = Program::default();
    for (key, symbol, f) in user_fns(modules, info) {
        if !info.fns.contains_key(&key) {
            continue;
        }
        program.bodies.extend(Builder::new(info, locate, key, symbol, false, f.span).function(f));
    }
    for m in modules {
        for item in &m.items {
            if let Item::Depart { body, span } = item {
                let b = Builder::new(info, locate, "depart".into(), "main".into(), true, *span);
                program.bodies.extend(b.main(body));
            }
        }
    }
    // A named function used as a value in several places has one thunk.
    let mut seen = std::collections::HashSet::new();
    program.bodies.retain(|b| seen.insert(b.key.clone()));
    program
}

struct Builder<'a> {
    info: &'a TypeInfo,
    locate: LocateFn<'a>,
    body: Body,
    cur: BlockId,
    /// Checker locals to TIR locals.
    map: HashMap<LocalId, Local>,
    /// (continue target, break target) per enclosing loop.
    loops: Vec<(BlockId, BlockId)>,
    /// Closure and function-value thunk bodies created while building.
    extra: Vec<Body>,
}

impl<'a> Builder<'a> {
    fn new(info: &'a TypeInfo, locate: LocateFn<'a>, key: String, symbol: String, is_main: bool, span: Span) -> Self {
        let body = Body {
            key,
            symbol,
            locals: Vec::new(),
            arg_count: 0,
            blocks: vec![Block { stmts: Vec::new(), term: Terminator::Unreachable }],
            is_main,
            writeback: false,
            span,
        };
        Builder { info, locate, body, cur: BlockId(0), map: HashMap::new(), loops: Vec::new(), extra: Vec::new() }
    }

    /// The finished body followed by the bodies it created.
    fn finish(mut self) -> Vec<Body> {
        let mut out = vec![self.body];
        out.append(&mut self.extra);
        out
    }

    /// Body of a closure literal: `_1` is the environment, then the
    /// parameters; captures are loaded from the environment on entry.
    fn closure_body(&mut self, c: &train_types::ClosureInfo, body: &Expr, span: Span) {
        let symbol = format!("train_closure_{}", c.key.replace(['.', '@'], "_"));
        let mut b = Builder::new(self.info, self.locate, c.key.clone(), symbol, false, span);
        b.new_local(c.ret, None);
        b.new_local(Ty::I64, Some("env".into()));
        b.body.arg_count = 1;
        for &p in &c.params {
            b.local_for(p, None);
            b.body.arg_count += 1;
        }
        let mut leaf = 0u64;
        for &cap in &c.captures {
            let l = b.local_for(cap, None);
            let ty = b.body.local_ty(l);
            b.assign(Place::local(l), Rvalue::Capture(leaf as u32), span);
            leaf += self.info.leaf_count(ty);
        }
        let v = b.expr(body);
        if c.ret != Ty::Unit {
            b.assign(Place::local(Local(0)), Rvalue::Use(v), span);
        }
        b.terminate(Terminator::Return);
        self.extra.extend(b.finish());
    }

    /// Thunk `@fnref.<key>`: a function value that ignores its environment
    /// and calls the named function.
    fn fn_thunk(&mut self, key: &str, span: Span) -> String {
        let thunk = format!("@fnref.{key}");
        let sig = self.info.fns[&thunk].clone();
        let symbol = format!("train_fnref_{}", key.replace(['.', '@'], "_"));
        let mut b = Builder::new(self.info, self.locate, thunk.clone(), symbol, false, span);
        b.new_local(sig.ret, None);
        let args: Vec<Operand> =
            sig.params.iter().map(|&t| Operand::Copy(Place::local(b.new_local(t, None)))).skip(1).collect();
        b.body.arg_count = sig.params.len();
        let v = b.call(key.to_string(), args, None, span);
        if sig.ret != Ty::Unit {
            b.assign(Place::local(Local(0)), Rvalue::Use(v), span);
        }
        b.terminate(Terminator::Return);
        self.extra.extend(b.finish());
        thunk
    }

    fn function(mut self, f: &FnDecl) -> Vec<Body> {
        let sig = self.info.fns[&self.body.key].clone();
        self.new_local(sig.ret, None);
        for &id in &self.info.param_locals[&self.body.key] {
            self.local_for(id, None);
            self.body.arg_count += 1;
        }
        for (i, p) in f.params.iter().enumerate() {
            let at = i + 1 + usize::from(sig.receiver.is_some());
            self.body.locals[at].name = Some(p.name.clone());
        }
        if sig.receiver.is_some() {
            self.body.locals[1].name = Some("self".into());
        }
        self.body.writeback = matches!(sig.receiver, Some((Receiver::RefMut, _)));
        let v = self.block(&f.body);
        if sig.ret != Ty::Unit {
            self.assign(Place::local(Local(0)), Rvalue::Use(v), f.body.span);
        }
        self.terminate(Terminator::Return);
        self.finish()
    }

    fn main(mut self, body: &AstBlock) -> Vec<Body> {
        self.new_local(Ty::Unit, None);
        self.block(body);
        self.terminate(Terminator::Return);
        self.finish()
    }

    // ---- helpers ---------------------------------------------------------

    fn new_local(&mut self, ty: Ty, name: Option<String>) -> Local {
        self.body.locals.push(LocalDecl { ty, name });
        Local(self.body.locals.len() as u32 - 1)
    }

    fn temp(&mut self, ty: Ty) -> Local {
        self.new_local(ty, None)
    }

    fn local_for(&mut self, id: LocalId, name: Option<String>) -> Local {
        if let Some(&l) = self.map.get(&id) {
            return l;
        }
        let l = self.new_local(self.info.local_types[id.0 as usize], name);
        self.map.insert(id, l);
        l
    }

    fn new_block(&mut self) -> BlockId {
        self.body.blocks.push(Block { stmts: Vec::new(), term: Terminator::Unreachable });
        BlockId(self.body.blocks.len() as u32 - 1)
    }

    fn switch_to(&mut self, b: BlockId) {
        self.cur = b;
    }

    fn push(&mut self, kind: StmtKind, span: Span) {
        self.body.blocks[self.cur.0 as usize].stmts.push(Statement { kind, span });
    }

    fn assign(&mut self, p: Place, rv: Rvalue, span: Span) {
        self.push(StmtKind::Assign(p, rv), span);
    }

    fn terminate(&mut self, t: Terminator) {
        self.body.blocks[self.cur.0 as usize].term = t;
    }

    /// End the current block with `t` and continue in a fresh block, which
    /// is unreachable if `t` never falls through.
    fn terminate_and_continue(&mut self, t: Terminator) -> BlockId {
        self.terminate(t);
        let b = self.new_block();
        self.switch_to(b);
        b
    }

    /// Evaluate `rv` into a new temporary of type `ty`.
    fn eval_temp(&mut self, ty: Ty, rv: Rvalue, span: Span) -> Operand {
        let t = self.temp(ty);
        self.assign(Place::local(t), rv, span);
        Operand::Copy(Place::local(t))
    }

    /// A place holding `op`, copying constants into a temporary.
    fn operand_place(&mut self, op: Operand, ty: Ty, span: Span) -> Place {
        match op {
            Operand::Copy(p) => p,
            c => {
                let t = self.temp(ty);
                self.assign(Place::local(t), Rvalue::Use(c), span);
                Place::local(t)
            }
        }
    }

    fn ty(&self, e: &Expr) -> Ty {
        self.info.ty(e)
    }

    // ---- blocks and expressions ----------------------------------------

    fn block(&mut self, b: &AstBlock) -> Operand {
        let mut declared = Vec::new();
        for s in &b.stmts {
            match s {
                Stmt::Let { name, init, binding, .. } => {
                    use train_ast::Binding;
                    let v = self.expr(init);
                    if matches!(binding, Binding::Shared | Binding::Exclusive) {
                        continue;
                    }
                    let l = self.local_for(self.info.let_locals[&init.id], Some(name.clone()));
                    self.push(StmtKind::StorageLive(l), init.span);
                    self.assign(Place::local(l), Rvalue::Use(v), init.span);
                    if *binding == Binding::Move {
                        let source = self.local_for(self.info.ident_locals[&init.id], None);
                        self.push(StmtKind::Moved(source), init.span);
                    }
                    declared.push(l);
                }
                Stmt::Expr(e) => {
                    self.expr(e);
                }
            }
        }
        let mut v = match &b.tail {
            Some(t) => self.expr(t),
            None => Operand::Const(Const::Unit),
        };
        if !declared.is_empty() {
            // The value must outlive the block's locals.
            if let Operand::Copy(p) = &v {
                let ty = self.body.place_ty(self.info, p);
                v = self.eval_temp(ty, Rvalue::Use(v.clone()), b.span);
            }
            for l in declared.into_iter().rev() {
                self.push(StmtKind::StorageDead(l), b.span);
            }
        }
        v
    }

    fn expr(&mut self, e: &Expr) -> Operand {
        let v = self.expr_kind(e);
        if self.info.explicit_moves && self.is_place(e) {
            if let Operand::Copy(ref p) = v {
                self.push(StmtKind::Read(p.local), e.span);
                // Freeze the value before later arguments can move its owner.
                return self.eval_temp(self.ty(e), Rvalue::Use(v), e.span);
            }
        }
        if self.ty(e) == Ty::Never {
            Operand::Const(Const::Undef)
        } else {
            v
        }
    }

    /// Evaluate `es` left to right. A place that one of them reads and a later
    /// one writes is copied where it was read. Only then: a copy marks its
    /// buffers as shared, and the next change to them would clone them.
    fn exprs<'e>(&mut self, es: impl IntoIterator<Item = &'e Expr>) -> Vec<Operand> {
        let mut read = Vec::new();
        for e in es {
            let v = self.expr(e);
            let at = self.cur.0 as usize;
            read.push((v, e.span, at, self.body.blocks[at].stmts.len(), self.body.blocks.len()));
        }
        // From the last, so that no recorded position moves.
        for i in (0..read.len().saturating_sub(1)).rev() {
            let (v, span, block, stmt, blocks) = read[i].clone();
            let Operand::Copy(p) = &v else { continue };
            if self.written_since(p, block, stmt, blocks) {
                let t = Place::local(self.temp(self.body.place_ty(self.info, p)));
                let copy = StmtKind::Assign(t.clone(), Rvalue::Use(v));
                self.body.blocks[block].stmts.insert(stmt, Statement { kind: copy, span });
                read[i].0 = Operand::Copy(t);
            }
        }
        read.into_iter().map(|x| x.0).collect()
    }

    /// Does anything built since write a local that `p` reads: statements of
    /// `block` from `stmt` on, its terminator, or a block from `blocks` on?
    fn written_since(&self, p: &Place, block: usize, stmt: usize, blocks: usize) -> bool {
        let reads = |l: Local| l == p.local || p.proj.iter().any(|x| matches!(x, Proj::Index(i) if *i == l));
        let writes = |s: &Statement| match &s.kind {
            StmtKind::Assign(to, _) => reads(to.local),
            StmtKind::MutIntrinsic { place, dest, .. } => {
                reads(place.local) || dest.as_ref().is_some_and(|d| reads(d.local))
            }
            _ => false,
        };
        let ends = |t: &Terminator| match t {
            Terminator::Call { dest, writeback, .. } => {
                reads(dest.local) || writeback.as_ref().is_some_and(|w| reads(w.local))
            }
            _ => false,
        };
        let first = &self.body.blocks[block];
        first.stmts[stmt..].iter().any(writes)
            || ends(&first.term)
            || self.body.blocks[blocks..].iter().any(|b| b.stmts.iter().any(writes) || ends(&b.term))
    }

    /// Is `e` a place rooted at a local (`x`, `x.f`, `x[i]`, ...)?
    fn is_place(&self, e: &Expr) -> bool {
        match &e.kind {
            ExprKind::Ident(_) => self.info.ident_locals.contains_key(&e.id),
            ExprKind::Field { base, .. } => {
                matches!(self.info.ty(base), Ty::Struct(_))
                    && self.info.field_index.contains_key(&e.id)
                    && self.is_place(base)
            }
            ExprKind::Index { base, .. } => {
                let bt = self.info.ty(base);
                (self.info.array(bt).is_some() || self.info.elem(bt).is_some()) && self.is_place(base)
            }
            _ => false,
        }
    }

    /// The place `e` denotes, evaluating any index expressions into locals.
    fn place_of(&mut self, e: &Expr) -> Option<Place> {
        if !self.is_place(e) {
            return None;
        }
        Some(match &e.kind {
            ExprKind::Ident(_) => Place::local(self.local_for(self.info.ident_locals[&e.id], None)),
            ExprKind::Field { base, .. } => {
                let p = self.place_of(base)?;
                p.project(Proj::Field(self.info.field_index[&e.id]))
            }
            ExprKind::Index { base, index } => {
                let p = self.place_of(base)?;
                let i = self.index_local(index);
                p.project(Proj::Index(i))
            }
            _ => return None,
        })
    }

    fn index_local(&mut self, index: &Expr) -> Local {
        let it = self.ty(index);
        let v = self.expr(index);
        let t = self.temp(if it.is_int() { it } else { Ty::U64 });
        self.assign(Place::local(t), Rvalue::Use(v), index.span);
        t
    }

    fn expr_kind(&mut self, e: &Expr) -> Operand {
        let ty = self.ty(e);
        let span = e.span;
        match &e.kind {
            ExprKind::Error => Operand::Const(Const::Undef),
            ExprKind::Int(v) => Operand::Const(Const::Int(ty, *v as i128)),
            ExprKind::Float(v) => Operand::Const(Const::Float(ty, *v)),
            ExprKind::Bool(b) => Operand::Const(Const::Bool(*b)),
            ExprKind::Char(c) => Operand::Const(Const::Char(*c)),
            ExprKind::Str(parts) if ty == Ty::String => {
                // An interpolated string value: append each part to a new `String`.
                let s = self.temp(Ty::String);
                let new = Rvalue::Intrinsic(Intrinsic::Op(BuiltinOp::StringNew), Vec::new());
                self.assign(Place::local(s), new, span);
                for p in parts {
                    let arg = match p {
                        StrPart::Lit(t) if t.is_empty() => continue,
                        StrPart::Lit(t) => Operand::Const(Const::Str(t.clone())),
                        StrPart::Expr(x) => self.expr(x),
                    };
                    let stmt = StmtKind::MutIntrinsic {
                        op: Intrinsic::PushDisplay,
                        place: Place::local(s),
                        args: vec![arg],
                        dest: None,
                    };
                    self.push(stmt, span);
                }
                Operand::Copy(Place::local(s))
            }
            ExprKind::Str(parts) => {
                let text: String = parts
                    .iter()
                    .map(|p| match p {
                        StrPart::Lit(s) => s.as_str(),
                        StrPart::Expr(_) => "",
                    })
                    .collect();
                Operand::Const(Const::Str(text))
            }
            ExprKind::Ident(_) if self.info.fn_values.contains_key(&e.id) => {
                let thunk = self.fn_thunk(&self.info.fn_values[&e.id].clone(), e.span);
                self.eval_temp(ty, Rvalue::Closure(thunk, Vec::new()), e.span)
            }
            ExprKind::Ident(_) => Operand::Copy(self.place_of(e).expect("identifier of a local")),
            ExprKind::Closure { body, .. } => {
                let c = self.info.closures[&e.id].clone();
                self.closure_body(&c, body, e.span);
                let captured =
                    c.captures.iter().map(|&id| Operand::Copy(Place::local(self.local_for(id, None)))).collect();
                self.eval_temp(ty, Rvalue::Closure(c.key, captured), e.span)
            }
            ExprKind::Unary(UnOp::Neg, inner) => {
                if let ExprKind::Int(v) = inner.kind {
                    return Operand::Const(Const::Int(ty, -(v as i128)));
                }
                let x = self.expr(inner);
                self.eval_temp(ty, Rvalue::Neg(x), span)
            }
            ExprKind::Unary(UnOp::Not, inner) => {
                let x = self.expr(inner);
                self.eval_temp(Ty::Bool, Rvalue::Not(x), span)
            }
            ExprKind::Binary(op @ (BinOp::And | BinOp::Or), l, r) => {
                let result = self.temp(Ty::Bool);
                let lv = self.expr(l);
                let rhs = self.new_block();
                let short = self.new_block();
                let join = self.new_block();
                let (then, else_) = if *op == BinOp::And { (rhs, short) } else { (short, rhs) };
                self.terminate(Terminator::If { cond: lv, then, else_ });
                self.switch_to(short);
                self.assign(Place::local(result), Rvalue::Use(Operand::Const(Const::Bool(*op == BinOp::Or))), span);
                self.terminate(Terminator::Goto(join));
                self.switch_to(rhs);
                let rv = self.expr(r);
                self.assign(Place::local(result), Rvalue::Use(rv), span);
                self.terminate(Terminator::Goto(join));
                self.switch_to(join);
                Operand::Copy(Place::local(result))
            }
            ExprKind::Binary(op, l, r) => {
                let ops = self.exprs([&**l, &**r]);
                self.eval_temp(ty, Rvalue::Binary(*op, ops[0].clone(), ops[1].clone()), span)
            }
            ExprKind::Assign { op, target, value } => {
                // `expr` may return a deferred read of a place. Freeze it at
                // its evaluation point if locating the target can change the
                // source, or if the RHS itself has a checked index whose
                // failure must precede the target's index expressions.
                let mut v = self.expr(value);
                let at = self.cur.0 as usize;
                let stmt = self.body.blocks[at].stmts.len();
                let blocks = self.body.blocks.len();
                let p = self.place_of(target).expect("assignment target is a place");
                if let Operand::Copy(source) = &v {
                    let rhs_checked_index = source.proj.iter().any(|x| matches!(x, Proj::Index(_)));
                    let target_index = p.proj.iter().any(|x| matches!(x, Proj::Index(_)));
                    if self.written_since(source, at, stmt, blocks) || (rhs_checked_index && target_index) {
                        let t = Place::local(self.temp(self.body.place_ty(self.info, source)));
                        let copy = StmtKind::Assign(t.clone(), Rvalue::Use(v));
                        self.body.blocks[at].stmts.insert(stmt, Statement { kind: copy, span: value.span });
                        v = Operand::Copy(t);
                    }
                }
                if self.info.explicit_moves && (op.is_some() || !p.proj.is_empty()) {
                    self.push(StmtKind::Read(p.local), target.span);
                }
                match op {
                    Some(op) => {
                        let tt = self.ty(target);
                        let new = self.eval_temp(tt, Rvalue::Binary(*op, Operand::Copy(p.clone()), v), span);
                        self.assign(p, Rvalue::Use(new), span);
                    }
                    None => self.assign(p, Rvalue::Use(v), span),
                }
                Operand::Const(Const::Unit)
            }
            ExprKind::Call { args, .. } if self.info.indirect_calls.contains_key(&e.id) => {
                let callee = self.local_for(self.info.indirect_calls[&e.id], None);
                let ops = self.exprs(args);
                let dest = self.temp(ty);
                let next = self.new_block();
                self.terminate(Terminator::Call {
                    func: String::new(),
                    args: ops,
                    dest: Place::local(dest),
                    writeback: None,
                    indirect: Some(Place::local(callee)),
                    next,
                    span: e.span,
                });
                self.switch_to(next);
                Operand::Copy(Place::local(dest))
            }
            ExprKind::Call { callee, args, .. } => {
                if let Some(b) = Builtin::from_name(callee).filter(|_| !self.info.resolved.contains_key(&e.id)) {
                    self.builtin(b, &args[0], e);
                    return Operand::Const(Const::Unit);
                }
                let Some(Resolved::Fn(key)) = self.info.resolved.get(&e.id).cloned() else {
                    return Operand::Const(Const::Undef);
                };
                if matches!(self.info.native.get(&key), Some(train_types::Native::Import(_))) {
                    let ops = self.import_args(args);
                    return self.call(key, ops, None, span);
                }
                let ops = self.exprs(args);
                self.call(key, ops, None, span)
            }
            ExprKind::MethodCall { receiver, args, .. } => match self.info.resolved.get(&e.id).cloned() {
                Some(Resolved::Variant { enum_id, index }) => {
                    let ops = self.exprs(args);
                    self.eval_temp(
                        ty,
                        Rvalue::Aggregate(AggKind::Variant { enum_ty: Ty::Enum(enum_id), index }, ops),
                        span,
                    )
                }
                Some(Resolved::Fn(key)) => {
                    let ops = self.exprs(args);
                    self.call(key, ops, None, span)
                }
                Some(Resolved::Method(key, recv)) => {
                    if recv == Receiver::RefMut {
                        // Locate the receiver once; it is read before the
                        // arguments and written back after the call.
                        let p = self.place_of(receiver).expect("`&mut self` receiver is a place");
                        if self.info.explicit_moves {
                            self.push(StmtKind::Read(p.local), span);
                        }
                        // The receiver is passed straight from its place, not
                        // through a temporary: a copy would mark its buffers
                        // shared and the callee would clone them on every
                        // call (D-061). The arguments cannot write the
                        // receiver (`T0081`), so reading it after them
                        // yields the same value.
                        let mut ops = vec![Operand::Copy(p.clone())];
                        ops.extend(self.exprs(args));
                        if self.info.explicit_moves {
                            self.push(StmtKind::Read(p.local), span);
                        }
                        self.call(key, ops, Some(p), span)
                    } else {
                        let ops = self.exprs(std::iter::once(&**receiver).chain(args));
                        self.call(key, ops, None, span)
                    }
                }
                Some(Resolved::Builtin(op)) => self.builtin_op(op, receiver, args, ty, span),
                Some(Resolved::Raw(RawOp::Panic)) => {
                    // The same terminator as a failed built-in check.
                    let message = match args.first().map(|a| &a.kind) {
                        Some(ExprKind::Str(parts)) => parts
                            .iter()
                            .map(|p| if let StrPart::Lit(text) = p { text.as_str() } else { "" })
                            .collect::<String>(),
                        _ => String::new(),
                    };
                    let next = self.new_block();
                    let cond = Operand::Const(Const::Bool(false));
                    self.terminate(Terminator::Assert { cond, message, next, span });
                    self.switch_to(next);
                    Operand::Const(Const::Undef)
                }
                Some(Resolved::Raw(op)) => {
                    let ops = self.exprs(args);
                    self.eval_temp(ty, Rvalue::Intrinsic(Intrinsic::Raw(op), ops), span)
                }
                Some(Resolved::ArrayLen(len)) => {
                    self.expr(receiver);
                    Operand::Const(Const::Int(Ty::U64, len as i128))
                }
                None => Operand::Const(Const::Undef),
            },
            ExprKind::Field { base, .. } => {
                if let Some(Resolved::Variant { enum_id, index }) = self.info.resolved.get(&e.id).cloned() {
                    let k = AggKind::Variant { enum_ty: Ty::Enum(enum_id), index };
                    return self.eval_temp(ty, Rvalue::Aggregate(k, Vec::new()), span);
                }
                if let Some(p) = self.place_of(e) {
                    return Operand::Copy(p);
                }
                let bt = self.ty(base);
                let b = self.expr(base);
                let p = self.operand_place(b, bt, span);
                Operand::Copy(p.project(Proj::Field(self.info.field_index[&e.id])))
            }
            ExprKind::StructLit { fields, .. } => {
                let Ty::Struct(sid) = ty else { return Operand::Const(Const::Undef) };
                let defs = &self.info.structs[sid as usize].fields;
                let mut by_index: Vec<Option<Operand>> = vec![None; defs.len()];
                // Evaluate in source order, lay out in declaration order.
                let values = self.exprs(fields.iter().map(|f| &f.value));
                for (f, v) in fields.iter().zip(values) {
                    let i = defs.iter().position(|d| d.0 == f.name).unwrap();
                    by_index[i] = Some(v);
                }
                let ops = by_index.into_iter().map(|o| o.unwrap_or(Operand::Const(Const::Undef))).collect();
                self.eval_temp(ty, Rvalue::Aggregate(AggKind::Struct(ty), ops), span)
            }
            ExprKind::Match { scrutinee, arms } => {
                let st = self.ty(scrutinee);
                let s = self.expr(scrutinee);
                let sp = self.operand_place(s, st, scrutinee.span);
                let result = self.temp(ty);
                let join = self.new_block();
                for arm in arms {
                    let body = self.new_block();
                    let next = self.new_block();
                    match self.pattern_test(&arm.pattern, &sp) {
                        Some(cond) => self.terminate(Terminator::If { cond, then: body, else_: next }),
                        None => self.terminate(Terminator::Goto(body)),
                    }
                    self.switch_to(body);
                    self.bind_pattern(&arm.pattern, &sp);
                    let v = self.expr(&arm.body);
                    self.assign(Place::local(result), Rvalue::Use(v), arm.span);
                    self.terminate(Terminator::Goto(join));
                    self.switch_to(next);
                }
                // The checker proved the arms exhaustive.
                self.terminate(Terminator::Unreachable);
                self.switch_to(join);
                Operand::Copy(Place::local(result))
            }
            ExprKind::If { cond, then, else_ } => {
                let c = self.expr(cond);
                let result = self.temp(ty);
                let then_b = self.new_block();
                let else_b = self.new_block();
                let join = self.new_block();
                self.terminate(Terminator::If { cond: c, then: then_b, else_: else_b });
                self.switch_to(then_b);
                let tv = self.block(then);
                self.assign(Place::local(result), Rvalue::Use(tv), span);
                self.terminate(Terminator::Goto(join));
                self.switch_to(else_b);
                if let Some(x) = else_ {
                    let ev = self.expr(x);
                    self.assign(Place::local(result), Rvalue::Use(ev), span);
                }
                self.terminate(Terminator::Goto(join));
                self.switch_to(join);
                Operand::Copy(Place::local(result))
            }
            ExprKind::While { cond, body } => {
                let head = self.new_block();
                let body_b = self.new_block();
                let exit = self.new_block();
                self.terminate(Terminator::Goto(head));
                self.switch_to(head);
                let c = self.expr(cond);
                self.terminate(Terminator::If { cond: c, then: body_b, else_: exit });
                self.switch_to(body_b);
                self.loops.push((head, exit));
                self.block(body);
                self.loops.pop();
                self.terminate(Terminator::Goto(head));
                self.switch_to(exit);
                Operand::Const(Const::Unit)
            }
            ExprKind::Loop { body } => {
                let head = self.new_block();
                let exit = self.new_block();
                self.terminate(Terminator::Goto(head));
                self.switch_to(head);
                self.loops.push((head, exit));
                self.block(body);
                self.loops.pop();
                self.terminate(Terminator::Goto(head));
                self.switch_to(exit);
                Operand::Const(Const::Unit)
            }
            ExprKind::For { iter, body, .. } => {
                self.for_loop(e, iter, body);
                Operand::Const(Const::Unit)
            }
            ExprKind::Break | ExprKind::Continue => {
                let (head, exit) = *self.loops.last().expect("checked: inside a loop");
                let target = if matches!(e.kind, ExprKind::Break) { exit } else { head };
                self.terminate_and_continue(Terminator::Goto(target));
                Operand::Const(Const::Undef)
            }
            ExprKind::Return(value) => {
                if let Some(v) = value {
                    let x = self.expr(v);
                    if !self.body.is_main {
                        self.assign(Place::local(Local(0)), Rvalue::Use(x), span);
                    }
                }
                self.terminate_and_continue(Terminator::Return);
                Operand::Const(Const::Undef)
            }
            ExprKind::Block(b) => self.block(b),
            ExprKind::ArrayLit(elems) => {
                let ops = self.exprs(elems);
                self.eval_temp(ty, Rvalue::Aggregate(AggKind::Array(ty), ops), span)
            }
            ExprKind::ArrayRepeat { value, count, .. } => {
                let v = self.expr(value);
                self.eval_temp(ty, Rvalue::Repeat(v, *count as u64, ty), span)
            }
            ExprKind::Index { base, index } => {
                if let Some(p) = self.place_of(e) {
                    return Operand::Copy(p);
                }
                // Indexing a temporary: store it, then index the copy.
                let bt = self.ty(base);
                let b = self.expr(base);
                let p = self.operand_place(b, bt, span);
                let i = self.index_local(index);
                Operand::Copy(p.project(Proj::Index(i)))
            }
            ExprKind::Cast { expr, .. } => {
                let x = self.expr(expr);
                self.eval_temp(ty, Rvalue::Cast(x, ty), span)
            }
        }
    }

    /// The arguments of a C import. A function is passed as its C entry point.
    fn import_args(&mut self, args: &[Expr]) -> Vec<Operand> {
        let entry = |e: &Expr| {
            let key = self.info.fn_values.get(&e.id).filter(|_| matches!(e.kind, ExprKind::Ident(_)))?;
            let (symbol, _) = self.info.exports.iter().find(|(_, k)| k == key)?;
            Some(Operand::Const(Const::CFn(symbol.clone(), self.info.ty(e))))
        };
        let entries: Vec<Option<Operand>> = args.iter().map(entry).collect();
        let values = args.iter().zip(&entries).filter(|(_, c)| c.is_none()).map(|(a, _)| a);
        let mut values = self.exprs(values).into_iter();
        entries.into_iter().map(|c| c.unwrap_or_else(|| values.next().expect("one value per argument"))).collect()
    }

    fn call(&mut self, key: String, args: Vec<Operand>, writeback: Option<Place>, span: Span) -> Operand {
        let ret = self.info.fns[&key].ret;
        let dest = self.temp(ret);
        let next = self.new_block();
        self.terminate(Terminator::Call {
            func: key,
            args,
            dest: Place::local(dest),
            writeback,
            indirect: None,
            next,
            span,
        });
        self.switch_to(next);
        Operand::Copy(Place::local(dest))
    }

    fn builtin_op(&mut self, op: BuiltinOp, receiver: &Expr, args: &[Expr], ty: Ty, span: Span) -> Operand {
        let assoc = matches!(op, BuiltinOp::StringNew | BuiltinOp::StringFrom | BuiltinOp::VecNew | BuiltinOp::VecFrom);
        if op.mutates() {
            let place = self.place_of(receiver).expect("checked: a mutable place");
            let ops = self.exprs(args);
            let dest = (ty != Ty::Unit).then(|| Place::local(self.temp(ty)));
            if self.info.explicit_moves {
                self.push(StmtKind::Read(place.local), span);
            }
            let stmt = StmtKind::MutIntrinsic { op: Intrinsic::Op(op), place, args: ops, dest: dest.clone() };
            self.push(stmt, span);
            return dest.map_or(Operand::Const(Const::Unit), Operand::Copy);
        }
        let ops = self.exprs((!assoc).then_some(receiver).into_iter().chain(args));
        self.eval_temp(ty, Rvalue::Intrinsic(Intrinsic::Op(op), ops), span)
    }

    fn builtin(&mut self, b: Builtin, arg: &Expr, call: &Expr) {
        match b {
            Builtin::Say => {
                // Everything is evaluated first, then written as one line.
                let mut line = Vec::new();
                if let ExprKind::Str(parts) = &arg.kind {
                    let holes = parts.iter().filter_map(|p| if let StrPart::Expr(x) = p { Some(x) } else { None });
                    let mut values = self.exprs(holes).into_iter();
                    for p in parts {
                        line.extend(match p {
                            StrPart::Lit(s) if s.is_empty() => None,
                            StrPart::Lit(s) => Some(Operand::Const(Const::Str(s.clone()))),
                            StrPart::Expr(_) => values.next(),
                        });
                    }
                } else {
                    line.push(self.expr(arg));
                }
                line.retain(|o| *o != Operand::Const(Const::Undef));
                line.push(Operand::Const(Const::Str("\n".into())));
                self.push(StmtKind::Print(line), call.span);
            }
            Builtin::Assert => {
                let c = self.expr(arg);
                let (path, line, col) = (self.locate)(call.span);
                let next = self.new_block();
                let message = format!("assertion failed at {path}:{line}:{col}");
                self.terminate(Terminator::Assert { cond: c, message, next, span: call.span });
                self.switch_to(next);
            }
        }
    }

    fn for_loop(&mut self, e: &Expr, iter: &ForIter, body: &AstBlock) {
        let span = e.span;
        let var = self.info.bind_locals.get(&e.id).copied();
        let head = self.new_block();
        let body_b = self.new_block();
        let step = self.new_block();
        let exit = self.new_block();
        // Loop state: a counter, its bound, and for arrays a copy to index.
        let (counter, end, inclusive, array) = match iter {
            ForIter::Range { start, end, inclusive } => {
                let t = self.ty(start);
                let ends = self.exprs([&**start, &**end]);
                let counter = self.temp(t);
                let bound = self.temp(t);
                self.assign(Place::local(bound), Rvalue::Use(ends[1].clone()), span);
                self.assign(Place::local(counter), Rvalue::Use(ends[0].clone()), span);
                (counter, bound, *inclusive, None)
            }
            ForIter::Array(x) => {
                let t = self.ty(x);
                // The sequence is evaluated once and iterated as a copy.
                let v = self.expr(x);
                let copy = self.temp(t);
                self.assign(Place::local(copy), Rvalue::Use(v), span);
                let counter = self.temp(Ty::U64);
                let bound = self.temp(Ty::U64);
                let len = match (t, self.info.array(t)) {
                    (_, Some((_, n))) => Rvalue::Use(Operand::Const(Const::Int(Ty::U64, n as i128))),
                    (Ty::Vec(_), _) => {
                        Rvalue::Intrinsic(Intrinsic::Op(BuiltinOp::VecLen), vec![Operand::Copy(Place::local(copy))])
                    }
                    _ => Rvalue::Intrinsic(Intrinsic::Op(BuiltinOp::SliceLen), vec![Operand::Copy(Place::local(copy))]),
                };
                self.assign(Place::local(bound), len, span);
                self.assign(Place::local(counter), Rvalue::Use(Operand::Const(Const::Int(Ty::U64, 0))), span);
                (counter, bound, false, Some(copy))
            }
        };
        let ct = self.body.local_ty(counter);
        self.terminate(Terminator::Goto(head));
        self.switch_to(head);
        let op = if inclusive { BinOp::Le } else { BinOp::Lt };
        let go = self.eval_temp(
            Ty::Bool,
            Rvalue::Binary(op, Operand::Copy(Place::local(counter)), Operand::Copy(Place::local(end))),
            span,
        );
        self.terminate(Terminator::If { cond: go, then: body_b, else_: exit });
        self.switch_to(body_b);
        if let Some(id) = var {
            let l = self.local_for(id, None);
            let src = match array {
                Some(a) => Place::local(a).project(Proj::Index(counter)),
                None => Place::local(counter),
            };
            self.assign(Place::local(l), Rvalue::Use(Operand::Copy(src)), span);
        }
        self.loops.push((step, exit));
        self.block(body);
        self.loops.pop();
        self.terminate(Terminator::Goto(step));
        self.switch_to(step);
        if inclusive {
            // Stop after the last value instead of computing `end + 1`.
            let last = self.eval_temp(
                Ty::Bool,
                Rvalue::Binary(BinOp::Eq, Operand::Copy(Place::local(counter)), Operand::Copy(Place::local(end))),
                span,
            );
            let cont = self.new_block();
            self.terminate(Terminator::If { cond: last, then: exit, else_: cont });
            self.switch_to(cont);
        }
        // `counter < end` here, so the increment cannot overflow.
        let one = Operand::Const(Const::Int(ct, 1));
        self.assign(Place::local(counter), Rvalue::Binary(BinOp::Add, Operand::Copy(Place::local(counter)), one), span);
        self.terminate(Terminator::Goto(head));
        self.switch_to(exit);
    }

    // ---- patterns ----------------------------------------------------------

    fn eq(&mut self, a: Operand, b: Operand, span: Span) -> Operand {
        self.eval_temp(Ty::Bool, Rvalue::Binary(BinOp::Eq, a, b), span)
    }

    fn tag_is(&mut self, place: &Place, index: u32, span: Span) -> Operand {
        let tag = self.eval_temp(Ty::U32, Rvalue::Discriminant(place.clone()), span);
        self.eq(tag, Operand::Const(Const::Int(Ty::U32, index as i128)), span)
    }

    /// The condition under which `p` matches the value at `place`, or `None`
    /// if it always matches.
    fn pattern_test(&mut self, p: &Pattern, place: &Place) -> Option<Operand> {
        let span = p.span;
        match &p.kind {
            PatKind::Wild => None,
            PatKind::Ident(_) => {
                let &(_, index) = self.info.pattern_variants.get(&p.id)?;
                Some(self.tag_is(place, index, span))
            }
            PatKind::Int { negative, value } => {
                let ty = self.body.place_ty(self.info, place);
                let v = if *negative { -(*value as i128) } else { *value as i128 };
                Some(self.eq(Operand::Copy(place.clone()), Operand::Const(Const::Int(ty, v)), span))
            }
            PatKind::Bool(b) => Some(self.eq(Operand::Copy(place.clone()), Operand::Const(Const::Bool(*b)), span)),
            PatKind::Char(c) => Some(self.eq(Operand::Copy(place.clone()), Operand::Const(Const::Char(*c)), span)),
            PatKind::Variant { args, .. } => {
                let (_, index) = self.info.pattern_variants[&p.id];
                let mut cond = self.tag_is(place, index, span);
                for (i, sub) in args.as_deref().unwrap_or(&[]).iter().enumerate() {
                    let field = place.project(Proj::VariantField { variant: index, field: i as u32 });
                    if let Some(c) = self.pattern_test(sub, &field) {
                        cond = self.eval_temp(Ty::Bool, Rvalue::Binary(BinOp::And, cond, c), span);
                    }
                }
                Some(cond)
            }
        }
    }

    fn bind_pattern(&mut self, p: &Pattern, place: &Place) {
        match &p.kind {
            PatKind::Ident(name) => {
                if let Some(&id) = self.info.bind_locals.get(&p.id) {
                    let l = self.local_for(id, Some(name.clone()));
                    self.assign(Place::local(l), Rvalue::Use(Operand::Copy(place.clone())), p.span);
                }
            }
            PatKind::Variant { args: Some(args), .. } => {
                let (_, index) = self.info.pattern_variants[&p.id];
                for (i, sub) in args.iter().enumerate() {
                    let field = place.project(Proj::VariantField { variant: index, field: i as u32 });
                    self.bind_pattern(sub, &field);
                }
            }
            _ => {}
        }
    }
}
