//! Name resolution and type checking for Train.
//!
//! Produces a [`TypeInfo`] side table keyed by [`ExprId`] that code
//! generation consumes. Checking never stops at the first error.

use std::collections::HashMap;
use std::fmt;
use train_ast::*;
use train_diagnostics::{Diagnostic, Span};

#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub enum Ty {
    I8,
    I16,
    I32,
    I64,
    U8,
    U16,
    U32,
    U64,
    Bool,
    /// A string literal: immutable, statically allocated UTF-8.
    Str,
    Unit,
    /// The type of expressions that never produce a value (`return`, `break`,
    /// a `loop` without `break`). Coerces to every type.
    Never,
    /// Placeholder after an error, suppressing cascading diagnostics.
    Error,
}

impl Ty {
    pub fn from_name(name: &str) -> Option<Ty> {
        Some(match name {
            "i8" => Ty::I8,
            "i16" => Ty::I16,
            "i32" => Ty::I32,
            "i64" => Ty::I64,
            "u8" => Ty::U8,
            "u16" => Ty::U16,
            "u32" => Ty::U32,
            "u64" => Ty::U64,
            "bool" => Ty::Bool,
            "str" => Ty::Str,
            _ => return None,
        })
    }

    pub fn is_int(self) -> bool {
        self.int_bits().is_some()
    }

    pub fn is_signed(self) -> bool {
        matches!(self, Ty::I8 | Ty::I16 | Ty::I32 | Ty::I64)
    }

    pub fn int_bits(self) -> Option<u32> {
        match self {
            Ty::I8 | Ty::U8 => Some(8),
            Ty::I16 | Ty::U16 => Some(16),
            Ty::I32 | Ty::U32 => Some(32),
            Ty::I64 | Ty::U64 => Some(64),
            _ => None,
        }
    }

    /// Largest positive value representable.
    pub fn int_max(self) -> u128 {
        let bits = self.int_bits().unwrap();
        if self.is_signed() {
            (1u128 << (bits - 1)) - 1
        } else {
            (1u128 << bits) - 1
        }
    }

    /// Can `self` be used where `expected` is required?
    fn fits(self, expected: Ty) -> bool {
        self == expected || self == Ty::Never || self == Ty::Error || expected == Ty::Error
    }
}

impl fmt::Display for Ty {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        f.write_str(match self {
            Ty::I8 => "i8",
            Ty::I16 => "i16",
            Ty::I32 => "i32",
            Ty::I64 => "i64",
            Ty::U8 => "u8",
            Ty::U16 => "u16",
            Ty::U32 => "u32",
            Ty::U64 => "u64",
            Ty::Bool => "bool",
            Ty::Str => "str",
            Ty::Unit => "()",
            Ty::Never => "!",
            Ty::Error => "{error}",
        })
    }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub struct LocalId(pub u32);

