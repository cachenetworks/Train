//! Abstract syntax tree for Train.
//!
//! Every expression carries a unique [`ExprId`] so later passes (type
//! checking, code generation) can attach information without mutating the
//! tree.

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

#[derive(Clone, Debug)]
pub struct FnDecl {
    /// Declared `pub`: callable from other modules.
    pub public: bool,
    pub name: String,
    pub name_span: Span,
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

/// A written type. Only named types exist in this version.
#[derive(Clone, Debug)]
pub struct TypeExpr {
    pub name: String,
    pub span: Span,
}

#[derive(Clone, Debug)]
pub struct Block {
    pub stmts: Vec<Stmt>,
    /// Final expression without a trailing `;`, which is the block's value.
    pub tail: Option<Box<Expr>>,
    pub span: Span,
}

#[derive(Clone, Debug)]
pub enum Stmt {
    Let { name: String, name_span: Span, mutable: bool, ty: Option<TypeExpr>, init: Expr, span: Span },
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
pub enum ExprKind {
    Int(u128),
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
    Call {
        /// `module.callee(...)`: the module qualifier, if any.
        module: Option<(String, Span)>,
        callee: String,
        callee_span: Span,
        args: Vec<Expr>,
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
    Break,
    Continue,
    Return(Option<Box<Expr>>),
    Block(Block),
    /// Placeholder produced by parser error recovery.
    Error,
}

impl Expr {
    /// Block-like expressions may appear as statements without a `;`.
    pub fn is_block_like(&self) -> bool {
        matches!(self.kind, ExprKind::If { .. } | ExprKind::While { .. } | ExprKind::Loop { .. } | ExprKind::Block(_))
    }
}
