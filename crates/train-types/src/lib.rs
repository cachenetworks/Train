//! Name resolution and type checking for Train.
//!
//! Produces a [`TypeInfo`] side table keyed by [`ExprId`] that code
//! generation consumes. Checking never stops at the first error.
#![forbid(unsafe_code)]

use std::cell::RefCell;
use std::collections::{HashMap, HashSet};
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
    /// IEEE 754 binary32.
    F32,
    /// IEEE 754 binary64.
    F64,
    Bool,
    /// A Unicode scalar value.
    Char,
    /// A string literal: immutable, statically allocated UTF-8.
    Str,
    Unit,
    /// The type of expressions that never produce a value (`return`, `break`,
    /// a `loop` without `break`). Coerces to every type.
    Never,
    /// Placeholder after an error, suppressing cascading diagnostics.
    Error,
    /// A user-defined struct, indexing [`TypeInfo::structs`].
    Struct(u32),
    /// A user-defined enum, indexing [`TypeInfo::enums`].
    Enum(u32),
    /// A fixed-size array `[T; N]`, indexing [`TypeInfo::arrays`].
    Array(u32),
    /// An owned, growable UTF-8 string.
    String,
    /// A growable sequence `Vec<T>`, indexing [`TypeInfo::elems`].
    Vec(u32),
    /// A read-only snapshot `Slice<T>` of part of a vector, indexing [`TypeInfo::elems`].
    Slice(u32),
    /// A type parameter of a generic function while its body is checked
    /// generically, indexing [`TypeInfo::params`]. Never reaches codegen.
    Param(u32),
    /// A function value `fn(A, B) -> R`, indexing [`TypeInfo::fn_types`].
    /// Two leaves at runtime: code pointer and capture environment.
    Fn(u32),
}

/// `Ty::Vec` id standing for `Vec` itself in `Vec.new()` and `Vec.from(..)`.
const VEC_TEMPLATE: u32 = u32::MAX;

/// Upper bound on generic instantiations, which catches polymorphic recursion.
pub const MAX_INSTANCES: usize = 1000;

/// The most scalar values ("leaves") a single type may hold. Values are
/// flattened into leaves by code generation, so this bounds generated code size.
pub const MAX_LEAVES: u64 = 4096;

thread_local! {
    /// Names of user-defined types for `Display`, set by the checker for the
    /// program currently being compiled on this thread.
    static TYPE_NAMES: RefCell<(Vec<String>, Vec<String>)> = const { RefCell::new((Vec::new(), Vec::new())) };
    /// Element type and length of each interned array type, for `Display`.
    static ARRAY_TYPES: RefCell<Vec<(Ty, u64)>> = const { RefCell::new(Vec::new()) };
    /// Element types of `Vec`/`Slice` types, for `Display`.
    static ELEM_TYPES: RefCell<Vec<Ty>> = const { RefCell::new(Vec::new()) };
    /// Parameter and result types of function types, for `Display`.
    static FN_TYPES: RefCell<Vec<(Vec<Ty>, Ty)>> = const { RefCell::new(Vec::new()) };
    /// Names of type parameters, for `Display`.
    static PARAM_NAMES: RefCell<Vec<String>> = const { RefCell::new(Vec::new()) };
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
            "f32" => Ty::F32,
            "f64" => Ty::F64,
            "bool" => Ty::Bool,
            "char" => Ty::Char,
            "str" => Ty::Str,
            _ => return None,
        })
    }

    pub fn is_int(self) -> bool {
        self.int_bits().is_some()
    }

    pub fn is_float(self) -> bool {
        matches!(self, Ty::F32 | Ty::F64)
    }

    /// Integers and floats: types with arithmetic operators.
    pub fn is_numeric(self) -> bool {
        self.is_int() || self.is_float()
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

    fn displayable(self) -> bool {
        self.is_numeric() || matches!(self, Ty::Bool | Ty::Char | Ty::Str | Ty::String | Ty::Error | Ty::Never)
    }
}

impl fmt::Display for Ty {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        let user = |i: u32, structs: bool| {
            TYPE_NAMES.with(|n| {
                let n = n.borrow();
                let list = if structs { &n.0 } else { &n.1 };
                list.get(i as usize).cloned().unwrap_or_else(|| format!("type#{i}"))
            })
        };
        match self {
            Ty::Struct(i) => f.write_str(&user(*i, true)),
            Ty::Enum(i) => f.write_str(&user(*i, false)),
            Ty::Param(i) => {
                f.write_str(&PARAM_NAMES.with(|n| n.borrow().get(*i as usize).cloned().unwrap_or_default()))
            }
            Ty::String => f.write_str("String"),
            Ty::Vec(i) | Ty::Slice(i) => {
                let kind = if matches!(self, Ty::Vec(_)) { "Vec" } else { "Slice" };
                match ELEM_TYPES.with(|a| a.borrow().get(*i as usize).copied()) {
                    Some(elem) => write!(f, "{kind}<{elem}>"),
                    None => write!(f, "{kind}"),
                }
            }
            Ty::Fn(i) => match FN_TYPES.with(|a| a.borrow().get(*i as usize).cloned()) {
                Some((params, ret)) => {
                    let list: Vec<String> = params.iter().map(|p| p.to_string()).collect();
                    write!(f, "fn({})", list.join(", "))?;
                    if ret != Ty::Unit {
                        write!(f, " -> {ret}")?;
                    }
                    Ok(())
                }
                None => write!(f, "fn#{i}"),
            },
            Ty::Array(i) => match ARRAY_TYPES.with(|a| a.borrow().get(*i as usize).copied()) {
                Some((elem, len)) => write!(f, "[{elem}; {len}]"),
                None => write!(f, "array#{i}"),
            },
            _ => f.write_str(match self {
                Ty::I8 => "i8",
                Ty::I16 => "i16",
                Ty::I32 => "i32",
                Ty::I64 => "i64",
                Ty::U8 => "u8",
                Ty::U16 => "u16",
                Ty::U32 => "u32",
                Ty::U64 => "u64",
                Ty::F32 => "f32",
                Ty::F64 => "f64",
                Ty::Bool => "bool",
                Ty::Char => "char",
                Ty::Str => "str",
                Ty::Unit => "()",
                Ty::Never => "!",
                _ => "{error}",
            }),
        }
    }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub struct LocalId(pub u32);

#[derive(Clone, Debug)]
pub struct FnSig {
    pub unsafe_fn: bool,
    pub public: bool,
    /// For methods: how `self` is received, and its type.
    pub receiver: Option<(Receiver, Ty)>,
    pub params: Vec<Ty>,
    pub ret: Ty,
}

#[derive(Clone, Debug)]
pub struct StructDef {
    pub name: String,
    pub module: String,
    pub public: bool,
    /// `extern "C" struct`
    pub extern_c: bool,
    /// `extern "C" union`: a value holds every member, each read from the same
    /// bytes. They change together, so assigning one of them is an error.
    pub union: bool,
    pub fields: Vec<(String, Ty)>,
    /// Whether each field is `pub`, parallel to `fields`.
    pub field_public: Vec<bool>,
    /// For a generic type: its `Ty::Param`s. Fields mention them.
    pub generics: Vec<Ty>,
    /// For an instantiation such as `Pair<i32>`: the template's index and
    /// the type arguments.
    pub instance: Option<(u32, Vec<Ty>)>,
}

#[derive(Clone, Debug)]
pub struct EnumDef {
    pub name: String,
    pub module: String,
    pub public: bool,
    pub variants: Vec<(String, Vec<Ty>)>,
    /// See [`StructDef::generics`].
    pub generics: Vec<Ty>,
    /// See [`StructDef::instance`].
    pub instance: Option<(u32, Vec<Ty>)>,
}

/// What a call-like or path expression refers to.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Resolved {
    /// A free or associated function, by qualified key; arguments only.
    Fn(String),
    /// A method: the receiver is passed first. With `RefMut`, the callee also
    /// returns the updated receiver, which the caller writes back.
    Method(String, Receiver),
    /// Construction of an enum variant.
    Variant { enum_id: u32, index: u32 },
    /// `array.len()`: the constant length of an array.
    ArrayLen(u64),
    /// An operation of a built-in heap type.
    Builtin(BuiltinOp),
    /// A raw storage primitive, `Raw.name(...)` (RFC 0004).
    Raw(RawOp),
}

/// The raw storage primitives of RFC 0004. Addresses are `u64` values.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum RawOp {
    /// `Raw.alloc(bytes)`: a new zeroed block.
    Alloc,
    /// `Raw.free(addr)`
    Free,
    /// `Raw.read8(addr)`
    Read8,
    /// `Raw.write8(addr, value)`
    Write8,
    /// `Raw.read64(addr)`
    Read64,
    /// `Raw.write64(addr, value)`
    Write64,
    /// `Raw.copy(to, from, bytes)`; the ranges may overlap.
    Copy,
    /// `Raw.panic("message")`: stop the program as a built-in check does.
    /// Not an unsafe operation.
    Panic,
    /// `Raw.string_addr(s)`: the address of the first byte of `s`.
    StringAddr,
    /// `Raw.string_byte(s, i)`: one bounds-checked byte of a borrowed string.
    StringByte,
    /// `Raw.string_from(addr, bytes)`: a new `String` holding a copy of the
    /// bytes at `addr`.
    StringFrom,
    /// `Raw.size(p)`: the bytes a C `T` takes, for a `p: Ptr<T>`.
    Size,
    /// `Raw.load(p)`: the C `T` at `p`.
    Load,
    /// `Raw.store(p, value)`
    Store,
    /// `Raw.secret()`: a random number, the same for the whole process.
    Secret,
}

impl RawOp {
    pub fn from_name(name: &str) -> Option<RawOp> {
        Some(match name {
            "alloc" => RawOp::Alloc,
            "free" => RawOp::Free,
            "read8" => RawOp::Read8,
            "write8" => RawOp::Write8,
            "read64" => RawOp::Read64,
            "write64" => RawOp::Write64,
            "copy" => RawOp::Copy,
            "panic" => RawOp::Panic,
            "string_addr" => RawOp::StringAddr,
            "string_byte" => RawOp::StringByte,
            "string_from" => RawOp::StringFrom,
            "size" => RawOp::Size,
            "load" => RawOp::Load,
            "store" => RawOp::Store,
            "secret" => RawOp::Secret,
            _ => return None,
        })
    }

    /// Parameter types and result type. Those of the operations on a `Ptr<T>`
    /// depend on `T`: `raw_call` knows them.
    pub fn signature(self) -> (&'static [Ty], Ty) {
        match self {
            RawOp::Alloc => (&[Ty::U64], Ty::U64),
            RawOp::Free => (&[Ty::U64], Ty::Unit),
            RawOp::Read8 => (&[Ty::U64], Ty::U8),
            RawOp::Write8 => (&[Ty::U64, Ty::U8], Ty::Unit),
            RawOp::Read64 => (&[Ty::U64], Ty::U64),
            RawOp::Write64 => (&[Ty::U64, Ty::U64], Ty::Unit),
            RawOp::Copy => (&[Ty::U64, Ty::U64, Ty::U64], Ty::Unit),
            RawOp::Panic => (&[Ty::Str], Ty::Never),
            RawOp::StringAddr => (&[Ty::String], Ty::U64),
            RawOp::StringByte => (&[Ty::String, Ty::U64], Ty::U8),
            RawOp::StringFrom => (&[Ty::U64, Ty::U64], Ty::String),
            RawOp::Secret => (&[], Ty::U64),
            RawOp::Size | RawOp::Load | RawOp::Store => (&[], Ty::Error),
        }
    }
}

/// Switches of the checker that come from the command line.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct CheckOptions {
    /// `--unstable-raw`: every module may use the raw storage primitives
    /// (inside `unsafe`). Without it only the core library may.
    pub unstable_raw: bool,
    /// `--no-core`: no prelude was loaded; uses of the names it would have
    /// declared are reported as `T0091`.
    pub no_core: bool,
}

/// Operations of `String`, `Vec<T>` and `Slice<T>`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum BuiltinOp {
    StringNew,
    StringFrom,
    StringLen,
    /// `&mut`: append a `str` or `String`.
    StringPushStr,
    /// `&mut`: append a `char`.
    StringPush,
    VecNew,
    VecFrom,
    VecLen,
    /// `&mut`
    VecPush,
    /// `&mut`; panics when empty.
    VecPop,
    VecSlice,
    SliceLen,
}

impl BuiltinOp {
    /// Does the operation modify its receiver?
    pub fn mutates(self) -> bool {
        matches!(self, BuiltinOp::StringPushStr | BuiltinOp::StringPush | BuiltinOp::VecPush | BuiltinOp::VecPop)
    }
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

const IMPORTED_AND_EXPORTED: &str = "the same C symbol is both imported and exported";

/// C functions that the runtimes call themselves. Defining one of these names
/// would send the runtime to the program's function.
const RUNTIME_SYMBOLS: &str = "AcquireSRWLockExclusive AddVectoredExceptionHandler CloseHandle CreateFileA CreateProcessA DeleteFileA FindClose FindFirstFileA FindNextFileA GetCurrentProcess GetEnvironmentVariableA GetExitCodeProcess GetFileAttributesA GetFileInformationByHandle GetFinalPathNameByHandleA GetLastError GetProcAddress LoadLibraryA LocalFree QueryPerformanceCounter QueryPerformanceFrequency ReleaseSRWLockExclusive RemoveDirectoryA SetEnvironmentVariableA SetThreadStackGuarantee SleepConditionVariableSRW TerminateProcess WaitForSingleObject WakeAllConditionVariable _exit access arc4random_buf atexit bcmp calloc chmod clock_gettime close closedir dlsym dup dup2 exit fchmod fclose fdopen fdopendir ferror fflush fgetc flockfile fopen fprintf fputc fread free freopen fstat funlockfile fwrite getcwd getenv geteuid getrandom getrlimit isatty kill lseek malloc memchr memcmp memcpy memmove memset mkdir mkdirat nanosleep open openat opendir printf putchar puts raise rand_s read readdir readlink readlinkat realloc realpath remove rename renameat rewind rmdir setrlimit sigaction sigaltstack signal snprintf stderr stdin stdout strfromd strlen strtod system uname unlinkat waitpid write";

/// Words of C and C++ that are ordinary names in Train; a header could not
/// declare a function called so.
const C_WORDS: &str = "alignas alignof and asm auto bool case catch char char16_t char32_t char8_t class co_await co_return co_yield compl concept const consteval constexpr constinit decltype default delete do double dynamic_cast explicit export extern float friend goto inline int linux long mutable namespace new noexcept not nullptr operator or private protected public register reinterpret_cast requires restrict short signed sizeof static static_assert static_cast switch template this thread_local throw try typedef typeid typename typeof union unix unsigned using virtual void volatile wchar_t xor";

/// Names no `pub extern "C" fn` may have: `main`, words of C and C++, types and limits of `stdint.h`,
/// the runtimes' own C calls,
/// and the names both compilers and their runtimes give to generated code.
/// `selfhost/src/check.carriage` holds the same rule.
fn reserved_export(name: &str) -> bool {
    let generated = [
        "_",
        "train_",
        "rt_",
        "tr_",
        "loco_",
        "fn_",
        "mt_",
        "th_",
        "cp_",
        "dr_",
        "kl_",
        "eq_",
        "pthread_",
        "posix_spawn",
        "INT",
        "UINT",
    ]
    .iter()
    .any(|p| name.starts_with(p));
    let numbered = ["fr", "clo", "cld"]
        .iter()
        .any(|p| name.strip_prefix(p).is_some_and(|rest| !rest.is_empty() && rest.bytes().all(|b| b.is_ascii_digit())));
    name == "main"
        || !name.is_ascii()
        || name.ends_with("_t")
        || generated
        || numbered
        || RUNTIME_SYMBOLS.split(' ').chain(C_WORDS.split(' ')).any(|s| s == name)
}

#[derive(Clone, Debug)]
pub enum Native {
    Import(String),
    Worker,
    Start(String),
    Join(String),
    /// Request cooperative cancellation of a worker's handle and wait for it.
    Cancel(String),
    /// `cancelled()` inside a worker.
    Cancelled,
    Emit(i64),
    Listen(i64),
}
#[derive(Default, Debug)]
pub struct TypeInfo {
    pub native: HashMap<String, Native>,
    /// `pub extern "C"` functions as (C symbol, function key), in source order.
    pub exports: Vec<(String, String)>,
    /// Keys of the C imports that end in `...`.
    pub variadic: std::collections::HashSet<String>,
    pub ownership_syntax: bool,
    pub explicit_moves: bool,
    /// Type of every expression, indexed by `ExprId`.
    pub expr_types: Vec<Option<Ty>>,
    /// Local variable referenced by each identifier expression.
    pub ident_locals: HashMap<ExprId, LocalId>,
    /// Local introduced by each `let`, keyed by its initialiser's id.
    pub let_locals: HashMap<ExprId, LocalId>,
    /// Locals bound to each function's parameters, in order (`self` first).
    pub param_locals: HashMap<String, Vec<LocalId>>,
    pub local_types: Vec<Ty>,
    /// Every function, keyed by `module.function` or `module.Type.function`.
    pub fns: HashMap<String, FnSig>,
    pub structs: Vec<StructDef>,
    pub enums: Vec<EnumDef>,
    /// Element type and length of each array type, indexed by `Ty::Array`.
    pub arrays: Vec<(Ty, u64)>,
    /// Names of type parameters, indexed by `Ty::Param`.
    pub params: Vec<String>,
    /// Element types of `Vec` and `Slice` types, indexed by their id.
    pub elems: Vec<Ty>,
    /// Concrete copies of generic functions, to be compiled like ordinary ones.
    pub instances: Vec<Instance>,
    /// Target of each `Call`, `MethodCall`, and variant-valued `Field`.
    pub resolved: HashMap<ExprId, Resolved>,
    /// Field index for each struct `Field` access.
    pub field_index: HashMap<ExprId, u32>,
    /// Local bound by each binding pattern.
    pub bind_locals: HashMap<ExprId, LocalId>,
    /// `(enum, variant)` matched by each variant pattern.
    pub pattern_variants: HashMap<ExprId, (u32, u32)>,
    /// Parameter and result types of each function type, indexed by `Ty::Fn`.
    pub fn_types: Vec<(Vec<Ty>, Ty)>,
    /// Each closure literal, keyed by its expression.
    pub closures: HashMap<ExprId, ClosureInfo>,
    /// A named function used as a value: the expression and the function's
    /// key. Its thunk is `TypeInfo::fns["@fnref.<key>"]`.
    pub fn_values: HashMap<ExprId, String>,
    /// Calls through a local of function type: call expression to local.
    pub indirect_calls: HashMap<ExprId, LocalId>,
}

/// A closure literal: compiled to the function `key`, whose first parameter
/// is the capture environment.
#[derive(Clone, Debug)]
pub struct ClosureInfo {
    pub key: String,
    pub params: Vec<LocalId>,
    /// Outer locals copied into the environment, in order.
    pub captures: Vec<LocalId>,
    pub ret: Ty,
}

impl TypeInfo {
    pub fn ty(&self, e: &Expr) -> Ty {
        self.expr_types[e.id.0 as usize].unwrap_or(Ty::Error)
    }

    /// Element type of a `Vec` or `Slice` type.
    pub fn elem(&self, ty: Ty) -> Option<Ty> {
        match ty {
            Ty::Vec(i) | Ty::Slice(i) if (i as usize) < self.elems.len() => Some(self.elems[i as usize]),
            _ => None,
        }
    }

    /// The `T` of a `Ptr<T>`, the core library's pointer type.
    pub fn pointee(&self, ty: Ty) -> Option<Ty> {
        let Ty::Struct(i) = ty else { return None };
        let d = &self.structs[i as usize];
        let (_, args) = d.instance.as_ref()?;
        (d.module == PRELUDE_MODULE && d.name.starts_with("Ptr<")).then(|| args[0])
    }

    /// Is it a type that C has too: a number, `bool`, `Ptr` or an
    /// `extern "C" struct`?
    pub fn c_type(&self, ty: Ty) -> bool {
        match ty {
            Ty::Struct(i) if self.structs[i as usize].extern_c => true,
            _ => ty.is_numeric() || ty == Ty::Bool || self.pointee(ty).is_some(),
        }
    }

    /// Is it an `extern "C" struct` or `union` whose fields Train knows, so that it
    /// can be passed to C as a value?
    pub fn c_by_value(&self, ty: Ty) -> bool {
        matches!(ty, Ty::Struct(i) if self.structs[i as usize].extern_c && !self.structs[i as usize].fields.is_empty())
    }

    /// Where C keeps the parts of a [`Self::c_type`].
    pub fn c_layout(&self, ty: Ty) -> CLayout {
        if let (Ty::Struct(i), None) = (ty, self.pointee(ty)) {
            let mut out = CLayout { size: 0, align: 1, leaves: Vec::new() };
            let def = &self.structs[i as usize];
            for (_, field) in &def.fields {
                let part = self.c_layout(*field);
                let at = if def.union { 0 } else { out.size.next_multiple_of(part.align) };
                out.leaves.extend(part.leaves.into_iter().map(|(offset, leaf)| (at + offset, leaf)));
                out.size = out.size.max(at + part.size);
                out.align = out.align.max(part.align);
            }
            out.size = out.size.next_multiple_of(out.align);
            return out;
        }
        if let Some((elem, len)) = self.array(ty) {
            let part = self.c_layout(elem);
            let leaves = (0..len).flat_map(|k| part.leaves.iter().map(move |&(at, leaf)| (k * part.size + at, leaf)));
            return CLayout { size: len * part.size, align: part.align, leaves: leaves.collect() };
        }
        let size = match ty {
            Ty::Bool => 1,
            Ty::F32 => 4,
            _ => ty.int_bits().map_or(8, |b| u64::from(b / 8)),
        };
        CLayout { size, align: size, leaves: vec![(0, ty)] }
    }