#[derive(Clone, Debug)]
pub struct FnSig {
    pub public: bool,
    pub params: Vec<Ty>,
    pub ret: Ty,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Builtin {
    Say,
    Assert,
}

impl Builtin {
    pub fn from_name(name: &str) -> Option<Builtin> {
        match name {
            "say" => Some(Builtin::Say),
            "assert" => Some(Builtin::Assert),
            _ => None,
        }
    }
}

#[derive(Default, Debug)]
pub struct TypeInfo {
    /// Type of every expression, indexed by `ExprId`.
    pub expr_types: Vec<Option<Ty>>,
    /// Local variable referenced by each identifier expression.
    pub ident_locals: HashMap<ExprId, LocalId>,
    /// Local introduced by each `let`, keyed by its initialiser's id.
    pub let_locals: HashMap<ExprId, LocalId>,
    /// Locals bound to each function's parameters, in order.
    pub param_locals: HashMap<String, Vec<LocalId>>,
    pub local_types: Vec<Ty>,
    /// Every function, keyed by qualified name `module.function`.
    pub fns: HashMap<String, FnSig>,
    /// Qualified name of the function each user-function call invokes.
    pub call_targets: HashMap<ExprId, String>,
}

/// The qualified name `module.function` used as a key in [`TypeInfo`].
pub fn qualified(module: &str, name: &str) -> String {
    format!("{module}.{name}")
}

impl TypeInfo {
    pub fn ty(&self, e: &Expr) -> Ty {
        self.expr_types[e.id.0 as usize].unwrap_or(Ty::Error)
    }
}

struct Local {
    id: LocalId,
    mutable: bool,
}

struct Checker {
    info: TypeInfo,
    diags: Vec<Diagnostic>,
    scopes: Vec<HashMap<String, Local>>,
    ret: Ty,
    /// One entry per enclosing loop: whether it contains a `break`.
    loops: Vec<bool>,
    /// Module whose bodies are being checked.
    module: String,
    /// Modules boarded by the current module.
    boards: Vec<String>,
}

/// Name of the entry module (the `.train` file containing `depart`).
pub const ENTRY_MODULE: &str = "main";

/// Check a single-file program (the entry module).
pub fn check(program: &Program, expr_count: u32) -> (TypeInfo, Vec<Diagnostic>) {
    let module = Module { name: ENTRY_MODULE.into(), file: train_diagnostics::FileId(0), items: program.items.clone() };
    check_modules(std::slice::from_ref(&module), expr_count)
}

/// Check a whole program. `modules[0]` must be the entry module; every module
/// shares one `ExprId` space of size `expr_count`.
pub fn check_modules(modules: &[Module], expr_count: u32) -> (TypeInfo, Vec<Diagnostic>) {
    let mut c = Checker {
        info: TypeInfo { expr_types: vec![None; expr_count as usize], ..Default::default() },
        diags: Vec::new(),
        scopes: Vec::new(),
        ret: Ty::Unit,
        loops: Vec::new(),
        module: String::new(),
        boards: Vec::new(),
    };
    for m in modules {
        c.signatures(m);
    }
    let mut entry_departs = 0;
    for m in modules {
        for item in &m.items {
            let Item::Depart { span, .. } = item else { continue };
            let head = Span { end: span.start + 6, ..*span };
            if m.name != ENTRY_MODULE {
                c.err(
                    Diagnostic::error("T0036", "`depart` is only allowed in the entry `.train` file", head)
                        .label("entry point inside a carriage")
                        .help("Move this block to `src/main.train`, or turn it into a `pub fn`."),
                );
                continue;
            }
            entry_departs += 1;
            if entry_departs > 1 {
                c.err(
                    Diagnostic::error("T0012", "more than one `depart` block", head)
                        .label("second entry point")
                        .help("A program has exactly one `depart` block."),
                );
            }
        }
    }
    for m in modules {
        c.bodies(m);
    }
    (c.info, c.diags)
}

impl Checker {
    fn err(&mut self, d: Diagnostic) {
        self.diags.push(d);
    }

    fn resolve_type(&mut self, t: &TypeExpr) -> Ty {
        match Ty::from_name(&t.name) {
            Some(ty) => ty,
            None => {
                let mut d =
                    Diagnostic::error("T0024", format!("unknown type `{}`", t.name), t.span).label("not a known type");
                let hint = match t.name.as_str() {
                    "int" | "isize" => Some("i64"),
                    "uint" | "usize" => Some("u64"),
                    "String" | "string" => Some("str"),
                    "i128" | "u128" | "f32" | "f64" | "char" => None,
                    _ => None,
                };
                if let Some(h) = hint {
                    d = d.help(format!("Did you mean `{h}`?"));
                }
                d = d.note("supported types in this version: i8 i16 i32 i64 u8 u16 u32 u64 bool str");
                self.err(d);
                Ty::Error
            }
        }
    }

