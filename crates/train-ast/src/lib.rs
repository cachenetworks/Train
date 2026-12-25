//! Abstract syntax tree for Train.
//!
//! Every expression and pattern carries a unique [`ExprId`] so later passes
//! (type checking, code generation) can attach information without mutating
//! the tree.
#![forbid(unsafe_code)]

use train_diagnostics::Span;

#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash, PartialOrd, Ord)]
pub struct ExprId(pub u32);

#[derive(Clone, Debug)]
pub struct Program {
    pub items: Vec<Item>,
}

/// One source file after parsing, as part of a multi-file program.
#[derive(Clone, Debug)]
pub struct Module {
    /// `main` for the entry file, otherwise the `carriage` name.
    pub name: String,
    pub file: train_diagnostics::FileId,
    pub items: Vec<Item>,
}

impl Module {
    /// Modules imported with `board`, in source order.
    pub fn boards(&self) -> impl Iterator<Item = (&str, Span)> {
        self.items.iter().filter_map(|i| match i {
            Item::Board { name, span } => Some((name.as_str(), *span)),
            _ => None,
        })
    }
}

#[derive(Clone, Debug)]
pub enum Item {
    Fn(FnDecl),
    Struct(StructDecl),
    Enum(EnumDecl),
    Impl(ImplBlock),
    Trait(TraitDecl),
    /// `carriage name;`: declares the module a `.carriage` file defines.
    Carriage {
        name: String,
        span: Span,
    },
    /// `board name;`: imports a module.
    Board {
        name: String,
        span: Span,
    },
    /// The program entry point: `depart { ... }`.
    Depart {
        body: Block,
        span: Span,
    },
}

/// How a method receives `self`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Receiver {
    /// `self`
    Value,
    /// `&self`
    Ref,
    /// `&mut self`
    RefMut,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum FunctionKind {
    Train,
    Async,
    Foreign,
    Signal,
}
#[derive(Clone, Debug)]
pub struct FnDecl {
    pub kind: FunctionKind,
    pub unsafe_fn: bool,
    /// A C import that takes more arguments after its parameters: `...`.
    pub variadic: bool,
    /// Declared `pub`: callable from other modules.
    pub public: bool,
    /// Declared `pub extern "C"`: also callable from C, by its bare name.
    pub exported: bool,
    pub name: String,
    pub name_span: Span,
    /// Type parameters: `fn name<T, U>(...)`.
    pub generics: Vec<(String, Span)>,
    /// Trait bounds on the type parameters: `<T: Show + Count>`.
    pub bounds: Vec<Bound>,
    /// `self` parameter, if the function is a method.
    pub receiver: Option<(Receiver, Span)>,
    pub params: Vec<Param>,
    pub ret: Option<TypeExpr>,
    pub body: Block,
    pub span: Span,
}

#[derive(Clone, Debug)]
pub struct Param {
    pub name: String,
    pub mutable: bool,
    pub ty: TypeExpr,
    pub span: Span,
}

#[derive(Clone, Debug)]
pub struct StructDecl {
    pub public: bool,
    /// `extern "C" struct`: in memory it has the layout of C.
    pub extern_c: bool,
    /// `extern "C" union`; also `extern_c`.
    pub union: bool,
    pub name: String,
    pub name_span: Span,
    /// Type parameters: `struct Name<T, U>`.
    pub generics: Vec<(String, Span)>,
    pub fields: Vec<FieldDecl>,
    pub span: Span,
}

#[derive(Clone, Debug)]
pub struct FieldDecl {
    /// Declared `pub`: readable and writable from other modules.
    pub public: bool,
    pub name: String,
    pub ty: TypeExpr,
    pub span: Span,
}

#[derive(Clone, Debug)]
pub struct EnumDecl {
    pub public: bool,
    pub name: String,
    pub name_span: Span,
    /// Type parameters: `enum Name<T>`.
    pub generics: Vec<(String, Span)>,
    pub variants: Vec<VariantDecl>,
    pub span: Span,
}

#[derive(Clone, Debug)]
pub struct VariantDecl {
    pub name: String,
    /// Positional payload types; empty for a unit variant.
    pub fields: Vec<TypeExpr>,
    pub span: Span,
}