    /// Does a value of `ty` own heap memory (a `String`, `Vec` or `Slice`
    /// anywhere inside it)?
    pub fn needs_drop(&self, ty: Ty) -> bool {
        match ty {
            // Function values hold a heap environment.
            Ty::String | Ty::Vec(_) | Ty::Slice(_) | Ty::Fn(_) => true,
            Ty::Struct(i) => self.structs[i as usize].fields.iter().any(|f| self.needs_drop(f.1)),
            Ty::Enum(i) => self.enums[i as usize].variants.iter().any(|v| v.1.iter().any(|&t| self.needs_drop(t))),
            Ty::Array(i) => self.needs_drop(self.arrays[i as usize].0),
            _ => false,
        }
    }

    /// Element type and length of an array type.
    pub fn array(&self, ty: Ty) -> Option<(Ty, u64)> {
        match ty {
            Ty::Array(i) => Some(self.arrays[i as usize]),
            _ => None,
        }
    }

    /// Does a value of this type contain an array reachable through struct
    /// fields? Such values can be indexed in place.
    pub fn contains_array(&self, ty: Ty) -> bool {
        match ty {
            Ty::Array(_) => true,
            Ty::Struct(i) => self.structs[i as usize].fields.iter().any(|f| self.contains_array(f.1)),
            _ => false,
        }
    }

    /// Number of scalar leaves in a value of `ty` (saturating). Types that
    /// contain themselves count as zero; they are rejected separately.
    pub fn leaf_count(&self, ty: Ty) -> u64 {
        fn go(info: &TypeInfo, ty: Ty, stack: &mut Vec<Ty>) -> u64 {
            if stack.contains(&ty) {
                return 0;
            }
            stack.push(ty);
            let n = match ty {
                Ty::Struct(i) => {
                    info.structs[i as usize].fields.iter().fold(0u64, |a, f| a.saturating_add(go(info, f.1, stack)))
                }
                Ty::Enum(i) => info.enums[i as usize]
                    .variants
                    .iter()
                    .map(|v| v.1.iter().fold(0u64, |a, &t| a.saturating_add(go(info, t, stack))))
                    .max()
                    .unwrap_or(0)
                    .saturating_add(1),
                Ty::Array(i) => {
                    let (elem, len) = info.arrays[i as usize];
                    go(info, elem, stack).saturating_mul(len)
                }
                Ty::Unit | Ty::Never | Ty::Error => 0,
                Ty::Fn(_) => 2,
                _ => 1,
            };
            stack.pop();
            n
        }
        go(self, ty, &mut Vec::new())
    }
}

/// A C type in memory: size and alignment in bytes, and the offset of each
/// scalar, in the order of a value's leaves.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct CLayout {
    pub size: u64,
    pub align: u64,
    pub leaves: Vec<(u64, Ty)>,
}

/// One instantiation of a generic function: a renumbered copy of its
/// declaration, checked with concrete types. `key` indexes [`TypeInfo::fns`].
#[derive(Clone, Debug)]
pub struct Instance {
    pub key: String,
    pub symbol: String,
    pub decl: FnDecl,
}

#[derive(Clone)]
struct GenericFn {
    decl: FnDecl,
    module: String,
    /// The `Ty::Param` of each type parameter, in order. For a method, the
    /// `impl` block's parameters come first, then the method's own.
    params: Vec<Ty>,
    /// Names of `params`, as written.
    names: Vec<String>,
    /// Trait bounds: (index into `params`, trait key).
    bounds: Vec<(usize, String)>,
    /// For methods: the type `Self` names, in terms of `params`.
    self_ty: Option<Ty>,
}

/// A body checked after the module bodies: a trait's default method copied
/// into an `impl` (one copy per implementing type).
struct ExtraBody {
    key: String,
    decl: FnDecl,
    /// The trait's module and its boards, where the body's names resolve.
    module: String,
    boards: Vec<String>,
    self_ty: Ty,
    /// For a generic implementing type: names of its parameters.
    generic: Option<Vec<String>>,
    /// (trait key, method name) the body comes from.
    origin: (String, String),
}

/// A trait: method signatures that implementing types provide.
#[derive(Clone)]
struct TraitDef {
    name: String,
    module: String,
    boards: Vec<String>,
    public: bool,
    /// The `Ty::Param` that `Self` means in the signatures.
    self_param: Ty,
    /// Default method bodies by name.
    defaults: HashMap<String, FnDecl>,
    /// (name, receiver, parameter types, return type)
    methods: Vec<(String, Receiver, Vec<Ty>, Ty)>,
}

struct Pending {
    generic: String,
    key: String,
    symbol: String,
    args: Vec<Ty>,
}

/// The name of a scalar built-in type (empty for others).
fn builtin_name(ty: Ty) -> &'static str {
    match ty {
        Ty::I8 => "i8",
        Ty::I16 => "i16",
        Ty::I32 => "i32",
        Ty::I64 => "i64",
        Ty::U8 => "u8",
        Ty::U16 => "u16",
        Ty::U32 => "u32",
        Ty::U64 => "u64",
        Ty::F32 => "f32",
        Ty::F64 => "f64",
        Ty::Bool => "bool",
        Ty::Char => "char",
        Ty::Str => "str",
        _ => "",
    }
}

/// `String`, `Vec` or `Slice` for the built-in heap types.
fn collection_name(ty: Ty) -> Option<&'static str> {
    match ty {
        Ty::String => Some("String"),
        Ty::Vec(_) => Some("Vec"),
        Ty::Slice(_) => Some("Slice"),
        _ => None,
    }
}

/// Is `Type.name` or `value.name` an operation the compiler implements
/// itself? The core library declares the other methods of these types and
/// cannot redefine one of these (`T0092`). docs/INTRINSICS.md lists them.
pub fn builtin_member(ty: Ty, name: &str) -> bool {
    match ty {
        Ty::String => matches!(name, "new" | "from" | "len" | "push" | "push_str"),
        Ty::Vec(_) => matches!(name, "new" | "from" | "len" | "push" | "pop" | "slice"),
        Ty::Slice(_) => name == "len",
        _ => false,
    }
}

/// The qualified name `module.function` used as a key in [`TypeInfo`].
pub fn qualified(module: &str, name: &str) -> String {
    format!("{module}.{name}")
}

/// Name of the entry module (the `.train` file containing `depart`).
pub const ENTRY_MODULE: &str = "main";
/// The names the core prelude declares; `--no-core` reports their uses.
pub const CORE_NAMES: [&str; 2] = ["Option", "Result"];
/// The checker's name for the core prelude module.
pub const PRELUDE_MODULE: &str = "@prelude";

struct Loan {
    owner: LocalId,
    exclusive: bool,
}
struct Local {
    alias: bool,
    id: LocalId,
    mutable: bool,
}

/// How completely a match arm's pattern covers the scrutinee.
#[derive(Clone)]
enum Cover {
    /// Matches every value (`_` or a binding).
    All,
    /// Matches a variant whose fields match the given row.
    Variant(u32, Vec<Cover>),
    Bool(bool),
    /// Matches some values only (e.g. an integer literal).
    Partial,
}

/// Do `rows` together match every value of the tuple type `tys`?
/// The classic pattern-matrix usefulness check: `bool` and enum columns are
/// split by constructor (an enum variant's fields become new columns); other
/// columns need a catch-all.
fn rows_exhaustive(info: &TypeInfo, rows: &[Vec<Cover>], tys: &[Ty]) -> bool {
    let Some((first, rest)) = tys.split_first() else { return !rows.is_empty() };
    let tail = |keep: &dyn Fn(&Cover) -> bool| -> Vec<Vec<Cover>> {
        rows.iter().filter(|r| keep(&r[0])).map(|r| r[1..].to_vec()).collect()
    };
    match *first {
        Ty::Bool => [true, false].iter().all(|&b| {
            let r = tail(&|c| matches!(c, Cover::All) || matches!(c, Cover::Bool(x) if *x == b));
            rows_exhaustive(info, &r, rest)
        }),
        Ty::Enum(id) => info.enums[id as usize].variants.iter().enumerate().all(|(vi, (_, fields))| {
            let expanded: Vec<Vec<Cover>> = rows
                .iter()
                .filter_map(|r| {
                    let head = match &r[0] {
                        Cover::All => vec![Cover::All; fields.len()],
                        Cover::Variant(v, sub) if *v as usize == vi => sub.clone(),
                        _ => return None,
                    };
                    Some(head.into_iter().chain(r[1..].iter().cloned()).collect())
                })
                .collect();
            let tys: Vec<Ty> = fields.iter().chain(rest).copied().collect();
            rows_exhaustive(info, &expanded, &tys)
        }),
        _ => rows_exhaustive(info, &tail(&|c| matches!(c, Cover::All)), rest),
    }
}

/// Calls `f` on `e` and every expression nested in it, including the bodies
/// of nested closures.
pub fn walk_expr<'a>(e: &'a Expr, f: &mut dyn FnMut(&'a Expr)) {
    fn block<'a>(b: &'a Block, f: &mut dyn FnMut(&'a Expr)) {
        for s in &b.stmts {
            match s {
                Stmt::Let { init, .. } => walk_expr(init, f),
                Stmt::Expr(x) => walk_expr(x, f),
            }
        }
        if let Some(t) = &b.tail {
            walk_expr(t, f);
        }
    }
    f(e);
    match &e.kind {
        ExprKind::Str(parts) => {
            for p in parts {
                if let StrPart::Expr(x) = p {
                    walk_expr(x, f);
                }
            }
        }
        ExprKind::Unary(_, x)
        | ExprKind::Cast { expr: x, .. }
        | ExprKind::Field { base: x, .. }
        | ExprKind::ArrayRepeat { value: x, .. }
        | ExprKind::Closure { body: x, .. }
        | ExprKind::Return(Some(x)) => walk_expr(x, f),
        ExprKind::Binary(_, a, b) | ExprKind::Index { base: a, index: b } => {
            walk_expr(a, f);
            walk_expr(b, f);
        }
        ExprKind::Assign { target, value, .. } => {
            walk_expr(target, f);
            walk_expr(value, f);
        }
        ExprKind::Call { args, .. } | ExprKind::ArrayLit(args) => args.iter().for_each(|a| walk_expr(a, f)),
        ExprKind::MethodCall { receiver, args, .. } => {
            walk_expr(receiver, f);
            args.iter().for_each(|a| walk_expr(a, f));
        }
        ExprKind::StructLit { fields, .. } => fields.iter().for_each(|x| walk_expr(&x.value, f)),
        ExprKind::Match { scrutinee, arms } => {
            walk_expr(scrutinee, f);
            arms.iter().for_each(|a| walk_expr(&a.body, f));
        }
        ExprKind::If { cond, then, else_ } => {
            walk_expr(cond, f);
            block(then, f);
            if let Some(x) = else_ {
                walk_expr(x, f);
            }
        }
        ExprKind::While { cond, body } => {
            walk_expr(cond, f);
            block(body, f);
        }
        ExprKind::Loop { body } | ExprKind::Block(body) => block(body, f),
        ExprKind::For { iter, body, .. } => {
            match iter {
                ForIter::Range { start, end, .. } => {
                    walk_expr(start, f);
                    walk_expr(end, f);
                }
                ForIter::Array(x) => walk_expr(x, f),
            }
            block(body, f);
        }
        _ => {}
    }
}

/// The local an assignment or method call writes through.
fn written_root(e: &Expr) -> Option<&Expr> {
    match &e.kind {
        ExprKind::Ident(_) => Some(e),
        ExprKind::Field { base, .. } | ExprKind::Index { base, .. } => written_root(base),
        _ => None,
    }
}

struct Checker {
    options: CheckOptions,
    /// The function whose body is being checked (`None` in `depart`).
    current: Option<String>,
    /// Keys compiled only when something reaches them: every function of
    /// the core library and every instance of a generic function.
    lazy: HashSet<String>,
    /// What each lazy function calls or names, by its key.
    lazy_uses: HashMap<String, Vec<String>>,
    /// What everything else calls or names: always compiled.
    used: HashSet<String>,
    /// The core library's functions that are not generic, in source order.
    core_fns: Vec<(String, FnDecl)>,
    /// The first and last expression of the core function being checked,
    /// and of each one checked so far.
    core_range: Option<(u32, u32)>,
    core_ranges: HashMap<String, (u32, u32)>,
    /// `(span start, name)` of the `T0091` errors reported so far.
    core_missing: HashSet<(u32, u32, String)>,
    loans: Vec<Loan>,
    reservations: Vec<LocalId>,
    unsafe_depth: usize,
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
    /// User types keyed by `module.Type`.
    types: HashMap<String, Ty>,
    /// Type parameters in scope, by name (generic or concrete).
    type_params: HashMap<String, Ty>,
    /// Generic functions by key.
    generics: HashMap<String, GenericFn>,
    /// Generic functions whose bodies failed to check; never instantiated.
    failed_generics: HashSet<String>,
    pending: Vec<Pending>,
    /// Next fresh `ExprId` for instantiated copies.
    next_id: u32,
    instance_count: usize,
    /// Instantiated generic types by (template, arguments).
    type_cache: HashMap<(Ty, Vec<Ty>), Ty>,
    /// Every instantiated type with the span that first requested it.
    type_instances: Vec<(Ty, Span)>,
    /// Set once every template's fields are resolved; earlier instances are
    /// filled in afterwards.
    types_defined: bool,
    /// Traits keyed by `module.Trait`.
    traits: HashMap<String, TraitDef>,
    /// `(trait key, type)` for every `impl Trait for Type` (generic types by template).
    impls: HashSet<(String, Ty)>,
    /// Trait bounds of each type parameter.
    param_bounds: HashMap<Ty, Vec<String>>,
    /// The type `Self` names here (inside `impl` blocks and traits).
    self_ty: Option<Ty>,
    /// Default trait methods copied into impls, checked after the bodies.
    extra_bodies: Vec<ExtraBody>,
    /// Implementing type of each `impl` block, by (file, start offset).
    impl_types: HashMap<(u32, u32), Ty>,
    /// Default trait methods whose generic check failed.
    failed_defaults: HashSet<(String, String)>,
}

/// Check a single-file program (the entry module). `prelude` is the core
/// library's prelude module (see `core/prelude.carriage`).
pub fn check(program: &Program, expr_count: u32, prelude: &Module) -> (TypeInfo, Vec<Diagnostic>) {
    let module = Module { name: ENTRY_MODULE.into(), file: train_diagnostics::FileId(0), items: program.items.clone() };
    check_modules(std::slice::from_ref(&module), expr_count, prelude)
}

/// Check a whole program. `modules[0]` must be the entry module; every module
/// shares one `ExprId` space of size `expr_count`. `prelude` is the core
/// library module whose public types are visible in every module unqualified.
pub fn check_modules(modules: &[Module], expr_count: u32, prelude: &Module) -> (TypeInfo, Vec<Diagnostic>) {
    check_modules_with(modules, expr_count, Some(prelude), CheckOptions::default())
}

