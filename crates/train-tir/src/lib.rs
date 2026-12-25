//! TIR, the Train intermediate representation: a typed control-flow graph
//! over locals and places, built from the type-checked AST after
//! monomorphisation (see docs/TIR.md).
//!
//! Every type in TIR is concrete. Operations that can panic (checked integer
//! arithmetic, conversions, array indexing) are marked as such and checked by
//! code generation; `assert` is an explicit terminator.
#![forbid(unsafe_code)]

use std::fmt::{self, Write as _};

use train_ast::BinOp;
use train_diagnostics::Span;
use train_types::{BuiltinOp, RawOp, Ty, TypeInfo};

mod build;
mod lifetime;
mod ownership;
mod tasks;
pub use lifetime::cleanup_points;
pub use ownership::check_moves;

/// Task-handle diagnostics for user code: every `spawn` handle must be
/// awaited or cancelled exactly once on every path and used for nothing else.
pub fn check_tasks(program: &Program, info: &TypeInfo) -> Vec<train_diagnostics::Diagnostic> {
    program
        .bodies
        .iter()
        .filter_map(|body| {
            let message = tasks::validate_handles(body, info).err()?;
            // Drop the internal block label (`bb3: ...`).
            let message = match message.split_once(": ") {
                Some((label, rest)) if label.starts_with("bb") => rest.to_string(),
                _ => message,
            };
            let name = if body.is_main { "depart".to_string() } else { format!("`{}`", body.key) };
            Some(
                train_diagnostics::Diagnostic::error("T0087", format!("task handle misuse in {name}: {message}"), body.span)
                    .help("Every `spawn` handle must be awaited or cancelled exactly once on every path, and used only with `await` or `cancel`."),
            )
        })
        .collect()
}

pub use build::{build_program, LocateFn};

#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash, PartialOrd, Ord)]
pub struct Local(pub u32);

#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub struct BlockId(pub u32);

/// A whole program: one body per concrete function and `depart`.
#[derive(Debug, Default)]
pub struct Program {
    pub bodies: Vec<Body>,
}

#[derive(Debug)]
pub struct Body {
    /// `TypeInfo::fns` key (`depart` for the entry point).
    pub key: String,
    /// Object symbol name.
    pub symbol: String,
    /// `_0` is the return place; `_1 ..= _arg_count` are the parameters
    /// (`self` first for methods).
    pub locals: Vec<LocalDecl>,
    pub arg_count: usize,
    pub blocks: Vec<Block>,
    /// The program entry point, which returns exit status 0.
    pub is_main: bool,
    /// A `&mut self` method: `_1` is returned after the result and the
    /// caller writes it back.
    pub writeback: bool,
    pub span: Span,
}

#[derive(Debug, Clone)]
pub struct LocalDecl {
    pub ty: Ty,
    pub name: Option<String>,
}

#[derive(Debug, Clone)]
pub struct Block {
    pub stmts: Vec<Statement>,
    pub term: Terminator,
}

#[derive(Debug, Clone)]
pub struct Statement {
    pub kind: StmtKind,
    pub span: Span,
}

#[derive(Debug, Clone)]
pub enum StmtKind {
    Assign(Place, Rvalue),
    /// Write values of displayable types to standard output, as one unit.
    Print(Vec<Operand>),
    /// An intrinsic that modifies the `String`/`Vec` at `place` (making its
    /// buffer unique first), optionally producing a value into `dest`.
    MutIntrinsic {
        op: Intrinsic,
        place: Place,
        args: Vec<Operand>,
        dest: Option<Place>,
    },
    /// Static ownership events. These never load or invalidate native memory.
    Read(Local),
    Moved(Local),
    StorageLive(Local),
    StorageDead(Local),
}

#[derive(Debug, Clone, PartialEq)]
pub struct Place {
    pub local: Local,
    pub proj: Vec<Proj>,
}

