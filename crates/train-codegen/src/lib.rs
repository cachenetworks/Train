//! Native code generation for Train using Cranelift.
//!
//! Lowers a type-checked program to a relocatable object file containing a
//! C-ABI `main`. The few runtime services Train needs (printing integers and
//! strings, panicking) are generated here as Cranelift IR on top of the C
//! library's `write`/`_write` and `_Exit`, so no separate runtime library has
//! to be compiled or shipped.
//!
//! Runtime semantics implemented here (see docs/SPECIFICATION.md):
//! - integer overflow, division by zero and `MIN / -1` panic in all builds;
//! - a panic prints `train: panic: <message>` to stderr and exits with 101;
//! - a `str` is a pointer to static data laid out as `[len: u64][utf-8 bytes]`.
//!
//! Value representation: every value is *flattened* into a list of scalar
//! SSA values ("leaves"). A struct is the concatenation of its fields' leaves.
//! An enum is an `i32` tag followed by `i64` payload slots, as many as its
//! largest variant needs; payload leaves are zero-extended into the slots.
//! An array `[T; N]` is `N` copies of `T`'s leaves. Functions pass and return
//! aggregates as multiple values.
//!
//! A local whose type contains an array (directly or through struct fields)
//! lives in a stack slot instead of SSA variables, one 8-byte cell per leaf,
//! so that elements can be selected by a run-time index. Every index is
//! bounds-checked before the address is formed.
#![forbid(unsafe_code)]

use std::collections::HashMap;

use cranelift_codegen::ir::condcodes::{FloatCC, IntCC};
use cranelift_codegen::ir::{
    types, AbiParam, ArgumentPurpose, Block, FuncRef, InstBuilder, MemFlagsData, Signature, StackSlot, StackSlotData,
    StackSlotKind, Type, Value,
};
use cranelift_codegen::isa::{CallConv, OwnedTargetIsa};
use cranelift_codegen::settings::{self, Configurable};
use cranelift_codegen::Context;
use cranelift_frontend::{FunctionBuilder, FunctionBuilderContext, Variable};
use cranelift_module::{DataDescription, DataId, FuncId, Linkage, Module};
use cranelift_object::{ObjectBuilder, ObjectModule};
use train_ast::Module as AstModule;
use train_ast::*;
use train_types::{qualified, Builtin, LocalId, Resolved, Ty, TypeInfo};

mod debuginfo;
mod tir_backend;

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum OptLevel {
    Debug,
    Release,
}

/// Which lowering produces Cranelift IR.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Default)]
pub enum Backend {
    /// Directly from the typed AST (the original backend).
    #[default]
    Ast,
    /// Through TIR (docs/TIR.md).
    Tir,
}

pub struct Options {
    pub opt: OptLevel,
    pub backend: Backend,
    /// Emit DWARF line tables and function entries (`trainc -g`).
    pub debug_info: bool,
    /// Target triple; `None` compiles for the host.
    pub target: Option<String>,
    /// The object is for a shared library, which has no end of `main` at
    /// which buffered output could be written.
    pub library: bool,
}

/// Targets Train can generate objects for. Executables additionally need a
/// linker for the target (see `locomotive::link_for`).
pub const SUPPORTED_TARGETS: &[&str] = &[
    "x86_64-pc-windows-msvc",
    "x86_64-unknown-linux-gnu",
    "aarch64-unknown-linux-gnu",
    "x86_64-apple-darwin",
    "aarch64-apple-darwin",
];

/// Is `target` a Windows triple (which selects the MSVC runtime symbols)?
pub fn is_windows_target(target: &str) -> bool {
    target.contains("-windows")
}

/// Turns a span into `(path, line, column)`, for runtime messages and debug info.
pub type LocateFn<'a> = &'a dyn Fn(train_diagnostics::Span) -> (String, u32, u32);

/// Source locations and per-function line rows collected for DWARF.
#[derive(Default)]
struct DebugState {
    /// Spans by `SourceLoc` value minus one.
    locs: Vec<train_diagnostics::Span>,
    funcs: Vec<DebugFn>,
    locals: HashMap<FuncId, Vec<DebugLocal>>,
}
struct DebugLocal {
    name: String,
    ty: Ty,
    parameter: bool,
    ranges: Vec<(u32, u32, u16)>,
}

/// One compiled function for DWARF: id, name, code size, and rows of
/// (code offset, source loc).
type DebugFn = (FuncId, String, u32, Vec<(u32, u32)>);