/// `param: Trait` in a type parameter list.
#[derive(Clone, Debug)]
pub struct Bound {
    pub param: String,
    pub trait_module: Option<(String, Span)>,
    pub trait_name: String,
    pub span: Span,
}

/// `trait Name { fn method(&self, ...) -> R; ... }`
#[derive(Clone, Debug)]
pub struct TraitDecl {
    pub public: bool,
    pub name: String,
    pub name_span: Span,
    /// Methods. A method without a default body has an empty body.
    pub methods: Vec<FnDecl>,
    /// Whether each method has a default body.
    pub defaults: Vec<bool>,
    pub span: Span,
}

/// `impl Type { fn ... }`
#[derive(Clone, Debug)]
pub struct ImplBlock {
    /// `impl<T> Name<T>`: the block's type parameters.
    pub generics: Vec<(String, Span)>,
    /// `impl<T: Trait> Name<T>`: bounds every method of the block requires.
    pub bounds: Vec<Bound>,
    /// `impl Trait for Type`: the trait being implemented.
    pub trait_: Option<TypeExpr>,
    pub ty: TypeExpr,
    pub methods: Vec<FnDecl>,
    pub span: Span,
}

/// A written type: `name`, `module.name` or `[T; N]`.
#[derive(Clone, Debug)]
pub struct TypeExpr {
    pub module: Option<(String, Span)>,
    /// Empty for an array type.
    pub name: String,
    /// `[elem; len]` when this is an array type.
    pub array: Option<Box<ArrayTypeExpr>>,
    /// Type arguments: `Name<A, B>`.
    pub args: Vec<TypeExpr>,
    pub span: Span,
}

#[derive(Clone, Debug)]
pub struct ArrayTypeExpr {
    pub elem: TypeExpr,
    pub len: u128,
    pub len_span: Span,
}

/// What a `for` loop iterates over.
#[derive(Clone, Debug)]
pub enum ForIter {
    /// `start..end` or `start..=end`
    Range { start: Box<Expr>, end: Box<Expr>, inclusive: bool },
    /// The elements of an array value.
    Array(Box<Expr>),
}

#[derive(Clone, Debug)]
pub struct Block {
    pub unsafe_reason: Option<String>,
    pub stmts: Vec<Stmt>,
    /// Final expression without a trailing `;`, which is the block's value.
    pub tail: Option<Box<Expr>>,
    pub span: Span,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Binding {
    Value,
    Move,
    Shared,
    Exclusive,
}

#[derive(Clone, Debug)]
pub enum Stmt {
    Let { binding: Binding, name: String, name_span: Span, mutable: bool, ty: Option<TypeExpr>, init: Expr, span: Span },
    Expr(Expr),
}

#[derive(Clone, Debug)]
pub struct Expr {
    pub id: ExprId,
    pub kind: ExprKind,
    pub span: Span,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum BinOp {
    Add,
    Sub,
    Mul,
    Div,
    Rem,
    Eq,
    Ne,
    Lt,
    Le,
    Gt,
    Ge,
    And,
    Or,
}

impl BinOp {
    pub fn symbol(self) -> &'static str {
        match self {
            BinOp::Add => "+",
            BinOp::Sub => "-",
            BinOp::Mul => "*",
            BinOp::Div => "/",
            BinOp::Rem => "%",
            BinOp::Eq => "==",
            BinOp::Ne => "!=",
            BinOp::Lt => "<",
            BinOp::Le => "<=",
            BinOp::Gt => ">",
            BinOp::Ge => ">=",
            BinOp::And => "&&",
            BinOp::Or => "||",
        }
    }

    pub fn is_arithmetic(self) -> bool {
        matches!(self, BinOp::Add | BinOp::Sub | BinOp::Mul | BinOp::Div | BinOp::Rem)
    }