impl Place {
    pub fn local(l: Local) -> Place {
        Place { local: l, proj: Vec::new() }
    }

    pub fn project(&self, p: Proj) -> Place {
        let mut proj = self.proj.clone();
        proj.push(p);
        Place { local: self.local, proj }
    }
}

#[derive(Debug, Clone, PartialEq)]
pub enum Proj {
    /// Struct field by declaration index.
    Field(u32),
    /// Array element; the index is a local of any integer type. Bounds are
    /// checked at the use (index out of bounds panics).
    Index(Local),
    /// Payload field of an enum value known to be the given variant. Only
    /// readable, and only after a tag test.
    VariantField { variant: u32, field: u32 },
}

#[derive(Debug, Clone, PartialEq)]
pub enum Operand {
    Copy(Place),
    Const(Const),
}

#[derive(Debug, Clone, PartialEq)]
pub enum Const {
    Int(Ty, i128),
    Float(Ty, f64),
    Bool(bool),
    Char(u32),
    /// A static string literal.
    Str(String),
    Unit,
    /// The value of an expression that never completes (type `!`). Only
    /// reachable in dead code; lowered as zeros of whatever type is needed.
    Undef,
    /// The C entry point of the exported function with this symbol, passed
    /// where a C import takes a function of this type.
    CFn(String, Ty),
}

#[derive(Debug, Clone)]
pub enum Rvalue {
    Use(Operand),
    /// Integer arithmetic is checked (panics on overflow and division by
    /// zero); float arithmetic is IEEE. `And`/`Or` here are plain boolean
    /// operations on already evaluated operands.
    Binary(BinOp, Operand, Operand),
    /// Checked negation (integers) or IEEE negation (floats).
    Neg(Operand),
    Not(Operand),
    /// Checked `as` conversion to the type.
    Cast(Operand, Ty),
    Aggregate(AggKind, Vec<Operand>),
    /// `[value; count]` of the array type.
    Repeat(Operand, u64, Ty),
    /// The variant index of an enum place.
    Discriminant(Place),
    /// A built-in operation producing a value (receiver first, if any).
    Intrinsic(Intrinsic, Vec<Operand>),
    /// A function value for the body `key` (whose first parameter is the
    /// environment), capturing copies of the operands.
    Closure(String, Vec<Operand>),
    /// In a closure body: the captured value starting at this leaf of the
    /// environment (local `_1`), with the destination's type.
    Capture(u32),
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Intrinsic {
    Op(BuiltinOp),
    /// A raw storage primitive (RFC 0004); the operands are its arguments.
    Raw(RawOp),
    /// Append the display form of the argument to a `String`.
    PushDisplay,
}

#[derive(Debug, Clone)]
pub enum AggKind {
    /// Fields in declaration order.
    Struct(Ty),
    Variant {
        enum_ty: Ty,
        index: u32,
    },
    Array(Ty),
}

#[derive(Debug, Clone)]
pub enum Terminator {
    Goto(BlockId),
    If {
        cond: Operand,
        then: BlockId,
        else_: BlockId,
    },
    /// Call a function by `TypeInfo::fns` key. For a `&mut self` method,
    /// `writeback` is the receiver place, passed first and updated after.
    Call {
        func: String,
        args: Vec<Operand>,
        dest: Place,
        writeback: Option<Place>,
        /// A call through a function value at this place. `func` is then
        /// empty; the environment is passed before `args`.
        indirect: Option<Place>,
        next: BlockId,
        span: Span,
    },
    /// Panic with `message` unless `cond` is true.
    Assert {
        cond: Operand,
        message: String,
        next: BlockId,
        span: Span,
    },
    Return,
    Unreachable,
}

impl Body {
    pub fn local_ty(&self, l: Local) -> Ty {
        self.locals[l.0 as usize].ty
    }