    /// Pass 1: collect signatures so functions may be called before their
    /// definition, recursively, and across modules.
    fn signatures(&mut self, p: &Module) {
        let mut seen: HashMap<String, Span> = HashMap::new();
        for item in &p.items {
            if let Item::Fn(f) = item {
                if Builtin::from_name(&f.name).is_some() {
                    self.err(
                        Diagnostic::error(
                            "T0025",
                            format!("`{}` is a built-in function and cannot be redefined", f.name),
                            f.name_span,
                        )
                        .label("conflicts with the built-in")
                        .help("Choose a different name."),
                    );
                    continue;
                }
                if seen.contains_key(&f.name) {
                    self.err(
                        Diagnostic::error(
                            "T0025",
                            format!("function `{}` is defined more than once", f.name),
                            f.name_span,
                        )
                        .label("redefined here"),
                    );
                    continue;
                }
                seen.insert(f.name.clone(), f.name_span);
                let params = f.params.iter().map(|p| self.resolve_type(&p.ty)).collect();
                let ret = f.ret.as_ref().map_or(Ty::Unit, |t| self.resolve_type(t));
                self.info.fns.insert(qualified(&p.name, &f.name), FnSig { public: f.public, params, ret });
            }
        }
    }

    /// Pass 2: function bodies and `depart`.
    fn bodies(&mut self, p: &Module) {
        self.module = p.name.clone();
        self.boards = p.boards().map(|(n, _)| n.to_string()).collect();
        for item in &p.items {
            match item {
                Item::Fn(f) => {
                    let key = qualified(&p.name, &f.name);
                    let Some(sig) = self.info.fns.get(&key).cloned() else { continue };
                    if self.info.param_locals.contains_key(&key) {
                        continue; // duplicate already reported
                    }
                    self.scopes.push(HashMap::new());
                    let mut locals = Vec::new();
                    for (p, ty) in f.params.iter().zip(&sig.params) {
                        locals.push(self.declare(&p.name, *ty, p.mutable));
                    }
                    self.info.param_locals.insert(key, locals);
                    self.ret = sig.ret;
                    let ty = self.block(&f.body, Some(sig.ret));
                    if !ty.fits(sig.ret) {
                        let span =
                            f.body.tail.as_ref().map_or(Span { start: f.body.span.end - 1, ..f.body.span }, |t| t.span);
                        let mut d = Diagnostic::error(
                            "T0021",
                            format!("function `{}` must return `{}`, but its body produces `{ty}`", f.name, sig.ret),
                            span,
                        );
                        if ty == Ty::Unit && f.body.tail.is_none() {
                            d = d
                                .label("the body ends without a value")
                                .help("End the body with an expression (no trailing `;`) or use `return`.");
                        } else {
                            d = d.label(format!("this is `{ty}`"));
                        }
                        self.err(d);
                    }
                    self.scopes.pop();
                }
                Item::Depart { body, .. } => {
                    self.scopes.push(HashMap::new());
                    self.ret = Ty::Unit;
                    let ty = self.block(body, Some(Ty::Unit));
                    if !ty.fits(Ty::Unit) {
                        let span = body.tail.as_ref().map_or(body.span, |t| t.span);
                        self.err(
                            Diagnostic::error(
                                "T0021",
                                format!("`depart` must not produce a value, found `{ty}`"),
                                span,
                            )
                            .help("Add a `;` after the final expression."),
                        );
                    }
                    self.scopes.pop();
                }
                Item::Carriage { .. } | Item::Board { .. } => {}
            }
        }
    }

    fn declare(&mut self, name: &str, ty: Ty, mutable: bool) -> LocalId {
        let id = LocalId(self.info.local_types.len() as u32);
        self.info.local_types.push(ty);
        self.scopes.last_mut().unwrap().insert(name.to_string(), Local { id, mutable });
        id
    }

    fn lookup(&self, name: &str) -> Option<&Local> {
        self.scopes.iter().rev().find_map(|s| s.get(name))
    }