/// [`check_modules`] with command-line switches. `prelude` is `None` only in
/// the mode without the core library (`options.no_core`).
pub fn check_modules_with(
    modules: &[Module],
    expr_count: u32,
    prelude: Option<&Module>,
    options: CheckOptions,
) -> (TypeInfo, Vec<Diagnostic>) {
    let mut c = Checker {
        options,
        current: None,
        lazy: HashSet::new(),
        lazy_uses: HashMap::new(),
        used: HashSet::new(),
        core_fns: Vec::new(),
        core_range: None,
        core_ranges: HashMap::new(),
        core_missing: HashSet::new(),
        info: TypeInfo { expr_types: vec![None; expr_count as usize], ..Default::default() },
        diags: Vec::new(),
        scopes: Vec::new(),
        loans: vec![],
        reservations: vec![],
        unsafe_depth: 0,
        ret: Ty::Unit,
        loops: Vec::new(),
        module: String::new(),
        boards: Vec::new(),
        types: HashMap::new(),
        type_params: HashMap::new(),
        generics: HashMap::new(),
        failed_generics: HashSet::new(),
        pending: Vec::new(),
        next_id: expr_count,
        instance_count: 0,
        type_cache: HashMap::new(),
        type_instances: Vec::new(),
        types_defined: false,
        traits: HashMap::new(),
        impls: HashSet::new(),
        param_bounds: HashMap::new(),
        self_ty: None,
        extra_bodies: Vec::new(),
        impl_types: HashMap::new(),
        failed_defaults: HashSet::new(),
    };
    ARRAY_TYPES.with(|a| a.borrow_mut().clear());
    ELEM_TYPES.with(|a| a.borrow_mut().clear());
    FN_TYPES.with(|a| a.borrow_mut().clear());
    PARAM_NAMES.with(|a| a.borrow_mut().clear());
    for m in modules {
        c.declare_types(m);
    }
    // The core library is one more module, named `@prelude`. Its public
    // types are visible in every module; its functions and `impl` blocks are
    // checked like any module's and compiled when something reaches them.
    let prelude = prelude.filter(|_| !modules.is_empty()).map(|p| {
        let mut p = p.clone();
        p.name = PRELUDE_MODULE.into();
        c.enter(&p);
        p.items.retain(|item| c.core_item(item));
        p
    });
    let prelude = prelude.as_ref();
    if let Some(prelude) = prelude {
        c.declare_types(prelude);
        c.enter(prelude);
        c.define_types(prelude);
        for m in modules {
            for item in &prelude.items {
                let name = match item {
                    Item::Enum(e) if e.public => &e.name,
                    Item::Struct(s) if s.public => &s.name,
                    _ => continue,
                };
                let ty = c.types[&qualified(&prelude.name, name)];
                c.types.entry(qualified(&m.name, name)).or_insert(ty);
            }
        }
    }
    c.sync_names();
    for m in modules {
        c.enter(m);
        c.define_types(m);
    }
    // Instances requested while fields were still being resolved are filled now.
    c.types_defined = true;
    let mut i = 0;
    while i < c.type_instances.len() {
        let (ty, span) = c.type_instances[i];
        c.fill_instance(ty, span);
        i += 1;
    }
    c.check_recursive_types(modules);
    for m in modules.iter().chain(prelude) {
        c.enter(m);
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
    for m in modules.iter().chain(prelude) {
        c.enter(m);
        c.bodies(m);
    }
    c.extra_bodies();
    // Check each instantiation of a generic function with concrete types.
    // Checking may request further instantiations, so loop until done.
    while let Some(p) = c.pending.pop() {
        if c.failed_generics.contains(&p.generic) {
            continue;
        }
        let g = c.generics[&p.generic].clone();
        let Some(m) = modules.iter().chain(prelude).find(|m| m.name == g.module) else { continue };
        c.enter(m);
        c.type_params = g.names.iter().cloned().zip(p.args.iter().copied()).collect();
        let map: Vec<Option<Ty>> = p.args.iter().map(|&a| Some(a)).collect();
        c.self_ty = g.self_ty.and_then(|t| c.subst(t, &g.params, &map, g.decl.span));
        let decl = g.decl.renumbered(&mut c.next_id);
        c.fn_body(p.key.clone(), &decl);
        c.type_params.clear();
        c.self_ty = None;
        c.info.instances.push(Instance { key: p.key, symbol: p.symbol, decl });
    }
    c.keep_reached();
    // An instantiation re-checks the generic body; drop repeated reports.
    let mut seen = HashSet::new();
    c.diags.retain(|d| seen.insert(format!("{} {:?} {}", d.code, d.span, d.message)));
    // Without the core library the errors that follow from a missing prelude
    // type are noise: only the uses of the missing names are reported.
    if c.diags.iter().any(|d| d.code == "T0091") {
        c.diags.retain(|d| d.code == "T0091");
    }
    (c.info, c.diags)
}

impl Checker {
    fn err(&mut self, d: Diagnostic) {
        self.diags.push(d);
    }

    /// May the core library contain `item`? It holds types, functions and
    /// inherent `impl` blocks; anything else is `T0093` and is left out.
    fn core_item(&mut self, item: &Item) -> bool {
        let (what, span) = match item {
            Item::Struct(_) | Item::Enum(_) | Item::Carriage { .. } => return true,
            Item::Fn(f) if f.kind == FunctionKind::Train => return true,
            Item::Impl(b) if b.trait_.is_none() => return true,
            Item::Fn(f) => ("native, async or signal declarations", f.name_span),
            Item::Impl(b) => ("trait implementations", b.ty.span),
            Item::Trait(t) => ("traits", t.name_span),
            Item::Board { span, .. } => ("`board` declarations", *span),
            Item::Depart { span, .. } => ("a `depart` block", Span { end: span.start + 6, ..*span }),
        };
        self.err(
            Diagnostic::error("T0093", format!("the core library cannot contain {what}"), span)
                .label("not supported in the core library")
                .help("The core library holds `struct`, `enum`, `fn` and inherent `impl` items."),
        );
        false
    }

    /// The function being checked calls or names the function `key`.
    fn uses(&mut self, key: &str) {
        match &self.current {
            Some(c) if self.lazy.contains(c) => self.lazy_uses.entry(c.clone()).or_default().push(key.to_string()),
            _ => {
                self.used.insert(key.to_string());
            }
        }
    }

    /// Compile only the lazy functions that are reached: drop the instances
    /// nothing uses, and turn the core functions something uses into
    /// instances (the core library is not among the modules that code
    /// generation walks).
    fn keep_reached(&mut self) {
        let mut reached: HashSet<String> = HashSet::new();
        let mut work: Vec<String> = self.used.iter().filter(|k| self.lazy.contains(*k)).cloned().collect();
        while let Some(k) = work.pop() {
            if !reached.insert(k.clone()) {
                continue;
            }
            for next in self.lazy_uses.get(&k).into_iter().flatten() {
                if self.lazy.contains(next) && !reached.contains(next) {
                    work.push(next.clone());
                }
            }
        }
        let lazy = &self.lazy;
        self.info.instances.retain(|i| !lazy.contains(&i.key) || reached.contains(&i.key));
        for (key, decl) in std::mem::take(&mut self.core_fns) {
            if reached.contains(&key) {
                self.instance_count += 1;
                let symbol = format!("train_$core__{}__c{}", decl.name, self.instance_count);
                self.info.instances.push(Instance { key, symbol, decl });
            } else if let Some(&(first, last)) = self.core_ranges.get(&key) {
                // Nothing compiles this function: what the checker recorded
                // about its body must not look like part of the program
                // (code generation picks its path from these tables).
                for id in first..=last.max(first) {
                    if let Some(slot) = self.info.expr_types.get_mut(id as usize) {
                        *slot = None;
                    }
                    let id = ExprId(id);
                    self.info.resolved.remove(&id);
                    self.info.closures.remove(&id);
                    self.info.fn_values.remove(&id);
                }
            }
        }
    }

    /// Under `--no-core`, a name the prelude would have declared and this
    /// carriage does not: report `T0091` (once per place) and say so.
    fn core_name_missing(&mut self, name: &str, span: Span) -> bool {
        if !self.options.no_core || !CORE_NAMES.contains(&name) {
            return false;
        }
        if self.core_missing.insert((span.file.0, span.start, name.to_string())) {
            self.err(
                Diagnostic::error(
                    "T0091",
                    format!("`{name}` is declared by the core library, which `--no-core` leaves out"),
                    span,
                )
                .label("needs the core library")
                .help(format!("Declare `{name}` in this carriage, or compile without `--no-core`.")),
            );
        }
        true
    }

    fn enter(&mut self, m: &Module) {
        self.module = m.name.clone();
        self.boards = m.boards().map(|(n, _)| n.to_string()).collect();
    }

    fn is_module(&self, name: &str) -> bool {
        self.resolve_module(name).is_some()
    }

    /// The full name of the module `name` refers to here. A boarded module
    /// `engine.boiler` is referred to by its last segment, `boiler`.
    fn resolve_module(&self, name: &str) -> Option<String> {
        fn last(m: &str) -> &str {
            m.rsplit('.').next().unwrap_or(m)
        }
        if name == self.module || name == last(&self.module) {
            return Some(self.module.clone());
        }
        self.boards.iter().find(|b| *b == name || last(b) == name).cloned()
    }

    // ---- types -------------------------------------------------------------

    /// Pass 0: register every struct and enum name so types may refer to each
    /// other in any order.
    fn declare_types(&mut self, m: &Module) {
        for item in &m.items {
            if let Item::Trait(t) = item {
                let key = qualified(&m.name, &t.name);
                if self.traits.contains_key(&key) {
                    self.err(
                        Diagnostic::error(
                            "T0025",
                            format!("trait `{}` is defined more than once", t.name),
                            t.name_span,
                        )
                        .label("redefined here"),
                    );
                    continue;
                }
                let self_param = self.new_param("Self");
                let defaults = t
                    .methods
                    .iter()
                    .zip(&t.defaults)
                    .filter(|(_, d)| **d)
                    .map(|(f, _)| (f.name.clone(), f.clone()))
                    .collect();
                let def = TraitDef {
                    name: t.name.clone(),
                    module: m.name.clone(),
                    boards: m.boards().map(|(n, _)| n.to_string()).collect(),
                    public: t.public,
                    self_param,
                    defaults,
                    methods: Vec::new(),
                };
                self.traits.insert(key, def);
            }
        }
        for item in &m.items {
            let (name, span, public, is_struct, generic_names) = match item {
                Item::Struct(s) => (&s.name, s.name_span, s.public, true, &s.generics),
                Item::Enum(e) => (&e.name, e.name_span, e.public, false, &e.generics),
                _ => continue,
            };
            let key = qualified(&m.name, name);
            if Ty::from_name(name).is_some() || self.types.contains_key(&key) {
                self.err(
                    Diagnostic::error("T0025", format!("type `{name}` is defined more than once"), span)
                        .label("redefined here"),
                );
                continue;
            }
            let mut generics: Vec<Ty> = Vec::new();
            for (pname, pspan) in generic_names {
                if self.info.params.iter().rev().take(generics.len()).any(|n| n == pname) {
                    self.err(Diagnostic::error("T0025", format!("type parameter `{pname}` is declared twice"), *pspan));
                }
                generics.push(self.new_param(pname));
            }
            let ty = if is_struct {
                self.info.structs.push(StructDef {
                    name: name.clone(),
                    module: m.name.clone(),
                    public,
                    extern_c: matches!(item, Item::Struct(s) if s.extern_c),
                    union: matches!(item, Item::Struct(s) if s.union),
                    fields: Vec::new(),
                    field_public: Vec::new(),
                    generics,
                    instance: None,
                });
                Ty::Struct(self.info.structs.len() as u32 - 1)
            } else {
                self.info.enums.push(EnumDef {
                    name: name.clone(),
                    module: m.name.clone(),
                    public,
                    variants: Vec::new(),
                    generics,
                    instance: None,
                });
                Ty::Enum(self.info.enums.len() as u32 - 1)
            };
            self.types.insert(key, ty);
        }
    }

    /// Pass 1: resolve field and variant types, and trait signatures.
    fn define_types(&mut self, m: &Module) {
        for item in &m.items {
            match item {
                Item::Trait(t) => {
                    let key = qualified(&m.name, &t.name);
                    if self.traits.get(&key).is_none_or(|d| !d.methods.is_empty()) {
                        continue; // duplicate, already reported
                    }
                    let mut methods: Vec<(String, Receiver, Vec<Ty>, Ty)> = Vec::new();
                    self.self_ty = Some(self.traits[&key].self_param);
                    for f in &t.methods {
                        let Some((recv, _)) = f.receiver else {
                            self.err(
                                Diagnostic::error(
                                    "T0013",
                                    "trait functions without `self` are not implemented yet",
                                    f.name_span,
                                )
                                .help("Give the method a `self`, `&self` or `&mut self` receiver."),
                            );
                            continue;
                        };
                        if let Some((_, span)) = f.generics.first() {
                            self.err(Diagnostic::error(
                                "T0013",
                                "generic trait methods are not implemented yet",
                                *span,
                            ));
                            continue;
                        }
                        if methods.iter().any(|m| m.0 == f.name) {
                            self.err(Diagnostic::error(
                                "T0025",
                                format!("method `{}` is declared twice", f.name),
                                f.name_span,
                            ));
                            continue;
                        }
                        let params = f.params.iter().map(|p| self.resolve_type(&p.ty)).collect();
                        let ret = f.ret.as_ref().map_or(Ty::Unit, |t| self.resolve_type(t));
                        methods.push((f.name.clone(), recv, params, ret));
                    }
                    self.self_ty = None;
                    // Inside the trait's own default bodies, `Self` has the trait's methods.
                    let self_param = self.traits[&key].self_param;
                    self.param_bounds.entry(self_param).or_default().push(key.clone());
                    self.traits.get_mut(&key).unwrap().methods = methods;
                }
                Item::Struct(s) => {
                    let Some(&Ty::Struct(id)) = self.types.get(&qualified(&m.name, &s.name)) else { continue };
                    if !self.info.structs[id as usize].fields.is_empty() {
                        continue; // duplicate definition, already reported
                    }
                    let params = self.info.structs[id as usize].generics.clone();
                    self.type_params = s.generics.iter().map(|g| g.0.clone()).zip(params).collect();
                    let mut fields: Vec<(String, Ty)> = Vec::new();
                    for f in &s.fields {
                        let ty = self.resolve_type(&f.ty);
                        if fields.iter().any(|(n, _)| *n == f.name) {
                            self.err(Diagnostic::error(
                                "T0025",
                                format!("field `{}` is declared twice", f.name),
                                f.span,
                            ));
                            continue;
                        }
                        fields.push((f.name.clone(), ty));
                        self.info.structs[id as usize].field_public.push(f.public);
                    }
                    self.info.structs[id as usize].fields = fields;
                    self.type_params.clear();
                    if s.extern_c {
                        self.c_fields(s, id);
                    }
                }
                Item::Enum(e) => {
                    let Some(&Ty::Enum(id)) = self.types.get(&qualified(&m.name, &e.name)) else { continue };
                    if !self.info.enums[id as usize].variants.is_empty() {
                        continue;
                    }
                    let params = self.info.enums[id as usize].generics.clone();
                    self.type_params = e.generics.iter().map(|g| g.0.clone()).zip(params).collect();
                    if e.variants.is_empty() {
                        self.err(
                            Diagnostic::error("T0021", format!("enum `{}` has no variants", e.name), e.name_span)
                                .note("an enum without variants can never be constructed"),
                        );
                    }
                    let mut variants: Vec<(String, Vec<Ty>)> = Vec::new();
                    for v in &e.variants {
                        let tys = v.fields.iter().map(|t| self.resolve_type(t)).collect();
                        if variants.iter().any(|(n, _)| *n == v.name) {
                            self.err(Diagnostic::error(
                                "T0025",
                                format!("variant `{}` is declared twice", v.name),
                                v.span,
                            ));
                            continue;
                        }
                        variants.push((v.name.clone(), tys));
                    }
                    self.info.enums[id as usize].variants = variants;
                    self.type_params.clear();
                }
                _ => {}
            }
        }
    }

    /// Reject types that contain themselves by value (infinite size).
    fn check_recursive_types(&mut self, modules: &[Module]) {
        fn contains(info: &TypeInfo, ty: Ty, target: Ty, seen: &mut Vec<Ty>) -> bool {
            if seen.contains(&ty) {
                return false;
            }
            seen.push(ty);
            let children: Vec<Ty> = match ty {
                Ty::Struct(i) => info.structs[i as usize].fields.iter().map(|f| f.1).collect(),
                Ty::Enum(i) => info.enums[i as usize].variants.iter().flat_map(|v| v.1.iter().copied()).collect(),
                Ty::Array(i) => vec![info.arrays[i as usize].0],
                _ => return false,
            };
            children.into_iter().any(|c| c == target || contains(info, c, target, seen))
        }
        for m in modules {
            for item in &m.items {
                let (name, span) = match item {
                    Item::Struct(s) => (&s.name, s.name_span),
                    Item::Enum(e) => (&e.name, e.name_span),
                    _ => continue,
                };
                let Some(&ty) = self.types.get(&qualified(&m.name, name)) else { continue };
                // A generic type is checked through `Name<T, ...>` itself.
                let params = self.template_params(ty);
                let ty = if params.is_empty() { ty } else { self.instantiate(ty, params, span) };
                if contains(&self.info, ty, ty, &mut Vec::new()) {
                    self.err(
                        Diagnostic::error("T0037", format!("recursive type `{name}` has infinite size"), span)
                            .label("contains itself by value")
                            .note("indirection (boxes and references) arrives with the ownership system"),
                    );
                } else if self.info.leaf_count(ty) > MAX_LEAVES {
                    self.err(Self::too_large(&format!("type `{name}`"), span));
                }
            }
        }
    }

    fn lookup_type(&mut self, module: Option<&(String, Span)>, name: &str, span: Span) -> Option<Ty> {
        match module {
            None => {
                if let Some(&t) = self.type_params.get(name) {
                    return Some(t);
                }
                if name == "Self" {
                    if self.self_ty.is_none() {
                        self.err(
                            Diagnostic::error(
                                "T0024",
                                "`Self` is only available inside `impl` blocks and traits",
                                span,
                            )
                            .label("no implementing type here"),
                        );
                        return Some(Ty::Error);
                    }
                    return self.self_ty;
                }
                if let Some(t) = Ty::from_name(name) {
                    return Some(t);
                }
                if name == "String" {
                    return Some(Ty::String);
                }
                self.types.get(&qualified(&self.module, name)).copied()
            }
            Some((m, m_span)) => {
                if !self.is_module(m) {
                    self.err(
                        Diagnostic::error("T0032", format!("module `{m}` is not boarded here"), *m_span)
                            .label("unknown module")
                            .help(format!("Import it at the top of this file: `board {m};`")),
                    );
                    return Some(Ty::Error);
                }
                let m = &self.resolve_module(m).unwrap_or_default();
                let ty = self.types.get(&qualified(m, name)).copied()?;
                if *m != self.module && !self.type_public(ty) {
                    self.err(
                        Diagnostic::error("T0033", format!("type `{m}.{name}` is private"), span)
                            .label("not visible outside its carriage")
                            .help(format!("Mark it `pub` in `{m}.carriage`.")),
                    );
                }
                Some(ty)
            }
        }
    }

    fn type_public(&self, ty: Ty) -> bool {
        match ty {
            Ty::Struct(i) => self.info.structs[i as usize].public,
            Ty::Enum(i) => self.info.enums[i as usize].public,
            _ => true,
        }
    }

    fn type_module(&self, ty: Ty) -> &str {
        match ty {
            Ty::Struct(i) => &self.info.structs[i as usize].module,
            Ty::Enum(i) => &self.info.enums[i as usize].module,
            _ => "",
        }
    }

    fn type_name(&self, ty: Ty) -> &str {
        match ty {
            Ty::Struct(i) => &self.info.structs[i as usize].name,
            Ty::Enum(i) => &self.info.enums[i as usize].name,
            _ => builtin_name(ty),
        }
    }

    fn too_large(what: &str, span: Span) -> Diagnostic {
        Diagnostic::error("T0065", format!("{what} is too large"), span)
            .label(format!("holds more than {MAX_LEAVES} scalar values"))
            .note("values are kept in registers and on the stack; heap-allocated collections are planned")
    }

    /// The array type `[elem; len]`, interning it on first use.
    fn array_ty(&mut self, elem: Ty, len: u128, span: Span) -> Ty {
        if elem == Ty::Error {
            return Ty::Error;
        }
        let elem_leaves = self.info.leaf_count(elem).max(1);
        if len > u128::from(MAX_LEAVES / elem_leaves) {
            self.err(Self::too_large("this array", span));
            return Ty::Error;
        }
        let key = (elem, len as u64);
        if let Some(i) = self.info.arrays.iter().position(|a| *a == key) {
            return Ty::Array(i as u32);
        }
        self.info.arrays.push(key);
        ARRAY_TYPES.with(|a| *a.borrow_mut() = self.info.arrays.clone());
        Ty::Array(self.info.arrays.len() as u32 - 1)
    }

    /// An `extern "C" struct` holds types of C only and is not generic.
    fn c_fields(&mut self, s: &StructDecl, id: u32) {
        if let Some((_, span)) = s.generics.first() {
            self.err(Diagnostic::error("T0085", "a type of C takes no type parameters", *span));
        }
        for f in &s.fields {
            let found = self.info.structs[id as usize].fields.iter().find(|(n, _)| *n == f.name).map(|(_, t)| *t);
            let Some(ty) = found else { continue };
            let mut part = ty;
            while let Some((elem, _)) = self.info.array(part) {
                part = elem;
            }
            if part == Ty::Error || self.info.c_type(part) {
                continue;
            }
            self.err(
                Diagnostic::error(
                    "T0085",
                    format!("`{ty}` is not a type of C, so field `{}` has no place", f.name),
                    f.span,
                )
                .help("Use fixed-width numbers, `bool`, `Ptr<T>`, another `extern \"C\" struct`, or arrays of these."),
            );
        }
    }

    /// The id of element type `elem` for `Vec`/`Slice`, interning it.
    fn elem_id(&mut self, elem: Ty) -> u32 {
        if let Some(i) = self.info.elems.iter().position(|&e| e == elem) {
            return i as u32;
        }
        self.info.elems.push(elem);
        ELEM_TYPES.with(|a| *a.borrow_mut() = self.info.elems.clone());
        self.info.elems.len() as u32 - 1
    }

    /// The function type with these parameters and result, interning it.
    fn fn_type(&mut self, params: Vec<Ty>, ret: Ty) -> Ty {
        if params.contains(&Ty::Error) || ret == Ty::Error {
            return Ty::Error;
        }
        let sig = (params, ret);
        if let Some(i) = self.info.fn_types.iter().position(|t| *t == sig) {
            return Ty::Fn(i as u32);
        }
        self.info.fn_types.push(sig);
        FN_TYPES.with(|a| *a.borrow_mut() = self.info.fn_types.clone());
        Ty::Fn(self.info.fn_types.len() as u32 - 1)
    }

    fn vec_of(&mut self, elem: Ty) -> Ty {
        if elem == Ty::Error {
            return Ty::Error;
        }
        Ty::Vec(self.elem_id(elem))
    }

    fn slice_of(&mut self, elem: Ty) -> Ty {
        if elem == Ty::Error {
            return Ty::Error;
        }
        Ty::Slice(self.elem_id(elem))
    }

    fn resolve_type(&mut self, t: &TypeExpr) -> Ty {
        if t.module.is_none() && t.array.is_none() && t.name == "()" {
            return Ty::Unit;
        }
        if t.module.is_none() && t.array.is_none() && t.name == "fn" {
            let (ret, params) = t.args.split_last().expect("parser adds the result type");
            let params: Vec<Ty> = params.iter().map(|p| self.resolve_type(p)).collect();
            let ret = self.resolve_type(ret);
            return self.fn_type(params, ret);
        }
        if t.module.is_none() && t.array.is_none() && matches!(t.name.as_str(), "Vec" | "Slice") {
            if t.args.len() != 1 {
                self.err(
                    Diagnostic::error("T0072", format!("`{}` takes 1 type argument", t.name), t.span)
                        .help(format!("Write `{}<T>` with the element type.", t.name)),
                );
                return Ty::Error;
            }
            let elem = self.resolve_type(&t.args[0]);
            return if t.name == "Vec" { self.vec_of(elem) } else { self.slice_of(elem) };
        }
        if let Some(a) = &t.array {
            let elem = self.resolve_type(&a.elem);
            return self.array_ty(elem, a.len, t.span);
        }
        if let Some(ty) = self.lookup_type(t.module.as_ref(), &t.name, t.span) {
            let params = self.template_params(ty);
            if params.len() != t.args.len() {
                let msg = if params.is_empty() {
                    format!("`{}` takes no type arguments", t.name)
                } else {
                    format!("`{}` takes {} type argument(s) but {} were given", t.name, params.len(), t.args.len())
                };
                let names: Vec<String> = params.iter().map(|p| p.to_string()).collect();
                let mut d = Diagnostic::error("T0072", msg, t.span).label("wrong number of type arguments");
                if !params.is_empty() {
                    d = d.help(format!("Write `{}<{}>` with concrete types.", t.name, names.join(", ")));
                }
                self.err(d);
                return Ty::Error;
            }
            if params.is_empty() {
                return ty;
            }
            let args: Vec<Ty> = t.args.iter().map(|a| self.resolve_type(a)).collect();
            if args.contains(&Ty::Error) {
                return Ty::Error;
            }
            return self.instantiate(ty, args, t.span);
        }
        if self.core_name_missing(&t.name, t.span) {
            return Ty::Error;
        }
        let mut d = Diagnostic::error("T0024", format!("unknown type `{}`", t.name), t.span).label("not a known type");
        let hint = match t.name.as_str() {
            "int" | "isize" => Some("i64"),
            "uint" | "usize" => Some("u64"),
            "String" | "string" => Some("str"),
            _ => None,
        };
        if let Some(h) = hint {
            d = d.help(format!("Did you mean `{h}`?"));
        }
        d = d.note("built-in types: i8 i16 i32 i64 u8 u16 u32 u64 f32 f64 bool char str");
        self.err(d);
        Ty::Error
    }

    // ---- functions -------------------------------------------------------

    fn fn_sig(&mut self, f: &FnDecl, self_ty: Option<Ty>) -> FnSig {
        let params = f.params.iter().map(|p| self.resolve_type(&p.ty)).collect();
        let ret = f.ret.as_ref().map_or(Ty::Unit, |t| self.resolve_type(t));
        let receiver = match (f.receiver, self_ty) {
            (Some((r, _)), Some(t)) => Some((r, t)),
            (Some((_, span)), None) => {
                self.err(
                    Diagnostic::error("T0064", "`self` parameter outside an `impl` block", span)
                        .help("Only methods declared inside `impl Type { ... }` take `self`."),
                );
                None
            }
            (None, _) => None,
        };
        FnSig { unsafe_fn: f.unsafe_fn, public: f.public, receiver, params, ret }
    }

    /// The type an `impl` block attaches to, if valid here.
    fn impl_target(&mut self, b: &ImplBlock) -> Option<Ty> {
        let template = self.lookup_type(b.ty.module.as_ref(), &b.ty.name, b.ty.span);
        let tparams = template.map(|t| self.template_params(t)).unwrap_or_default();
        if !tparams.is_empty() || !b.generics.is_empty() || !b.ty.args.is_empty() {
            // Only `impl<T, U> Name<T, U>`: every parameter, once, in order.
            let plain = b.generics.len() == tparams.len()
                && b.ty.args.len() == b.generics.len()
                && b.ty
                    .args
                    .iter()
                    .zip(&b.generics)
                    .all(|(a, g)| a.args.is_empty() && a.array.is_none() && a.module.is_none() && a.name == g.0);
            if !plain {
                let names: Vec<&str> = b.generics.iter().map(|g| g.0.as_str()).collect();
                self.err(
                    Diagnostic::error("T0013", "this form of generic `impl` is not supported yet", b.ty.span)
                        .label("expected the type's own parameters")
                        .help(if tparams.is_empty() {
                            "Only generic types take `impl<...>`; use generic methods for extra parameters.".to_string()
                        } else {
                            format!("Write `impl<{0}> {1}<{0}> {{`.", names.join(", "), b.ty.name)
                        }),
                );
                return None;
            }
            let ty = template?;
            if self.type_module(ty) != self.module {
                self.err(
                    Diagnostic::error("T0062", format!("cannot add methods to `{ty}` outside its carriage"), b.ty.span)
                        .help("Write the `impl` block in the carriage that declares the type."),
                );
                return None;
            }
            return Some(ty);
        }
        let ty = self.resolve_type(&b.ty);
        match ty {
            Ty::Error => None,
            Ty::Struct(_) | Ty::Enum(_) if self.type_module(ty) == self.module => Some(ty),
            Ty::Struct(_) | Ty::Enum(_) => {
                self.err(
                    Diagnostic::error("T0062", format!("cannot add methods to `{ty}` outside its carriage"), b.ty.span)
                        .help("Write the `impl` block in the carriage that declares the type."),
                );
                None
            }
            _ if b.trait_.is_some() && (ty == Ty::String || !builtin_name(ty).is_empty()) => Some(ty),
            // The core library declares the methods of `String` that are not
            // built into the compiler.
            Ty::String if self.module == PRELUDE_MODULE && b.trait_.is_none() => Some(ty),
            _ => {
                self.err(
                    Diagnostic::error("T0062", format!("cannot add methods to built-in type `{ty}`"), b.ty.span)
                        .help("Built-in scalar types and `String` can implement traits: `impl Trait for i32 { ... }`."),
                );
                None
            }
        }
    }

    fn method_key(&self, ty: Ty, name: &str) -> String {
        if let Some(collection) = collection_name(ty) {
            // Methods of the built-in heap types belong to the core library.
            return qualified(PRELUDE_MODULE, &format!("{collection}.{name}"));
        }
        qualified(self.type_module(ty), &format!("{}.{name}", self.type_name(ty)))
    }

    fn add_fn(&mut self, key: String, sig: FnSig, name: &str, span: Span) {
        if self.info.fns.contains_key(&key) {
            self.err(
                Diagnostic::error("T0025", format!("function `{name}` is defined more than once"), span)
                    .label("redefined here"),
            );
            return;
        }
        self.info.fns.insert(key, sig);
    }

    /// Check a `pub extern "C" fn` with a body and record its C symbol.
    fn export_ok(&mut self, f: &FnDecl, key: &str) -> bool {
        let sig = f.generics.is_empty().then(|| self.fn_sig(f, None));
        let numeric =
            |t: &Ty| !matches!(t, Ty::Struct(i) if self.info.structs[*i as usize].extern_c) && self.info.c_type(*t);
        let fits = sig.is_some_and(|s| {
            s.receiver.is_none() && s.params.iter().all(numeric) && (s.ret == Ty::Unit || numeric(&s.ret))
        });
        let problem = if !fits || reserved_export(&f.name) {
            "C exports require a non-reserved ASCII name, no type parameters, fixed-width numeric, bool or Ptr parameters, and a numeric, bool, Ptr or no result"
        } else if self.info.exports.iter().any(|(symbol, _)| symbol == &f.name) {
            "the same C symbol is exported more than once"
        } else if self.info.native.values().any(|n| matches!(n, Native::Import(symbol) if symbol == &f.name)) {
            IMPORTED_AND_EXPORTED
        } else {
            self.info.exports.push((f.name.clone(), key.to_string()));
            return true;
        };
        self.err(Diagnostic::error("T0085", problem, f.span));
        false
    }

    fn native_signature(&mut self, f: &FnDecl, key: String) {
        if !f.generics.is_empty() || f.receiver.is_some() {
            self.err(Diagnostic::error("T0085", "native declarations require a concrete free function", f.span));
            return;
        }
        let sig = self.fn_sig(f, None);
        let scalar = |t: Ty| matches!(t, Ty::I32 | Ty::U32 | Ty::I64 | Ty::U64 | Ty::F32 | Ty::F64);
        match f.kind {
            FunctionKind::Async => {
                let worker_scalar =
                    |t| scalar(t) || matches!(t, Ty::I8 | Ty::U8 | Ty::I16 | Ty::U16 | Ty::Bool | Ty::Char);
                if sig.params.len() > 64 || !sig.params.iter().copied().all(worker_scalar) || !worker_scalar(sig.ret) {
                    self.err(Diagnostic::error(
                        "T0085",
                        "async workers require at most 64 scalar parameters and a scalar result (numbers, bool or char)",
                        f.span,
                    ));
                    return;
                }
                let start = qualified(&self.module, &format!("@start_{}", f.name));
                let join = qualified(&self.module, &format!("@join_{}", f.name));
                self.info.native.insert(key.clone(), Native::Worker);
                self.info.native.insert(start.clone(), Native::Start(key.clone()));
                self.info.native.insert(join.clone(), Native::Join(key.clone()));
                self.info.fns.insert(start, FnSig { ret: Ty::I64, ..sig.clone() });
                self.info.fns.insert(join, FnSig { params: vec![Ty::I64], ..sig.clone() });
                let cancel = qualified(&self.module, &format!("@cancel_{}", f.name));
                self.info.native.insert(cancel.clone(), Native::Cancel(key.clone()));
                self.info.fns.insert(cancel, FnSig { params: vec![Ty::I64], ret: Ty::Unit, ..sig.clone() });
                let probe = qualified(&self.module, "@cancelled");
                self.info.native.insert(probe.clone(), Native::Cancelled);
                self.info.fns.insert(probe, FnSig { params: Vec::new(), ret: Ty::Bool, ..sig.clone() });
                self.add_fn(key, sig, &f.name, f.span);
            }
            FunctionKind::Signal => {
                if !scalar(sig.ret) && sig.ret != Ty::Bool {
                    self.err(Diagnostic::error(
                        "T0085",
                        "signal payload must be bool, i32, u32, i64, u64, f32 or f64",
                        f.span,
                    ));
                    return;
                }
                let id = self.info.native.len() as i64;
                let emit = qualified(&self.module, &format!("@emit_{}", f.name));
                let listen = qualified(&self.module, &format!("@listen_{}", f.name));
                let send = FnSig { params: vec![sig.ret], ret: Ty::Unit, ..sig.clone() };
                self.info.native.insert(emit.clone(), Native::Emit(id));
                self.info.native.insert(listen.clone(), Native::Listen(id));
                self.add_fn(emit, send, &f.name, f.span);
                self.add_fn(listen, sig, &f.name, f.span);
            }
            FunctionKind::Foreign => {
                // A struct crosses by value; one without fields has a layout only C knows.
                let by_value = |t: Ty| self.info.c_by_value(t);
                let numeric = |t: Ty| {
                    !matches!(t, Ty::Struct(i) if self.info.structs[i as usize].extern_c) && self.info.c_type(t)
                };
                let callback = |t: Ty| {
                    let Ty::Fn(i) = t else { return false };
                    let (params, ret) = &self.info.fn_types[i as usize];
                    params.iter().all(|&p| numeric(p)) && (*ret == Ty::Unit || numeric(*ret))
                };
                if matches!(
                    f.name.as_str(),
                    "main" | "_Exit" | "write" | "_write" | "strtod" | "strfromd" | "__stdio_common_vsprintf"
                ) || f.name.starts_with("train_")
                    || f.name.starts_with("__train_")
                    || !f.name.is_ascii()
                    || !sig.params.iter().all(|&t| t == Ty::Str || numeric(t) || by_value(t) || callback(t))
                    || !(sig.ret == Ty::Unit || numeric(sig.ret) || by_value(sig.ret))
                {
                    self.err(Diagnostic::error("T0085","C imports require a non-reserved ASCII symbol, fixed-width numeric, bool, Ptr, C struct, str (const char*) or C function arguments, and a numeric, bool, Ptr, C struct or void result",f.span));
                    return;
                }
                let named = |t: &Ty| !t.is_float() && !matches!(t, Ty::Fn(_)) && !by_value(*t);
                if f.variadic && (sig.params.len() > 8 || !sig.params.iter().all(named) || !named(&sig.ret)) {
                    self.err(Diagnostic::error("T0085", "a C import with `...` has at most 8 named parameters, and none of them nor its result is a float, a struct or a function", f.span));
                    return;
                }
                let conflicting = self.info.native.iter().any(|(other, kind)| {
                    matches!(kind, Native::Import(symbol) if symbol == &f.name)
                        && self.info.fns.get(other).is_some_and(|existing| {
                            existing.params != sig.params
                                || existing.ret != sig.ret
                                || self.info.variadic.contains(other) != f.variadic
                        })
                });
                if conflicting {
                    self.err(Diagnostic::error("T0085", "conflicting signatures for the same C symbol", f.span));
                    return;
                }
                if self.info.exports.iter().any(|(symbol, _)| symbol == &f.name) {
                    self.err(Diagnostic::error("T0085", IMPORTED_AND_EXPORTED, f.span));
                    return;
                }
                self.info.native.insert(key.clone(), Native::Import(f.name.clone()));
                if f.variadic {
                    self.info.variadic.insert(key.clone());
                }
                self.add_fn(key, sig, &f.name, f.span);
            }
            FunctionKind::Train => unreachable!(),
        }
    }
    /// Pass 2: collect signatures so functions may be called before their
    /// definition, recursively, and across modules.
    fn signatures(&mut self, p: &Module) {
        for item in &p.items {
            match item {
                Item::Fn(f) => {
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
                    let key = qualified(&p.name, &f.name);
                    if f.kind != FunctionKind::Train {
                        self.native_signature(f, key);
                        continue;
                    }
                    if f.exported && !self.export_ok(f, &key) {
                        continue;
                    }
                    if f.generics.is_empty() {
                        let sig = self.fn_sig(f, None);
                        self.add_fn(key, sig, &f.name, f.name_span);
                        continue;
                    }
                    let mut params = Vec::new();
                    for (name, span) in &f.generics {
                        if self.type_params.contains_key(name) {
                            self.err(Diagnostic::error(
                                "T0025",
                                format!("type parameter `{name}` is declared twice"),
                                *span,
                            ));
                        }
                        let ty = self.new_param(name);
                        self.type_params.insert(name.clone(), ty);
                        params.push(ty);
                    }
                    let sig = self.fn_sig(f, None);
                    self.type_params.clear();
                    let names: Vec<String> = f.generics.iter().map(|g| g.0.clone()).collect();
                    let bounds = self.bounds(&f.bounds, &names, &params);
                    if !self.info.fns.contains_key(&key) {
                        let g =
                            GenericFn { decl: f.clone(), module: p.name.clone(), params, names, bounds, self_ty: None };
                        self.generics.insert(key.clone(), g);
                    }
                    self.add_fn(key, sig, &f.name, f.name_span);
                }
                Item::Impl(b) => {
                    let Some(ty) = self.impl_target(b) else { continue };
                    // Inside `impl<T> Name<T>`, `self` has type `Name<T>`.
                    let tparams = self.template_params(ty);
                    let self_ty =
                        if tparams.is_empty() { ty } else { self.instantiate(ty, tparams.clone(), b.ty.span) };
                    let impl_names: Vec<String> = b.generics.iter().map(|g| g.0.clone()).collect();
                    self.impl_types.insert((b.span.file.0, b.span.start), ty);
                    // The type's parameters are shared by all its `impl`
                    // blocks, so a block's bounds hold only while its own
                    // methods are checked (`bodies`).
                    let impl_bounds = self.bounds(&b.bounds, &impl_names, &tparams);
                    for p in &tparams {
                        self.param_bounds.remove(p);
                    }
                    self.self_ty = Some(self_ty);
                    for f in &b.methods {
                        if let Ty::Enum(e) = ty {
                            if self.info.enums[e as usize].variants.iter().any(|v| v.0 == f.name) {
                                self.err(Diagnostic::error(
                                    "T0025",
                                    format!("`{}` is already a variant of `{ty}`", f.name),
                                    f.name_span,
                                ));
                                continue;
                            }
                        }
                        if builtin_member(ty, &f.name) {
                            self.err(
                                Diagnostic::error(
                                    "T0092",
                                    format!("`{ty}.{}` is built into the compiler and cannot be redefined", f.name),
                                    f.name_span,
                                )
                                .label("conflicts with the built-in")
                                .help("Choose a different name."),
                            );
                            continue;
                        }
                        let mut names = impl_names.clone();
                        let mut params = tparams.clone();
                        for (n, span) in &f.generics {
                            if names.contains(n) {
                                self.err(Diagnostic::error(
                                    "T0025",
                                    format!("type parameter `{n}` is declared twice"),
                                    *span,
                                ));
                            }
                            params.push(self.new_param(n));
                            names.push(n.clone());
                        }
                        self.type_params = names.iter().cloned().zip(params.iter().copied()).collect();
                        let sig = self.fn_sig(f, Some(self_ty));
                        self.type_params.clear();
                        let key = self.method_key(ty, &f.name);
                        let mut bounds = impl_bounds.clone();
                        bounds.extend(self.bounds(&f.bounds, &names, &params));
                        if !params.is_empty() && !self.info.fns.contains_key(&key) {
                            let g = GenericFn {
                                decl: f.clone(),
                                module: p.name.clone(),
                                params,
                                names,
                                bounds,
                                self_ty: Some(self_ty),
                            };
                            self.generics.insert(key.clone(), g);
                        }
                        // Trait methods are part of the trait's public interface.
                        let mut sig = sig;
                        if b.trait_.is_some() {
                            sig.public = true;
                        }
                        self.add_fn(key, sig, &f.name, f.name_span);
                    }
                    self.self_ty = None;
                    if let Some(t) = &b.trait_ {
                        self.check_trait_impl(t, ty, b);
                    }
                }
                _ => {}
            }
        }
    }

    /// Pass 3: function bodies and `depart`.
    fn bodies(&mut self, p: &Module) {
        for item in &p.items {
            match item {
                Item::Fn(f) => {
                    let key = qualified(&p.name, &f.name);
                    if matches!(f.kind, FunctionKind::Foreign | FunctionKind::Signal)
                        || (f.kind == FunctionKind::Async && !f.generics.is_empty())
                    {
                        continue;
                    }
                    // A generic body is checked once with opaque parameters,
                    // which support only being passed around and stored.
                    let generic = self.generics.get(&key).map(|g| g.params.clone());
                    if let Some(params) = &generic {
                        self.type_params =
                            f.generics.iter().map(|(n, _)| n.clone()).zip(params.iter().copied()).collect();
                    }
                    let before = self.diags.len();
                    self.core_fn(&key, f, generic.is_some());
                    self.fn_body(key.clone(), f);
                    self.type_params.clear();
                    if generic.is_some() && self.diags.len() > before {
                        self.failed_generics.insert(key);
                    }
                }
                Item::Impl(b) => {
                    // Invalid impl targets were reported in `signatures`.
                    let Some(&ty) = self.impl_types.get(&(b.span.file.0, b.span.start)) else { continue };
                    let tparams = self.template_params(ty);
                    let self_ty =
                        if tparams.is_empty() { ty } else { self.instantiate(ty, tparams.clone(), b.ty.span) };
                    self.self_ty = Some(self_ty);
                    let builtin = !builtin_name(ty).is_empty() || (ty == Ty::String && self.module != PRELUDE_MODULE);
                    for f in &b.methods {
                        let key = self.method_key(ty, &f.name);
                        let generic =
                            self.generics.get(&key).map(|g| (g.names.clone(), g.params.clone(), g.bounds.clone()));
                        if let Some((names, params, bounds)) = &generic {
                            self.type_params = names.iter().cloned().zip(params.iter().copied()).collect();
                            for (i, key) in bounds.iter().filter(|b| b.0 < tparams.len()) {
                                self.param_bounds.entry(params[*i]).or_default().push(key.clone());
                            }
                        }
                        let before = self.diags.len();
                        self.core_fn(&key, f, generic.is_some());
                        self.fn_body(key.clone(), f);
                        self.type_params.clear();
                        for p in &tparams {
                            self.param_bounds.remove(p);
                        }
                        if generic.is_some() && self.diags.len() > before {
                            self.failed_generics.insert(key.clone());
                        }
                        if builtin && generic.is_none() {
                            // Methods of built-in types are compiled from here,
                            // since their keys do not follow the impl's module.
                            self.instance_count += 1;
                            let symbol = format!("train_{}__{}__{}__b{}", p.name, ty, f.name, self.instance_count);
                            self.info.instances.push(Instance { key, symbol, decl: f.clone() });
                        }
                    }
                    self.self_ty = None;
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
                Item::Trait(t) => self.trait_default_bodies(&qualified(&p.name, &t.name)),
                Item::Struct(_) | Item::Enum(_) | Item::Carriage { .. } | Item::Board { .. } => {}
            }
        }
    }

    /// A function of the core library is compiled only when reached.
    fn core_fn(&mut self, key: &str, f: &FnDecl, generic: bool) {
        if self.module != PRELUDE_MODULE || !self.info.fns.contains_key(key) || self.lazy.contains(key) {
            return;
        }
        self.lazy.insert(key.to_string());
        if !generic {
            self.core_fns.push((key.to_string(), f.clone()));
        }
    }

    fn fn_body(&mut self, key: String, f: &FnDecl) {
        let outer = self.current.replace(key.clone());
        let core = self.module == PRELUDE_MODULE;
        if core {
            self.core_range = Some((u32::MAX, 0));
        }
        self.fn_body_inner(key.clone(), f);
        if let Some(range) = self.core_range.take().filter(|_| core) {
            self.core_ranges.insert(key, range);
        }
        self.current = outer;
    }

    fn fn_body_inner(&mut self, key: String, f: &FnDecl) {
        let Some(sig) = self.info.fns.get(&key).cloned() else { return };
        if self.info.param_locals.contains_key(&key) {
            return; // duplicate already reported
        }
        self.scopes.push(HashMap::new());
        let mut locals = Vec::new();
        if let Some((r, ty)) = sig.receiver {
            locals.push(self.declare("self", ty, r == Receiver::RefMut));
        }
        for (p, ty) in f.params.iter().zip(&sig.params) {
            locals.push(self.declare(&p.name, *ty, p.mutable));
        }
        self.info.param_locals.insert(key, locals);
        self.ret = sig.ret;
        let ty = self.block(&f.body, Some(sig.ret));
        if !ty.fits(sig.ret) {
            let span = f.body.tail.as_ref().map_or(Span { start: f.body.span.end - 1, ..f.body.span }, |t| t.span);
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

    /// A closure literal (RFC 0003). Parameter types come from annotations or
    /// the expected function type; captured outer locals are copied in.
    fn closure(&mut self, e: &Expr, params: &[ClosureParam], body: &Expr, expected: Option<Ty>) -> Ty {
        let want = match expected {
            Some(Ty::Fn(i)) => Some(self.info.fn_types[i as usize].clone()),
            _ => None,
        };
        if let Some((ps, _)) = &want {
            if ps.len() != params.len() {
                self.err(Diagnostic::error(
                    "T0023",
                    format!("this closure takes {} parameter(s) but `fn` type expects {}", params.len(), ps.len()),
                    e.span,
                ));
                return Ty::Error;
            }
        }
        let mut tys = Vec::new();
        for (i, p) in params.iter().enumerate() {
            let t = match (&p.ty, &want) {
                (Some(t), _) => self.resolve_type(t),
                (None, Some((ps, _))) => ps[i],
                (None, None) => {
                    self.err(
                        Diagnostic::error("T0088", format!("closure parameter `{}` needs a type", p.name), p.span)
                            .help(format!(
                            "Write `{}: i64` (or the right type), or pass the closure where a `fn` type is expected.",
                            p.name
                        )),
                    );
                    Ty::Error
                }
            };
            tys.push(t);
        }
        if tys.contains(&Ty::Error) {
            return Ty::Error;
        }
        let want_ret = want.as_ref().map(|w| w.1);
        let mut has_return = false;
        walk_expr(body, &mut |x| has_return |= matches!(x.kind, ExprKind::Return(_)));
        if has_return && want_ret.is_none() {
            self.err(
                Diagnostic::error("T0088", "`return` or `?` in a closure needs a known result type", e.span)
                    .help("Pass the closure where a `fn(...) -> R` type is expected, or annotate the `let`."),
            );
            return Ty::Error;
        }
        // The body is its own function: no enclosing loops, unsafe blocks or
        // return type.
        let boundary = self.info.local_types.len() as u32;
        let saved = (std::mem::take(&mut self.loops), self.unsafe_depth, self.ret);
        self.unsafe_depth = 0;
        self.ret = want_ret.unwrap_or(Ty::Error);
        self.scopes.push(HashMap::new());
        let ids: Vec<LocalId> = params.iter().zip(&tys).map(|(p, &t)| self.declare(&p.name, t, false)).collect();
        let got = self.expr(body, want_ret);
        self.scopes.pop();
        (self.loops, self.unsafe_depth, self.ret) = saved;
        let ret = match want_ret {
            Some(r) => {
                self.expect_ty(body, got, r);
                r
            }
            None if got == Ty::Never => Ty::Unit,
            None => got,
        };
        if ret == Ty::Error {
            return Ty::Error;
        }
        // Captures: outer locals read anywhere in the body, including
        // function values called by name.
        let mut captures: Vec<LocalId> = Vec::new();
        walk_expr(body, &mut |x| {
            if let Some(&l) = self.info.ident_locals.get(&x.id).or(self.info.indirect_calls.get(&x.id)) {
                if l.0 < boundary && !captures.contains(&l) {
                    captures.push(l);
                }
            }
        });
        let mut ok = true;
        for &c in &captures {
            let alias = self.scopes.iter().flat_map(|s| s.values()).any(|l| l.id == c && l.alias);
            if alias {
                self.err(
                    Diagnostic::error("T0088", "a closure cannot capture a borrowed alias", e.span)
                        .help("Capture the owner instead; closures copy what they capture."),
                );
                ok = false;
            }
        }
        // Captured copies are read-only inside the closure.
        let mut writes = Vec::new();
        walk_expr(body, &mut |x| {
            let target = match &x.kind {
                ExprKind::Assign { target, .. } => Some(target.as_ref()),
                ExprKind::MethodCall { receiver, .. } => match self.info.resolved.get(&x.id) {
                    Some(Resolved::Method(_, Receiver::RefMut)) => Some(receiver.as_ref()),
                    Some(Resolved::Builtin(op)) if op.mutates() => Some(receiver.as_ref()),
                    _ => None,
                },
                _ => None,
            };
            if let Some(root) = target.and_then(written_root) {
                if self.info.ident_locals.get(&root.id).is_some_and(|l| captures.contains(l)) {
                    writes.push(root.span);
                }
            }
        });
        for span in writes {
            self.err(
                Diagnostic::error("T0088", "cannot change a captured variable inside a closure", span)
                    .label("captured by copy")
                    .help("Closures copy what they capture. Pass the value in and return the new one instead."),
            );
            ok = false;
        }
        if !ok {
            return Ty::Error;
        }
        let key = format!("{}.@closure{}", self.module, e.id.0);
        let mut sig_params = vec![Ty::I64];
        sig_params.extend(&tys);
        self.info
            .fns
            .insert(key.clone(), FnSig { unsafe_fn: false, public: false, receiver: None, params: sig_params, ret });
        self.info.closures.insert(e.id, ClosureInfo { key, params: ids, captures, ret });
        self.fn_type(tys, ret)
    }

    /// A named function used as a value, if `name` is one.
    fn fn_value(&mut self, e: &Expr, name: &str) -> Option<Ty> {
        let key = qualified(&self.module, name);
        let sig = self.info.fns.get(&key)?.clone();
        if sig.receiver.is_some()
            || sig.unsafe_fn
            || self.generics.contains_key(&key)
            || self.info.native.contains_key(&key)
        {
            return None;
        }
        let mut params = vec![Ty::I64];
        params.extend(&sig.params);
        self.info.fns.entry(format!("@fnref.{key}")).or_insert(FnSig {
            unsafe_fn: false,
            public: false,
            receiver: None,
            params,
            ret: sig.ret,
        });
        self.uses(&key);
        self.info.fn_values.insert(e.id, key);
        Some(self.fn_type(sig.params, sig.ret))
    }

    fn declare(&mut self, name: &str, ty: Ty, mutable: bool) -> LocalId {
        let id = LocalId(self.info.local_types.len() as u32);
        self.info.local_types.push(ty);
        self.scopes.last_mut().unwrap().insert(name.to_string(), Local { id, mutable, alias: false });
        id
    }

    fn lookup(&self, name: &str) -> Option<&Local> {
        self.scopes.iter().rev().find_map(|s| s.get(name))
    }

    // ---- statements and expressions ---------------------------------------

    fn block(&mut self, b: &Block, expected: Option<Ty>) -> Ty {
        let base = self.loans.len();
        let boundary = usize::from(b.unsafe_reason.is_some());
        self.unsafe_depth += boundary;
        self.scopes.push(HashMap::new());
        let mut diverges = false;
        for s in &b.stmts {
            match s {
                Stmt::Let { name, mutable, ty, init, binding, .. } => {
                    let declared = ty.as_ref().map(|t| self.resolve_type(t)).or_else(|| {
                        let mut parts = name.strip_prefix("@input:")?.split(':');
                        let worker = qualified(&self.module, parts.next()?);
                        let index: usize = parts.next()?.parse().ok()?;
                        if !matches!(self.info.native.get(&worker), Some(Native::Worker)) {
                            return None;
                        }
                        self.info.fns.get(&worker)?.params.get(index).copied()
                    });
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
                    if *binding != Binding::Value {
                        self.info.ownership_syntax = true;
                        let ExprKind::Ident(source) = &init.kind else { unreachable!() };
                        let Some(local) = self.lookup(source) else { continue };
                        let (owner, can_write, alias) = (local.id, local.mutable, local.alias);
                        let exclusive = *binding == Binding::Exclusive;
                        let moving = *binding == Binding::Move;
                        if alias || (moving && source == "self") {
                            self.err(Diagnostic::error(
                                "T0082",
                                "moving self and moving or reborrowing aliases are unsupported",
                                init.span,
                            ));
                            continue;
                        }
                        if (moving || exclusive)
                            && (self.reservations.contains(&owner)
                                || self.loans.iter().any(|l| l.owner == owner && !l.exclusive))
                        {
                            self.err(Diagnostic::error(
                                "T0081",
                                "cannot move or exclusively borrow an already borrowed owner",
                                init.span,
                            ));
                            continue;
                        }
                        if !moving {
                            if *mutable || ty.is_some() {
                                self.err(Diagnostic::error(
                                    "T0082",
                                    "write a scoped alias as `let r = &x;` or `let r = &mut x;`",
                                    init.span,
                                ));
                            }
                            if exclusive && !can_write {
                                self.err(Diagnostic::error(
                                    "T0081",
                                    "exclusive borrowing requires a mutable owner",
                                    init.span,
                                ));
                            }
                            self.loans.push(Loan { owner, exclusive });
                            self.scopes
                                .last_mut()
                                .unwrap()
                                .insert(name.clone(), Local { id: owner, mutable: exclusive, alias: true });
                            self.info.let_locals.insert(init.id, owner);
                            continue;
                        }
                        self.info.explicit_moves = true;
                    }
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
        self.loans.truncate(base);
        self.unsafe_depth -= boundary;
        ty
    }

    fn record(&mut self, e: &Expr, ty: Ty) -> Ty {
        self.set_ty(e.id, ty);
        ty
    }

    fn set_ty(&mut self, id: ExprId, ty: Ty) {
        if let Some((first, last)) = &mut self.core_range {
            *first = (*first).min(id.0);
            *last = (*last).max(id.0);
        }
        let i = id.0 as usize;
        if i >= self.info.expr_types.len() {
            self.info.expr_types.resize(i + 1, None);
        }
        self.info.expr_types[i] = Some(ty);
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

    fn check_args(&mut self, args: &[Expr], params: &[Ty], what: &str, span: Span) {
        if params.len() != args.len() {
            self.err(
                Diagnostic::error(
                    "T0023",
                    format!("{what} takes {} argument(s) but {} were supplied", params.len(), args.len()),
                    span,
                )
                .label("wrong number of arguments"),
            );
        }
        for (i, a) in args.iter().enumerate() {
            let want = params.get(i).copied();
            let t = self.expr(a, want);
            if let Some(w) = want {
                self.expect_ty(a, t, w);
            }
        }
    }

    fn skip_args(&mut self, args: &[Expr]) {
        for a in args {
            self.expr(a, None);
        }
    }

    /// If `e` names a type (`Type` or `module.Type`) rather than a value,
    /// return it. Locals shadow type names.
    fn type_path(&mut self, e: &Expr) -> Option<Ty> {
        match &e.kind {
            ExprKind::Ident(name) if self.lookup(name).is_none() => {
                if name == "Self" {
                    return self.self_ty;
                }
                // `String.new()`, `Vec.new()`: built-in types with associated functions.
                if name == "String" {
                    return Some(Ty::String);
                }
                if name == "Vec" {
                    return Some(Ty::Vec(VEC_TEMPLATE));
                }
                self.types.get(&qualified(&self.module, name)).copied()
            }
            ExprKind::Field { base, name, name_span } => {
                let ExprKind::Ident(m) = &base.kind else { return None };
                if self.lookup(m).is_some() || !self.is_module(m) {
                    return None;
                }
                let m = &self.resolve_module(m).unwrap_or_default();
                let ty = self.types.get(&qualified(m, name)).copied()?;
                if *m != self.module && !self.type_public(ty) {
                    self.err(
                        Diagnostic::error("T0033", format!("type `{m}.{name}` is private"), *name_span)
                            .help(format!("Mark it `pub` in `{m}.carriage`.")),
                    );
                }
                Some(ty)
            }
            _ => None,
        }
    }

    /// Reserve the receiver against conflicting argument writes while permitting reads.
    fn reserve_receiver(&mut self, e: &Expr) {
        self.check_write_loan(e);
        if let Some(id) = self.place_root(e).and_then(|(n, _)| self.lookup(n)).map(|l| l.id) {
            self.reservations.push(id);
        }
    }
    /// The members of a union share their bytes, so none changes on its own.
    fn union_member(&self, e: &Expr) -> Option<Ty> {
        match &e.kind {
            ExprKind::Field { base, .. } => match self.info.ty(base) {
                t @ Ty::Struct(i)
                    if self.info.structs[i as usize].union && self.info.field_index.contains_key(&e.id) =>
                {
                    Some(t)
                }
                _ => self.union_member(base),
            },
            ExprKind::Index { base, .. } => self.union_member(base),
            _ => None,
        }
    }
    fn check_write_loan(&mut self, e: &Expr) {
        if let Some(ty) = self.union_member(e) {
            self.err(
                Diagnostic::error(
                    "T0085",
                    format!("a member of the union `{ty}` cannot be changed on its own"),
                    e.span,
                )
                .help(format!("Assign a whole value: `{ty} {{ member: value }}`.")),
            );
        }
        let Some((name, _)) = self.place_root(e) else { return };
        if self.lookup(name).is_some_and(|l| {
            self.reservations.contains(&l.id)
                || !l.alias && l.mutable && self.loans.iter().any(|loan| loan.owner == l.id && !loan.exclusive)
        }) {
            self.err(Diagnostic::error("T0081", format!("cannot modify `{name}` during a conflicting borrow"), e.span));
        }
    }
    fn place_root<'e>(&self, e: &'e Expr) -> Option<(&'e str, bool)> {
        match &e.kind {
            ExprKind::Ident(n) => self.lookup(n).map(|l| (n.as_str(), l.mutable)),
            ExprKind::Field { base, .. } | ExprKind::Index { base, .. } => self.place_root(base),
            _ => None,
        }
    }

    fn variant_index(&self, enum_id: u32, name: &str) -> Option<u32> {
        self.info.enums[enum_id as usize].variants.iter().position(|v| v.0 == name).map(|i| i as u32)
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
            ExprKind::Char(_) => Ty::Char,
            ExprKind::Float(v) => {
                let ty = expected.filter(|t| t.is_float()).unwrap_or(Ty::F64);
                if ty == Ty::F32 && (*v as f32).is_infinite() {
                    self.err(
                        Diagnostic::error("T0027", "float literal is out of range for `f32`", e.span)
                            .label(format!("the maximum `f32` is {:e}", f32::MAX)),
                    );
                }
                ty
            }
            ExprKind::Str(parts) => {
                if parts.iter().any(|p| matches!(p, StrPart::Expr(_))) {
                    if expected != Some(Ty::String) {
                        self.err(Diagnostic::error(
                            "T0031",
                            "stored interpolation needs an explicit String type",
                            e.span,
                        ));
                    }
                    for p in parts {
                        if let StrPart::Expr(x) = p {
                            let t = self.expr(x, None);
                            if !t.displayable() {
                                self.err(Diagnostic::error(
                                    "T0021",
                                    format!("cannot display a value of type `{t}`"),
                                    x.span,
                                ));
                            }
                        }
                    }
                    return Ty::String;
                }
                Ty::Str
            }
            ExprKind::Ident(name) => match self.lookup(name).map(|l| (l.id, l.alias)) {
                Some((id, alias)) => {
                    if !alias && self.loans.iter().any(|loan| loan.owner == id && loan.exclusive) {
                        self.err(Diagnostic::error(
                            "T0081",
                            format!("cannot access `{name}` during an exclusive borrow"),
                            e.span,
                        ));
                    }
                    self.info.ident_locals.insert(e.id, id);
                    self.info.local_types[id.0 as usize]
                }
                None if self.info.fns.contains_key(&qualified(&self.module, name))
                    && self.fn_value(e, name).is_some() =>
                {
                    let key = &self.info.fn_values[&e.id];
                    let sig = &self.info.fns[key];
                    let (params, ret) = (sig.params.clone(), sig.ret);
                    self.fn_type(params, ret)
                }
                None if self.core_name_missing(name, e.span) => Ty::Error,
                None => {
                    let mut d = Diagnostic::error("T0020", format!("cannot find `{name}` in this scope"), e.span)
                        .label("not found");
                    if self.info.fns.contains_key(&qualified(&self.module, name)) || Builtin::from_name(name).is_some()
                    {
                        d = d.help(format!("`{name}` is a function; call it with `{name}(...)`."));
                    } else if self.types.contains_key(&qualified(&self.module, name)) {
                        d = d.help(format!("`{name}` is a type, not a value."));
                    } else if self.is_module(name) {
                        d = d.help(format!("`{name}` is a module; call its functions with `{name}.function(...)`."));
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
                if !ty.is_numeric() && !matches!(ty, Ty::Error | Ty::Never) {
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
                let tt = self.expr(target, None);
                self.check_write_loan(target);
                if self.through_slice(target) {
                    self.err(
                        Diagnostic::error("T0030", "cannot assign through a `Slice`", target.span)
                            .label("slices are read-only views")
                            .help("Modify the `Vec` the slice was taken from."),
                    );
                }
                match self.place_root(target) {
                    None => {
                        if tt != Ty::Error {
                            self.err(
                                Diagnostic::error("T0030", "cannot assign to this expression", target.span)
                                    .label("only variables, their fields and array elements can be assigned"),
                            );
                        }
                    }
                    Some((root, false)) => {
                        let what = if matches!(target.kind, ExprKind::Ident(_)) {
                            format!("cannot assign twice to immutable variable `{root}`")
                        } else if matches!(target.kind, ExprKind::Index { .. }) {
                            format!("cannot assign to an element of immutable variable `{root}`")
                        } else {
                            format!("cannot assign to a field of immutable variable `{root}`")
                        };
                        let help = if root == "self" {
                            "Take `&mut self` to modify the receiver.".to_string()
                        } else {
                            format!("Declare it as mutable: `let mut {root}`.")
                        };
                        self.err(Diagnostic::error("T0022", what, e.span).label("cannot assign").help(help));
                    }
                    Some(_) => {}
                }
                let vt = self.expr(value, Some(tt));
                self.expect_ty(value, vt, tt);
                if let Some(op) = op {
                    let float_ok = tt.is_float() && *op != BinOp::Rem;
                    if !tt.is_int() && !float_ok && tt != Ty::Error {
                        self.err(Diagnostic::error(
                            "T0028",
                            format!("`{}=` requires integer operands, found `{tt}`", op.symbol()),
                            e.span,
                        ));
                    }
                }
                Ty::Unit
            }
            ExprKind::Call { callee, callee_span, args } => {
                self.call(e, None, callee, *callee_span, args, e.span, expected)
            }
            ExprKind::Closure { params, body } => self.closure(e, params, body, expected),
            ExprKind::MethodCall { receiver, method, method_span, args } => {
                let depth = self.reservations.len();
                let result = self.method_call(e, receiver, method, *method_span, args, expected);
                self.reservations.truncate(depth);
                result
            }
            ExprKind::Field { base, name, name_span } => {
                if let Some(ty) = self.type_path(base) {
                    // `Enum.Variant` for a variant without fields.
                    let Ty::Enum(id) = ty else {
                        if ty != Ty::Error {
                            self.err(
                                Diagnostic::error("T0039", format!("`{ty}` has no variant `{name}`"), *name_span)
                                    .help("Only enums have variants; build structs with `Name { field: value }`."),
                            );
                        }
                        return Ty::Error;
                    };
                    let Some(index) = self.variant_index(id, name) else {
                        self.err(Diagnostic::error(
                            "T0039",
                            format!("enum `{ty}` has no variant `{name}`"),
                            *name_span,
                        ));
                        return Ty::Error;
                    };
                    let n = self.info.enums[id as usize].variants[index as usize].1.len();
                    if n > 0 {
                        self.err(
                            Diagnostic::error("T0023", format!("variant `{ty}.{name}` has {n} field(s)"), e.span)
                                .help(format!("Construct it with `{ty}.{name}(...)`.")),
                        );
                    }
                    let mut ty = ty;
                    let mut id = id;
                    let params = self.template_params(ty);
                    if !params.is_empty() {
                        let map = self.map_from_expected(ty, expected, params.len());
                        ty = self.finish_inference(ty, &params, map, &format!("{ty}.{name}"), e.span);
                        let Ty::Enum(i) = ty else { return Ty::Error };
                        id = i;
                    }
                    self.info.resolved.insert(e.id, Resolved::Variant { enum_id: id, index });
                    return ty;
                }
                if let ExprKind::Ident(m) = &base.kind {
                    if self.lookup(m).is_none() && self.is_module(m) {
                        self.err(
                            Diagnostic::error("T0039", format!("module `{m}` has no value `{name}`"), *name_span)
                                .help("Modules export functions and types; call functions with `module.f(...)`."),
                        );
                        return Ty::Error;
                    }
                }
                let bt = self.expr(base, None);
                match bt {
                    Ty::Error => Ty::Error,
                    Ty::Struct(id) => {
                        let def = &self.info.structs[id as usize];
                        match def.fields.iter().position(|f| f.0 == *name) {
                            Some(i) => {
                                let ty = def.fields[i].1;
                                self.check_field_visible(id, i, *name_span);
                                self.info.field_index.insert(e.id, i as u32);
                                ty
                            }
                            None => {
                                self.err(
                                    Diagnostic::error(
                                        "T0039",
                                        format!("struct `{bt}` has no field `{name}`"),
                                        *name_span,
                                    )
                                    .label("unknown field"),
                                );
                                Ty::Error
                            }
                        }
                    }
                    _ => {
                        self.err(
                            Diagnostic::error("T0039", format!("`{bt}` has no field `{name}`"), *name_span)
                                .label("unknown field"),
                        );
                        Ty::Error
                    }
                }
            }
            ExprKind::StructLit { module, name, name_span, fields } => {
                let ty = self.lookup_type(module.as_ref(), name, *name_span);
                let Some(Ty::Struct(id)) = ty else {
                    if ty != Some(Ty::Error) {
                        let msg = if ty.is_some() {
                            format!("`{name}` is not a struct")
                        } else {
                            format!("cannot find struct `{name}`")
                        };
                        self.err(Diagnostic::error("T0024", msg, *name_span));
                    }
                    for f in fields {
                        self.expr(&f.value, None);
                    }
                    return Ty::Error;
                };
                let defs = self.info.structs[id as usize].fields.clone();
                let params = self.info.structs[id as usize].generics.clone();
                let mut map = self.map_from_expected(Ty::Struct(id), expected, params.len());
                let mut seen: Vec<&str> = Vec::new();
                for f in fields {
                    let declared = defs.iter().find(|d| d.0 == f.name).map(|d| d.1);
                    if let Some(i) = defs.iter().position(|d| d.0 == f.name) {
                        self.check_field_visible(id, i, f.span);
                    }
                    if seen.contains(&f.name.as_str()) {
                        self.err(Diagnostic::error("T0038", format!("field `{}` is given twice", f.name), f.span));
                    } else if declared.is_none() {
                        self.err(
                            Diagnostic::error("T0038", format!("struct `{name}` has no field `{}`", f.name), f.span)
                                .label("unknown field"),
                        );
                    }
                    seen.push(&f.name);
                    let want = declared.and_then(|d| self.subst(d, &params, &map, f.span));
                    let t = self.expr(&f.value, want);
                    match declared {
                        Some(d) if !params.is_empty() => {
                            self.unify_or_report(d, t, want, &params, &mut map, f.value.span)
                        }
                        Some(d) => self.expect_ty(&f.value, t, d),
                        None => {}
                    }
                }
                if self.info.structs[id as usize].union {
                    if fields.len() != 1 {
                        self.err(Diagnostic::error(
                            "T0038",
                            format!("a value of the union `{name}` is made from exactly one member"),
                            *name_span,
                        ));
                    }
                    return Ty::Struct(id);
                }
                let missing: Vec<&str> = defs.iter().map(|d| d.0.as_str()).filter(|n| !seen.contains(n)).collect();
                if !missing.is_empty() {
                    self.err(
                        Diagnostic::error(
                            "T0038",
                            format!("missing field(s) in `{name}`: {}", missing.join(", ")),
                            *name_span,
                        )
                        .help("Every field must be initialised."),
                    );
                }
                if !params.is_empty() {
                    return self.finish_inference(Ty::Struct(id), &params, map, name, *name_span);
                }
                Ty::Struct(id)
            }
            ExprKind::Match { scrutinee, arms } => self.match_expr(e, scrutinee, arms, expected),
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
                            .label("not inside `while`, `loop` or `for`"),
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
            ExprKind::ArrayLit(elems) => {
                let want = expected.and_then(|t| self.info.array(t));
                let mut elem = want.map(|w| w.0);
                for x in elems {
                    let t = self.expr(x, elem);
                    match elem {
                        Some(w) => self.expect_ty(x, t, w),
                        None if t != Ty::Never => elem = Some(t),
                        None => {}
                    }
                }
                match elem {
                    Some(Ty::Error) => Ty::Error,
                    Some(Ty::Unit) => {
                        self.err(Diagnostic::error("T0021", "arrays cannot hold `()` values", e.span));
                        Ty::Error
                    }
                    Some(t) => self.array_ty(t, elems.len() as u128, e.span),
                    None if elems.is_empty() => {
                        self.err(
                            Diagnostic::error("T0068", "cannot infer the element type of an empty array", e.span)
                                .help("Annotate the binding, for example `let a: [i32; 0] = [];`."),
                        );
                        Ty::Error
                    }
                    None => Ty::Never,
                }
            }
            ExprKind::ArrayRepeat { value, count, .. } => {
                let want = expected.and_then(|t| self.info.array(t)).map(|w| w.0);
                let t = self.expr(value, want);
                if let Some(w) = want {
                    self.expect_ty(value, t, w);
                }
                match t {
                    Ty::Error => Ty::Error,
                    Ty::Never => Ty::Never,
                    Ty::Unit => {
                        self.err(Diagnostic::error("T0021", "arrays cannot hold `()` values", e.span));
                        Ty::Error
                    }
                    _ => self.array_ty(want.unwrap_or(t), *count, e.span),
                }
            }
            ExprKind::Cast { expr, ty } => {
                let target = self.resolve_type(ty);
                let source = self.expr(expr, None);
                if matches!(source, Ty::Error | Ty::Never) || target == Ty::Error {
                    return target;
                }
                let to_int = target.is_int() && (source.is_numeric() || matches!(source, Ty::Bool | Ty::Char));
                let to_char = target == Ty::Char && matches!(source, Ty::U8 | Ty::U32 | Ty::Char);
                let to_float = target.is_float() && source.is_numeric();
                if !to_int && !to_char && !to_float {
                    self.err(
                        Diagnostic::error(
                            "T0069",
                            format!("cannot convert `{source}` to `{target}` with `as`"),
                            e.span,
                        )
                        .label("unsupported conversion")
                        .note("`as` converts between integer types, from `bool` or `char` to an integer, and from `u8` or `u32` to `char`"),
                    );
                    return Ty::Error;
                }
                if let (ExprKind::Int(v), true) = (&expr.kind, target.is_int()) {
                    let v = *v;
                    if v > target.int_max() {
                        self.err(
                            Diagnostic::error("T0027", format!("`{v}` does not fit in `{target}`"), e.span)
                                .label(format!("the maximum `{target}` is {}", target.int_max())),
                        );
                    }
                }
                target
            }
            ExprKind::Index { base, index } => {
                let bt = self.expr(base, None);
                let it = self.expr(index, Some(Ty::U64));
                if !it.is_int() && !matches!(it, Ty::Error | Ty::Never) {
                    self.err(
                        Diagnostic::error("T0021", format!("array index must be an integer, found `{it}`"), index.span)
                            .label(format!("this is `{it}`")),
                    );
                }
                if let Some(elem) = self.info.elem(bt) {
                    return elem;
                }
                let Some((elem, len)) = self.info.array(bt) else {
                    if bt == Ty::String {
                        self.err(
                            Diagnostic::error("T0066", "cannot index into a `String`", e.span)
                                .label("strings are UTF-8 bytes, not characters")
                                .help("Take a part with `s.slice(start, end)`."),
                        );
                        return Ty::Error;
                    }
                    if bt != Ty::Error {
                        self.err(
                            Diagnostic::error("T0066", format!("cannot index into a value of type `{bt}`"), e.span)
                                .label("not an array"),
                        );
                    }
                    return Ty::Error;
                };
                if let ExprKind::Int(i) = index.kind {
                    if i >= u128::from(len) {
                        self.err(
                            Diagnostic::error("T0067", format!("index {i} is out of bounds for `{bt}`"), index.span)
                                .label(format!("the length is {len}")),
                        );
                    }
                }
                elem
            }
            ExprKind::For { name, iter, body, .. } => {
                let var_ty = match iter {
                    ForIter::Range { start, end, .. } => {
                        let (st, et) = if Self::is_int_literal(start) && !Self::is_int_literal(end) {
                            let et = self.expr(end, None);
                            (self.expr(start, Some(et).filter(|t| t.is_int())), et)
                        } else {
                            let st = self.expr(start, None);
                            (st, self.expr(end, Some(st).filter(|t| t.is_int())))
                        };
                        if st == Ty::Error || et == Ty::Error {
                            Ty::Error
                        } else if !st.is_int() || st != et {
                            self.err(
                                Diagnostic::error(
                                    "T0028",
                                    format!("range bounds must have the same integer type, found `{st}` and `{et}`"),
                                    start.span.to(end.span),
                                )
                                .label("invalid range"),
                            );
                            Ty::Error
                        } else {
                            st
                        }
                    }
                    ForIter::Array(x) => {
                        let t = self.expr(x, None);
                        match self.info.array(t).map(|a| a.0).or_else(|| self.info.elem(t)) {
                            Some(elem) => elem,
                            None => {
                                if t != Ty::Error {
                                    self.err(
                                        Diagnostic::error("T0066", format!("cannot iterate over `{t}`"), x.span)
                                            .label("not an array or range")
                                            .help("`for` loops over arrays and ranges such as `0..10`."),
                                    );
                                }
                                Ty::Error
                            }
                        }
                    }
                };
                self.scopes.push(HashMap::new());
                if let Some(name) = name {
                    let local = self.declare(name, var_ty, false);
                    self.info.bind_locals.insert(e.id, local);
                }
                self.loops.push(false);
                let bt = self.block(body, Some(Ty::Unit));
                self.loops.pop();
                self.scopes.pop();
                self.loop_body_unit(body, bt);
                Ty::Unit
            }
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
        let hint = if op.is_arithmetic() { expected.filter(|t| t.is_numeric()) } else { None };
        // Check the non-literal side first so a literal adopts its type.
        let (lt, rt) = if Self::is_int_literal(l) && !Self::is_int_literal(r) {
            let rt = self.expr(r, hint);
            let lt = self.expr(l, Some(rt).filter(|t| t.is_numeric()).or(hint));
            (lt, rt)
        } else {
            let lt = self.expr(l, hint);
            // `==` passes the left type down so `x == Option.Some(5)` infers.
            let rhint = if matches!(op, BinOp::Eq | BinOp::Ne) && !matches!(lt, Ty::Error | Ty::Never) {
                Some(lt)
            } else {
                Some(lt).filter(|t| t.is_numeric()).or(hint)
            };
            let rt = self.expr(r, rhint);
            (lt, rt)
        };
        if lt == Ty::Error || rt == Ty::Error {
            return if op.is_comparison() { Ty::Bool } else { Ty::Error };
        }
        let operand = if lt == Ty::Never { rt } else { lt };
        let ok = if op.is_arithmetic() {
            (operand.is_int() || operand.is_float() && op != BinOp::Rem) && rt.fits(operand)
        } else if matches!(op, BinOp::Eq | BinOp::Ne) {
            self.equatable(operand) && rt.fits(operand)
        } else {
            (operand.is_numeric() || operand == Ty::Char) && rt.fits(operand)
        };
        if !ok {
            let mut d =
                Diagnostic::error("T0028", format!("cannot apply `{}` to `{lt}` and `{rt}`", op.symbol()), span)
                    .label("unsupported operand types");
            if lt.is_int() && rt.is_int() {
                d = d.note("both operands must have the same integer type; Train never converts implicitly");
            } else if matches!(operand, Ty::Param(_)) {
                d = d.note("a type parameter supports no operators yet; trait bounds are planned");
            } else if matches!(operand, Ty::Struct(_) | Ty::Enum(_) | Ty::Array(_)) {
                d = d.note(if op.is_comparison() && matches!(op, BinOp::Eq | BinOp::Ne) {
                    "`==` compares structs, enums and arrays only when they contain no `str`"
                } else {
                    "structs, enums and arrays support only `==` and `!=`"
                });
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

    /// Can values of `ty` be compared with `==`? Integers, `bool`, and
    /// aggregates of those. (`str` equality would need content comparison.)
    fn comparable(&self, ty: Ty) -> bool {
        match ty {
            Ty::Struct(i) => self.info.structs[i as usize].fields.iter().all(|f| self.comparable(f.1)),
            Ty::Enum(i) => self.info.enums[i as usize].variants.iter().all(|v| v.1.iter().all(|&t| self.comparable(t))),
            Ty::Array(i) => self.comparable(self.info.arrays[i as usize].0),
            _ => ty.is_numeric() || matches!(ty, Ty::Bool | Ty::Char),
        }
    }

    /// Can `==` compare values of `ty`? Strings compare by content at the top
    /// level; aggregates must be made of plain scalars.
    fn equatable(&self, ty: Ty) -> bool {
        matches!(ty, Ty::Str | Ty::String) || self.comparable(ty)
    }

    fn method_call(
        &mut self,
        e: &Expr,
        receiver: &Expr,
        method: &str,
        method_span: Span,
        args: &[Expr],
        expected: Option<Ty>,
    ) -> Ty {
        // `Type.f(...)`: a variant with fields, or an associated function.
        if let Some(ty) = self.type_path(receiver) {
            if ty == Ty::Error {
                self.skip_args(args);
                return Ty::Error;
            }
            if (ty == Ty::String || ty == Ty::Vec(VEC_TEMPLATE)) && !self.core_declares(ty, method) {
                return self.builtin_assoc(e, ty, method, method_span, args, expected);
            }
            if let Ty::Enum(id) = ty {
                if let Some(index) = self.variant_index(id, method) {
                    let fields = self.info.enums[id as usize].variants[index as usize].1.clone();
                    let params = self.template_params(ty);
                    if !params.is_empty() && !fields.is_empty() {
                        // `Option.Some(5)`: infer the type arguments.
                        let mut map = self.map_from_expected(ty, expected, params.len());
                        if fields.len() != args.len() {
                            self.err(Diagnostic::error(
                                "T0023",
                                format!(
                                    "variant `{ty}.{method}` takes {} argument(s) but {} were supplied",
                                    fields.len(),
                                    args.len()
                                ),
                                e.span,
                            ));
                        }
                        for (i, a) in args.iter().enumerate() {
                            let p = fields.get(i).copied();
                            let want = p.and_then(|p| self.subst(p, &params, &map, a.span));
                            let t = self.expr(a, want);
                            if let Some(p) = p {
                                self.unify_or_report(p, t, want, &params, &mut map, a.span);
                            }
                        }
                        let inst = self.finish_inference(ty, &params, map, &format!("{ty}.{method}"), e.span);
                        let Ty::Enum(iid) = inst else { return Ty::Error };
                        self.info.resolved.insert(e.id, Resolved::Variant { enum_id: iid, index });
                        return inst;
                    }
                    if fields.is_empty() {
                        self.err(
                            Diagnostic::error("T0023", format!("variant `{ty}.{method}` has no fields"), e.span)
                                .help(format!("Write `{ty}.{method}` without parentheses.")),
                        );
                        self.skip_args(args);
                    } else {
                        self.check_args(args, &fields, &format!("variant `{ty}.{method}`"), e.span);
                    }
                    self.info.resolved.insert(e.id, Resolved::Variant { enum_id: id, index });
                    return ty;
                }
            }
            let key = self.method_key(ty, method);
            let Some(sig) = self.info.fns.get(&key).cloned() else {
                self.err(
                    Diagnostic::error("T0039", format!("`{ty}` has no function `{method}`"), method_span)
                        .label("not found"),
                );
                self.skip_args(args);
                return Ty::Error;
            };
            if sig.receiver.is_some() {
                self.err(
                    Diagnostic::error(
                        "T0039",
                        format!("`{ty}.{method}` is a method, not an associated function"),
                        method_span,
                    )
                    .help(format!("Call it on a value: `value.{method}(...)`.")),
                );
            }
            self.check_visible(&sig, ty, method, method_span);
            if let Some(g) = self.generics.get(&key).cloned() {
                let init = vec![None; g.params.len()];
                return self.generic_call(e, &key, method, &g, &sig, args, expected, e.span, init);
            }
            self.check_args(args, &sig.params, &format!("`{ty}.{method}`"), e.span);
            self.uses(&key);
            self.info.resolved.insert(e.id, Resolved::Fn(key));
            return sig.ret;
        }
        // `module.f(...)`
        if let ExprKind::Ident(m) = &receiver.kind {
            if self.lookup(m).is_none() {
                if let Some(full) = self.resolve_module(m) {
                    let m = (full, receiver.span);
                    return self.call(e, Some(&m), method, method_span, args, e.span, expected);
                }
                if m == "Raw" {
                    return self.raw_call(e, receiver.span, method, method_span, args);
                }
                if self.core_name_missing(m, receiver.span) {
                    self.skip_args(args);
                    return Ty::Error;
                }
                self.err(
                    Diagnostic::error("T0020", format!("cannot find `{m}` in this scope"), receiver.span)
                        .label("not a variable, type or boarded module")
                        .help(format!("If `{m}` is a carriage, import it with `board {m};`")),
                );
                self.skip_args(args);
                return Ty::Error;
            }
        }
        // `value.method(...)`
        let rt = self.expr(receiver, None);
        if rt == Ty::Error {
            self.skip_args(args);
            return Ty::Error;
        }
        if matches!(rt, Ty::String | Ty::Vec(_) | Ty::Slice(_)) && !self.core_declares(rt, method) {
            return self.builtin_method(e, receiver, rt, method, method_span, args);
        }
        if let Some((_, len)) = self.info.array(rt) {
            if method == "len" {
                self.check_args(args, &[], "`len`", e.span);
                self.info.resolved.insert(e.id, Resolved::ArrayLen(len));
                return Ty::U64;
            }
        }
        if let Ty::Param(_) = rt {
            return self.bounded_method_call(e, receiver, rt, method, method_span, args);
        }
        if !matches!(rt, Ty::Struct(_) | Ty::Enum(_)) && !self.info.fns.contains_key(&self.method_key(rt, method)) {
            self.err(
                Diagnostic::error("T0039", format!("`{rt}` has no method `{method}`"), method_span).label("not found"),
            );
            self.skip_args(args);
            return Ty::Error;
        }
        // Methods of `Pair<i32>` are those of the generic `Pair`, with `T` known.
        let (key, known) = match self.instance_of(rt) {
            Some((template, args)) => (self.method_key(template, method), args),
            None => (self.method_key(rt, method), Vec::new()),
        };
        let Some(sig) = self.info.fns.get(&key).cloned() else {
            self.err(
                Diagnostic::error("T0039", format!("`{rt}` has no method `{method}`"), method_span).label("not found"),
            );
            self.skip_args(args);
            return Ty::Error;
        };
        let Some((recv, _)) = sig.receiver else {
            self.err(
                Diagnostic::error(
                    "T0039",
                    format!("`{rt}.{method}` is an associated function, not a method"),
                    method_span,
                )
                .help(format!("Call it on the type: `{rt}.{method}(...)`.")),
            );
            self.skip_args(args);
            return Ty::Error;
        };
        if recv == Receiver::RefMut {
            self.reserve_receiver(receiver);
            if self.through_slice(receiver) {
                self.err(Diagnostic::error("T0030", "cannot call a mutable method through a Slice", receiver.span));
            }
            match self.place_root(receiver) {
                None => self.err(
                    Diagnostic::error(
                        "T0063",
                        format!("`{method}` takes `&mut self` and needs a variable to modify"),
                        receiver.span,
                    )
                    .label("this is a temporary value")
                    .help("Store the value in a `let mut` variable first."),
                ),
                Some((root, false)) => {
                    let help = if root == "self" {
                        "Take `&mut self` in the enclosing method.".to_string()
                    } else {
                        format!("Declare it as mutable: `let mut {root}`.")
                    };
                    self.err(
                        Diagnostic::error(
                            "T0022",
                            format!("cannot call `&mut self` method `{method}` on immutable `{root}`"),
                            e.span,
                        )
                        .label("needs a mutable variable")
                        .help(help),
                    );
                }
                Some(_) => {}
            }
        }
        self.check_visible(&sig, rt, method, method_span);
        if let Some(g) = self.generics.get(&key).cloned() {
            let mut init = vec![None; g.params.len()];
            for (slot, t) in init.iter_mut().zip(known) {
                *slot = Some(t);
            }
            return self.generic_call(e, &key, method, &g, &sig, args, expected, e.span, init);
        }
        self.check_args(args, &sig.params, &format!("method `{method}`"), e.span);
        self.uses(&key);
        self.info.resolved.insert(e.id, Resolved::Method(key, recv));
        sig.ret
    }

    /// `x.method(...)` where `x` has a type parameter's type: the method must
    /// come from one of the parameter's trait bounds.
    fn bounded_method_call(
        &mut self,
        e: &Expr,
        receiver: &Expr,
        rt: Ty,
        method: &str,
        method_span: Span,
        args: &[Expr],
    ) -> Ty {
        let bounds = self.param_bounds.get(&rt).cloned().unwrap_or_default();
        let found = bounds.iter().find_map(|k| {
            let t = &self.traits[k];
            t.methods.iter().find(|m| m.0 == method).cloned().map(|m| (t.self_param, m))
        });
        let Some((trait_self, (_, recv, params, ret))) = found else {
            self.err(
                Diagnostic::error("T0039", format!("`{rt}` has no method `{method}`"), method_span)
                    .label("not provided by any trait bound of this type parameter")
                    .help(format!("Add a bound that declares it: `{rt}: SomeTrait`.")),
            );
            self.skip_args(args);
            return Ty::Error;
        };
        if recv == Receiver::RefMut {
            self.reserve_receiver(receiver);
            if self.through_slice(receiver) {
                self.err(Diagnostic::error("T0030", "cannot call a mutable method through a Slice", receiver.span));
            }
            match self.place_root(receiver) {
                None => self.err(Diagnostic::error(
                    "T0063",
                    format!("`{method}` takes `&mut self` and needs a variable to modify"),
                    receiver.span,
                )),
                Some((root, false)) => self.err(Diagnostic::error(
                    "T0022",
                    format!("cannot call `&mut self` method `{method}` on immutable `{root}`"),
                    e.span,
                )),
                Some(_) => {}
            }
        }
        let map = [Some(rt)];
        let sp = [trait_self];
        let params: Vec<Ty> = params.iter().map(|&p| self.subst(p, &sp, &map, e.span).unwrap_or(p)).collect();
        let ret = self.subst(ret, &sp, &map, e.span).unwrap_or(ret);
        self.check_args(args, &params, &format!("method `{method}`"), e.span);
        ret
    }

    /// Give an `impl` the trait's default body for a method it leaves out: a
    /// renumbered copy, checked with `Self` = the implementing type.
    fn add_default_method(&mut self, def: &TraitDef, default: &FnDecl, ty: Ty, b: &ImplBlock) {
        let tparams = self.template_params(ty);
        let self_ty = if tparams.is_empty() { ty } else { self.instantiate(ty, tparams.clone(), b.ty.span) };
        let names: Vec<String> = b.generics.iter().map(|g| g.0.clone()).collect();
        let copy = default.renumbered(&mut self.next_id);
        // Resolve the signature where the trait was written.
        let saved = (
            std::mem::replace(&mut self.module, def.module.clone()),
            std::mem::replace(&mut self.boards, def.boards.clone()),
        );
        self.self_ty = Some(self_ty);
        self.type_params = names.iter().cloned().zip(tparams.iter().copied()).collect();
        let mut sig = self.fn_sig(&copy, Some(self_ty));
        self.type_params.clear();
        self.self_ty = None;
        (self.module, self.boards) = saved;
        sig.public = true;
        let key = self.method_key(ty, &copy.name);
        self.add_fn(key.clone(), sig, &copy.name, b.ty.span);
        let generic = if tparams.is_empty() {
            None
        } else {
            let g = GenericFn {
                decl: copy.clone(),
                module: def.module.clone(),
                params: tparams,
                names: names.clone(),
                bounds: Vec::new(),
                self_ty: Some(self_ty),
            };
            self.generics.insert(key.clone(), g);
            Some(names)
        };
        self.extra_bodies.push(ExtraBody {
            key,
            decl: copy,
            module: def.module.clone(),
            boards: def.boards.clone(),
            self_ty,
            generic,
            origin: (qualified(&def.module, &def.name), default.name.clone()),
        });
    }

    /// Check a trait's default bodies once, with `Self` an opaque type that
    /// has the trait's methods. Copies of a failing body are not checked again.
    fn trait_default_bodies(&mut self, key: &str) {
        let Some(def) = self.traits.get(key).cloned() else { return };
        for (name, recv, params, ret) in &def.methods {
            let Some(decl) = def.defaults.get(name) else { continue };
            let fkey = format!("{key}.{name}");
            let sig = FnSig {
                unsafe_fn: false,
                public: true,
                receiver: Some((*recv, def.self_param)),
                params: params.clone(),
                ret: *ret,
            };
            self.info.fns.insert(fkey.clone(), sig);
            self.self_ty = Some(def.self_param);
            let before = self.diags.len();
            self.fn_body(fkey, decl);
            self.self_ty = None;
            if self.diags.len() > before {
                self.failed_defaults.insert((key.to_string(), name.clone()));
            }
        }
    }

    /// Check the bodies queued by [`Self::add_default_method`].
    fn extra_bodies(&mut self) {
        for x in std::mem::take(&mut self.extra_bodies) {
            if self.failed_defaults.contains(&x.origin) {
                continue;
            }
            self.module = x.module.clone();
            self.boards = x.boards.clone();
            self.self_ty = Some(x.self_ty);
            let before = self.diags.len();
            if let Some(names) = &x.generic {
                let params = self.generics[&x.key].params.clone();
                self.type_params = names.iter().cloned().zip(params).collect();
            }
            self.fn_body(x.key.clone(), &x.decl);
            self.type_params.clear();
            self.self_ty = None;
            if x.generic.is_some() {
                if self.diags.len() > before {
                    self.failed_generics.insert(x.key);
                }
            } else {
                self.instance_count += 1;
                let symbol = format!("train_{}__{}__d{}", x.module, x.decl.name, self.instance_count);
                self.info.instances.push(Instance { key: x.key, symbol, decl: x.decl });
            }
        }
    }

    /// `Raw.name(...)`: a raw storage primitive (RFC 0004). Only the core
    /// library, or any module under `--unstable-raw`, may call one, and only
    /// inside an `unsafe` block.
    fn raw_call(&mut self, e: &Expr, raw_span: Span, method: &str, method_span: Span, args: &[Expr]) -> Ty {
        if !self.options.unstable_raw && self.module != PRELUDE_MODULE {
            self.err(
                Diagnostic::error(
                    "T0090",
                    format!("raw storage primitive `Raw.{method}` is reserved for the core library"),
                    raw_span,
                )
                .label("not available in this carriage")
                .help("Use `String` or `Vec`. The compiler switch `--unstable-raw` enables the raw primitives."),
            );
            // Arguments are still typed as the primitive would type them, so a
            // literal does not add an error of its own.
            let params = RawOp::from_name(method).map_or(&[][..], |op| op.signature().0);
            for (i, a) in args.iter().enumerate() {
                self.expr(a, params.get(i).copied());
            }
            return Ty::Error;
        }
        let Some(op) = RawOp::from_name(method) else {
            self.err(
                Diagnostic::error("T0039", format!("`Raw` has no function `{method}`"), method_span).label("not found"),
            );
            self.skip_args(args);
            return Ty::Error;
        };
        if self.unsafe_depth == 0 && op != RawOp::Panic {
            self.err(Diagnostic::error(
                "T0083",
                format!("call to unsafe function `Raw.{method}` requires an unsafe block with a reason"),
                method_span,
            ));
        }
        if matches!(op, RawOp::Size | RawOp::Load | RawOp::Store) {
            let Some(elem) = args.first().and_then(|p| {
                let ty = self.expr(p, None);
                self.info.pointee(ty)
            }) else {
                let what = format!("`Raw.{method}` takes a `Ptr` first");
                self.err(Diagnostic::error("T0021", what, e.span));
                self.skip_args(args.get(1..).unwrap_or_default());
                return Ty::Error;
            };
            let value = [elem];
            let params = if op == RawOp::Store { &value[..] } else { &[] };
            self.check_args(&args[1..], params, &format!("`Raw.{method}` after the pointer"), e.span);
            self.info.resolved.insert(e.id, Resolved::Raw(op));
            return match op {
                RawOp::Size => Ty::U64,
                RawOp::Load => elem,
                _ => Ty::Unit,
            };
        }
        let (params, result) = op.signature();
        match (op, args) {
            // The message is part of the program text, as a built-in check's is.
            (RawOp::Panic, [a]) => {
                let literal =
                    matches!(&a.kind, ExprKind::Str(parts) if parts.iter().all(|p| matches!(p, StrPart::Lit(_))));
                if literal {
                    self.expr(a, Some(Ty::Str));
                } else {
                    self.expr(a, Some(Ty::String));
                    self.err(
                        Diagnostic::error("T0021", "`Raw.panic` takes a string literal", a.span).label("not a literal"),
                    );
                }
            }
            _ => self.check_args(args, params, &format!("`Raw.{method}`"), e.span),
        }
        self.info.resolved.insert(e.id, Resolved::Raw(op));
        result
    }

    /// Does the core library declare `name` for the built-in heap type `ty`?
    /// The compiler's own operations come first; core cannot redefine them.
    fn core_declares(&self, ty: Ty, name: &str) -> bool {
        !builtin_member(ty, name) && self.info.fns.contains_key(&self.method_key(ty, name))
    }

    /// `ty` has no member `method` (`what` is "function" or "method"). Under
    /// `--no-core` that is `T0091` for `String`, the one built-in type the
    /// core library may add members to.
    fn no_member(&mut self, shown: &str, what: &str, method: &str, method_span: Span) {
        if self.options.no_core && shown == "String" {
            self.err(
                Diagnostic::error("T0091", format!("`{shown}` has no built-in {what} `{method}`"), method_span)
                    .label("needs the core library")
                    .help(format!(
                        "The core library, which `--no-core` leaves out, declares what `{shown}` has beyond the compiler's built-ins."
                    )),
            );
            return;
        }
        self.err(
            Diagnostic::error("T0039", format!("`{shown}` has no {what} `{method}`"), method_span).label("not found"),
        );
    }

    fn builtin_assoc(
        &mut self,
        e: &Expr,
        ty: Ty,
        method: &str,
        method_span: Span,
        args: &[Expr],
        expected: Option<Ty>,
    ) -> Ty {
        let (op, result) = match (ty, method) {
            (Ty::String, "new") => {
                self.check_args(args, &[], "`String.new`", e.span);
                (BuiltinOp::StringNew, Ty::String)
            }
            (Ty::String, "from") => {
                self.check_args(args, &[Ty::Str], "`String.from`", e.span);
                (BuiltinOp::StringFrom, Ty::String)
            }
            (_, "new") => {
                self.check_args(args, &[], "`Vec.new`", e.span);
                match expected.filter(|t| matches!(t, Ty::Vec(_))) {
                    Some(t) => (BuiltinOp::VecNew, t),
                    None => {
                        self.err(
                            Diagnostic::error("T0070", "cannot infer the element type of `Vec.new()`", e.span)
                                .help("Annotate the variable, for example `let v: Vec<i32> = Vec.new();`."),
                        );
                        return Ty::Error;
                    }
                }
            }
            (_, "from") => {
                if args.len() != 1 {
                    self.check_args(args, &[Ty::Error], "`Vec.from`", e.span);
                    return Ty::Error;
                }
                // `let v: Vec<u8> = Vec.from([1, 2])` types the literal elements.
                let want = match (expected.and_then(|t| self.info.elem(t)), &args[0].kind) {
                    (Some(el), ExprKind::ArrayLit(xs)) => Some(self.array_ty(el, xs.len() as u128, args[0].span)),
                    _ => None,
                };
                let at = self.expr(&args[0], want);
                let Some((elem, _)) = self.info.array(at) else {
                    if at != Ty::Error {
                        self.err(Diagnostic::error(
                            "T0021",
                            format!("`Vec.from` takes an array, found `{at}`"),
                            args[0].span,
                        ));
                    }
                    return Ty::Error;
                };
                (BuiltinOp::VecFrom, self.vec_of(elem))
            }
            _ => {
                let shown = if ty == Ty::String { "String" } else { "Vec" };
                self.no_member(shown, "function", method, method_span);
                self.skip_args(args);
                return Ty::Error;
            }
        };
        self.info.resolved.insert(e.id, Resolved::Builtin(op));
        result
    }

    fn builtin_method(
        &mut self,
        e: &Expr,
        receiver: &Expr,
        rt: Ty,
        method: &str,
        method_span: Span,
        args: &[Expr],
    ) -> Ty {
        let elem = self.info.elem(rt).unwrap_or(Ty::Error);
        let (op, params, result): (BuiltinOp, Vec<Ty>, Ty) = match (rt, method) {
            (Ty::String, "len") => (BuiltinOp::StringLen, vec![], Ty::U64),
            (Ty::String, "push") => (BuiltinOp::StringPush, vec![Ty::Char], Ty::Unit),
            (Ty::String, "push_str") => {
                self.require_mut_receiver(e, receiver, method);
                if args.len() != 1 {
                    self.check_args(args, &[Ty::Str], "method `push_str`", e.span);
                } else {
                    let t = self.expr(&args[0], None);
                    if !matches!(t, Ty::Str | Ty::String | Ty::Error | Ty::Never) {
                        self.err(Diagnostic::error(
                            "T0021",
                            format!("`push_str` takes a `str` or `String`, found `{t}`"),
                            args[0].span,
                        ));
                    }
                }
                self.info.resolved.insert(e.id, Resolved::Builtin(BuiltinOp::StringPushStr));
                return Ty::Unit;
            }
            (Ty::Vec(_), "len") => (BuiltinOp::VecLen, vec![], Ty::U64),
            (Ty::Vec(_), "push") => (BuiltinOp::VecPush, vec![elem], Ty::Unit),
            (Ty::Vec(_), "pop") => (BuiltinOp::VecPop, vec![], elem),
            (Ty::Vec(_), "slice") => {
                let s = self.slice_of(elem);
                (BuiltinOp::VecSlice, vec![Ty::U64, Ty::U64], s)
            }
            (Ty::Slice(_), "len") => (BuiltinOp::SliceLen, vec![], Ty::U64),
            _ => {
                self.no_member(&rt.to_string(), "method", method, method_span);
                self.skip_args(args);
                return Ty::Error;
            }
        };
        if op.mutates() {
            self.require_mut_receiver(e, receiver, method);
        }
        self.check_args(args, &params, &format!("method `{method}`"), e.span);
        self.info.resolved.insert(e.id, Resolved::Builtin(op));
        result
    }

    /// A modifying built-in method needs a mutable place, not reached through a slice.
    fn require_mut_receiver(&mut self, e: &Expr, receiver: &Expr, method: &str) {
        self.reserve_receiver(receiver);
        if self.through_slice(receiver) {
            self.err(
                Diagnostic::error("T0030", "cannot modify a value through a `Slice`", receiver.span)
                    .label("slices are read-only views"),
            );
            return;
        }
        match self.place_root(receiver) {
            None => self.err(
                Diagnostic::error(
                    "T0063",
                    format!("`{method}` modifies its receiver and needs a variable"),
                    receiver.span,
                )
                .label("this is a temporary value")
                .help("Store the value in a `let mut` variable first."),
            ),
            Some((root, false)) => self.err(
                Diagnostic::error("T0022", format!("cannot call `{method}` on immutable `{root}`"), e.span)
                    .help(format!("Declare it as mutable: `let mut {root}`.")),
            ),
            Some(_) => {}
        }
    }

    /// Does the place expression `e` index into a `Slice`?
    fn through_slice(&self, e: &Expr) -> bool {
        match &e.kind {
            ExprKind::Index { base, .. } => matches!(self.info.ty(base), Ty::Slice(_)) || self.through_slice(base),
            ExprKind::Field { base, .. } => self.through_slice(base),
            _ => false,
        }
    }

    fn check_visible(&mut self, sig: &FnSig, ty: Ty, method: &str, span: Span) {
        let module = match collection_name(ty) {
            Some(_) => PRELUDE_MODULE.to_string(),
            None => self.type_module(ty).to_string(),
        };
        if module != self.module && !sig.public {
            let place =
                if module == PRELUDE_MODULE { "the core library".to_string() } else { format!("`{module}.carriage`") };
            self.err(
                Diagnostic::error("T0033", format!("`{ty}.{method}` is private"), span)
                    .label("not visible outside its carriage")
                    .help(format!("Mark it public in {place}: `pub fn {method}(...)`.")),
            );
        }
        self.check_unsafe(sig, method, span);
    }

    /// The arguments in the place of a `...`, after `named` others.
    fn check_extra(&mut self, args: &[Expr], named: usize, span: Span) {
        if named + args.len() > 16 && !args.is_empty() {
            self.err(Diagnostic::error("T0085", "a call of a C function with `...` takes at most 16 arguments", span));
        }
        for a in args {
            let ty = self.expr(a, None);
            let plain = ty.is_numeric() || matches!(ty, Ty::Bool | Ty::Str | Ty::Error | Ty::Never);
            if !plain && self.info.pointee(ty).is_none() {
                self.err(
                    Diagnostic::error("T0085", format!("a `{ty}` cannot be passed for `...`"), a.span).help(
                        "Pass a number, `bool`, `Ptr` or literal text. `s.to_c()` makes a C string of a `String`.",
                    ),
                );
            }
        }
    }

    /// C can only call a function that has a C entry point.
    fn check_callbacks(&mut self, args: &[Expr], params: &[Ty]) {
        for (a, _) in args.iter().zip(params).filter(|(_, p)| matches!(p, Ty::Fn(_))) {
            let key = self.info.fn_values.get(&a.id).filter(|_| matches!(a.kind, ExprKind::Ident(_)));
            let exported = key.is_some_and(|key| self.info.exports.iter().any(|(_, k)| k == key));
            if !exported && self.info.ty(a) != Ty::Error {
                self.err(
                    Diagnostic::error("T0085", "C cannot call this value", a.span)
                        .label("not a `pub extern \"C\" fn`")
                        .help("Pass the name of a `pub extern \"C\" fn` of this carriage. State goes through a `Ptr` argument."),
                );
            }
        }
    }

    fn check_unsafe(&mut self, sig: &FnSig, name: &str, span: Span) {
        if sig.unsafe_fn && self.unsafe_depth == 0 {
            self.err(Diagnostic::error(
                "T0083",
                format!("call to unsafe function `{name}` requires an unsafe block with a reason"),
                span,
            ));
        }
    }

    #[allow(clippy::too_many_arguments)]
    fn call(
        &mut self,
        call: &Expr,
        module: Option<&(String, Span)>,
        callee: &str,
        callee_span: Span,
        args: &[Expr],
        span: Span,
        expected: Option<Ty>,
    ) -> Ty {
        // A local of function type is called indirectly; it shadows functions.
        if module.is_none() {
            if let Some(local) = self.lookup(callee).map(|l| l.id) {
                if let Ty::Fn(i) = self.info.local_types[local.0 as usize] {
                    let (params, ret) = self.info.fn_types[i as usize].clone();
                    if params.len() != args.len() {
                        let what = if callee == "@fn" { "this function".into() } else { format!("`{callee}`") };
                        self.err(Diagnostic::error(
                            "T0023",
                            format!("{what} takes {} argument(s) but {} were supplied", params.len(), args.len()),
                            span,
                        ));
                        return Ty::Error;
                    }
                    for (a, &p) in args.iter().zip(&params) {
                        let t = self.expr(a, Some(p));
                        self.expect_ty(a, t, p);
                    }
                    self.info.indirect_calls.insert(call.id, local);
                    return ret;
                }
                if callee == "@fn" {
                    let ty = self.info.local_types[local.0 as usize];
                    if ty != Ty::Error {
                        self.err(
                            Diagnostic::error("T0021", format!("a value of type `{ty}` cannot be called"), callee_span)
                                .label("not a function"),
                        );
                    }
                    self.skip_args(args);
                    return Ty::Error;
                }
            }
        }
        let builtin = if module.is_none() { Builtin::from_name(callee) } else { None };
        if let Some(b) = builtin {
            if args.len() != 1 {
                self.err(Diagnostic::error(
                    "T0023",
                    format!("`{callee}` takes 1 argument but {} were supplied", args.len()),
                    span,
                ));
                self.skip_args(args);
                return Ty::Unit;
            }
            let a = &args[0];
            match b {
                Builtin::Say => {
                    if let ExprKind::Str(parts) = &a.kind {
                        for p in parts {
                            if let StrPart::Expr(x) = p {
                                let t = self.expr(x, None);
                                if !t.displayable() {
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
                        if !t.displayable() {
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
            Some((m, _)) => qualified(m, callee),
            None => qualified(&self.module, callee),
        };
        if matches!(self.info.native.get(&target), Some(Native::Worker)) {
            self.err(Diagnostic::error("T0086", "an async function requires await or a track group", callee_span));
        }
        let Some(sig) = self.info.fns.get(&target).cloned() else {
            if callee.starts_with('@') {
                self.err(Diagnostic::error("T0086", "unknown async worker or signal in this module", callee_span));
                self.skip_args(args);
                return Ty::Error;
            }
            let shown = module.map_or(callee.to_string(), |(m, _)| format!("{m}.{callee}"));
            let mut d =
                Diagnostic::error("T0020", format!("cannot find function `{shown}`"), callee_span).label("not found");
            if callee == "print" || callee == "println" {
                d = d.help("Train prints with `say(...)`.");
            }
            self.err(d);
            self.skip_args(args);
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
        self.check_unsafe(&sig, callee, callee_span);
        if let Some(g) = self.generics.get(&target).cloned() {
            let init = vec![None; g.params.len()];
            return self.generic_call(call, &target, callee, &g, &sig, args, expected, span, init);
        }
        let extra = if self.info.variadic.contains(&target) { sig.params.len().min(args.len()) } else { args.len() };
        self.check_args(&args[..extra], &sig.params, &format!("`{callee}`"), span);
        self.check_extra(&args[extra..], extra, span);
        if matches!(self.info.native.get(&target), Some(Native::Import(_))) {
            self.check_callbacks(args, &sig.params);
        }
        self.uses(&target);
        self.info.resolved.insert(call.id, Resolved::Fn(target));
        sig.ret
    }

    // ---- generics ----------------------------------------------------------

    fn contains_param(&self, ty: Ty) -> bool {
        match ty {
            Ty::Param(_) => true,
            Ty::Array(i) => self.contains_param(self.info.arrays[i as usize].0),
            Ty::Vec(_) | Ty::Slice(_) => self.info.elem(ty).is_some_and(|e| self.contains_param(e)),
            Ty::Fn(i) => {
                let (params, ret) = &self.info.fn_types[i as usize];
                params.iter().any(|&p| self.contains_param(p)) || self.contains_param(*ret)
            }
            _ => self.instance_of(ty).is_some_and(|(_, args)| args.iter().any(|&a| self.contains_param(a))),
        }
    }

    /// Fields are private to the struct's carriage unless declared `pub`.
    fn check_field_visible(&mut self, struct_id: u32, field: usize, span: Span) {
        let def = &self.info.structs[struct_id as usize];
        if def.module == self.module || def.field_public.get(field).copied().unwrap_or(true) {
            return;
        }
        let (fname, sname, module) = (def.fields[field].0.clone(), def.name.clone(), def.module.clone());
        self.err(
            Diagnostic::error("T0033", format!("field `{fname}` of `{sname}` is private"), span)
                .label("not visible outside its carriage")
                .help(format!("Mark it `pub {fname}` in `{module}.carriage`, or use a `pub` method.")),
        );
    }

    fn lookup_trait(&mut self, module: Option<&(String, Span)>, name: &str, span: Span) -> Option<String> {
        let key = match module {
            None => qualified(&self.module, name),
            Some((m, m_span)) => {
                let Some(full) = self.resolve_module(m) else {
                    self.err(
                        Diagnostic::error("T0032", format!("module `{m}` is not boarded here"), *m_span)
                            .help(format!("Import it at the top of this file: `board {m};`")),
                    );
                    return None;
                };
                qualified(&full, name)
            }
        };
        let Some(def) = self.traits.get(&key) else {
            self.err(Diagnostic::error("T0024", format!("unknown trait `{name}`"), span).label("not a known trait"));
            return None;
        };
        if def.module != self.module && !def.public {
            let m = def.module.clone();
            self.err(
                Diagnostic::error("T0033", format!("trait `{name}` is private"), span)
                    .help(format!("Mark it `pub trait` in `{m}.carriage`.")),
            );
        }
        Some(key)
    }

    /// Resolve `<T: Trait>` bounds and record them on the parameters.
    fn bounds(&mut self, bounds: &[Bound], names: &[String], params: &[Ty]) -> Vec<(usize, String)> {
        let mut out = Vec::new();
        for b in bounds {
            let Some(i) = names.iter().position(|n| *n == b.param) else { continue };
            let Some(key) = self.lookup_trait(b.trait_module.as_ref(), &b.trait_name, b.span) else { continue };
            self.param_bounds.entry(params[i]).or_default().push(key.clone());
            out.push((i, key));
        }
        out
    }

    /// Does `ty` implement the trait `key`?
    fn implements(&self, ty: Ty, key: &str) -> bool {
        match ty {
            Ty::Error | Ty::Never => true,
            Ty::Param(_) => self.param_bounds.get(&ty).is_some_and(|b| b.iter().any(|k| k == key)),
            _ => {
                let base = self.instance_of(ty).map_or(ty, |(t, _)| t);
                self.impls.contains(&(key.to_string(), base))
            }
        }
    }

    /// Check that an `impl Trait for Type` block provides exactly the
    /// trait's methods, with matching signatures.
    fn check_trait_impl(&mut self, t: &TypeExpr, ty: Ty, b: &ImplBlock) {
        let Some(key) = self.lookup_trait(t.module.as_ref(), &t.name, t.span) else { return };
        if !self.impls.insert((key.clone(), ty)) {
            self.err(Diagnostic::error("T0025", format!("`{}` is implemented twice for `{ty}`", t.name), t.span));
            return;
        }
        let def = self.traits[&key].clone();
        for (name, recv, params, ret) in &def.methods {
            let Some(f) = b.methods.iter().find(|f| f.name == *name) else {
                if let Some(default) = def.defaults.get(name) {
                    self.add_default_method(&def, default, ty, b);
                    continue;
                }
                self.err(
                    Diagnostic::error(
                        "T0073",
                        format!("`impl {} for {ty}` is missing method `{name}`", def.name),
                        t.span,
                    )
                    .help("Implement every method the trait declares."),
                );
                continue;
            };
            let Some(sig) = self.info.fns.get(&self.method_key(ty, name)).cloned() else { continue };
            // Compare against the trait; `Name<T>`'s own parameters are not
            // mentioned by the trait, so a concrete match is required.
            // `Self` in the trait means the implementing type.
            let span = f.name_span;
            let self_ty = sig.receiver.map_or(ty, |r| r.1);
            let map = [Some(self_ty)];
            let sp = [def.self_param];
            let params: Vec<Ty> = params.iter().map(|&p| self.subst(p, &sp, &map, span).unwrap_or(p)).collect();
            let ret = &self.subst(*ret, &sp, &map, span).unwrap_or(*ret);
            let matches = sig.receiver.map(|r| r.0) == Some(*recv) && sig.params == params && sig.ret == *ret;
            if !matches || !f.generics.is_empty() {
                let want: Vec<String> = params.iter().map(|p| p.to_string()).collect();
                let recv_s = match recv {
                    Receiver::Value => "self",
                    Receiver::Ref => "&self",
                    Receiver::RefMut => "&mut self",
                };
                let mut shown = vec![recv_s.to_string()];
                shown.extend(want);
                self.err(
                    Diagnostic::error(
                        "T0073",
                        format!("method `{name}` does not match its declaration in trait `{}`", def.name),
                        f.name_span,
                    )
                    .label("different signature")
                    .help(format!("The trait declares `fn {name}({}) -> {ret}`.", shown.join(", "))),
                );
            }
        }
        for f in &b.methods {
            if !def.methods.iter().any(|m| m.0 == f.name) {
                self.err(
                    Diagnostic::error(
                        "T0073",
                        format!("method `{}` is not part of trait `{}`", f.name, def.name),
                        f.name_span,
                    )
                    .help("Move it to an inherent `impl` block."),
                );
            }
        }
    }

    fn new_param(&mut self, name: &str) -> Ty {
        let ty = Ty::Param(self.info.params.len() as u32);
        self.info.params.push(name.to_string());
        PARAM_NAMES.with(|n| n.borrow_mut().push(name.to_string()));
        ty
    }

    fn sync_names(&self) {
        TYPE_NAMES.with(|n| {
            *n.borrow_mut() = (
                self.info.structs.iter().map(|s| s.name.clone()).collect(),
                self.info.enums.iter().map(|e| e.name.clone()).collect(),
            )
        });
    }

    /// The type parameters of a generic struct or enum (empty otherwise).
    fn template_params(&self, ty: Ty) -> Vec<Ty> {
        match ty {
            Ty::Struct(i) => self.info.structs[i as usize].generics.clone(),
            Ty::Enum(i) => self.info.enums[i as usize].generics.clone(),
            _ => Vec::new(),
        }
    }

    /// `(template, arguments)` if `ty` is an instantiated generic type.
    fn instance_of(&self, ty: Ty) -> Option<(Ty, Vec<Ty>)> {
        match ty {
            Ty::Struct(i) => self.info.structs[i as usize].instance.clone().map(|(t, a)| (Ty::Struct(t), a)),
            Ty::Enum(i) => self.info.enums[i as usize].instance.clone().map(|(t, a)| (Ty::Enum(t), a)),
            _ => None,
        }
    }

    /// `template<args>`, created on first use.
    fn instantiate(&mut self, template: Ty, args: Vec<Ty>, span: Span) -> Ty {
        if let Some(&t) = self.type_cache.get(&(template, args.clone())) {
            return t;
        }
        if self.type_instances.len() >= MAX_INSTANCES {
            self.err(
                Diagnostic::error("T0071", format!("too many instantiations of generic type `{template}`"), span)
                    .note(format!("the limit is {MAX_INSTANCES}; a generic type that contains itself with larger arguments never stops")),
            );
            return Ty::Error;
        }
        if let (Ty::Struct(t), [elem]) = (template, &args[..]) {
            let d = &self.info.structs[t as usize];
            let pointer = d.module == PRELUDE_MODULE && d.name == "Ptr";
            if pointer && !self.info.c_type(*elem) && !matches!(elem, Ty::Param(_)) {
                self.err(
                    Diagnostic::error(
                        "T0085",
                        format!("`{elem}` is not a type of C, so `Ptr<{elem}>` cannot exist"),
                        span,
                    )
                    .help("A `Ptr` points at fixed-width numbers, `bool`, other pointers or an `extern \"C\" struct`."),
                );
                return Ty::Error;
            }
        }
        let shown: Vec<String> = args.iter().map(|a| a.to_string()).collect();
        let ty = match template {
            Ty::Struct(t) => {
                let d = &self.info.structs[t as usize];
                let def = StructDef {
                    name: format!("{}<{}>", d.name, shown.join(", ")),
                    module: d.module.clone(),
                    public: d.public,
                    extern_c: false,
                    union: false,
                    fields: Vec::new(),
                    field_public: Vec::new(),
                    generics: Vec::new(),
                    instance: Some((t, args.clone())),
                };
                self.info.structs.push(def);
                Ty::Struct(self.info.structs.len() as u32 - 1)
            }
            Ty::Enum(t) => {
                let d = &self.info.enums[t as usize];
                let def = EnumDef {
                    name: format!("{}<{}>", d.name, shown.join(", ")),
                    module: d.module.clone(),
                    public: d.public,
                    variants: Vec::new(),
                    generics: Vec::new(),
                    instance: Some((t, args.clone())),
                };
                self.info.enums.push(def);
                Ty::Enum(self.info.enums.len() as u32 - 1)
            }
            _ => return Ty::Error,
        };
        self.type_cache.insert((template, args), ty);
        self.type_instances.push((ty, span));
        self.sync_names();
        if self.types_defined {
            self.fill_instance(ty, span);
        }
        ty
    }

    /// Compute an instance's fields or variants from its template.
    fn fill_instance(&mut self, ty: Ty, span: Span) {
        let Some((template, args)) = self.instance_of(ty) else { return };
        let map: Vec<Option<Ty>> = args.iter().map(|&a| Some(a)).collect();
        let params = self.template_params(template);
        match (ty, template) {
            (Ty::Struct(i), Ty::Struct(t)) => {
                let fields = self.info.structs[t as usize].fields.clone();
                let fields = fields
                    .into_iter()
                    .map(|(n, f)| (n, self.subst(f, &params, &map, span).unwrap_or(Ty::Error)))
                    .collect();
                self.info.structs[i as usize].fields = fields;
                self.info.structs[i as usize].field_public = self.info.structs[t as usize].field_public.clone();
            }
            (Ty::Enum(i), Ty::Enum(t)) => {
                let variants = self.info.enums[t as usize].variants.clone();
                let variants = variants
                    .into_iter()
                    .map(|(n, fs)| {
                        (n, fs.into_iter().map(|f| self.subst(f, &params, &map, span).unwrap_or(Ty::Error)).collect())
                    })
                    .collect();
                self.info.enums[i as usize].variants = variants;
            }
            _ => {}
        }
        if !args.iter().any(|&a| self.contains_param(a)) && self.info.leaf_count(ty) > MAX_LEAVES {
            self.err(Self::too_large(&format!("type `{ty}`"), span));
        }
    }

    /// Type arguments of `template` already known from an expected type.
    fn map_from_expected(&self, template: Ty, expected: Option<Ty>, n: usize) -> Vec<Option<Ty>> {
        match expected.and_then(|e| self.instance_of(e)) {
            Some((t, args)) if t == template => args.into_iter().map(Some).collect(),
            _ => vec![None; n],
        }
    }

    /// Instantiate `template` once inference is done, or report the first
    /// parameter that could not be inferred.
    fn finish_inference(&mut self, template: Ty, params: &[Ty], map: Vec<Option<Ty>>, what: &str, span: Span) -> Ty {
        if let Some(i) = map.iter().position(|m| m.is_none()) {
            self.err(
                Diagnostic::error("T0070", format!("cannot infer type parameter `{}` of `{what}`", params[i]), span)
                    .label("type unknown")
                    .help("Annotate the variable that receives the value, for example `let x: Option<i32> = ...`."),
            );
            return Ty::Error;
        }
        let args: Vec<Ty> = map.into_iter().map(Option::unwrap).collect();
        if args.contains(&Ty::Error) {
            return Ty::Error;
        }
        self.instantiate(template, args, span)
    }

    fn unify_or_report(
        &mut self,
        param: Ty,
        actual: Ty,
        want: Option<Ty>,
        params: &[Ty],
        map: &mut [Option<Ty>],
        span: Span,
    ) {
        if !self.unify(param, actual, params, map) {
            let shown = want.map_or(param.to_string(), |w| w.to_string());
            self.err(
                Diagnostic::error("T0021", format!("type mismatch: expected `{shown}`, found `{actual}`"), span)
                    .label(format!("this is `{actual}`")),
            );
        }
    }

    /// `ty` with the type parameters of `g` replaced by `map`, or `None` if
    /// some parameter it mentions is not known yet.
    fn subst(&mut self, ty: Ty, params: &[Ty], map: &[Option<Ty>], span: Span) -> Option<Ty> {
        match ty {
            Ty::Param(_) => match params.iter().position(|&p| p == ty) {
                Some(i) => map[i],
                None => Some(ty),
            },
            Ty::Array(i) => {
                let (elem, len) = self.info.arrays[i as usize];
                if !self.contains_param(elem) {
                    return Some(ty);
                }
                let elem = self.subst(elem, params, map, span)?;
                Some(self.array_ty(elem, u128::from(len), span))
            }
            Ty::Fn(i) if self.contains_param(ty) => {
                let (fparams, fret) = self.info.fn_types[i as usize].clone();
                let mut new = Vec::new();
                for p in fparams {
                    new.push(self.subst(p, params, map, span)?);
                }
                let fret = self.subst(fret, params, map, span)?;
                Some(self.fn_type(new, fret))
            }
            Ty::Vec(_) | Ty::Slice(_) if self.contains_param(ty) => {
                let elem = self.info.elem(ty).unwrap();
                let elem = self.subst(elem, params, map, span)?;
                Some(if matches!(ty, Ty::Vec(_)) { self.vec_of(elem) } else { self.slice_of(elem) })
            }
            _ => match self.instance_of(ty) {
                Some((template, args)) if args.iter().any(|&a| self.contains_param(a)) => {
                    let mut new = Vec::new();
                    for a in args {
                        new.push(self.subst(a, params, map, span)?);
                    }
                    Some(self.instantiate(template, new, span))
                }
                _ => Some(ty),
            },
        }
    }

    /// Match a parameter type against an argument type, binding type
    /// parameters. Returns false on a conflict.
    fn unify(&self, param: Ty, arg: Ty, params: &[Ty], map: &mut [Option<Ty>]) -> bool {
        if matches!(arg, Ty::Never | Ty::Error) {
            return true;
        }
        if let Some(i) = params.iter().position(|&p| p == param) {
            return match map[i] {
                None => {
                    map[i] = Some(arg);
                    true
                }
                Some(t) => t == arg,
            };
        }
        if !self.contains_param(param) {
            return param == arg;
        }
        if let (Some((pe, pl)), Some((ae, al))) = (self.info.array(param), self.info.array(arg)) {
            return pl == al && self.unify(pe, ae, params, map);
        }
        if let (Ty::Fn(p), Ty::Fn(a)) = (param, arg) {
            let ((pp, pr), (ap, ar)) = (&self.info.fn_types[p as usize], &self.info.fn_types[a as usize]);
            return pp.len() == ap.len()
                && pp.iter().zip(ap).all(|(&x, &y)| self.unify(x, y, params, map))
                && self.unify(*pr, *ar, params, map);
        }
        if let (Some(pe), Some(ae)) = (self.info.elem(param), self.info.elem(arg)) {
            return matches!(param, Ty::Vec(_)) == matches!(arg, Ty::Vec(_)) && self.unify(pe, ae, params, map);
        }
        match (self.instance_of(param), self.instance_of(arg)) {
            (Some((pt, pa)), Some((at, aa))) if pt == at => {
                pa.iter().zip(&aa).all(|(&p, &a)| self.unify(p, a, params, map))
            }
            _ => false,
        }
    }

    #[allow(clippy::too_many_arguments)]
    fn generic_call(
        &mut self,
        call: &Expr,
        target: &str,
        callee: &str,
        g: &GenericFn,
        sig: &FnSig,
        args: &[Expr],
        expected: Option<Ty>,
        span: Span,
        init: Vec<Option<Ty>>,
    ) -> Ty {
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
        let mut map = init;
        // The expected result type informs inference first, so literal
        // arguments adopt it (`let x: u8 = pick(true, 1, 2)`).
        if let Some(e) = expected {
            let mut trial = map.clone();
            if self.unify(sig.ret, e, &g.params, &mut trial) {
                map = trial;
            }
        }
        for (i, a) in args.iter().enumerate() {
            let p = sig.params.get(i).copied();
            let want = p.and_then(|p| self.subst(p, &g.params, &map, span));
            let t = self.expr(a, want);
            if let Some(p) = p {
                self.unify_or_report(p, t, want, &g.params, &mut map, a.span);
            }
        }
        if let Some(i) = map.iter().position(|m| m.is_none()) {
            // `names` covers an impl's own parameters too (`impl<T> P<T> { fn mk() }`).
            let name = &g.names[i];
            self.err(
                Diagnostic::error("T0070", format!("cannot infer type parameter `{name}` of `{callee}`"), span)
                    .label("type unknown")
                    .help("Pass arguments that determine it, or annotate the variable that receives the result."),
            );
            return Ty::Error;
        }
        let tys: Vec<Ty> = map.into_iter().map(Option::unwrap).collect();
        if tys.contains(&Ty::Error) {
            return Ty::Error;
        }
        let mut bounds_ok = true;
        for (i, key) in &g.bounds {
            let t = tys[*i];
            if !self.implements(t, key) {
                bounds_ok = false;
                let tname = self.traits[key].name.clone();
                let pname = &g.names[*i];
                self.err(
                    Diagnostic::error("T0074", format!("`{t}` does not implement trait `{tname}`"), span)
                        .label(format!("required by the bound `{pname}: {tname}` of `{callee}`"))
                        .help(format!("Add `impl {tname} for {t} {{ ... }}`.")),
                );
            }
        }
        let map: Vec<Option<Ty>> = tys.iter().map(|&t| Some(t)).collect();
        let ret = self.subst(sig.ret, &g.params, &map, span).unwrap_or(Ty::Error);
        // Not instantiated after a failed bound: its body would only repeat the error.
        if !bounds_ok || tys.iter().any(|&t| self.contains_param(t)) {
            // A call inside another generic body: instantiated later, once the
            // enclosing function is instantiated with concrete types.
            return ret;
        }
        let shown: Vec<String> = tys.iter().map(|t| t.to_string()).collect();
        let key = format!("{target}<{}>", shown.join(", "));
        if !self.info.fns.contains_key(&key) {
            if self.info.instances.len() + self.pending.len() >= MAX_INSTANCES {
                self.err(
                    Diagnostic::error("T0071", format!("too many instantiations of generic functions at `{callee}`"), span)
                        .note(format!("the limit is {MAX_INSTANCES}; a generic function that calls itself with ever larger types never stops"))
                );
                return Ty::Error;
            }
            let params =
                sig.params.iter().map(|&p| self.subst(p, &g.params, &map, span).unwrap_or(Ty::Error)).collect();
            let receiver = sig.receiver.map(|(r, t)| (r, self.subst(t, &g.params, &map, span).unwrap_or(Ty::Error)));
            self.info
                .fns
                .insert(key.clone(), FnSig { unsafe_fn: sig.unsafe_fn, public: sig.public, receiver, params, ret });
            self.instance_count += 1;
            let symbol = format!("train_{}__{}__g{}", g.module, g.decl.name, self.instance_count);
            self.pending.push(Pending { generic: target.to_string(), key: key.clone(), symbol, args: tys });
            self.lazy.insert(key.clone());
        }
        self.uses(&key);
        let resolved = match sig.receiver {
            Some((r, _)) => Resolved::Method(key, r),
            None => Resolved::Fn(key),
        };
        self.info.resolved.insert(call.id, resolved);
        ret
    }

    // ---- match -------------------------------------------------------------

    /// Whether `x?` can work, `x` being a `st`: both `x` and the result of the
    /// function must be a `Result`. The errors would else be about the `match`
    /// that `?` stands for.
    fn can_propagate(&mut self, st: Ty, span: Span) -> bool {
        let named = self.lookup_type(None, "Result", span);
        if named.is_none() && self.options.no_core {
            return true; // The patterns report the missing core library.
        }
        let is_result = |c: &Self, ty: Ty| {
            ty == Ty::Error || named.is_some_and(|n| n == ty || c.instance_of(ty).is_some_and(|(t, _)| t == n))
        };
        if !is_result(self, st) {
            self.err(
                Diagnostic::error("T0021", format!("`?` needs a `Result`, found `{st}`"), span)
                    .label("not a `Result`")
                    .help("Use `match` to take the value out, or remove the `?`."),
            );
        } else if !is_result(self, self.ret) {
            let ret = self.ret;
            self.err(
                Diagnostic::error("T0021", format!("`?` returns the error, but the result here is `{ret}`"), span)
                    .label("cannot return an error")
                    .help("Return a `Result` from the function, or use `match` to handle the error here."),
            );
        } else {
            return st != Ty::Error;
        }
        false
    }

    /// The names in a pattern that cannot be checked exist, with no known type,
    /// so their uses are not reported as well.
    fn failed_pattern(&mut self, args: &Option<Vec<Pattern>>) -> Cover {
        for p in args.iter().flatten() {
            self.pattern(p, Ty::Error);
        }
        Cover::Partial
    }

    fn match_expr(&mut self, e: &Expr, scrutinee: &Expr, arms: &[Arm], expected: Option<Ty>) -> Ty {
        let st = self.expr(scrutinee, None);
        let propagates = matches!(arms, [ok, _] if matches!(&ok.body.kind, ExprKind::Ident(n) if n == "@ok"));
        if propagates && !self.can_propagate(st, e.span) {
            return Ty::Error;
        }
        let mut result: Option<Ty> = None;
        let mut covers = Vec::new();
        for arm in arms {
            self.scopes.push(HashMap::new());
            covers.push(self.pattern(&arm.pattern, st));
            let want = result.or(expected);
            let t = self.expr(&arm.body, want);
            match result {
                None if t != Ty::Never => result = Some(t),
                Some(r) if !t.fits(r) => self.err(
                    Diagnostic::error(
                        "T0021",
                        format!("match arms have different types: `{r}` and `{t}`"),
                        arm.body.span,
                    )
                    .label(format!("this is `{t}`")),
                ),
                _ => {}
            }
            self.scopes.pop();
        }
        if st != Ty::Error && !covers.iter().any(|c| matches!(c, Cover::All)) {
            let missing: Vec<String> = match st {
                Ty::Enum(id) => {
                    let variants = self.info.enums[id as usize].variants.clone();
                    variants
                        .iter()
                        .enumerate()
                        .filter(|(i, (_, fields))| {
                            let rows: Vec<Vec<Cover>> = covers
                                .iter()
                                .filter_map(|c| match c {
                                    Cover::Variant(v, row) if *v == *i as u32 => Some(row.clone()),
                                    _ => None,
                                })
                                .collect();
                            !rows_exhaustive(&self.info, &rows, fields)
                        })
                        .map(|(_, v)| format!("{st}.{}", v.0))
                        .collect()
                }
                Ty::Bool => ["false", "true"]
                    .iter()
                    .filter(|n| !covers.iter().any(|c| matches!(c, Cover::Bool(b) if b.to_string() == **n)))
                    .map(|n| n.to_string())
                    .collect(),
                _ => vec!["_".to_string()],
            };
            if !missing.is_empty() {
                let head = Span { end: e.span.start + 5, ..e.span };
                self.err(
                    Diagnostic::error("T0060", format!("`match` does not cover every `{st}` value"), head)
                        .label(format!("missing: {}", missing.join(", ")))
                        .help("Add arms for the missing cases, or a catch-all `_ => ...` arm."),
                );
            }
        }
        // Every arm diverged (or there are none): the match never produces a value.
        result.unwrap_or(Ty::Never)
    }

    fn pattern(&mut self, p: &Pattern, ty: Ty) -> Cover {
        self.set_ty(p.id, ty);
        match &p.kind {
            PatKind::Wild => Cover::All,
            PatKind::Ident(name) => {
                if let Ty::Enum(id) = ty {
                    if let Some(index) = self.variant_index(id, name) {
                        let n = self.info.enums[id as usize].variants[index as usize].1.len();
                        if n > 0 {
                            self.err(
                                Diagnostic::error("T0023", format!("variant `{name}` has {n} field(s)"), p.span)
                                    .help(format!("Match it with `{name}({})`.", vec!["_"; n].join(", "))),
                            );
                        }
                        self.info.pattern_variants.insert(p.id, (id, index));
                        return Cover::Variant(index, vec![Cover::All; n]);
                    }
                }
                let local = self.declare(name, ty, false);
                self.info.bind_locals.insert(p.id, local);
                Cover::All
            }
            PatKind::Int { negative, value } => {
                if ty == Ty::Error {
                    return Cover::Partial;
                }
                if !ty.is_int() {
                    self.err(Diagnostic::error("T0061", format!("an integer pattern cannot match `{ty}`"), p.span));
                } else if *negative && !ty.is_signed() {
                    self.err(Diagnostic::error(
                        "T0061",
                        format!("a negative pattern cannot match unsigned `{ty}`"),
                        p.span,
                    ));
                } else if *value > ty.int_max() + u128::from(*negative) {
                    self.err(Diagnostic::error("T0027", format!("integer pattern is out of range for `{ty}`"), p.span));
                }
                Cover::Partial
            }
            PatKind::Char(_) => {
                if ty != Ty::Char && ty != Ty::Error {
                    self.err(Diagnostic::error("T0061", format!("a `char` pattern cannot match `{ty}`"), p.span));
                }
                Cover::Partial
            }
            PatKind::Bool(b) => {
                if ty != Ty::Bool && ty != Ty::Error {
                    self.err(Diagnostic::error("T0061", format!("a `bool` pattern cannot match `{ty}`"), p.span));
                    return Cover::Partial;
                }
                Cover::Bool(*b)
            }
            PatKind::Variant { path, args } => {
                // `Option.Some(x)` without the core library (also the arms
                // that `?` and `iter(...)` expand to).
                if let [(tname, tspan), _] = &path[..] {
                    if !self.types.contains_key(&qualified(&self.module, tname))
                        && self.core_name_missing(tname, *tspan)
                    {
                        return self.failed_pattern(args);
                    }
                }
                if ty == Ty::Error {
                    return self.failed_pattern(args);
                }
                let Ty::Enum(id) = ty else {
                    self.err(Diagnostic::error("T0061", format!("a variant pattern cannot match `{ty}`"), p.span));
                    return self.failed_pattern(args);
                };
                let (vname, vspan) = path.last().unwrap();
                if path.len() > 1 {
                    let (tname, tspan) = &path[path.len() - 2];
                    let module = if path.len() == 3 { Some(path[0].clone()) } else { None };
                    if path.len() > 3 {
                        self.err(Diagnostic::error("T0061", "pattern path is too long", p.span));
                        return self.failed_pattern(args);
                    }
                    let named = self.lookup_type(module.as_ref(), tname, *tspan);
                    let template = self.instance_of(ty).map(|(t, _)| t);
                    if named != Some(ty) && (named.is_none() || named != template) {
                        self.err(
                            Diagnostic::error("T0061", format!("expected a `{ty}` pattern, found `{tname}`"), *tspan)
                                .label("wrong type"),
                        );
                        return self.failed_pattern(args);
                    }
                }
                let Some(index) = self.variant_index(id, vname) else {
                    self.err(Diagnostic::error("T0039", format!("enum `{ty}` has no variant `{vname}`"), *vspan));
                    return self.failed_pattern(args);
                };
                self.info.pattern_variants.insert(p.id, (id, index));
                let fields = self.info.enums[id as usize].variants[index as usize].1.clone();
                let subs = args.as_deref().unwrap_or(&[]);
                if subs.len() != fields.len() || (args.is_some() && fields.is_empty()) {
                    self.err(Diagnostic::error(
                        "T0023",
                        format!("variant `{vname}` has {} field(s), but the pattern has {}", fields.len(), subs.len()),
                        p.span,
                    ));
                }
                let mut row = Vec::new();
                let complete = subs.len() == fields.len();
                for (sub, fty) in subs.iter().zip(fields) {
                    row.push(self.pattern(sub, fty));
                }
                if complete {
                    Cover::Variant(index, row)
                } else {
                    Cover::Partial
                }
            }
        }
    }
}

#[cfg(test)]
mod tests;