    pub fn is_comparison(self) -> bool {
        matches!(self, BinOp::Eq | BinOp::Ne | BinOp::Lt | BinOp::Le | BinOp::Gt | BinOp::Ge)
    }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum UnOp {
    Neg,
    Not,
}

#[derive(Clone, Debug)]
pub enum StrPart {
    Lit(String),
    /// An `{expr}` interpolation hole.
    Expr(Expr),
}

#[derive(Clone, Debug)]
pub struct FieldInit {
    pub name: String,
    pub span: Span,
    pub value: Expr,
}

#[derive(Clone, Debug)]
pub struct Arm {
    pub pattern: Pattern,
    pub body: Expr,
    pub span: Span,
}

#[derive(Clone, Debug)]
pub struct Pattern {
    pub id: ExprId,
    pub kind: PatKind,
    pub span: Span,
}

#[derive(Clone, Debug)]
pub enum PatKind {
    /// `_`
    Wild,
    /// A bare name: a unit variant of the scrutinee's enum if one has this
    /// name, otherwise a new binding.
    Ident(String),
    /// An integer literal, optionally negated.
    Int {
        negative: bool,
        value: u128,
    },
    Bool(bool),
    Char(u32),
    /// `Variant(..)`, `Enum.Variant`, `Enum.Variant(..)` or
    /// `module.Enum.Variant(..)`. `args` is `None` without parentheses.
    Variant {
        path: Vec<(String, Span)>,
        args: Option<Vec<Pattern>>,
    },
}

#[derive(Clone, Debug)]
pub enum ExprKind {
    Int(u128),
    /// A character literal (a Unicode scalar value).
    Char(u32),
    /// A floating-point literal.
    Float(f64),
    Bool(bool),
    Str(Vec<StrPart>),
    Ident(String),
    Unary(UnOp, Box<Expr>),
    Binary(BinOp, Box<Expr>, Box<Expr>),
    /// `target = value` or a compound assignment such as `target += value`.
    Assign {
        op: Option<BinOp>,
        target: Box<Expr>,
        value: Box<Expr>,
    },
    /// `name(args)`
    Call {
        callee: String,
        callee_span: Span,
        args: Vec<Expr>,
    },
    /// `receiver.method(args)`. The receiver may also name a module
    /// (`database.connect()`) or a type (`Locomotive.new()`, `Shape.Circle(1)`);
    /// the type checker decides.
    MethodCall {
        receiver: Box<Expr>,
        method: String,
        method_span: Span,
        args: Vec<Expr>,
    },
    /// `base.name`: a struct field, or a unit enum variant (`Signal.Green`).
    Field {
        base: Box<Expr>,
        name: String,
        name_span: Span,
    },
    /// `Name { field: value, ... }` or `module.Name { ... }`
    StructLit {
        module: Option<(String, Span)>,
        name: String,
        name_span: Span,
        fields: Vec<FieldInit>,
    },
    Match {
        scrutinee: Box<Expr>,
        arms: Vec<Arm>,
    },
    If {
        cond: Box<Expr>,
        then: Block,
        else_: Option<Box<Expr>>,
    },
    While {
        cond: Box<Expr>,
        body: Block,
    },
    Loop {
        body: Block,
    },
    /// `for name in iter { body }`. `name` is `None` for `_`. The loop
    /// variable is bound under this expression's id.
    For {
        name: Option<String>,
        name_span: Span,
        iter: ForIter,
        body: Block,
    },
    /// `[a, b, c]`
    ArrayLit(Vec<Expr>),
    /// `[value; count]`
    ArrayRepeat {
        value: Box<Expr>,
        count: u128,
        count_span: Span,
    },
    /// `expr as Type`
    Cast {
        expr: Box<Expr>,
        ty: TypeExpr,
    },
    /// `base[index]`
    Index {
        base: Box<Expr>,
        index: Box<Expr>,
    },
    Break,
    Continue,
    Return(Option<Box<Expr>>),
    Block(Block),
    /// A closure value: `|x: i64| x + n`. Captures are copied when the
    /// closure is created (RFC 0003).
    Closure {
        params: Vec<ClosureParam>,
        body: Box<Expr>,
    },
    /// Placeholder produced by parser error recovery.
    Error,
}

#[derive(Clone, Debug)]
pub struct ClosureParam {
    pub name: String,
    pub ty: Option<TypeExpr>,
    pub span: Span,
}

impl FnDecl {
    /// A copy of this function whose expressions and patterns get fresh ids
    /// starting at `*next`. Used to instantiate generic functions.
    pub fn renumbered(&self, next: &mut u32) -> FnDecl {
        let mut f = self.clone();
        renumber_block(&mut f.body, next);
        f
    }
}

fn fresh(id: &mut ExprId, next: &mut u32) {
    *id = ExprId(*next);
    *next += 1;
}

fn renumber_block(b: &mut Block, next: &mut u32) {
    for s in &mut b.stmts {
        match s {
            Stmt::Let { init, .. } => renumber_expr(init, next),
            Stmt::Expr(e) => renumber_expr(e, next),
        }
    }
    if let Some(t) = &mut b.tail {
        renumber_expr(t, next);
    }
}

fn renumber_pattern(p: &mut Pattern, next: &mut u32) {
    fresh(&mut p.id, next);
    if let PatKind::Variant { args: Some(args), .. } = &mut p.kind {
        for a in args {
            renumber_pattern(a, next);
        }
    }
}

pub fn renumber_expr(e: &mut Expr, next: &mut u32) {
    fresh(&mut e.id, next);
    match &mut e.kind {
        ExprKind::Int(_)
        | ExprKind::Char(_)
        | ExprKind::Float(_)
        | ExprKind::Bool(_)
        | ExprKind::Ident(_)
        | ExprKind::Break
        | ExprKind::Continue
        | ExprKind::Error => {}
        ExprKind::Closure { body, .. } => renumber_expr(body, next),
        ExprKind::Str(parts) => {
            for p in parts {
                if let StrPart::Expr(x) = p {
                    renumber_expr(x, next);
                }
            }
        }
        ExprKind::Unary(_, x) | ExprKind::Cast { expr: x, .. } => renumber_expr(x, next),
        ExprKind::ArrayRepeat { value: x, .. } | ExprKind::Field { base: x, .. } => renumber_expr(x, next),
        ExprKind::Binary(_, l, r)
        | ExprKind::Assign { target: l, value: r, .. }
        | ExprKind::Index { base: l, index: r } => {
            renumber_expr(l, next);
            renumber_expr(r, next);
        }
        ExprKind::Call { args, .. } | ExprKind::ArrayLit(args) => {
            for a in args {
                renumber_expr(a, next);
            }
        }
        ExprKind::MethodCall { receiver, args, .. } => {
            renumber_expr(receiver, next);
            for a in args {
                renumber_expr(a, next);
            }
        }
        ExprKind::StructLit { fields, .. } => {
            for f in fields {
                renumber_expr(&mut f.value, next);
            }
        }
        ExprKind::Match { scrutinee, arms } => {
            renumber_expr(scrutinee, next);
            for a in arms {
                renumber_pattern(&mut a.pattern, next);
                renumber_expr(&mut a.body, next);
            }
        }
        ExprKind::If { cond, then, else_ } => {
            renumber_expr(cond, next);
            renumber_block(then, next);
            if let Some(x) = else_ {
                renumber_expr(x, next);
            }
        }
        ExprKind::While { cond, body } => {
            renumber_expr(cond, next);
            renumber_block(body, next);
        }
        ExprKind::Loop { body } | ExprKind::Block(body) => renumber_block(body, next),
        ExprKind::For { iter, body, .. } => {
            match iter {
                ForIter::Range { start, end, .. } => {
                    renumber_expr(start, next);
                    renumber_expr(end, next);
                }
                ForIter::Array(x) => renumber_expr(x, next),
            }
            renumber_block(body, next);
        }
        ExprKind::Return(v) => {
            if let Some(x) = v {
                renumber_expr(x, next);
            }
        }
    }
}

impl Expr {
    /// Block-like expressions may appear as statements without a `;`.
    pub fn is_block_like(&self) -> bool {
        matches!(
            self.kind,
            ExprKind::If { .. }
                | ExprKind::While { .. }
                | ExprKind::Loop { .. }
                | ExprKind::For { .. }
                | ExprKind::Block(_)
                | ExprKind::Match { .. }
        )
    }
}