    fn block(&mut self, b: &Block, expected: Option<Ty>) -> Ty {
        self.scopes.push(HashMap::new());
        let mut diverges = false;
        for s in &b.stmts {
            match s {
                Stmt::Let { name, mutable, ty, init, .. } => {
                    let declared = ty.as_ref().map(|t| self.resolve_type(t));
                    let actual = self.expr(init, declared);
                    if actual == Ty::Never {
                        diverges = true;
                    }
                    let final_ty = match declared {
                        Some(d) => {
                            self.expect_ty(init, actual, d);
                            d
                        }
                        None => {
                            if actual == Ty::Unit {
                                self.err(
                                    Diagnostic::error(
                                        "T0021",
                                        format!("cannot bind `{name}` to a value of type `()`"),
                                        init.span,
                                    )
                                    .label("this expression produces no value"),
                                );
                            }
                            actual
                        }
                    };
                    let id = self.declare(name, final_ty, *mutable);
                    self.info.let_locals.insert(init.id, id);
                }
                Stmt::Expr(e) => {
                    if self.expr(e, None) == Ty::Never {
                        diverges = true;
                    }
                }
            }
        }
        let ty = match &b.tail {
            Some(t) => {
                let ty = self.expr(t, expected);
                if diverges {
                    Ty::Never
                } else {
                    ty
                }
            }
            None if diverges => Ty::Never,
            None => Ty::Unit,
        };
        self.scopes.pop();
        ty
    }

    fn record(&mut self, e: &Expr, ty: Ty) -> Ty {
        self.info.expr_types[e.id.0 as usize] = Some(ty);
        ty
    }

    fn expect_ty(&mut self, e: &Expr, actual: Ty, expected: Ty) {
        if !actual.fits(expected) {
            let mut d =
                Diagnostic::error("T0021", format!("type mismatch: expected `{expected}`, found `{actual}`"), e.span)
                    .label(format!("this is `{actual}`"));
            if actual.is_int() && expected.is_int() {
                d = d.note("Train never converts between integer types implicitly");
            }
            self.err(d);
        }
    }

    fn is_int_literal(e: &Expr) -> bool {
        match &e.kind {
            ExprKind::Int(_) => true,
            ExprKind::Unary(UnOp::Neg, inner) => Self::is_int_literal(inner),
            _ => false,
        }
    }

    fn expr(&mut self, e: &Expr, expected: Option<Ty>) -> Ty {
        let ty = self.expr_inner(e, expected);
        self.record(e, ty)
    }