    /// The type of a place.
    pub fn place_ty(&self, info: &TypeInfo, p: &Place) -> Ty {
        let mut ty = self.local_ty(p.local);
        for proj in &p.proj {
            ty = match (proj, ty) {
                (Proj::Field(i), Ty::Struct(s)) => info.structs[s as usize].fields[*i as usize].1,
                (Proj::Index(_), t) => info.array(t).map(|a| a.0).or_else(|| info.elem(t)).unwrap_or(Ty::Error),
                (Proj::VariantField { variant, field }, Ty::Enum(e)) => {
                    info.enums[e as usize].variants[*variant as usize].1[*field as usize]
                }
                _ => Ty::Error,
            };
        }
        ty
    }

    /// The type of an operand (`Never` for `Undef`).
    pub fn operand_ty(&self, info: &TypeInfo, o: &Operand) -> Ty {
        match o {
            Operand::Copy(p) => self.place_ty(info, p),
            Operand::Const(c) => match c {
                Const::Int(t, _) | Const::Float(t, _) => *t,
                Const::Bool(_) => Ty::Bool,
                Const::Char(_) => Ty::Char,
                Const::Str(_) => Ty::Str,
                Const::Unit => Ty::Unit,
                Const::Undef => Ty::Never,
                Const::CFn(_, ty) => *ty,
            },
        }
    }