/// Every function body in the program with its `TypeInfo` key and symbol.
/// Generic functions are compiled only through their concrete instances.
fn user_fns<'a>(modules: &'a [AstModule], info: &'a TypeInfo) -> Vec<(String, String, &'a FnDecl)> {
    let mut out = Vec::new();
    for m in modules {
        for item in &m.items {
            match item {
                Item::Fn(f) if f.generics.is_empty() => {
                    out.push((qualified(&m.name, &f.name), format!("train_{}__{}", m.name, f.name), f))
                }
                // Generic types and methods are compiled through their instances.
                // Built-in types' trait methods and trait default methods
                // are compiled from `info.instances`.
                Item::Impl(b)
                    if b.generics.is_empty()
                        && !(b.ty.module.is_none() && train_types::Ty::from_name(&b.ty.name).is_some()) =>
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

pub fn compile_object(
    modules: &[AstModule],
    info: &TypeInfo,
    opts: &Options,
    locate: LocateFn,
) -> Result<Vec<u8>, String> {
    let isa = target_isa(opts.opt, opts.target.as_deref())?;
    let windows = isa.triple().operating_system == target_lexicon::OperatingSystem::Windows;
    let builder = ObjectBuilder::new(isa, "train_program", cranelift_module::default_libcall_names())
        .map_err(|e| e.to_string())?;
    let module = ObjectModule::new(builder);
    let debug = opts.debug_info.then(DebugState::default);
    let buffer_stdout = !opts.library && !info.native.values().any(|n| matches!(n, train_types::Native::Worker));
    let mut g = Gen {
        module,
        info,
        strings: HashMap::new(),
        rt: None,
        fns: HashMap::new(),
        worker_thunks: HashMap::new(),
        windows,
        buffer_stdout,
        locate,
        debug,
    };
    g.declare_runtime()?;
    if !info.native.is_empty()
        || info.ownership_syntax
        || opts.debug_info
        || opts.backend == Backend::Tir
        || info.expr_types.iter().flatten().any(|&t| matches!(t, Ty::String | Ty::Vec(_) | Ty::Slice(_)))
        || info.resolved.values().any(|r| matches!(r, Resolved::Builtin(_) | Resolved::Raw(_)))
        || !info.closures.is_empty()
        || info.structs.iter().any(|s| s.union)
        || !info.fn_values.is_empty()
    {
        let tir = train_tir::build_program(modules, info, locate);
        train_tir::validate(&tir, info)?;
        // An import that is never called stays out of the object: Microsoft's
        // linker wants every symbol named there to exist.
        let called: std::collections::HashSet<&str> = tir
            .bodies
            .iter()
            .flat_map(|b| &b.blocks)
            .filter_map(|b| match &b.term {
                train_tir::Terminator::Call { func, .. } => Some(func.as_str()),
                _ => None,
            })
            .collect();
        for (key, kind) in info.native.iter().filter(|(key, _)| called.contains(key.as_str())) {
            if let train_types::Native::Import(symbol) = kind {
                let sig = g.foreign_sig(key);
                let id = g.module.declare_function(symbol, Linkage::Import, &sig).map_err(|e| e.to_string())?;
                g.fns.insert(key.clone(), id);
            }
        }
        for body in tir.bodies.iter().filter(|b| !b.is_main) {
            g.declare_user_fn(&body.key, &body.symbol)?;
        }
        g.define_runtime()?;
        g.define_worker_thunks()?;
        for body in &tir.bodies {
            g.define_tir_body(body)?;
        }
        g.define_exports()?;
        let debug = g.debug.take();
        let mut product = g.module.finish();
        if let Some(d) = debug {
            debuginfo::write_dwarf(&mut product, &d, locate)?;
        }
        return product.emit().map_err(|e| e.to_string());
    }
    let fns = user_fns(modules, info);
    for (key, symbol, _) in &fns {
        g.declare_user_fn(key, symbol)?;
    }
    g.define_runtime()?;
    for (key, _, f) in &fns {
        g.define_fn(key, f)?;
    }
    for m in modules {
        for item in &m.items {
            if let Item::Depart { body, .. } = item {
                g.define_main(body)?;
            }
        }
    }
    g.define_exports()?;
    let debug = g.debug.take();
    let mut product = g.module.finish();
    if let Some(d) = debug {
        debuginfo::write_dwarf(&mut product, &d, locate)?;
    }
    product.emit().map_err(|e| e.to_string())
}

fn target_isa(opt: OptLevel, target: Option<&str>) -> Result<OwnedTargetIsa, String> {
    if target.is_none() && cfg!(all(windows, target_arch = "aarch64")) {
        return Err("unsupported host: ARM64 Windows COFF relocations are unavailable".into());
    }
    if target.is_some() {
        return build_isa(opt, target);
    }
    // Repeated compilations in one process share immutable host settings.
    type Cached = std::sync::OnceLock<Result<OwnedTargetIsa, String>>;
    static DEBUG: Cached = Cached::new();
    static RELEASE: Cached = Cached::new();
    let cache = match opt {
        OptLevel::Debug => &DEBUG,
        OptLevel::Release => &RELEASE,
    };
    cache.get_or_init(|| build_isa(opt, None)).clone()
}

#[test]
#[cfg(target_arch = "x86_64")]
fn host_settings_are_reused_per_profile() {
    use std::sync::Arc;
    let debug = target_isa(OptLevel::Debug, None).unwrap();
    assert!(Arc::ptr_eq(&debug, &target_isa(OptLevel::Debug, None).unwrap()));
    assert!(!Arc::ptr_eq(&debug, &target_isa(OptLevel::Release, None).unwrap()));
    assert!(target_isa(OptLevel::Debug, Some("invalid")).is_err());
}

fn build_isa(opt: OptLevel, target: Option<&str>) -> Result<OwnedTargetIsa, String> {
    let mut flags = settings::builder();
    let level = match opt {
        OptLevel::Debug => "none",
        OptLevel::Release => "speed",
    };
    flags.set("opt_level", level).map_err(|e| e.to_string())?;
    flags.set("is_pic", "true").map_err(|e| e.to_string())?;
    // Flattened aggregates may need more return values than registers.
    flags.set("enable_multi_ret_implicit_sret", "true").map_err(|e| e.to_string())?;
    // Frames larger than a page (e.g. a `[u64; 4096]` local) must touch each
    // page in order, or they skip the Windows guard page and crash.
    flags.set("enable_probestack", "true").map_err(|e| e.to_string())?;
    flags.set("probestack_strategy", "inline").map_err(|e| e.to_string())?;
    let isa = match target {
        None => cranelift_native::builder().map_err(|e| format!("unsupported host: {e}"))?,
        Some(t) => {
            if !SUPPORTED_TARGETS.contains(&t) {
                return Err(format!("unsupported target `{t}`; supported targets: {}", SUPPORTED_TARGETS.join(", ")));
            }
            let triple: target_lexicon::Triple = t.parse().map_err(|e| format!("invalid target `{t}`: {e}"))?;
            cranelift_codegen::isa::lookup(triple).map_err(|e| format!("unsupported target `{t}`: {e}"))?
        }
    };
    isa.finish(settings::Flags::new(flags)).map_err(|e| e.to_string())
}

/// Cranelift type of a scalar Train type.
fn scalar_ty(ty: Ty) -> Option<Type> {
    match ty {
        Ty::I8 | Ty::U8 | Ty::Bool => Some(types::I8),
        Ty::I16 | Ty::U16 => Some(types::I16),
        Ty::I32 | Ty::U32 | Ty::Char => Some(types::I32),
        Ty::I64 | Ty::U64 | Ty::Str | Ty::String | Ty::Vec(_) | Ty::Slice(_) => Some(types::I64),
        Ty::F32 => Some(types::F32),
        Ty::F64 => Some(types::F64),
        _ => None,
    }
}

/// The flattened leaf types of a Train type (see the module docs).
fn leaves(info: &TypeInfo, ty: Ty) -> Vec<Type> {
    match ty {
        Ty::Struct(i) => info.structs[i as usize].fields.iter().flat_map(|f| leaves(info, f.1)).collect(),
        Ty::Enum(i) => {
            let mut v = vec![types::I32];
            v.extend(std::iter::repeat_n(types::I64, payload_slots(info, i)));
            v
        }
        Ty::Array(i) => {
            let (elem, len) = info.arrays[i as usize];
            leaves(info, elem).repeat(len as usize)
        }
        // Code pointer and capture environment.
        Ty::Fn(_) => vec![types::I64, types::I64],
        _ => scalar_ty(ty).into_iter().collect(),
    }
}

fn payload_slots(info: &TypeInfo, enum_id: u32) -> usize {
    info.enums[enum_id as usize]
        .variants
        .iter()
        .map(|v| v.1.iter().map(|&t| leaves(info, t).len()).sum::<usize>())
        .max()
        .unwrap_or(0)
}

/// `(offset, count)` of field `index` within its struct's leaves.
fn field_range(info: &TypeInfo, struct_id: u32, index: u32) -> (usize, usize) {
    let fields = &info.structs[struct_id as usize].fields;
    let offset = fields[..index as usize].iter().map(|f| leaves(info, f.1).len()).sum();
    (offset, leaves(info, fields[index as usize].1).len())
}

/// A storage location: leaves `offset..offset + count` of a local, shifted by
/// `dynamic` further leaves computed at run time (array indexing). A dynamic
/// part only occurs for locals kept in memory.
struct Place {
    /// Element address, element type and the buffer holding the element.
    heap: Option<(Value, Ty, Value)>,
    local: LocalId,
    offset: usize,
    dynamic: Option<Value>,
    count: usize,
}

/// Bytes per leaf in memory-backed locals.
const CELL: i64 = 8;

/// How a value crosses to C.
enum Pieces {
    /// No struct: a scalar in its own type.
    Plain,
    /// A struct as these registers, eight bytes each.
    Words(Vec<Type>),
    /// The address of a copy, or of the room for the result.
    Address,
    /// A copy of this many bytes on the stack.
    Stack(u32),
}

struct Runtime {
    write: FuncId,
    exit: FuncId,
    print_u64: FuncId,
    print_i64: FuncId,
    print_str: FuncId,
    panic: FuncId,
    print_f64: FuncId,
    /// `strtod`, and the C formatter used for floats (see `define_print_f64`).
    strtod: FuncId,
    format_f64: FuncId,
    /// `__train_out(ptr, len)`: buffered standard output.
    out: FuncId,
    /// `train_flush_stdout()`: write out the stdout buffer (exported for the
    /// C runtimes' panic paths).
    flush: FuncId,
    isatty: FuncId,
    /// C `fflush`, called with NULL after C imports so their stdio output
    /// keeps its place relative to Train's.
    fflush: FuncId,
    out_buf: DataId,
    /// `[len: u64, mode: u64]`; mode 0 = not decided, 1 = buffer, 2 = direct.
    out_state: DataId,
}

/// Size of the standard output buffer.
const OUT_CAP: i64 = 64 * 1024;

struct Gen<'a> {
    module: ObjectModule,
    info: &'a TypeInfo,
    strings: HashMap<String, DataId>,
    rt: Option<Runtime>,
    fns: HashMap<String, FuncId>,
    worker_thunks: HashMap<String, FuncId>,
    windows: bool,
    /// Buffer standard output. Off when the program has workers, which could
    /// print concurrently.
    buffer_stdout: bool,
    locate: LocateFn<'a>,
    debug: Option<DebugState>,
}

impl Gen<'_> {
    fn call_conv(&self) -> CallConv {
        self.module.isa().default_call_conv()
    }

    fn sig(&self, params: &[Type], rets: &[Type]) -> Signature {
        let mut s = Signature::new(self.call_conv());
        s.params.extend(params.iter().map(|&t| AbiParam::new(t)));
        s.returns.extend(rets.iter().map(|&t| AbiParam::new(t)));
        s
    }

    /// C integer arguments narrower than 32 bits carry their signedness in
    /// the ABI signature. Train's internal scalar convention is unchanged.
    /// A struct arrives as the pieces that [`Self::c_pieces`] says.
    fn foreign_sig(&self, key: &str) -> Signature {
        let sig = &self.info.fns[key];
        let pieces = self.c_pieces(key);
        let param = |ty| {
            let address = matches!(ty, Ty::Fn(_)) || self.info.pointee(ty).is_some();
            let ty = if address { Ty::U64 } else { ty };
            let abi = AbiParam::new(scalar_ty(ty).expect("checked foreign scalar"));
            match ty {
                Ty::I8 | Ty::I16 => abi.sext(),
                Ty::U8 | Ty::U16 | Ty::Bool => abi.uext(),
                _ => abi,
            }
        };
        let mut s = Signature::new(self.call_conv());
        match pieces.last().expect("the result is always there") {
            Pieces::Plain if sig.ret == Ty::Unit => {}
            Pieces::Plain => s.returns.push(param(sig.ret)),
            Pieces::Words(words) => s.returns.extend(words.iter().map(|&t| AbiParam::new(t))),
            Pieces::Address | Pieces::Stack(_) => {
                s.params.push(AbiParam::special(types::I64, ArgumentPurpose::StructReturn))
            }
        }
        for (&ty, piece) in sig.params.iter().zip(&pieces) {
            match piece {
                Pieces::Plain => s.params.push(param(ty)),
                Pieces::Words(words) => s.params.extend(words.iter().map(|&t| AbiParam::new(t))),
                Pieces::Address => s.params.push(AbiParam::new(types::I64)),
                Pieces::Stack(size) => {
                    s.params.push(AbiParam::special(types::I64, ArgumentPurpose::StructArgument(*size)))
                }
            }
        }
        s
    }

    /// How C passes the parameters of a function, and last its result (D-121):
    /// Windows x64, or System V for x86-64. Other targets are refused before.
    fn c_pieces(&self, key: &str) -> Vec<Pieces> {
        let sig = &self.info.fns[key];
        // The integer and float registers that System V has left for arguments.
        let (mut ints, mut floats) = (6usize, 8usize);
        let words = |ty: Ty| -> Option<Vec<Type>> {
            let layout = self.info.c_layout(ty);
            if self.windows {
                return matches!(layout.size, 1 | 2 | 4 | 8).then(|| vec![types::I64]);
            }
            // Eight bytes that hold nothing but floats travel in a float register.
            (layout.size <= 16).then(|| {
                (0..layout.size.div_ceil(8))
                    .map(|w| {
                        let whole = layout.leaves.iter().filter(|(at, _)| at / 8 == w).all(|(_, leaf)| leaf.is_float());
                        if whole {
                            types::F64
                        } else {
                            types::I64
                        }
                    })
                    .collect()
            })
        };
        let ret = match (self.info.c_by_value(sig.ret), words(sig.ret)) {
            (false, _) => Pieces::Plain,
            (true, Some(words)) => Pieces::Words(words),
            (true, None) => {
                ints -= 1;
                Pieces::Address
            }
        };
        let mut out: Vec<Pieces> = Vec::new();
        for &ty in &sig.params {
            if !self.info.c_by_value(ty) {
                let left = if ty.is_float() { &mut floats } else { &mut ints };
                *left = left.saturating_sub(1);
                out.push(Pieces::Plain);
                continue;
            }
            let found = words(ty);
            if self.windows {
                out.push(found.map_or(Pieces::Address, Pieces::Words));
                continue;
            }
            // A struct is in registers as a whole or not at all.
            let fitting = found.filter(|words| {
                let float = words.iter().filter(|&&t| t == types::F64).count();
                let fits = float <= floats && words.len() - float <= ints;
                if fits {
                    floats -= float;
                    ints -= words.len() - float;
                }
                fits
            });
            let size = self.info.c_layout(ty).size.next_multiple_of(8) as u32;
            out.push(fitting.map_or(Pieces::Stack(size), Pieces::Words));
        }
        out.push(ret);
        out
    }

    /// The C entry point of each `pub extern "C" fn`: its symbol, with the C
    /// calling convention, around the Train function.
    fn define_exports(&mut self) -> Result<(), String> {
        let fc = self.module.isa().frontend_config();
        for (symbol, key) in &self.info.exports {
            let sig = self.foreign_sig(key);
            let id = self.module.declare_function(symbol, Linkage::Export, &sig).map_err(|e| e.to_string())?;
            let mut ctx = self.module.make_context();
            ctx.func.signature = sig;
            let mut fctx = FunctionBuilderContext::new();
            {
                let mut b = FunctionBuilder::new(&mut ctx.func, &mut fctx);
                let entry = b.create_block();
                b.append_block_params_for_function_params(entry);
                b.switch_to_block(entry);
                let args = b.block_params(entry).to_vec();
                let callee = self.module.declare_func_in_func(self.fns[key], b.func);
                let call = b.ins().call(callee, &args);
                let results = b.inst_results(call).to_vec();
                b.ins().return_(&results);
                b.seal_all_blocks();
                b.finalize(fc);
            }
            self.finish_fn(id, &mut ctx)?;
        }
        Ok(())
    }

    fn rt(&self) -> &Runtime {
        self.rt.as_ref().unwrap()
    }

    fn string(&mut self, s: &str) -> Result<DataId, String> {
        if let Some(&id) = self.strings.get(s) {
            return Ok(id);
        }
        let name = format!("__train_str_{}", self.strings.len());
        let id = self.module.declare_data(&name, Linkage::Local, false, false).map_err(|e| e.to_string())?;
        let mut bytes = (s.len() as u64).to_le_bytes().to_vec();
        bytes.extend_from_slice(s.as_bytes());
        // NUL terminator (not counted in the length) so C sees `ptr + 8` as
        // a `const char*`.
        bytes.push(0);
        let mut desc = DataDescription::new();
        desc.define(bytes.into_boxed_slice());
        desc.set_align(8);
        self.module.define_data(id, &desc).map_err(|e| e.to_string())?;
        self.strings.insert(s.to_string(), id);
        Ok(id)
    }

    fn declare_runtime(&mut self) -> Result<(), String> {
        let ptr = types::I64;
        let (write_name, len_ty) = if self.windows { ("_write", types::I32) } else { ("write", ptr) };
        let write_sig = self.sig(&[types::I32, ptr, len_ty], &[len_ty]);
        let exit_sig = self.sig(&[types::I32], &[]);
        let m = &mut self.module;
        let e = |e: cranelift_module::ModuleError| e.to_string();
        let write = m.declare_function(write_name, Linkage::Import, &write_sig).map_err(e)?;
        let exit = m.declare_function("_Exit", Linkage::Import, &exit_sig).map_err(e)?;
        let s_u64 = self.sig(&[types::I64], &[]);
        let s_ptr = self.sig(&[ptr], &[]);
        let m = &mut self.module;
        let print_u64 = m.declare_function("__train_print_u64", Linkage::Local, &s_u64).map_err(e)?;
        let print_i64 = m.declare_function("__train_print_i64", Linkage::Local, &s_u64).map_err(e)?;
        let print_str = m.declare_function("__train_print_str", Linkage::Local, &s_ptr).map_err(e)?;
        let panic = m.declare_function("__train_panic", Linkage::Local, &s_ptr).map_err(e)?;
        let s_f64 = self.sig(&[types::F64, types::I8], &[]);
        let strtod_sig = self.sig(&[ptr, ptr], &[types::F64]);
        // Windows: the UCRT's non-variadic core of `snprintf`. Elsewhere:
        // C23 `strfromd`. Cranelift cannot call variadic functions.
        let (format_name, format_sig) = if self.windows {
            ("__stdio_common_vsprintf", self.sig(&[types::I64, ptr, types::I64, ptr, ptr, ptr], &[types::I32]))
        } else {
            ("strfromd", self.sig(&[ptr, types::I64, ptr, types::F64], &[types::I32]))
        };
        let m = &mut self.module;
        let print_f64 = m.declare_function("__train_print_f64", Linkage::Local, &s_f64).map_err(e)?;
        let strtod = m.declare_function("strtod", Linkage::Import, &strtod_sig).map_err(e)?;
        let format_f64 = m.declare_function(format_name, Linkage::Import, &format_sig).map_err(e)?;
        let s_out = self.sig(&[ptr, ptr], &[]);
        let isatty_sig = self.sig(&[types::I32], &[types::I32]);
        let fflush_sig = self.sig(&[ptr], &[types::I32]);
        let m = &mut self.module;
        let out = m.declare_function("__train_out", Linkage::Local, &s_out).map_err(e)?;
        let flush = m
            .declare_function("train_flush_stdout", Linkage::Export, &Signature::new(m.isa().default_call_conv()))
            .map_err(e)?;
        let isatty = m
            .declare_function(if self.windows { "_isatty" } else { "isatty" }, Linkage::Import, &isatty_sig)
            .map_err(e)?;
        let fflush = m.declare_function("fflush", Linkage::Import, &fflush_sig).map_err(e)?;
        let out_buf = m.declare_data("__train_out_buf", Linkage::Local, true, false).map_err(e)?;
        let out_state = m.declare_data("__train_out_state", Linkage::Local, true, false).map_err(e)?;
        for (id, size) in [(out_buf, OUT_CAP as usize), (out_state, 16)] {
            let mut desc = DataDescription::new();
            desc.define_zeroinit(size);
            desc.set_align(8);
            self.module.define_data(id, &desc).map_err(e)?;
        }
        self.rt = Some(Runtime {
            write,
            exit,
            print_u64,
            print_i64,
            print_str,
            panic,
            print_f64,
            strtod,
            format_f64,
            out,
            flush,
            isatty,
            fflush,
            out_buf,
            out_state,
        });
        Ok(())
    }

    /// The start of `main`: on Windows the C library turns `\n` into `\r\n` on
    /// standard output and error unless told not to (D-120).
    fn binary_streams(&mut self, b: &mut FunctionBuilder) -> Result<(), String> {
        if !self.windows {
            return Ok(());
        }
        let sig = self.sig(&[types::I32, types::I32], &[types::I32]);
        let id = self.module.declare_function("_setmode", Linkage::Import, &sig).map_err(|e| e.to_string())?;
        let setmode = self.module.declare_func_in_func(id, b.func);
        let binary = b.ins().iconst(types::I32, 0x8000);
        for fd in [1, 2] {
            let fd = b.ins().iconst(types::I32, fd);
            b.ins().call(setmode, &[fd, binary]);
        }
        Ok(())
    }

    /// Flattened (params, returns) of a user function. A `&mut self` method
    /// also returns the updated receiver after its result.
    fn user_sig_types(&self, key: &str) -> (Vec<Type>, Vec<Type>) {
        let sig = &self.info.fns[key];
        let mut params = Vec::new();
        let mut rets = leaves(self.info, sig.ret);
        if let Some((r, self_ty)) = sig.receiver {
            params.extend(leaves(self.info, self_ty));
            if r == Receiver::RefMut {
                rets.extend(leaves(self.info, self_ty));
            }
        }
        for &p in &sig.params {
            params.extend(leaves(self.info, p));
        }
        (params, rets)
    }

    fn declare_user_fn(&mut self, key: &str, symbol: &str) -> Result<(), String> {
        let (params, rets) = self.user_sig_types(key);
        let sig = self.sig(&params, &rets);
        // Prefixed and module-qualified so user functions never collide with
        // C symbols or with each other.
        let id = self.module.declare_function(symbol, Linkage::Local, &sig).map_err(|e| e.to_string())?;
        self.fns.insert(key.to_string(), id);
        Ok(())
    }

    fn finish_fn(&mut self, id: FuncId, ctx: &mut Context) -> Result<(), String> {
        self.module.define_function(id, ctx).map_err(|e| format!("code generation failed: {e:?}"))?;
        self.module.clear_context(ctx);
        Ok(())
    }

    /// Like `finish_fn`, also recording line rows for debug info.
    fn finish_user_fn(&mut self, id: FuncId, ctx: &mut Context, name: &str) -> Result<(), String> {
        self.module.define_function(id, ctx).map_err(|e| format!("code generation failed: {e:?}"))?;
        if let Some(d) = &mut self.debug {
            let base = ctx.func.params.base_srcloc();
            let code = ctx.compiled_code().ok_or("internal error: no compiled code")?;
            let size = code.code_info().total_size;
            let rows = code
                .buffer
                .get_srclocs_sorted()
                .iter()
                .map(|s| (s.start, if s.loc.is_rel() { s.loc.relocate(base) } else { s.loc.as_abs() }))
                .filter(|(_, l)| !l.is_default())
                .map(|(o, l)| (o, l.bits()))
                .collect();
            if let Some(locals) = d.locals.get_mut(&id) {
                for (i, var) in locals.iter_mut().enumerate() {
                    let key = cranelift_codegen::ir::ValueLabel::from_u32(i as u32);
                    if let Some(ranges) = code.value_labels_ranges.get(&key) {
                        for r in ranges {
                            let cranelift_codegen::LabelValueLoc::Reg(reg) = r.loc else { continue };
                            let Ok(num) = self.module.isa().map_regalloc_reg_to_dwarf(reg) else { continue };
                            if r.start < r.end {
                                var.ranges.push((r.start, r.end, num));
                            }
                        }
                    }
                }
            }
            d.funcs.push((id, name.to_string(), size, rows));
        }
        self.module.clear_context(ctx);
        Ok(())
    }

    /// The `SourceLoc` for a span (debug builds only).
    fn srcloc(&mut self, span: train_diagnostics::Span) -> Option<cranelift_codegen::ir::SourceLoc> {
        let d = self.debug.as_mut()?;
        d.locs.push(span);
        Some(cranelift_codegen::ir::SourceLoc::new(d.locs.len() as u32))
    }

    /// Write `len` bytes at `ptr` to `fd`; standard output goes through the
    /// buffer when it is enabled.
    fn emit_write(&mut self, b: &mut FunctionBuilder, fd: i64, ptr: Value, len: Value) {
        if fd == 1 && self.buffer_stdout {
            let out = self.module.declare_func_in_func(self.rt().out, b.func);
            b.ins().call(out, &[ptr, len]);
            return;
        }
        self.raw_write(b, fd, ptr, len);
    }

    /// Flush buffered standard output.
    fn emit_flush(&mut self, b: &mut FunctionBuilder) {
        if self.buffer_stdout {
            let flush = self.module.declare_func_in_func(self.rt().flush, b.func);
            b.ins().call(flush, &[]);
        }
    }

    /// Emit a call to `write(fd, ptr, len)`. Standard output repeats it until
    /// everything is written, since a write may take only a part; an error ends
    /// the loop.
    fn raw_write(&mut self, b: &mut FunctionBuilder, fd: i64, ptr: Value, len: Value) {
        let write = self.module.declare_func_in_func(self.rt().write, b.func);
        let fd_value = b.ins().iconst(types::I32, fd);
        if fd != 1 {
            let len = if self.windows { b.ins().ireduce(types::I32, len) } else { len };
            b.ins().call(write, &[fd_value, ptr, len]);
            return;
        }
        let (again, more, done) = (b.create_block(), b.create_block(), b.create_block());
        b.append_block_param(again, types::I64);
        b.append_block_param(again, types::I64);
        b.ins().jump(again, &[ptr.into(), len.into()]);
        b.switch_to_block(again);
        let (at, left) = (b.block_params(again)[0], b.block_params(again)[1]);
        let count = if self.windows { b.ins().ireduce(types::I32, left) } else { left };
        let call = b.ins().call(write, &[fd_value, at, count]);
        let wrote = b.inst_results(call)[0];
        let wrote = if self.windows { b.ins().sextend(types::I64, wrote) } else { wrote };
        let progress = b.ins().icmp_imm_s(IntCC::SignedGreaterThan, wrote, 0);
        b.ins().brif(progress, more, &[], done, &[]);
        b.seal_block(more);
        b.switch_to_block(more);
        let at = b.ins().iadd(at, wrote);
        let left = b.ins().isub(left, wrote);
        b.ins().brif(left, again, &[at.into(), left.into()], done, &[]);
        b.seal_block(again);
        b.seal_block(done);
        b.switch_to_block(done);
    }

    fn define_runtime(&mut self) -> Result<(), String> {
        let fc = self.module.isa().frontend_config();
        let mut ctx = self.module.make_context();
        let mut fctx = FunctionBuilderContext::new();
        self.define_output(&mut ctx, &mut fctx)?;
        let rt_print_u64 = self.rt().print_u64;

        // __train_print_u64(n): decimal digits into a stack buffer, one write.
        ctx.func.signature = self.sig(&[types::I64], &[]);
        {
            let mut b = FunctionBuilder::new(&mut ctx.func, &mut fctx);
            let slot = b.create_sized_stack_slot(StackSlotData::new(StackSlotKind::ExplicitSlot, 24, 3));
            let entry = b.create_block();
            let body = b.create_block();
            let done = b.create_block();
            b.append_block_params_for_function_params(entry);
            b.append_block_param(body, types::I64); // n
            b.append_block_param(body, types::I64); // index
            b.append_block_param(done, types::I64);
            b.switch_to_block(entry);
            let n = b.block_params(entry)[0];
            let start = b.ins().iconst(types::I64, 24);
            b.ins().jump(body, &[n.into(), start.into()]);
            b.switch_to_block(body);
            let (n, i) = (b.block_params(body)[0], b.block_params(body)[1]);
            let i = b.ins().iadd_imm_s(i, -1);
            let digit = b.ins().urem_imm_u(n, 10);
            let ch = b.ins().iadd_imm_s(digit, b'0' as i64);
            let ch = b.ins().ireduce(types::I8, ch);
            let base = b.ins().stack_addr(types::I64, slot, 0);
            let addr = b.ins().iadd(base, i);
            b.ins().store(MemFlagsData::trusted(), ch, addr, 0);
            let rest = b.ins().udiv_imm_u(n, 10);
            b.ins().brif(rest, body, &[rest.into(), i.into()], done, &[i.into()]);
            b.switch_to_block(done);
            let i = b.block_params(done)[0];
            let base = b.ins().stack_addr(types::I64, slot, 0);
            let ptr = b.ins().iadd(base, i);
            let total = b.ins().iconst(types::I64, 24);
            let len = b.ins().isub(total, i);
            self.emit_write(&mut b, 1, ptr, len);
            b.ins().return_(&[]);
            b.seal_all_blocks();
            b.finalize(fc);
        }
        self.finish_fn(rt_print_u64, &mut ctx)?;

        // __train_print_i64(n): sign, then magnitude via print_u64. Wrapping
        // negation yields the correct magnitude even for i64::MIN.
        let minus = self.string("-")?;
        ctx.func.signature = self.sig(&[types::I64], &[]);
        {
            let mut b = FunctionBuilder::new(&mut ctx.func, &mut fctx);
            let entry = b.create_block();
            let neg = b.create_block();
            let pos = b.create_block();
            b.append_block_params_for_function_params(entry);
            b.switch_to_block(entry);
            let n = b.block_params(entry)[0];
            let is_neg = b.ins().icmp_imm_s(IntCC::SignedLessThan, n, 0);
            b.ins().brif(is_neg, neg, &[], pos, &[]);
            let p = self.module.declare_func_in_func(rt_print_u64, b.func);
            b.switch_to_block(neg);
            let gv = self.module.declare_data_in_func(minus, b.func);
            let s = b.ins().symbol_value(types::I64, gv);
            let ptr = b.ins().iadd_imm_s(s, 8);
            let one = b.ins().iconst(types::I64, 1);
            self.emit_write(&mut b, 1, ptr, one);
            let mag = b.ins().ineg(n);
            b.ins().call(p, &[mag]);
            b.ins().return_(&[]);
            b.switch_to_block(pos);
            b.ins().call(p, &[n]);
            b.ins().return_(&[]);
            b.seal_all_blocks();
            b.finalize(fc);
        }
        let id = self.rt().print_i64;
        self.finish_fn(id, &mut ctx)?;

        // __train_print_str(s) and the shared body for __train_panic(s).
        for (id, fd, is_panic) in [(self.rt().print_str, 1, false), (self.rt().panic, 2, true)] {
            ctx.func.signature = self.sig(&[types::I64], &[]);
            {
                let mut b = FunctionBuilder::new(&mut ctx.func, &mut fctx);
                let entry = b.create_block();
                b.append_block_params_for_function_params(entry);
                b.switch_to_block(entry);
                let s = b.block_params(entry)[0];
                let emit = |g: &mut Self, b: &mut FunctionBuilder, s: Value| {
                    let len = b.ins().load(types::I64, MemFlagsData::trusted(), s, 0);
                    let ptr = b.ins().iadd_imm_s(s, 8);
                    g.emit_write(b, fd, ptr, len);
                };
                if is_panic {
                    self.emit_flush(&mut b);
                }
                emit(self, &mut b, s);
                if is_panic {
                    let exit = self.module.declare_func_in_func(self.rt().exit, b.func);
                    let code = b.ins().iconst(types::I32, 101);
                    b.ins().call(exit, &[code]);
                    b.ins().trap(cranelift_codegen::ir::TrapCode::unwrap_user(1));
                } else {
                    b.ins().return_(&[]);
                }
                b.seal_all_blocks();
                b.finalize(fc);
            }
            self.finish_fn(id, &mut ctx)?;
        }
        self.define_print_f64(&mut ctx, &mut fctx)
    }

    /// `train_flush_stdout()` and `__train_out(ptr, len)`. Output is buffered
    /// up to `OUT_CAP` bytes unless standard output is a terminal, which is
    /// checked once.
    fn define_output(&mut self, ctx: &mut Context, fctx: &mut FunctionBuilderContext) -> Result<(), String> {
        let fc = self.module.isa().frontend_config();
        let flags = MemFlagsData::trusted();

        ctx.func.signature = Signature::new(self.call_conv());
        {
            let mut b = FunctionBuilder::new(&mut ctx.func, fctx);
            let entry = b.create_block();
            let write = b.create_block();
            let done = b.create_block();
            b.switch_to_block(entry);
            let state_gv = self.module.declare_data_in_func(self.rt().out_state, b.func);
            let state = b.ins().symbol_value(types::I64, state_gv);
            let len = b.ins().load(types::I64, flags, state, 0);
            b.ins().brif(len, write, &[], done, &[]);
            b.switch_to_block(write);
            let buf_gv = self.module.declare_data_in_func(self.rt().out_buf, b.func);
            let buf = b.ins().symbol_value(types::I64, buf_gv);
            self.raw_write(&mut b, 1, buf, len);
            let zero = b.ins().iconst(types::I64, 0);
            b.ins().store(flags, zero, state, 0);
            b.ins().jump(done, &[]);
            b.switch_to_block(done);
            b.ins().return_(&[]);
            b.seal_all_blocks();
            b.finalize(fc);
        }
        let flush_id = self.rt().flush;
        self.finish_fn(flush_id, ctx)?;

        ctx.func.signature = self.sig(&[types::I64, types::I64], &[]);
        {
            let mut b = FunctionBuilder::new(&mut ctx.func, fctx);
            let entry = b.create_block();
            let decide = b.create_block();
            let decided = b.create_block();
            let direct = b.create_block();
            let buffered = b.create_block();
            let full = b.create_block();
            let fits = b.create_block();
            let copy = b.create_block();
            b.append_block_params_for_function_params(entry);
            b.switch_to_block(entry);
            let (ptr, len) = (b.block_params(entry)[0], b.block_params(entry)[1]);
            let state_gv = self.module.declare_data_in_func(self.rt().out_state, b.func);
            let state = b.ins().symbol_value(types::I64, state_gv);
            let mode = b.ins().load(types::I64, flags, state, 8);
            b.ins().brif(mode, decided, &[mode.into()], decide, &[]);

            // First output: a terminal gets every write immediately.
            b.switch_to_block(decide);
            let isatty = self.module.declare_func_in_func(self.rt().isatty, b.func);
            let one = b.ins().iconst(types::I32, 1);
            let call = b.ins().call(isatty, &[one]);
            let tty = b.inst_results(call)[0];
            let is_tty = b.ins().icmp_imm_s(IntCC::NotEqual, tty, 0);
            let two = b.ins().iconst(types::I64, 2);
            let one64 = b.ins().iconst(types::I64, 1);
            let chosen = b.ins().select(is_tty, two, one64);
            b.ins().store(flags, chosen, state, 8);
            b.ins().jump(decided, &[chosen.into()]);

            b.switch_to_block(decided);
            b.append_block_param(decided, types::I64);
            let mode = b.block_params(decided)[0];
            let is_direct = b.ins().icmp_imm_s(IntCC::Equal, mode, 2);
            b.ins().brif(is_direct, direct, &[], buffered, &[]);

            b.switch_to_block(direct);
            self.raw_write(&mut b, 1, ptr, len);
            b.ins().return_(&[]);

            // Flush first if the new bytes do not fit after what is buffered.
            b.switch_to_block(buffered);
            let cur = b.ins().load(types::I64, flags, state, 0);
            let room = b.ins().iconst(types::I64, OUT_CAP);
            let room = b.ins().isub(room, cur);
            let overflow = b.ins().icmp(IntCC::UnsignedGreaterThan, len, room);
            b.ins().brif(overflow, full, &[], fits, &[cur.into()]);

            b.switch_to_block(full);
            let flush = self.module.declare_func_in_func(self.rt().flush, b.func);
            b.ins().call(flush, &[]);
            let big = b.ins().icmp_imm_u(IntCC::UnsignedGreaterThan, len, OUT_CAP);
            let zero = b.ins().iconst(types::I64, 0);
            b.ins().brif(big, direct, &[], fits, &[zero.into()]);

            b.switch_to_block(fits);
            b.append_block_param(fits, types::I64);
            let cur = b.block_params(fits)[0];
            b.ins().jump(copy, &[]);

            b.switch_to_block(copy);
            let buf_gv = self.module.declare_data_in_func(self.rt().out_buf, b.func);
            let buf = b.ins().symbol_value(types::I64, buf_gv);
            let dest = b.ins().iadd(buf, cur);
            let config = self.module.target_config();
            b.call_memcpy(config, dest, ptr, len);
            let new_len = b.ins().iadd(cur, len);
            b.ins().store(flags, new_len, state, 0);
            b.ins().return_(&[]);
            b.seal_all_blocks();
            b.finalize(fc);
        }
        let out_id = self.rt().out;
        self.finish_fn(out_id, ctx)
    }

    /// `__train_print_f64(x, single)`: the shortest `%.Ng` (N = 1..17) that
    /// reads back as exactly `x` (as an `f32` when `single` is set, so an
    /// `f32` prints with `f32` precision). `0.1` prints as `0.1`. NaN and infinities are
    /// printed directly as `NaN`, `inf` and `-inf`.
    fn define_print_f64(&mut self, ctx: &mut Context, fctx: &mut FunctionBuilderContext) -> Result<(), String> {
        let fc = self.module.isa().frontend_config();
        // Formats "%.1g".."%.17g", NUL-terminated, in 6-byte entries.
        let mut table = Vec::new();
        for p in 1..=17 {
            let mut f = format!("%.{p}g").into_bytes();
            f.resize(6, 0);
            table.extend(f);
        }
        let table_id = self
            .module
            .declare_data("__train_float_formats", Linkage::Local, false, false)
            .map_err(|e| e.to_string())?;
        let mut desc = DataDescription::new();
        desc.define(table.into_boxed_slice());
        self.module.define_data(table_id, &desc).map_err(|e| e.to_string())?;
        let nan = self.string("NaN")?;
        let inf = self.string("inf")?;
        let neg_inf = self.string("-inf")?;
        ctx.func.signature = self.sig(&[types::F64, types::I8], &[]);
        {
            let mut b = FunctionBuilder::new(&mut ctx.func, fctx);
            let entry = b.create_block();
            b.append_block_params_for_function_params(entry);
            b.switch_to_block(entry);
            let x = b.block_params(entry)[0];
            let single = b.block_params(entry)[1];
            let print_str = self.module.declare_func_in_func(self.rt().print_str, b.func);
            // Special values.
            for (cond, data) in [(0, nan), (1, inf), (2, neg_inf)] {
                let hit = match cond {
                    0 => b.ins().fcmp(FloatCC::Unordered, x, x),
                    1 => {
                        let i = b.ins().f64const(f64::INFINITY);
                        b.ins().fcmp(FloatCC::Equal, x, i)
                    }
                    _ => {
                        let i = b.ins().f64const(f64::NEG_INFINITY);
                        b.ins().fcmp(FloatCC::Equal, x, i)
                    }
                };
                let special = b.create_block();
                let next = b.create_block();
                b.ins().brif(hit, special, &[], next, &[]);
                b.switch_to_block(special);
                let gv = self.module.declare_data_in_func(data, b.func);
                let s = b.ins().symbol_value(types::I64, gv);
                b.ins().call(print_str, &[s]);
                b.ins().return_(&[]);
                b.switch_to_block(next);
            }
            let buf = b.create_sized_stack_slot(StackSlotData::new(StackSlotKind::ExplicitSlot, 40, 3));
            let args = b.create_sized_stack_slot(StackSlotData::new(StackSlotKind::ExplicitSlot, 8, 3));
            let buf_p = b.ins().stack_addr(types::I64, buf, 0);
            let tgv = self.module.declare_data_in_func(table_id, b.func);
            let table_p = b.ins().symbol_value(types::I64, tgv);
            let format = self.module.declare_func_in_func(self.rt().format_f64, b.func);
            let strtod = self.module.declare_func_in_func(self.rt().strtod, b.func);
            let head = b.create_block();
            let done = b.create_block();
            b.append_block_param(head, types::I64); // precision index 0..=16
            b.append_block_param(done, types::I64); // length
            let zero = b.ins().iconst(types::I64, 0);
            b.ins().jump(head, &[zero.into()]);
            b.switch_to_block(head);
            let i = b.block_params(head)[0];
            let off = b.ins().imul_imm_s(i, 6);
            let fmt = b.ins().iadd(table_p, off);
            let n = b.ins().iconst(types::I64, 40);
            let len = if self.windows {
                // __stdio_common_vsprintf(options, buf, count, format, locale, va_list):
                // option 2 is standard `snprintf` behaviour; the va_list is a
                // pointer to the 8-byte argument slots.
                b.ins().stack_store(types::I64, x, args, 0);
                let opts = b.ins().iconst(types::I64, 2);
                let null = b.ins().iconst(types::I64, 0);
                let ap = b.ins().stack_addr(types::I64, args, 0);
                let call = b.ins().call(format, &[opts, buf_p, n, fmt, null, ap]);
                b.inst_results(call)[0]
            } else {
                let call = b.ins().call(format, &[buf_p, n, fmt, x]);
                b.inst_results(call)[0]
            };
            let len = b.ins().uextend(types::I64, len);
            let null = b.ins().iconst(types::I64, 0);
            let call = b.ins().call(strtod, &[buf_p, null]);
            let back = b.inst_results(call)[0];
            let same64 = b.ins().fcmp(FloatCC::Equal, back, x);
            let back32 = b.ins().fdemote(types::F32, back);
            let x32 = b.ins().fdemote(types::F32, x);
            let same32 = b.ins().fcmp(FloatCC::Equal, back32, x32);
            let same = b.ins().select(single, same32, same64);
            let last = b.ins().icmp_imm_s(IntCC::Equal, i, 16);
            let stop = b.ins().bor(same, last);
            let next_i = b.ins().iadd_imm_s(i, 1);
            b.ins().brif(stop, done, &[len.into()], head, &[next_i.into()]);
            b.switch_to_block(done);
            let len = b.block_params(done)[0];
            self.emit_write(&mut b, 1, buf_p, len);
            b.ins().return_(&[]);
            b.seal_all_blocks();
            b.finalize(fc);
        }
        let id = self.rt().print_f64;
        self.finish_fn(id, ctx)
    }

    fn define_fn(&mut self, key: &str, f: &FnDecl) -> Result<(), String> {
        let fc = self.module.isa().frontend_config();
        let id = self.fns[key];
        let sig_t = &self.info.fns[key];
        let (params, rets) = self.user_sig_types(key);
        let writeback = match sig_t.receiver {
            Some((Receiver::RefMut, _)) => Some(self.info.param_locals[key][0]),
            _ => None,
        };
        let ret_ty = sig_t.ret;
        let mut ctx = self.module.make_context();
        ctx.func.signature = self.sig(&params, &rets);
        let mut fctx = FunctionBuilderContext::new();
        {
            let mut b = FunctionBuilder::new(&mut ctx.func, &mut fctx);
            let entry = b.create_block();
            b.append_block_params_for_function_params(entry);
            b.switch_to_block(entry);
            let mut fg = FnGen {
                g: self,
                vars: HashMap::new(),
                loops: Vec::new(),
                ret_ty,
                writeback,
                is_main: false,
                calls: HashMap::new(),
                slots: HashMap::new(),
                scratch: HashMap::new(),
                tir_types: Vec::new(),
            };
            let mut args = b.block_params(entry).to_vec().into_iter();
            for local in fg.g.info.param_locals[key].clone() {
                let n = fg.leaves(fg.info().local_types[local.0 as usize]).len();
                let vals: Vals = args.by_ref().take(n).collect();
                fg.write_local(&mut b, local, 0, &vals);
            }
            let v = fg.expr_block(&mut b, &f.body, ret_ty)?;
            fg.emit_return(&mut b, v);
            b.seal_all_blocks();
            b.finalize(fc);
        }
        self.finish_user_fn(id, &mut ctx, key)
    }

    fn define_main(&mut self, body: &train_ast::Block) -> Result<(), String> {
        let fc = self.module.isa().frontend_config();
        let sig = self.sig(&[], &[types::I32]);
        let id = self.module.declare_function("main", Linkage::Export, &sig).map_err(|e| e.to_string())?;
        let mut ctx = self.module.make_context();
        ctx.func.signature = sig;
        let mut fctx = FunctionBuilderContext::new();
        {
            let mut b = FunctionBuilder::new(&mut ctx.func, &mut fctx);
            let entry = b.create_block();
            b.switch_to_block(entry);
            let mut fg = FnGen {
                g: self,
                vars: HashMap::new(),
                loops: Vec::new(),
                ret_ty: Ty::Unit,
                writeback: None,
                is_main: true,
                calls: HashMap::new(),
                slots: HashMap::new(),
                scratch: HashMap::new(),
                tir_types: Vec::new(),
            };
            fg.g.binary_streams(&mut b)?;
            fg.block(&mut b, body)?;
            fg.emit_return(&mut b, Vec::new());
            b.seal_all_blocks();
            b.finalize(fc);
        }
        self.finish_user_fn(id, &mut ctx, "depart")
    }
}

type Vals = Vec<Value>;
type R<T> = Result<T, String>;

struct FnGen<'g, 'a> {
    g: &'g mut Gen<'a>,
    vars: HashMap<LocalId, Vec<Variable>>,
    /// (continue target, break target) for each enclosing loop.
    loops: Vec<(Block, Block)>,
    ret_ty: Ty,
    /// For `&mut self` methods: the `self` local, returned after the result.
    writeback: Option<LocalId>,
    /// `main` returns exit status 0 rather than a Train value.
    is_main: bool,
    calls: HashMap<FuncId, FuncRef>,
    /// Stack slots of memory-backed locals (see the module docs).
    slots: HashMap<LocalId, StackSlot>,
    /// Scratch slots by size in cells, for values handed to one runtime call
    /// and dead after it. Reusing them keeps recursive frames small.
    scratch: HashMap<usize, StackSlot>,
    /// TIR backend: local types by TIR local index (empty for the AST backend,
    /// which uses the checker's locals).
    tir_types: Vec<Ty>,
}

impl FnGen<'_, '_> {
    fn info(&self) -> &TypeInfo {
        self.g.info
    }

    fn leaves(&self, ty: Ty) -> Vec<Type> {
        leaves(self.g.info, ty)
    }

    fn vars(&mut self, b: &mut FunctionBuilder, local: LocalId) -> Vec<Variable> {
        if let Some(v) = self.vars.get(&local) {
            return v.clone();
        }
        let tys = self.leaves(self.local_ty(local));
        let v: Vec<Variable> = tys.into_iter().map(|t| b.declare_var(t)).collect();
        self.vars.insert(local, v.clone());
        v
    }

    fn local_ty(&self, local: LocalId) -> Ty {
        if self.tir_types.is_empty() {
            self.info().local_types[local.0 as usize]
        } else {
            self.tir_types[local.0 as usize]
        }
    }

    /// Is this local kept in a stack slot rather than SSA variables?
    fn in_memory(&self, local: LocalId) -> bool {
        self.info().contains_array(self.local_ty(local))
    }

    fn slot(&mut self, b: &mut FunctionBuilder, local: LocalId) -> StackSlot {
        if let Some(&s) = self.slots.get(&local) {
            return s;
        }
        let n = self.leaves(self.local_ty(local)).len();
        let s = Self::new_slot(b, n);
        self.slots.insert(local, s);
        s
    }

    fn new_slot(b: &mut FunctionBuilder, leaves: usize) -> StackSlot {
        let size = (leaves.max(1) as u32) * CELL as u32;
        b.create_sized_stack_slot(StackSlotData::new(StackSlotKind::ExplicitSlot, size, 3))
    }

    /// Address of leaf `offset` (+ `dynamic` leaves) in a stack slot.
    fn cell_addr(b: &mut FunctionBuilder, slot: StackSlot, offset: usize, dynamic: Option<Value>) -> Value {
        let base = b.ins().stack_addr(types::I64, slot, 0);
        let base = match dynamic {
            Some(d) => {
                let bytes = b.ins().imul_imm_s(d, CELL);
                b.ins().iadd(base, bytes)
            }
            None => base,
        };
        b.ins().iadd_imm_s(base, offset as i64 * CELL)
    }

    fn load_cells(b: &mut FunctionBuilder, addr: Value, tys: &[Type]) -> Vals {
        tys.iter()
            .enumerate()
            .map(|(i, &t)| b.ins().load(t, MemFlagsData::trusted(), addr, i as i32 * CELL as i32))
            .collect()
    }

    fn store_cells(b: &mut FunctionBuilder, addr: Value, vals: &[Value]) {
        for (i, &v) in vals.iter().enumerate() {
            b.ins().store(MemFlagsData::trusted(), v, addr, i as i32 * CELL as i32);
        }
    }

    fn read_place(&mut self, b: &mut FunctionBuilder, p: &Place) -> Vals {
        if let Some((addr, t, _)) = p.heap {
            let ptr = Self::heap_addr(b, addr, p);
            return Self::load_cells(b, ptr, &self.leaves(t)[p.offset..p.offset + p.count]);
        }
        let tys = self.leaves(self.local_ty(p.local))[p.offset..p.offset + p.count].to_vec();
        if self.in_memory(p.local) {
            // The dynamic part only selects among equal-typed array elements,
            // so the leaf types at the static offset are the right ones.
            let slot = self.slot(b, p.local);
            let addr = Self::cell_addr(b, slot, p.offset, p.dynamic);
            Self::load_cells(b, addr, &tys)
        } else {
            let vars = self.vars(b, p.local);
            vars[p.offset..p.offset + p.count].iter().map(|&v| b.use_var(v)).collect()
        }
    }

    fn heap_addr(b: &mut FunctionBuilder, addr: Value, p: &Place) -> Value {
        let ptr = b.ins().iadd_imm_s(addr, p.offset as i64 * 8);
        if let Some(d) = p.dynamic {
            let shift = b.ins().imul_imm_s(d, 8);
            b.ins().iadd(ptr, shift)
        } else {
            ptr
        }
    }
    fn write_place(&mut self, b: &mut FunctionBuilder, p: &Place, vals: &[Value]) {
        if let Some((addr, _, _)) = p.heap {
            let ptr = Self::heap_addr(b, addr, p);
            Self::store_cells(b, ptr, vals);
            return;
        }
        if self.in_memory(p.local) {
            let slot = self.slot(b, p.local);
            let addr = Self::cell_addr(b, slot, p.offset, p.dynamic);
            Self::store_cells(b, addr, vals);
        } else {
            if self.g.debug.is_some() && vals.len() == 1 && p.offset == 0 && scalar_ty(self.local_ty(p.local)).is_some()
            {
                b.set_val_label(vals[0], cranelift_codegen::ir::ValueLabel::from_u32(p.local.0));
            }
            let vars = self.vars(b, p.local);
            for (v, &x) in vars[p.offset..].iter().zip(vals) {
                b.def_var(*v, x);
            }
        }
    }

    fn whole(&self, local: LocalId) -> Place {
        Place { heap: None, local, offset: 0, dynamic: None, count: self.leaves(self.local_ty(local)).len() }
    }

    fn read_local(&mut self, b: &mut FunctionBuilder, local: LocalId) -> Vals {
        let p = self.whole(local);
        self.read_place(b, &p)
    }

    fn write_local(&mut self, b: &mut FunctionBuilder, local: LocalId, offset: usize, vals: &[Value]) {
        let p = Place { heap: None, local, offset, dynamic: None, count: vals.len() };
        self.write_place(b, &p, vals);
    }

    /// Evaluate an array index, panic unless it is below `len`, and return it
    /// as an `i64`.
    fn checked_index(&mut self, b: &mut FunctionBuilder, index: &Expr, len: u64) -> R<Value> {
        let it = self.info().ty(index);
        let v = self.scalar(b, index, it)?;
        let w = match (b.func.dfg.value_type(v), it.is_signed()) {
            (types::I64, _) => v,
            (_, true) => b.ins().sextend(types::I64, v),
            (_, false) => b.ins().uextend(types::I64, v),
        };
        // A negative signed index wraps to a huge unsigned value and fails too.
        let out = b.ins().icmp_imm_u(IntCC::UnsignedGreaterThanOrEqual, w, len as i64);
        self.panic_if(b, out, &format!("index out of bounds: the length is {len}"))?;
        Ok(w)
    }

    /// Copy an aggregate value into a fresh stack slot so it can be indexed.
    fn spill(&mut self, b: &mut FunctionBuilder, vals: &[Value]) -> StackSlot {
        let slot = Self::new_slot(b, vals.len());
        let addr = Self::cell_addr(b, slot, 0, None);
        Self::store_cells(b, addr, vals);
        slot
    }

    fn func_ref(&mut self, b: &mut FunctionBuilder, id: FuncId) -> FuncRef {
        *self.calls.entry(id).or_insert_with(|| self.g.module.declare_func_in_func(id, b.func))
    }

    fn str_ptr(&mut self, b: &mut FunctionBuilder, s: &str) -> R<Value> {
        let data = self.g.string(s)?;
        let gv = self.g.module.declare_data_in_func(data, b.func);
        Ok(b.ins().symbol_value(types::I64, gv))
    }

    /// Zero constants for every leaf of `ty`: placeholder values in code that
    /// can never run (after a diverging expression).
    fn dummy(&mut self, b: &mut FunctionBuilder, ty: Ty) -> Vals {
        self.leaves(ty).into_iter().map(|t| Self::zero(b, t)).collect()
    }

    fn zero(b: &mut FunctionBuilder, t: Type) -> Value {
        match t {
            types::F32 => b.ins().f32const(0.0),
            types::F64 => b.ins().f64const(0.0),
            _ => b.ins().iconst(t, 0),
        }
    }

    /// After a terminator, continue emitting into a fresh unreachable block
    /// so that any (dead) code that follows still has somewhere to go.
    fn start_dead_block(&mut self, b: &mut FunctionBuilder) {
        let dead = b.create_block();
        b.switch_to_block(dead);
    }

    fn emit_return(&mut self, b: &mut FunctionBuilder, mut vals: Vals) {
        if self.is_main {
            self.g.emit_flush(b);
            let zero = b.ins().iconst(types::I32, 0);
            b.ins().return_(&[zero]);
            return;
        }
        let ret_ty = self.ret_ty;
        if vals.len() != self.leaves(ret_ty).len() {
            vals = self.dummy(b, ret_ty); // dead code: the checker guarantees a value
        }
        if let Some(local) = self.writeback {
            vals.extend(self.read_local(b, local));
        }
        b.ins().return_(&vals);
    }

    fn panic(&mut self, b: &mut FunctionBuilder, msg: &str) -> R<()> {
        // A complete diagnostic in one write avoids mixing its pieces with
        // another worker's panic before immediate process termination.
        let p = self.str_ptr(b, &format!("train: panic: {msg}\n"))?;
        let f = self.func_ref(b, self.g.rt().panic);
        b.ins().call(f, &[p]);
        b.ins().trap(cranelift_codegen::ir::TrapCode::unwrap_user(1));
        Ok(())
    }

    /// Branch to a panic if `cond` is non-zero; continue otherwise.
    fn panic_if(&mut self, b: &mut FunctionBuilder, cond: Value, msg: &str) -> R<()> {
        let fail = b.create_block();
        let ok = b.create_block();
        b.ins().brif(cond, fail, &[], ok, &[]);
        b.switch_to_block(fail);
        b.set_cold_block(fail);
        self.panic(b, msg)?;
        b.switch_to_block(ok);
        Ok(())
    }

    fn block(&mut self, b: &mut FunctionBuilder, blk: &train_ast::Block) -> R<Vals> {
        for s in &blk.stmts {
            match s {
                Stmt::Let { init, .. } => {
                    let local = self.info().let_locals[&init.id];
                    let ty = self.info().local_types[local.0 as usize];
                    let v = self.expr_as(b, init, ty)?;
                    self.write_local(b, local, 0, &v);
                }
                Stmt::Expr(e) => {
                    self.expr(b, e)?;
                }
            }
        }
        match &blk.tail {
            Some(t) => self.expr(b, t),
            None => Ok(Vec::new()),
        }
    }

    fn expr_block(&mut self, b: &mut FunctionBuilder, blk: &train_ast::Block, want: Ty) -> R<Vals> {
        let v = self.block(b, blk)?;
        Ok(if v.len() == self.leaves(want).len() { v } else { self.dummy(b, want) })
    }

    /// Evaluate `e` and make sure the result has the leaves of `want`
    /// (substituting placeholders when `e` diverges).
    fn expr_as(&mut self, b: &mut FunctionBuilder, e: &Expr, want: Ty) -> R<Vals> {
        let v = self.expr(b, e)?;
        Ok(if v.len() == self.leaves(want).len() { v } else { self.dummy(b, want) })
    }

    fn scalar(&mut self, b: &mut FunctionBuilder, e: &Expr, want: Ty) -> R<Value> {
        Ok(self.expr_as(b, e, want)?[0])
    }

    fn args(&mut self, b: &mut FunctionBuilder, args: &[Expr], params: &[Ty]) -> R<Vals> {
        let mut vals = Vec::new();
        for (a, &t) in args.iter().zip(params) {
            vals.extend(self.expr_as(b, a, t)?);
        }
        Ok(vals)
    }

    /// The storage a place expression (`x`, `x.f`, `x[i]`, ...) denotes, or
    /// `None` if `e` is not rooted at a local. Emits code for (and
    /// bounds-checks) any index expressions; nothing is emitted for `None`.
    fn place(&mut self, b: &mut FunctionBuilder, e: &Expr) -> R<Option<Place>> {
        Ok(match &e.kind {
            ExprKind::Ident(_) => self.info().ident_locals.get(&e.id).map(|&local| self.whole(local)),
            ExprKind::Field { base, .. } => {
                let Ty::Struct(sid) = self.info().ty(base) else { return Ok(None) };
                let Some(&fi) = self.info().field_index.get(&e.id) else { return Ok(None) };
                let Some(p) = self.place(b, base)? else { return Ok(None) };
                let (o, n) = field_range(self.info(), sid, fi);
                Some(Place { offset: p.offset + o, count: n, ..p })
            }
            ExprKind::Index { base, index } => {
                let Some((elem, len)) = self.info().array(self.info().ty(base)) else { return Ok(None) };
                if !self.is_place(base) {
                    return Ok(None);
                }
                let p = self.place(b, base)?.unwrap();
                let i = self.checked_index(b, index, len)?;
                let n = self.leaves(elem).len();
                let shift = b.ins().imul_imm_s(i, n as i64);
                let dynamic = match p.dynamic {
                    Some(d) => b.ins().iadd(d, shift),
                    None => shift,
                };
                Some(Place { dynamic: Some(dynamic), count: n, ..p })
            }
            _ => None,
        })
    }

    /// Would [`Self::place`] return a place for `e`? (Emits nothing.)
    fn is_place(&self, e: &Expr) -> bool {
        match &e.kind {
            ExprKind::Ident(_) => self.info().ident_locals.contains_key(&e.id),
            ExprKind::Field { base, .. } => {
                matches!(self.info().ty(base), Ty::Struct(_))
                    && self.info().field_index.contains_key(&e.id)
                    && self.is_place(base)
            }
            ExprKind::Index { base, .. } => self.info().array(self.info().ty(base)).is_some() && self.is_place(base),
            _ => false,
        }
    }

    fn call_fn(&mut self, b: &mut FunctionBuilder, key: &str, args: &[Value]) -> Vals {
        let id = self.g.fns[key];
        let f = self.func_ref(b, id);
        let call = b.ins().call(f, args);
        b.inst_results(call).to_vec()
    }

    fn construct_variant(&mut self, b: &mut FunctionBuilder, enum_id: u32, index: u32, payload: Vals) -> Vals {
        let mut v = vec![b.ins().iconst(types::I32, index as i64)];
        for x in payload {
            let t = b.func.dfg.value_type(x);
            v.push(match t {
                types::I64 => x,
                types::F64 => b.ins().bitcast(types::I64, MemFlagsData::new(), x),
                types::F32 => {
                    let bits = b.ins().bitcast(types::I32, MemFlagsData::new(), x);
                    b.ins().uextend(types::I64, bits)
                }
                _ => b.ins().uextend(types::I64, x),
            });
        }
        let slots = payload_slots(self.info(), enum_id);
        while v.len() < slots + 1 {
            v.push(b.ins().iconst(types::I64, 0));
        }
        v
    }

    /// Payload leaves of field `field` of variant `index`, narrowed back to
    /// their own types.
    fn variant_field(&mut self, b: &mut FunctionBuilder, enum_id: u32, index: u32, field: usize, sv: &[Value]) -> Vals {
        let fields = self.info().enums[enum_id as usize].variants[index as usize].1.clone();
        let offset: usize = fields[..field].iter().map(|&t| self.leaves(t).len()).sum();
        let tys = self.leaves(fields[field]);
        tys.iter()
            .enumerate()
            .map(|(i, &t)| {
                let slot = sv[1 + offset + i];
                match t {
                    types::I64 => slot,
                    types::F64 => b.ins().bitcast(types::F64, MemFlagsData::new(), slot),
                    types::F32 => {
                        let bits = b.ins().ireduce(types::I32, slot);
                        b.ins().bitcast(types::F32, MemFlagsData::new(), bits)
                    }
                    _ => b.ins().ireduce(t, slot),
                }
            })
            .collect()
    }

    fn expr(&mut self, b: &mut FunctionBuilder, e: &Expr) -> R<Vals> {
        let Some(loc) = self.g.srcloc(e.span) else { return self.expr_code(b, e) };
        // Instructions emitted for `e` (but not its subexpressions) get its location.
        let outer = b.srcloc();
        b.set_srcloc(loc);
        let r = self.expr_code(b, e);
        b.set_srcloc(outer);
        r
    }

    fn expr_code(&mut self, b: &mut FunctionBuilder, e: &Expr) -> R<Vals> {
        let ty = self.info().ty(e);
        Ok(match &e.kind {
            ExprKind::Closure { .. } => return Err("internal error: closures require the TIR backend".into()),
            ExprKind::Error => return Err("internal error: code generation reached an error node".into()),
            ExprKind::Int(v) => vec![b.ins().iconst(scalar_ty(ty).unwrap(), *v as u64 as i64)],
            ExprKind::Bool(v) => vec![b.ins().iconst(types::I8, *v as i64)],
            ExprKind::Char(v) => vec![b.ins().iconst(types::I32, *v as i64)],
            ExprKind::Float(v) => vec![if ty == Ty::F32 { b.ins().f32const(*v as f32) } else { b.ins().f64const(*v) }],
            ExprKind::Str(parts) => {
                let text: String = parts
                    .iter()
                    .map(|p| match p {
                        StrPart::Lit(s) => s.as_str(),
                        StrPart::Expr(_) => "",
                    })
                    .collect();
                vec![self.str_ptr(b, &text)?]
            }
            ExprKind::Ident(_) => {
                let local = self.info().ident_locals[&e.id];
                self.read_local(b, local)
            }
            ExprKind::Unary(UnOp::Neg, inner) => {
                if let ExprKind::Int(v) = inner.kind {
                    let t = scalar_ty(ty).unwrap();
                    return Ok(vec![b.ins().iconst(t, (v as i128).wrapping_neg() as i64)]);
                }
                let x = self.scalar(b, inner, ty)?;
                if ty.is_float() {
                    return Ok(vec![b.ins().fneg(x)]);
                }
                let xt = b.func.dfg.value_type(x);
                let zero = b.ins().iconst(xt, 0);
                let (r, of) = b.ins().ssub_overflow(zero, x);
                self.panic_if(b, of, "attempt to negate with overflow")?;
                vec![r]
            }
            ExprKind::Unary(UnOp::Not, inner) => {
                let x = self.scalar(b, inner, Ty::Bool)?;
                vec![b.ins().bxor_imm_u(x, 1)]
            }
            ExprKind::Binary(op, l, r) => self.binary(b, *op, l, r)?,
            ExprKind::Assign { op, target, value } => {
                // The value is evaluated before the target's index expressions.
                let tty = self.info().ty(target);
                let v = self.expr_as(b, value, tty)?;
                let p = self.place(b, target)?.ok_or("internal error: invalid assignment target")?;
                let v = match op {
                    Some(op) => {
                        let cur = self.read_place(b, &p)[0];
                        vec![self.arith(b, *op, tty, cur, v[0])?]
                    }
                    None => v,
                };
                self.write_place(b, &p, &v);
                Vec::new()
            }
            ExprKind::Call { callee, args, .. } => {
                if let Some(builtin) = Builtin::from_name(callee).filter(|_| !self.info().resolved.contains_key(&e.id))
                {
                    self.builtin(b, builtin, &args[0], e)?;
                    return Ok(Vec::new());
                }
                let Some(Resolved::Fn(key)) = self.info().resolved.get(&e.id).cloned() else {
                    return Err("internal error: unresolved call".into());
                };
                let params = self.info().fns[&key].params.clone();
                let vals = self.args(b, args, &params)?;
                self.call_fn(b, &key, &vals)
            }
            ExprKind::MethodCall { receiver, args, .. } => {
                match self.info().resolved.get(&e.id).cloned().ok_or("internal error: unresolved method call")? {
                    Resolved::Builtin(_) => return Err("collection operations require TIR".into()),
                    Resolved::Raw(_) => return Err("raw storage primitives require TIR".into()),
                    Resolved::Variant { enum_id, index } => {
                        let fields = self.info().enums[enum_id as usize].variants[index as usize].1.clone();
                        let payload = self.args(b, args, &fields)?;
                        self.construct_variant(b, enum_id, index, payload)
                    }
                    Resolved::Fn(key) => {
                        let params = self.info().fns[&key].params.clone();
                        let vals = self.args(b, args, &params)?;
                        self.call_fn(b, &key, &vals)
                    }
                    Resolved::Method(key, recv) => {
                        let sig = self.info().fns[&key].clone();
                        let self_ty = sig.receiver.unwrap().1;
                        // A `&mut self` receiver is located once (evaluating any
                        // index), read, and written back after the call.
                        let place = if recv == Receiver::RefMut {
                            Some(self.place(b, receiver)?.ok_or("internal error: `&mut self` on a temporary")?)
                        } else {
                            None
                        };
                        let mut vals = match &place {
                            Some(p) => self.read_place(b, p),
                            None => self.expr_as(b, receiver, self_ty)?,
                        };
                        vals.extend(self.args(b, args, &sig.params)?);
                        let mut results = self.call_fn(b, &key, &vals);
                        if let Some(p) = place {
                            let n = self.leaves(sig.ret).len();
                            let updated = results.split_off(n);
                            self.write_place(b, &p, &updated);
                        }
                        results
                    }
                    Resolved::ArrayLen(len) => {
                        let rt = self.info().ty(receiver);
                        self.expr_as(b, receiver, rt)?;
                        vec![b.ins().iconst(types::I64, len as i64)]
                    }
                }
            }
            ExprKind::Field { base, .. } => {
                if let Some(Resolved::Variant { enum_id, index }) = self.info().resolved.get(&e.id).cloned() {
                    return Ok(self.construct_variant(b, enum_id, index, Vec::new()));
                }
                if self.is_place(e) {
                    // Load only the field, not the whole variable.
                    let p = self.place(b, e)?.unwrap();
                    return Ok(self.read_place(b, &p));
                }
                let bt = self.info().ty(base);
                let Ty::Struct(sid) = bt else { return Err("internal error: field of a non-struct".into()) };
                let v = self.expr_as(b, base, bt)?;
                let (o, n) = field_range(self.info(), sid, self.info().field_index[&e.id]);
                v[o..o + n].to_vec()
            }
            ExprKind::StructLit { fields, .. } => {
                let Ty::Struct(sid) = ty else { return Err("internal error: struct literal type".into()) };
                let defs = self.info().structs[sid as usize].fields.clone();
                // Evaluate in source order, then lay out in declaration order.
                let mut by_index: Vec<Option<Vals>> = vec![None; defs.len()];
                for f in fields {
                    let i = defs.iter().position(|d| d.0 == f.name).unwrap();
                    by_index[i] = Some(self.expr_as(b, &f.value, defs[i].1)?);
                }
                by_index.into_iter().flat_map(|v| v.unwrap()).collect()
            }
            ExprKind::Match { scrutinee, arms } => self.match_expr(b, scrutinee, arms, ty)?,
            ExprKind::If { cond, then, else_ } => {
                let c = self.scalar(b, cond, Ty::Bool)?;
                let then_b = b.create_block();
                let else_b = b.create_block();
                let merge = b.create_block();
                let rt = self.leaves(ty);
                for &t in &rt {
                    b.append_block_param(merge, t);
                }
                b.ins().brif(c, then_b, &[], else_b, &[]);
                b.switch_to_block(then_b);
                let tv = self.expr_block(b, then, ty)?;
                self.jump(b, merge, &tv);
                b.switch_to_block(else_b);
                let ev = match else_ {
                    Some(e) => self.expr_as(b, e, ty)?,
                    None => Vec::new(),
                };
                self.jump(b, merge, &ev);
                b.switch_to_block(merge);
                b.block_params(merge).to_vec()
            }
            ExprKind::While { cond, body } => {
                let head = b.create_block();
                let body_b = b.create_block();
                let exit = b.create_block();
                b.ins().jump(head, &[]);
                b.switch_to_block(head);
                let c = self.scalar(b, cond, Ty::Bool)?;
                b.ins().brif(c, body_b, &[], exit, &[]);
                b.switch_to_block(body_b);
                self.loops.push((head, exit));
                self.block(b, body)?;
                self.loops.pop();
                b.ins().jump(head, &[]);
                b.switch_to_block(exit);
                Vec::new()
            }
            ExprKind::Loop { body } => {
                let head = b.create_block();
                let exit = b.create_block();
                b.ins().jump(head, &[]);
                b.switch_to_block(head);
                self.loops.push((head, exit));
                self.block(b, body)?;
                self.loops.pop();
                b.ins().jump(head, &[]);
                b.switch_to_block(exit);
                Vec::new()
            }
            ExprKind::Break | ExprKind::Continue => {
                let (head, exit) = *self.loops.last().unwrap();
                let target = if matches!(e.kind, ExprKind::Break) { exit } else { head };
                b.ins().jump(target, &[]);
                self.start_dead_block(b);
                Vec::new()
            }
            ExprKind::Return(value) => {
                let v = match value {
                    Some(v) => {
                        let rt = self.ret_ty;
                        self.expr_as(b, v, rt)?
                    }
                    None => Vec::new(),
                };
                self.emit_return(b, v);
                self.start_dead_block(b);
                Vec::new()
            }
            ExprKind::Block(blk) => self.block(b, blk)?,
            ExprKind::ArrayLit(elems) => {
                let (elem, _) = self.info().array(ty).ok_or("internal error: array literal type")?;
                let mut v = Vec::new();
                for x in elems {
                    v.extend(self.expr_as(b, x, elem)?);
                }
                v
            }
            ExprKind::ArrayRepeat { value, count, .. } => {
                let (elem, _) = self.info().array(ty).ok_or("internal error: array literal type")?;
                // Evaluated once, then copied (values are plain data).
                let v = self.expr_as(b, value, elem)?;
                v.repeat(*count as usize)
            }
            ExprKind::Cast { expr, .. } => {
                let source = self.info().ty(expr);
                let v = self.scalar(b, expr, source)?;
                vec![self.convert(b, v, source, ty)?]
            }
            ExprKind::Index { base, index } => {
                if self.is_place(e) {
                    let p = self.place(b, e)?.unwrap();
                    return Ok(self.read_place(b, &p));
                }
                // Indexing a temporary: spill it so the element can be selected.
                let bt = self.info().ty(base);
                let (elem, len) = self.info().array(bt).ok_or("internal error: index of a non-array")?;
                let v = self.expr_as(b, base, bt)?;
                let slot = self.spill(b, &v);
                let i = self.checked_index(b, index, len)?;
                let tys = self.leaves(elem);
                let shift = b.ins().imul_imm_s(i, tys.len() as i64);
                let addr = Self::cell_addr(b, slot, 0, Some(shift));
                Self::load_cells(b, addr, &tys)
            }
            ExprKind::For { iter, body, .. } => {
                self.for_loop(b, e, iter, body)?;
                Vec::new()
            }
        })
    }

    /// Checked integer conversion for `as`: panics unless the value fits.
    fn convert(&mut self, b: &mut FunctionBuilder, v: Value, from: Ty, to: Ty) -> R<Value> {
        // A `char` converts like the `u32` it is stored as; `u8 as char` always fits.
        let from = if from == Ty::Char { Ty::U32 } else { from };
        if to.is_float() {
            let t = scalar_ty(to).unwrap();
            return Ok(match from {
                Ty::F32 if to == Ty::F64 => b.ins().fpromote(t, v),
                Ty::F64 if to == Ty::F32 => b.ins().fdemote(t, v),
                _ if from.is_float() => v,
                _ if from.is_signed() => b.ins().fcvt_from_sint(t, v),
                _ => b.ins().fcvt_from_uint(t, v),
            });
        }
        if from.is_float() {
            // Truncate toward zero; NaN and values outside the target panic.
            let bits = to.int_bits().unwrap();
            let (lo, hi) = if to.is_signed() {
                (-(2f64.powi(bits as i32 - 1)), 2f64.powi(bits as i32 - 1))
            } else {
                (-1.0, 2f64.powi(bits as i32))
            };
            let x = if from == Ty::F32 { b.ins().fpromote(types::F64, v) } else { v };
            let lo_v = b.ins().f64const(lo);
            let hi_v = b.ins().f64const(hi);
            // Signed: lo <= x < hi. Unsigned: -1 < x < 2^bits. NaN fails both.
            let above = if to.is_signed() {
                b.ins().fcmp(FloatCC::GreaterThanOrEqual, x, lo_v)
            } else {
                b.ins().fcmp(FloatCC::GreaterThan, x, lo_v)
            };
            let below = b.ins().fcmp(FloatCC::LessThan, x, hi_v);
            let ok = b.ins().band(above, below);
            let bad = b.ins().bxor_imm_u(ok, 1);
            self.panic_if(b, bad, &format!("value out of range for `{to}` in `as` conversion"))?;
            let t = scalar_ty(to).unwrap();
            return Ok(if to.is_signed() { b.ins().fcvt_to_sint_sat(t, x) } else { b.ins().fcvt_to_uint_sat(t, x) });
        }
        if to == Ty::Char {
            if from == Ty::U8 {
                return Ok(b.ins().uextend(types::I32, v));
            }
            // A Unicode scalar excludes the surrogate range, even within the BMP.
            let high = b.ins().icmp_imm_u(IntCC::UnsignedGreaterThan, v, 0x10ffff);
            let offset = b.ins().iadd_imm_s(v, -0xd800);
            let surrogate = b.ins().icmp_imm_u(IntCC::UnsignedLessThan, offset, 0x800);
            let invalid = b.ins().bor(high, surrogate);
            self.panic_if(b, invalid, "invalid Unicode scalar in `as` conversion")?;
            return Ok(v);
        }
        let src_signed = from.is_signed();
        let w = match (b.func.dfg.value_type(v), src_signed) {
            (types::I64, _) => v,
            (_, true) => b.ins().sextend(types::I64, v),
            (_, false) => b.ins().uextend(types::I64, v),
        };
        let bits = to.int_bits().unwrap();
        let msg = format!("value out of range for `{to}` in `as` conversion");
        // Range of the target as i128 bounds; check only the sides that can fail.
        let (tmin, tmax): (i128, i128) =
            if to.is_signed() { (-(1i128 << (bits - 1)), (1i128 << (bits - 1)) - 1) } else { (0, (1i128 << bits) - 1) };
        let (smin, smax): (i128, i128) = match from.int_bits() {
            Some(sb) if src_signed => (-(1i128 << (sb - 1)), (1i128 << (sb - 1)) - 1),
            Some(sb) => (0, (1i128 << sb) - 1),
            None => (0, 1), // bool
        };
        if smax > tmax {
            let cc = if src_signed { IntCC::SignedGreaterThan } else { IntCC::UnsignedGreaterThan };
            let over = b.ins().icmp_imm_s(cc, w, tmax as i64);
            self.panic_if(b, over, &msg)?;
        }
        if smin < tmin {
            let under = b.ins().icmp_imm_s(IntCC::SignedLessThan, w, tmin as i64);
            self.panic_if(b, under, &msg)?;
        }
        Ok(if bits < 64 { b.ins().ireduce(scalar_ty(to).unwrap(), w) } else { w })
    }

    fn for_loop(&mut self, b: &mut FunctionBuilder, e: &Expr, iter: &ForIter, body: &train_ast::Block) -> R<()> {
        let var = self.info().bind_locals.get(&e.id).copied();
        // Loop state: the next value (range) or index (array), and the bound.
        let (counter_ty, start, end, inclusive, array) = match iter {
            ForIter::Range { start, end, inclusive } => {
                let t = self.info().ty(start);
                let s = self.scalar(b, start, t)?;
                let n = self.scalar(b, end, t)?;
                (t, s, n, *inclusive, None)
            }
            ForIter::Array(x) => {
                let t = self.info().ty(x);
                let (elem, len) = self.info().array(t).ok_or("internal error: `for` over a non-array")?;
                // The array is evaluated once and iterated as a copy.
                let v = self.expr_as(b, x, t)?;
                let slot = self.spill(b, &v);
                let s = b.ins().iconst(types::I64, 0);
                let n = b.ins().iconst(types::I64, len as i64);
                (Ty::U64, s, n, false, Some((slot, elem)))
            }
        };
        let ct = b.func.dfg.value_type(start);
        let counter = b.declare_var(ct);
        b.def_var(counter, start);
        let head = b.create_block();
        let body_b = b.create_block();
        let step = b.create_block();
        let exit = b.create_block();
        b.ins().jump(head, &[]);
        b.switch_to_block(head);
        let cur = b.use_var(counter);
        let signed = counter_ty.is_signed();
        let cc = match (inclusive, signed) {
            (false, true) => IntCC::SignedLessThan,
            (false, false) => IntCC::UnsignedLessThan,
            (true, true) => IntCC::SignedLessThanOrEqual,
            (true, false) => IntCC::UnsignedLessThanOrEqual,
        };
        let go = b.ins().icmp(cc, cur, end);
        b.ins().brif(go, body_b, &[], exit, &[]);
        b.switch_to_block(body_b);
        if let Some(local) = var {
            let vals = match array {
                Some((slot, elem)) => {
                    let tys = self.leaves(elem);
                    let shift = b.ins().imul_imm_s(cur, tys.len() as i64);
                    let addr = Self::cell_addr(b, slot, 0, Some(shift));
                    Self::load_cells(b, addr, &tys)
                }
                None => vec![cur],
            };
            self.write_local(b, local, 0, &vals);
        }
        self.loops.push((step, exit));
        self.block(b, body)?;
        self.loops.pop();
        b.ins().jump(step, &[]);
        b.switch_to_block(step);
        let cur = b.use_var(counter);
        if inclusive {
            // Stop after the last value instead of computing `end + 1`, which
            // may overflow (`0..=255` over `u8`).
            let last = b.ins().icmp(IntCC::Equal, cur, end);
            let cont = b.create_block();
            b.ins().brif(last, exit, &[], cont, &[]);
            b.switch_to_block(cont);
        }
        // `cur < end` (or `cur < end` before the last inclusive step), so this
        // never overflows.
        let next = b.ins().iadd_imm_s(cur, 1);
        b.def_var(counter, next);
        b.ins().jump(head, &[]);
        b.switch_to_block(exit);
        Ok(())
    }

    fn jump(&mut self, b: &mut FunctionBuilder, target: Block, vals: &[Value]) {
        let args: Vec<_> = vals.iter().map(|&v| v.into()).collect();
        b.ins().jump(target, &args);
    }

    fn match_expr(&mut self, b: &mut FunctionBuilder, scrutinee: &Expr, arms: &[Arm], ty: Ty) -> R<Vals> {
        let st = self.info().ty(scrutinee);
        let sv = self.expr_as(b, scrutinee, st)?;
        let merge = b.create_block();
        for t in self.leaves(ty) {
            b.append_block_param(merge, t);
        }
        for arm in arms {
            let body = b.create_block();
            let next = b.create_block();
            match self.pattern_test(b, &arm.pattern, &sv)? {
                Some(cond) => {
                    b.ins().brif(cond, body, &[], next, &[]);
                }
                None => {
                    b.ins().jump(body, &[]);
                }
            }
            b.switch_to_block(body);
            self.bind_pattern(b, &arm.pattern, &sv);
            let v = self.expr_as(b, &arm.body, ty)?;
            self.jump(b, merge, &v);
            b.switch_to_block(next);
        }
        // The checker proved the arms exhaustive, so no value reaches here.
        b.ins().trap(cranelift_codegen::ir::TrapCode::unwrap_user(3));
        b.switch_to_block(merge);
        Ok(b.block_params(merge).to_vec())
    }

    /// The condition under which `p` matches, or `None` if it always does.
    fn pattern_test(&mut self, b: &mut FunctionBuilder, p: &Pattern, sv: &[Value]) -> R<Option<Value>> {
        Ok(match &p.kind {
            PatKind::Wild => None,
            // A unit-variant name tests the tag; a binding always matches.
            PatKind::Ident(_) => self
                .info()
                .pattern_variants
                .get(&p.id)
                .map(|&(_, index)| b.ins().icmp_imm_s(IntCC::Equal, sv[0], index as i64)),
            PatKind::Int { negative, value } => {
                let v = if *negative { (*value as i128).wrapping_neg() as i64 } else { *value as u64 as i64 };
                Some(b.ins().icmp_imm_s(IntCC::Equal, sv[0], v))
            }
            PatKind::Bool(v) => Some(b.ins().icmp_imm_s(IntCC::Equal, sv[0], *v as i64)),
            PatKind::Char(v) => Some(b.ins().icmp_imm_s(IntCC::Equal, sv[0], *v as i64)),
            PatKind::Variant { args, .. } => {
                let (enum_id, index) = self.info().pattern_variants[&p.id];
                let mut cond = b.ins().icmp_imm_s(IntCC::Equal, sv[0], index as i64);
                for (i, sub) in args.as_deref().unwrap_or(&[]).iter().enumerate() {
                    let fv = self.variant_field(b, enum_id, index, i, sv);
                    if let Some(c) = self.pattern_test(b, sub, &fv)? {
                        cond = b.ins().band(cond, c);
                    }
                }
                Some(cond)
            }
        })
    }

    fn bind_pattern(&mut self, b: &mut FunctionBuilder, p: &Pattern, sv: &[Value]) {
        match &p.kind {
            PatKind::Ident(_) => {
                if let Some(&local) = self.info().bind_locals.get(&p.id) {
                    self.write_local(b, local, 0, sv);
                }
            }
            PatKind::Variant { args: Some(args), .. } => {
                let (enum_id, index) = self.info().pattern_variants[&p.id];
                for (i, sub) in args.iter().enumerate() {
                    let fv = self.variant_field(b, enum_id, index, i, sv);
                    self.bind_pattern(b, sub, &fv);
                }
            }
            _ => {}
        }
    }

    fn binary(&mut self, b: &mut FunctionBuilder, op: BinOp, l: &Expr, r: &Expr) -> R<Vals> {
        if matches!(op, BinOp::And | BinOp::Or) {
            let lv = self.scalar(b, l, Ty::Bool)?;
            let rhs_b = b.create_block();
            let merge = b.create_block();
            b.append_block_param(merge, types::I8);
            if op == BinOp::And {
                b.ins().brif(lv, rhs_b, &[], merge, &[lv.into()]);
            } else {
                b.ins().brif(lv, merge, &[lv.into()], rhs_b, &[]);
            }
            b.switch_to_block(rhs_b);
            let rv = self.scalar(b, r, Ty::Bool)?;
            b.ins().jump(merge, &[rv.into()]);
            b.switch_to_block(merge);
            return Ok(vec![b.block_params(merge)[0]]);
        }
        let operand_ty = self.info().ty(l);
        let operand_ty = if operand_ty == Ty::Never { self.info().ty(r) } else { operand_ty };
        if matches!(operand_ty, Ty::Struct(_) | Ty::Enum(_) | Ty::Array(_)) {
            let lv = self.expr_as(b, l, operand_ty)?;
            let rv = self.expr_as(b, r, operand_ty)?;
            let all = self.same(b, operand_ty, &lv, &rv);
            return Ok(vec![if op == BinOp::Eq { all } else { b.ins().bxor_imm_u(all, 1) }]);
        }
        let lv = self.scalar(b, l, operand_ty)?;
        let rv = self.scalar(b, r, operand_ty)?;
        if op.is_arithmetic() {
            return Ok(vec![self.arith(b, op, operand_ty, lv, rv)?]);
        }
        if operand_ty.is_float() {
            // Ordered comparisons: anything compared with NaN is false, except `!=`.
            let cc = match op {
                BinOp::Eq => FloatCC::Equal,
                BinOp::Ne => FloatCC::NotEqual,
                BinOp::Lt => FloatCC::LessThan,
                BinOp::Le => FloatCC::LessThanOrEqual,
                BinOp::Gt => FloatCC::GreaterThan,
                _ => FloatCC::GreaterThanOrEqual,
            };
            return Ok(vec![b.ins().fcmp(cc, lv, rv)]);
        }
        let signed = operand_ty.is_signed();
        let cc = match op {
            BinOp::Eq => IntCC::Equal,
            BinOp::Ne => IntCC::NotEqual,
            BinOp::Lt if signed => IntCC::SignedLessThan,
            BinOp::Le if signed => IntCC::SignedLessThanOrEqual,
            BinOp::Gt if signed => IntCC::SignedGreaterThan,
            BinOp::Ge if signed => IntCC::SignedGreaterThanOrEqual,
            BinOp::Lt => IntCC::UnsignedLessThan,
            BinOp::Le => IntCC::UnsignedLessThanOrEqual,
            BinOp::Gt => IntCC::UnsignedGreaterThan,
            BinOp::Ge => IntCC::UnsignedGreaterThanOrEqual,
            _ => unreachable!(),
        };
        Ok(vec![b.ins().icmp(cc, lv, rv)])
    }

    /// Checked integer arithmetic: every overflow is a panic.
    fn arith(&mut self, b: &mut FunctionBuilder, op: BinOp, ty: Ty, l: Value, r: Value) -> R<Value> {
        if ty.is_float() {
            // IEEE 754: overflow gives infinity and 0/0 gives NaN; nothing panics.
            return Ok(match op {
                BinOp::Add => b.ins().fadd(l, r),
                BinOp::Sub => b.ins().fsub(l, r),
                BinOp::Mul => b.ins().fmul(l, r),
                _ => b.ins().fdiv(l, r),
            });
        }
        let signed = ty.is_signed();
        let (res, of, what) = match op {
            BinOp::Add if signed => {
                let (v, o) = b.ins().sadd_overflow(l, r);
                (v, Some(o), "add")
            }
            BinOp::Add => {
                let (v, o) = b.ins().uadd_overflow(l, r);
                (v, Some(o), "add")
            }
            BinOp::Sub if signed => {
                let (v, o) = b.ins().ssub_overflow(l, r);
                (v, Some(o), "subtract")
            }
            BinOp::Sub => {
                let (v, o) = b.ins().usub_overflow(l, r);
                (v, Some(o), "subtract")
            }
            BinOp::Mul if signed => {
                let (v, o) = b.ins().smul_overflow(l, r);
                (v, Some(o), "multiply")
            }
            BinOp::Mul => {
                let (v, o) = b.ins().umul_overflow(l, r);
                (v, Some(o), "multiply")
            }
            BinOp::Div | BinOp::Rem => {
                let is_zero = b.ins().icmp_imm_s(IntCC::Equal, r, 0);
                let what =
                    if op == BinOp::Div { "divide by zero" } else { "calculate the remainder with a divisor of zero" };
                self.panic_if(b, is_zero, &format!("attempt to {what}"))?;
                if signed {
                    let bits = ty.int_bits().unwrap();
                    let min = (-(1i128 << (bits - 1))) as i64;
                    let is_min = b.ins().icmp_imm_s(IntCC::Equal, l, min);
                    let is_neg1 = b.ins().icmp_imm_s(IntCC::Equal, r, -1);
                    let both = b.ins().band(is_min, is_neg1);
                    let what = if op == BinOp::Div { "divide" } else { "calculate the remainder" };
                    self.panic_if(b, both, &format!("attempt to {what} with overflow"))?;
                }
                let v = match (op, signed) {
                    (BinOp::Div, true) => b.ins().sdiv(l, r),
                    (BinOp::Div, false) => b.ins().udiv(l, r),
                    (_, true) => b.ins().srem(l, r),
                    (_, false) => b.ins().urem(l, r),
                };
                (v, None, "")
            }
            _ => unreachable!(),
        };
        if let Some(of) = of {
            self.panic_if(b, of, &format!("attempt to {what} with overflow"))?;
        }
        Ok(res)
    }

    fn print_value(&mut self, b: &mut FunctionBuilder, ty: Ty, v: Value) -> R<()> {
        match ty {
            Ty::Bool => {
                let t = self.str_ptr(b, "true")?;
                let f = self.str_ptr(b, "false")?;
                let s = b.ins().select(v, t, f);
                let p = self.func_ref(b, self.g.rt().print_str);
                b.ins().call(p, &[s]);
            }
            Ty::Str | Ty::String => {
                let p = self.func_ref(b, self.g.rt().print_str);
                b.ins().call(p, &[v]);
            }
            Ty::Char => self.print_char(b, v),
            Ty::F32 | Ty::F64 => {
                let w = if ty == Ty::F32 { b.ins().fpromote(types::F64, v) } else { v };
                let single = b.ins().iconst(types::I8, (ty == Ty::F32) as i64);
                let p = self.func_ref(b, self.g.rt().print_f64);
                b.ins().call(p, &[w, single]);
            }
            t if t.is_signed() => {
                let w = if t == Ty::I64 { v } else { b.ins().sextend(types::I64, v) };
                let p = self.func_ref(b, self.g.rt().print_i64);
                b.ins().call(p, &[w]);
            }
            _ => {
                let w = if ty == Ty::U64 { v } else { b.ins().uextend(types::I64, v) };
                let p = self.func_ref(b, self.g.rt().print_u64);
                b.ins().call(p, &[w]);
            }
        }
        Ok(())
    }

    /// Write a `char` as UTF-8 (1 to 4 bytes).
    fn print_char(&mut self, b: &mut FunctionBuilder, c: Value) {
        let slot = Self::new_slot(b, 1);
        let base = b.ins().stack_addr(types::I64, slot, 0);
        let write = b.create_block();
        b.append_block_param(write, types::I64);
        let store = |b: &mut FunctionBuilder, i: i32, v: Value| {
            let byte = b.ins().ireduce(types::I8, v);
            b.ins().store(MemFlagsData::trusted(), byte, base, i);
        };
        // Continuation byte `0x80 | (c >> shift) & 0x3F`.
        let cont = |b: &mut FunctionBuilder, shift: i64| {
            let x = b.ins().ushr_imm_s(c, shift);
            let x = b.ins().band_imm_s(x, 0x3F);
            b.ins().bor_imm_s(x, 0x80)
        };
        let lead = |b: &mut FunctionBuilder, shift: i64, tag: i64| {
            let x = b.ins().ushr_imm_s(c, shift);
            b.ins().bor_imm_s(x, tag)
        };
        let limits = [0x80, 0x800, 0x10000];
        for (n, &limit) in limits.iter().enumerate() {
            let this = b.create_block();
            let next = b.create_block();
            let fits = b.ins().icmp_imm_u(IntCC::UnsignedLessThan, c, limit);
            b.ins().brif(fits, this, &[], next, &[]);
            b.switch_to_block(this);
            match n {
                0 => store(b, 0, c),
                1 => {
                    let l = lead(b, 6, 0xC0);
                    store(b, 0, l);
                    let c0 = cont(b, 0);
                    store(b, 1, c0);
                }
                _ => {
                    let l = lead(b, 12, 0xE0);
                    store(b, 0, l);
                    let c1 = cont(b, 6);
                    store(b, 1, c1);
                    let c0 = cont(b, 0);
                    store(b, 2, c0);
                }
            }
            let len = b.ins().iconst(types::I64, n as i64 + 1);
            b.ins().jump(write, &[len.into()]);
            b.switch_to_block(next);
        }
        let l = lead(b, 18, 0xF0);
        store(b, 0, l);
        for (i, shift) in [(1, 12), (2, 6), (3, 0)] {
            let x = cont(b, shift);
            store(b, i, x);
        }
        let len = b.ins().iconst(types::I64, 4);
        b.ins().jump(write, &[len.into()]);
        b.switch_to_block(write);
        let len = b.block_params(write)[0];
        self.g.emit_write(b, 1, base, len);
    }

    /// Are two aggregates equal, leaf by leaf? Payload slots that a variant
    /// does not use are zero; one that holds a float is compared as a float
    /// when both values are of that variant.
    fn same(&self, b: &mut FunctionBuilder, ty: Ty, l: &[Value], r: &[Value]) -> Value {
        let mut all = b.ins().iconst(types::I8, 1);
        let parts: Vec<Ty> = match ty {
            Ty::Struct(i) => self.info().structs[i as usize].fields.iter().map(|f| f.1).collect(),
            Ty::Array(i) => {
                let (elem, len) = self.info().arrays[i as usize];
                vec![elem; len as usize]
            }
            Ty::Enum(i) => {
                let tag = b.ins().icmp(IntCC::Equal, l[0], r[0]);
                for (v, (_, payload)) in self.info().enums[i as usize].variants.iter().enumerate() {
                    let tys: Vec<Type> = payload.iter().flat_map(|&t| self.leaves(t)).collect();
                    let typed = |b: &mut FunctionBuilder, cells: &[Value]| -> Vec<Value> {
                        tys.iter().zip(&cells[1..]).map(|(&t, &c)| tir_backend::from_cell(b, t, c)).collect()
                    };
                    let (x, y) = (typed(b, l), typed(b, r));
                    let mut at = 0;
                    let mut equal = b.ins().iconst(types::I8, 1);
                    for &t in payload {
                        let end = at + self.leaves(t).len();
                        let part = self.same(b, t, &x[at..end], &y[at..end]);
                        equal = b.ins().band(equal, part);
                        at = end;
                    }
                    let other = b.ins().icmp_imm_u(IntCC::NotEqual, l[0], v as i64);
                    let ok = b.ins().bor(other, equal);
                    all = b.ins().band(all, ok);
                }
                return b.ins().band(all, tag);
            }
            _ => {
                for (&x, &y) in l.iter().zip(r) {
                    let eq = if b.func.dfg.value_type(x).is_float() {
                        b.ins().fcmp(FloatCC::Equal, x, y)
                    } else {
                        b.ins().icmp(IntCC::Equal, x, y)
                    };
                    all = b.ins().band(all, eq);
                }
                return all;
            }
        };
        let mut at = 0;
        for t in parts {
            let end = at + self.leaves(t).len();
            let part = self.same(b, t, &l[at..end], &r[at..end]);
            all = b.ins().band(all, part);
            at = end;
        }
        all
    }

    /// Write `values`; another task's line cannot come between them.
    fn print_line(&mut self, b: &mut FunctionBuilder, values: &[(Ty, Value)]) -> R<()> {
        let tasks = self.info().native.values().any(|n| matches!(n, train_types::Native::Start(_)));
        if tasks {
            self.call_runtime(b, "train_say_begin")?;
        }
        for &(ty, v) in values {
            self.print_value(b, ty, v)?;
        }
        if tasks {
            self.call_runtime(b, "train_say_end")?;
        }
        Ok(())
    }

    /// Call `void name(void)` of the C task runtime.
    fn call_runtime(&mut self, b: &mut FunctionBuilder, name: &str) -> R<()> {
        let sig = self.g.sig(&[], &[]);
        let id = self.g.module.declare_function(name, Linkage::Import, &sig).map_err(|e| e.to_string())?;
        let f = self.func_ref(b, id);
        b.ins().call(f, &[]);
        Ok(())
    }

    fn print_expr(&mut self, b: &mut FunctionBuilder, x: &Expr, line: &mut Vec<(Ty, Value)>) -> R<()> {
        let ty = self.info().ty(x);
        let v = self.expr(b, x)?;
        if let (Some(&v), false) = (v.first(), ty == Ty::Never) {
            line.push((ty, v));
        }
        Ok(())
    }

    fn builtin(&mut self, b: &mut FunctionBuilder, builtin: Builtin, arg: &Expr, call: &Expr) -> R<()> {
        match builtin {
            Builtin::Say => {
                let mut line = Vec::new();
                if let ExprKind::Str(parts) = &arg.kind {
                    for p in parts {
                        match p {
                            StrPart::Lit(s) if s.is_empty() => {}
                            StrPart::Lit(s) => line.push((Ty::Str, self.str_ptr(b, s)?)),
                            StrPart::Expr(x) => self.print_expr(b, x, &mut line)?,
                        }
                    }
                } else {
                    self.print_expr(b, arg, &mut line)?;
                }
                line.push((Ty::Str, self.str_ptr(b, "\n")?));
                self.print_line(b, &line)?;
            }
            Builtin::Assert => {
                let c = self.scalar(b, arg, Ty::Bool)?;
                let failed = b.ins().icmp_imm_s(IntCC::Equal, c, 0);
                let (path, line, col) = (self.g.locate)(call.span);
                let msg = format!("assertion failed at {path}:{line}:{col}");
                self.panic_if(b, failed, &msg)?;
            }
        }
        Ok(())
    }
}