    fn expr_inner(&mut self, e: &Expr, expected: Option<Ty>) -> Ty {
        match &e.kind {
            ExprKind::Error => Ty::Error,
            ExprKind::Int(v) => {
                let ty = expected.filter(|t| t.is_int()).unwrap_or(Ty::I64);
                if *v > ty.int_max() {
                    self.err(
                        Diagnostic::error("T0027", format!("integer literal is out of range for `{ty}`"), e.span)
                            .label(format!("the maximum `{ty}` is {}", ty.int_max())),
                    );
                }
                ty
            }
            ExprKind::Bool(_) => Ty::Bool,
            ExprKind::Str(parts) => {
                if parts.iter().any(|p| matches!(p, StrPart::Expr(_))) {
                    for p in parts {
                        if let StrPart::Expr(x) = p {
                            self.expr(x, None);
                        }
                    }
                    self.err(
                        Diagnostic::error("T0031", "interpolated strings can only be passed directly to `say`", e.span)
                            .note("string formatting into values arrives with the `String` type"),
                    );
                    return Ty::Error;
                }
                Ty::Str
            }
            ExprKind::Ident(name) => match self.lookup(name) {
                Some(l) => {
                    let id = l.id;
                    self.info.ident_locals.insert(e.id, id);
                    self.info.local_types[id.0 as usize]
                }
                None => {
                    let mut d = Diagnostic::error("T0020", format!("cannot find `{name}` in this scope"), e.span)
                        .label("not found");
                    if self.info.fns.contains_key(&qualified(&self.module, name)) || Builtin::from_name(name).is_some()
                    {
                        d = d.help(format!("`{name}` is a function; call it with `{name}(...)`."));
                    }
                    self.err(d);
                    Ty::Error
                }
            },
            ExprKind::Unary(UnOp::Neg, inner) => {
                if let ExprKind::Int(v) = inner.kind {
                    // `-N` is range-checked as a whole so `-128` fits `i8`.
                    let ty = expected.filter(|t| t.is_int()).unwrap_or(Ty::I64);
                    self.record(inner, ty);
                    if !ty.is_signed() {
                        self.err(Diagnostic::error("T0028", format!("cannot negate an unsigned `{ty}`"), e.span));
                    } else if v > ty.int_max() + 1 {
                        self.err(
                            Diagnostic::error("T0027", format!("integer literal is out of range for `{ty}`"), e.span)
                                .label(format!("the minimum `{ty}` is -{}", ty.int_max() + 1)),
                        );
                    }
                    return ty;
                }
                let ty = self.expr(inner, expected);
                if ty.is_int() && !ty.is_signed() {
                    self.err(Diagnostic::error("T0028", format!("cannot negate an unsigned `{ty}`"), e.span));
                    return Ty::Error;
                }
                if !ty.is_int() && !matches!(ty, Ty::Error | Ty::Never) {
                    self.err(Diagnostic::error("T0028", format!("cannot negate a value of type `{ty}`"), e.span));
                    return Ty::Error;
                }
                ty
            }
            ExprKind::Unary(UnOp::Not, inner) => {
                let ty = self.expr(inner, Some(Ty::Bool));
                self.expect_ty(inner, ty, Ty::Bool);
                Ty::Bool
            }
            ExprKind::Binary(op, l, r) => self.binary(*op, l, r, expected, e.span),
            ExprKind::Assign { op, target, value } => {
                let ExprKind::Ident(name) = &target.kind else {
                    self.expr(target, None);
                    self.expr(value, None);
                    self.err(
                        Diagnostic::error("T0030", "cannot assign to this expression", target.span)
                            .label("only variables can be assigned"),
                    );
                    return Ty::Unit;
                };
                let tt = self.expr(target, None);
                if let Some(l) = self.lookup(name) {
                    if !l.mutable {
                        self.err(
                            Diagnostic::error(
                                "T0022",
                                format!("cannot assign twice to immutable variable `{name}`"),
                                e.span,
                            )
                            .label("cannot assign")
                            .help(format!("Declare it as mutable: `let mut {name}`.")),
                        );
                    }
                }
                let vt = self.expr(value, Some(tt));
                self.expect_ty(value, vt, tt);
                if let Some(op) = op {
                    if !tt.is_int() && tt != Ty::Error {
                        self.err(Diagnostic::error(
                            "T0028",
                            format!("`{}=` requires integer operands, found `{tt}`", op.symbol()),
                            e.span,
                        ));
                    }
                }
                Ty::Unit
            }
            ExprKind::Call { module, callee, callee_span, args } => {
                self.call(e, module.as_ref(), callee, *callee_span, args, e.span)
            }
            ExprKind::If { cond, then, else_ } => {
                let ct = self.expr(cond, Some(Ty::Bool));
                self.expect_ty(cond, ct, Ty::Bool);
                match else_ {
                    None => {
                        let tt = self.block(then, Some(Ty::Unit));
                        if !tt.fits(Ty::Unit) {
                            let span = then.tail.as_ref().map_or(then.span, |t| t.span);
                            self.err(
                                Diagnostic::error(
                                    "T0021",
                                    format!("`if` without `else` must not produce a value, found `{tt}`"),
                                    span,
                                )
                                .help("Add an `else` branch, or end the expression with `;`."),
                            );
                        }
                        Ty::Unit
                    }
                    Some(else_) => {
                        let tt = self.block(then, expected);
                        let et = self.expr(else_, if tt == Ty::Never { expected } else { Some(tt) });
                        if tt == Ty::Never {
                            et
                        } else {
                            if !et.fits(tt) {
                                self.err(
                                    Diagnostic::error(
                                        "T0021",
                                        format!("`if` and `else` have different types: `{tt}` and `{et}`"),
                                        else_.span,
                                    )
                                    .label(format!("this is `{et}`")),
                                );
                            }
                            tt
                        }
                    }
                }
            }
            ExprKind::While { cond, body } => {
                let ct = self.expr(cond, Some(Ty::Bool));
                self.expect_ty(cond, ct, Ty::Bool);
                self.loops.push(false);
                let bt = self.block(body, Some(Ty::Unit));
                self.loops.pop();
                self.loop_body_unit(body, bt);
                Ty::Unit
            }
            ExprKind::Loop { body } => {
                self.loops.push(false);
                let bt = self.block(body, Some(Ty::Unit));
                let has_break = self.loops.pop().unwrap();
                self.loop_body_unit(body, bt);
                if has_break {
                    Ty::Unit
                } else {
                    Ty::Never
                }
            }
            ExprKind::Break | ExprKind::Continue => {
                let kw = if matches!(e.kind, ExprKind::Break) { "break" } else { "continue" };
                match self.loops.last_mut() {
                    Some(b) => {
                        if kw == "break" {
                            *b = true;
                        }
                    }
                    None => self.err(
                        Diagnostic::error("T0029", format!("`{kw}` outside of a loop"), e.span)
                            .label("not inside `while` or `loop`"),
                    ),
                }
                Ty::Never
            }
            ExprKind::Return(value) => {
                let ret = self.ret;
                match value {
                    Some(v) => {
                        let vt = self.expr(v, Some(ret));
                        self.expect_ty(v, vt, ret);
                    }
                    None if ret != Ty::Unit && ret != Ty::Error => {
                        self.err(Diagnostic::error("T0021", format!("`return` needs a value of type `{ret}`"), e.span));
                    }
                    None => {}
                }
                Ty::Never
            }
            ExprKind::Block(b) => self.block(b, expected),
        }
    }