    pub fn successors(term: &Terminator) -> Vec<BlockId> {
        match term {
            Terminator::Goto(b) => vec![*b],
            Terminator::If { then, else_, .. } => vec![*then, *else_],
            Terminator::Call { next, .. } | Terminator::Assert { next, .. } => vec![*next],
            Terminator::Return | Terminator::Unreachable => Vec::new(),
        }
    }
}

/// Structural checks: block targets exist, places are well typed, writes
/// never go through `VariantField`, calls name known functions.
pub fn validate(program: &Program, info: &TypeInfo) -> Result<(), String> {
    for body in &program.bodies {
        let err = |m: String| Err(format!("TIR validation failed in `{}`: {m}", body.key));
        let n = body.blocks.len() as u32;
        let check_place = |p: &Place, write: bool| -> Result<(), String> {
            if p.local.0 as usize >= body.locals.len() {
                return Err(format!("unknown local _{}", p.local.0));
            }
            for proj in &p.proj {
                if let Proj::Index(i) = proj {
                    if i.0 as usize >= body.locals.len() || !body.local_ty(*i).is_int() {
                        return Err(format!("bad index local _{}", i.0));
                    }
                }
                if write && matches!(proj, Proj::VariantField { .. }) {
                    return Err("assignment through a variant field".into());
                }
            }
            if body.place_ty(info, p) == Ty::Error {
                return Err(format!("ill-typed place {}", show_place(p)));
            }
            Ok(())
        };
        let check_op = |o: &Operand| match o {
            Operand::Copy(p) => check_place(p, false),
            Operand::Const(_) => Ok(()),
        };
        for (bi, block) in body.blocks.iter().enumerate() {
            for s in &block.stmts {
                let r = match &s.kind {
                    StmtKind::Assign(p, rv) => check_place(p, true).and_then(|_| match rv {
                        Rvalue::Use(o)
                        | Rvalue::Neg(o)
                        | Rvalue::Not(o)
                        | Rvalue::Cast(o, _)
                        | Rvalue::Repeat(o, _, _) => check_op(o),
                        Rvalue::Binary(_, a, b) => check_op(a).and_then(|_| check_op(b)),
                        Rvalue::Aggregate(_, ops) | Rvalue::Intrinsic(_, ops) => ops.iter().try_for_each(check_op),
                        Rvalue::Closure(key, ops) if info.fns.contains_key(key) => ops.iter().try_for_each(check_op),
                        Rvalue::Closure(key, _) => Err(format!("closure of unknown `{key}`")),
                        Rvalue::Capture(_) => Ok(()),
                        Rvalue::Discriminant(p) => check_place(p, false),
                    }),
                    StmtKind::Print(ops) => ops.iter().try_for_each(check_op),
                    StmtKind::MutIntrinsic { place, args, dest, .. } => check_place(place, true)
                        .and_then(|_| args.iter().try_for_each(check_op))
                        .and_then(|_| dest.as_ref().map_or(Ok(()), |d| check_place(d, true))),
                    StmtKind::Read(l) | StmtKind::Moved(l) => check_place(&Place::local(*l), false),
                    StmtKind::StorageLive(_) | StmtKind::StorageDead(_) => Ok(()),
                };
                if let Err(m) = r {
                    return err(format!("bb{bi}: {m}"));
                }
            }
            for t in Body::successors(&block.term) {
                if t.0 >= n {
                    return err(format!("bb{bi} jumps to missing bb{}", t.0));
                }
            }
            match &block.term {
                Terminator::Call { func, args, dest, writeback, indirect, .. } => {
                    match indirect {
                        Some(callee) => {
                            if !matches!(body.place_ty(info, callee), Ty::Fn(_)) {
                                return err(format!("bb{bi} calls a value that is not a function"));
                            }
                            if let Err(m) = check_place(callee, false) {
                                return err(format!("bb{bi}: {m}"));
                            }
                        }
                        None if !info.fns.contains_key(func) => return err(format!("bb{bi} calls unknown `{func}`")),
                        None => {}
                    }
                    let r = args
                        .iter()
                        .try_for_each(check_op)
                        .and_then(|_| check_place(dest, true))
                        .and_then(|_| writeback.as_ref().map_or(Ok(()), |w| check_place(w, true)));
                    if let Err(m) = r {
                        return err(format!("bb{bi}: {m}"));
                    }
                }
                Terminator::If { cond, .. } | Terminator::Assert { cond, .. } => {
                    if let Err(m) = check_op(cond) {
                        return err(format!("bb{bi}: {m}"));
                    }
                }
                _ => {}
            }
        }
        if let Err(m) = tasks::validate_handles(body, info) {
            return err(m);
        }
    }
    if let Some(error) = check_moves(program).first() {
        return Err(error.message.clone());
    }
    Ok(())
}

fn show_place(p: &Place) -> String {
    let mut s = format!("_{}", p.local.0);
    for proj in &p.proj {
        match proj {
            Proj::Field(i) => write!(s, ".{i}").unwrap(),
            Proj::Index(l) => write!(s, "[_{}]", l.0).unwrap(),
            Proj::VariantField { variant, field } => write!(s, ".v{variant}.{field}").unwrap(),
        }
    }
    s
}

impl fmt::Display for Operand {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Operand::Copy(p) => write!(f, "copy {}", show_place(p)),
            Operand::Const(c) => match c {
                Const::Int(t, v) => write!(f, "const {v}_{t}"),
                Const::Float(t, v) => write!(f, "const {v:?}_{t}"),
                Const::Bool(b) => write!(f, "const {b}"),
                Const::Char(c) => write!(f, "const {:?}", char::from_u32(*c).unwrap_or('?')),
                Const::Str(s) => write!(f, "const {s:?}"),
                Const::Unit => write!(f, "const ()"),
                Const::Undef => write!(f, "undef"),
                Const::CFn(symbol, _) => write!(f, "extern {symbol}"),
            },
        }
    }
}