    fn loop_body_unit(&mut self, body: &Block, bt: Ty) {
        if !bt.fits(Ty::Unit) {
            let span = body.tail.as_ref().map_or(body.span, |t| t.span);
            self.err(
                Diagnostic::error("T0021", format!("loop bodies must not produce a value, found `{bt}`"), span)
                    .help("Add a `;` after the final expression."),
            );
        }
    }

    fn binary(&mut self, op: BinOp, l: &Expr, r: &Expr, expected: Option<Ty>, span: Span) -> Ty {
        if matches!(op, BinOp::And | BinOp::Or) {
            let lt = self.expr(l, Some(Ty::Bool));
            self.expect_ty(l, lt, Ty::Bool);
            let rt = self.expr(r, Some(Ty::Bool));
            self.expect_ty(r, rt, Ty::Bool);
            return Ty::Bool;
        }
        let hint = if op.is_arithmetic() { expected.filter(|t| t.is_int()) } else { None };
        // Check the non-literal side first so a literal adopts its type.
        let (lt, rt) = if Self::is_int_literal(l) && !Self::is_int_literal(r) {
            let rt = self.expr(r, hint);
            let lt = self.expr(l, Some(rt).filter(|t| t.is_int()).or(hint));
            (lt, rt)
        } else {
            let lt = self.expr(l, hint);
            let rt = self.expr(r, Some(lt).filter(|t| t.is_int()).or(hint));
            (lt, rt)
        };
        if lt == Ty::Error || rt == Ty::Error {
            return if op.is_comparison() { Ty::Bool } else { Ty::Error };
        }
        let operand = if lt == Ty::Never { rt } else { lt };
        let ok = if op.is_arithmetic() {
            operand.is_int() && rt.fits(operand)
        } else if matches!(op, BinOp::Eq | BinOp::Ne) {
            (operand.is_int() || operand == Ty::Bool) && rt.fits(operand)
        } else {
            operand.is_int() && rt.fits(operand)
        };
        if !ok {
            let mut d =
                Diagnostic::error("T0028", format!("cannot apply `{}` to `{lt}` and `{rt}`", op.symbol()), span)
                    .label("unsupported operand types");
            if lt.is_int() && rt.is_int() {
                d = d.note("both operands must have the same integer type; Train never converts implicitly");
            }
            self.err(d);
            return if op.is_comparison() { Ty::Bool } else { Ty::Error };
        }
        if op.is_comparison() {
            Ty::Bool
        } else {
            operand
        }
    }

    fn call(
        &mut self,
        call: &Expr,
        module: Option<&(String, Span)>,
        callee: &str,
        callee_span: Span,
        args: &[Expr],
        span: Span,
    ) -> Ty {
        let builtin = if module.is_none() { Builtin::from_name(callee) } else { None };
        if let Some(b) = builtin {
            if args.len() != 1 {
                self.err(Diagnostic::error(
                    "T0023",
                    format!("`{callee}` takes 1 argument but {} were supplied", args.len()),
                    span,
                ));
                for a in args {
                    self.expr(a, None);
                }
                return Ty::Unit;
            }
            let a = &args[0];
            match b {
                Builtin::Say => {
                    if let ExprKind::Str(parts) = &a.kind {
                        for p in parts {
                            if let StrPart::Expr(x) = p {
                                let t = self.expr(x, None);
                                if !(t.is_int() || matches!(t, Ty::Bool | Ty::Str | Ty::Error | Ty::Never)) {
                                    self.err(Diagnostic::error(
                                        "T0021",
                                        format!("cannot display a value of type `{t}`"),
                                        x.span,
                                    ));
                                }
                            }
                        }
                        self.record(a, Ty::Str);
                    } else {
                        let t = self.expr(a, None);
                        if !(t.is_int() || matches!(t, Ty::Bool | Ty::Str | Ty::Error | Ty::Never)) {
                            self.err(Diagnostic::error(
                                "T0021",
                                format!("cannot display a value of type `{t}`"),
                                a.span,
                            ));
                        }
                    }
                }
                Builtin::Assert => {
                    let t = self.expr(a, Some(Ty::Bool));
                    self.expect_ty(a, t, Ty::Bool);
                }
            }
            return Ty::Unit;
        }
        let target = match module {
            Some((m, m_span)) => {
                if *m != self.module && !self.boards.iter().any(|b| b == m) {
                    self.err(
                        Diagnostic::error("T0032", format!("module `{m}` is not boarded here"), *m_span)
                            .label("unknown module")
                            .help(format!("Import it at the top of this file: `board {m};`")),
                    );
                    for a in args {
                        self.expr(a, None);
                    }
                    return Ty::Error;
                }
                qualified(m, callee)
            }
            None => qualified(&self.module, callee),
        };
        let Some(sig) = self.info.fns.get(&target).cloned() else {
            let shown = module.map_or(callee.to_string(), |(m, _)| format!("{m}.{callee}"));
            let mut d =
                Diagnostic::error("T0020", format!("cannot find function `{shown}`"), callee_span).label("not found");
            if callee == "print" || callee == "println" {
                d = d.help("Train prints with `say(...)`.");
            }
            self.err(d);
            for a in args {
                self.expr(a, None);
            }
            return Ty::Error;
        };
        if let Some((m, _)) = module.filter(|(m, _)| *m != self.module) {
            if !sig.public {
                self.err(
                    Diagnostic::error("T0033", format!("function `{m}.{callee}` is private"), callee_span)
                        .label("not visible outside its carriage")
                        .help(format!("Mark it public in `{m}.carriage`: `pub fn {callee}(...)`.")),
                );
            }
        }
        self.info.call_targets.insert(call.id, target);
        if sig.params.len() != args.len() {
            self.err(
                Diagnostic::error(
                    "T0023",
                    format!("`{callee}` takes {} argument(s) but {} were supplied", sig.params.len(), args.len()),
                    span,
                )
                .label("wrong number of arguments"),
            );
        }
        for (i, a) in args.iter().enumerate() {
            let want = sig.params.get(i).copied();
            let t = self.expr(a, want);
            if let Some(w) = want {
                self.expect_ty(a, t, w);
            }
        }
        sig.ret
    }
}

#[cfg(test)]
mod tests;