/// Text form of a program, for `trainc --emit tir` and tests.
pub fn print(program: &Program) -> String {
    let mut out = String::new();
    for body in &program.bodies {
        let params: Vec<String> = (1..=body.arg_count).map(|i| format!("_{i}: {}", body.locals[i].ty)).collect();
        writeln!(out, "fn {}({}) -> {} {{", body.key, params.join(", "), body.locals[0].ty).unwrap();
        for (i, l) in body.locals.iter().enumerate().skip(body.arg_count + 1) {
            let name = l.name.as_deref().map(|n| format!("  // {n}")).unwrap_or_default();
            writeln!(out, "    let _{i}: {};{name}", l.ty).unwrap();
        }
        for (bi, b) in body.blocks.iter().enumerate() {
            writeln!(out, "    bb{bi}: {{").unwrap();
            for s in &b.stmts {
                let text = match &s.kind {
                    StmtKind::Assign(p, rv) => format!("{} = {};", show_place(p), show_rvalue(rv)),
                    StmtKind::Print(ops) => {
                        format!("print({});", ops.iter().map(|o| o.to_string()).collect::<Vec<_>>().join(", "))
                    }
                    StmtKind::MutIntrinsic { op, place, args, dest } => {
                        let a: Vec<String> = args.iter().map(|a| a.to_string()).collect();
                        let d = dest.as_ref().map(|d| format!("{} = ", show_place(d))).unwrap_or_default();
                        format!("{d}{op:?}(&mut {}, {});", show_place(place), a.join(", "))
                    }
                    StmtKind::Read(l) => format!("read(_{});", l.0),
                    StmtKind::Moved(l) => format!("moved(_{});", l.0),
                    StmtKind::StorageLive(l) => format!("storage_live(_{});", l.0),
                    StmtKind::StorageDead(l) => format!("storage_dead(_{});", l.0),
                };
                writeln!(out, "        {text}").unwrap();
            }
            let t = match &b.term {
                Terminator::Goto(t) => format!("goto bb{};", t.0),
                Terminator::If { cond, then, else_ } => format!("if {cond} -> [bb{}, bb{}];", then.0, else_.0),
                Terminator::Call { func, args, dest, writeback, next, indirect, .. } => {
                    let a: Vec<String> = args.iter().map(|a| a.to_string()).collect();
                    let wb = writeback.as_ref().map(|w| format!(" writeback {}", show_place(w))).unwrap_or_default();
                    let callee = indirect.as_ref().map_or(func.clone(), |p| format!("(*{})", show_place(p)));
                    format!("{} = {callee}({}){wb} -> bb{};", show_place(dest), a.join(", "), next.0)
                }
                Terminator::Assert { cond, message, next, .. } => {
                    format!("assert({cond}, {message:?}) -> bb{};", next.0)
                }
                Terminator::Return => "return;".into(),
                Terminator::Unreachable => "unreachable;".into(),
            };
            writeln!(out, "        {t}").unwrap();
            writeln!(out, "    }}").unwrap();
        }
        writeln!(out, "}}").unwrap();
    }
    out
}

fn show_rvalue(rv: &Rvalue) -> String {
    match rv {
        Rvalue::Use(o) => o.to_string(),
        Rvalue::Binary(op, a, b) => format!("{}({a}, {b})", op.symbol()),
        Rvalue::Neg(o) => format!("neg({o})"),
        Rvalue::Not(o) => format!("not({o})"),
        Rvalue::Cast(o, t) => format!("{o} as {t}"),
        Rvalue::Aggregate(k, ops) => {
            let a: Vec<String> = ops.iter().map(|o| o.to_string()).collect();
            match k {
                AggKind::Struct(t) => format!("{t} {{ {} }}", a.join(", ")),
                AggKind::Variant { enum_ty, index } => format!("{enum_ty}::v{index}({})", a.join(", ")),
                AggKind::Array(_) => format!("[{}]", a.join(", ")),
            }
        }
        Rvalue::Repeat(o, n, _) => format!("[{o}; {n}]"),
        Rvalue::Discriminant(p) => format!("discriminant({})", show_place(p)),
        Rvalue::Closure(key, ops) => {
            let a: Vec<String> = ops.iter().map(|o| o.to_string()).collect();
            format!("closure {key}[{}]", a.join(", "))
        }
        Rvalue::Capture(leaf) => format!("capture({leaf})"),
        Rvalue::Intrinsic(op, ops) => {
            let a: Vec<String> = ops.iter().map(|o| o.to_string()).collect();
            format!("{op:?}({})", a.join(", "))
        }
    }
}

#[cfg(test)]
mod tests;
