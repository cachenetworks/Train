//! Native code generation for Train using Cranelift.
//!
//! Lowers a type-checked program to a relocatable object file containing a
//! C-ABI `main`. The few runtime services Train needs (printing integers and
//! strings, panicking) are generated here as Cranelift IR on top of the C
//! library's `write`/`_write` and `exit`, so no separate runtime library has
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
//! Aggregates therefore never live in memory, and functions pass and return
//! them as multiple values.

use std::collections::HashMap;

use cranelift_codegen::ir::condcodes::IntCC;
use cranelift_codegen::ir::{
    types, AbiParam, Block, FuncRef, InstBuilder, MemFlagsData, Signature, StackSlotData, StackSlotKind, Type, Value,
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

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum OptLevel {
    Debug,
    Release,
}

pub struct Options {
    pub opt: OptLevel,
}

/// Turns a span into `path:line:column` for runtime messages.
pub type LocateFn<'a> = &'a dyn Fn(train_diagnostics::Span) -> String;

/// Every function body in the program with its `TypeInfo` key and symbol.
fn user_fns(modules: &[AstModule]) -> Vec<(String, String, &FnDecl)> {
    let mut out = Vec::new();
    for m in modules {
        for item in &m.items {
            match item {
                Item::Fn(f) => out.push((qualified(&m.name, &f.name), format!("train_{}__{}", m.name, f.name), f)),
                Item::Impl(b) => {
                    for f in &b.methods {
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
    out
}

pub fn compile_object(
    modules: &[AstModule],
    info: &TypeInfo,
    opts: &Options,
    locate: LocateFn,
) -> Result<Vec<u8>, String> {
    let isa = host_isa(opts.opt)?;
    let windows = isa.triple().operating_system == target_lexicon::OperatingSystem::Windows;
    let builder = ObjectBuilder::new(isa, "train_program", cranelift_module::default_libcall_names())
        .map_err(|e| e.to_string())?;
    let module = ObjectModule::new(builder);
    let mut g = Gen { module, info, strings: HashMap::new(), rt: None, fns: HashMap::new(), windows, locate };
    g.declare_runtime()?;
    let fns = user_fns(modules);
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
    let product = g.module.finish();
    product.emit().map_err(|e| e.to_string())
}

fn host_isa(opt: OptLevel) -> Result<OwnedTargetIsa, String> {
    let mut flags = settings::builder();
    let level = match opt {
        OptLevel::Debug => "none",
        OptLevel::Release => "speed",
    };
    flags.set("opt_level", level).map_err(|e| e.to_string())?;
    flags.set("is_pic", "true").map_err(|e| e.to_string())?;
    // Flattened aggregates may need more return values than registers.
    flags.set("enable_multi_ret_implicit_sret", "true").map_err(|e| e.to_string())?;
    let isa = cranelift_native::builder().map_err(|e| format!("unsupported host: {e}"))?;
    isa.finish(settings::Flags::new(flags)).map_err(|e| e.to_string())
}

/// Cranelift type of a scalar Train type.
fn scalar_ty(ty: Ty) -> Option<Type> {
    match ty {
        Ty::I8 | Ty::U8 | Ty::Bool => Some(types::I8),
        Ty::I16 | Ty::U16 => Some(types::I16),
        Ty::I32 | Ty::U32 => Some(types::I32),
        Ty::I64 | Ty::U64 | Ty::Str => Some(types::I64),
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

struct Runtime {
    write: FuncId,
    exit: FuncId,
    print_u64: FuncId,
    print_i64: FuncId,
    print_str: FuncId,
    panic: FuncId,
}

struct Gen<'a> {
    module: ObjectModule,
    info: &'a TypeInfo,
    strings: HashMap<String, DataId>,
    rt: Option<Runtime>,
    fns: HashMap<String, FuncId>,
    windows: bool,
    locate: LocateFn<'a>,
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
        let exit = m.declare_function("exit", Linkage::Import, &exit_sig).map_err(e)?;
        let s_u64 = self.sig(&[types::I64], &[]);
        let s_ptr = self.sig(&[ptr], &[]);
        let m = &mut self.module;
        let print_u64 = m.declare_function("__train_print_u64", Linkage::Local, &s_u64).map_err(e)?;
        let print_i64 = m.declare_function("__train_print_i64", Linkage::Local, &s_u64).map_err(e)?;
        let print_str = m.declare_function("__train_print_str", Linkage::Local, &s_ptr).map_err(e)?;
        let panic = m.declare_function("__train_panic", Linkage::Local, &s_ptr).map_err(e)?;
        self.rt = Some(Runtime { write, exit, print_u64, print_i64, print_str, panic });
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

    /// Emit a call to `write(fd, ptr, len)`.
    fn emit_write(&mut self, b: &mut FunctionBuilder, fd: i64, ptr: Value, len: Value) {
        let write = self.module.declare_func_in_func(self.rt().write, b.func);
        let fd = b.ins().iconst(types::I32, fd);
        let len = if self.windows { b.ins().ireduce(types::I32, len) } else { len };
        b.ins().call(write, &[fd, ptr, len]);
    }

    fn define_runtime(&mut self) -> Result<(), String> {
        let fc = self.module.isa().frontend_config();
        let mut ctx = self.module.make_context();
        let mut fctx = FunctionBuilderContext::new();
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
            let prefix = self.string("train: panic: ")?;
            let newline = self.string("\n")?;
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
                    let gv = self.module.declare_data_in_func(prefix, b.func);
                    let p = b.ins().symbol_value(types::I64, gv);
                    emit(self, &mut b, p);
                }
                emit(self, &mut b, s);
                if is_panic {
                    let gv = self.module.declare_data_in_func(newline, b.func);
                    let p = b.ins().symbol_value(types::I64, gv);
                    emit(self, &mut b, p);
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
        Ok(())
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
            };
            let mut args = b.block_params(entry).to_vec().into_iter();
            for local in fg.g.info.param_locals[key].clone() {
                let vars = fg.vars(&mut b, local);
                for v in vars {
                    let a = args.next().unwrap();
                    b.def_var(v, a);
                }
            }
            let v = fg.expr_block(&mut b, &f.body, ret_ty)?;
            fg.emit_return(&mut b, v);
            b.seal_all_blocks();
            b.finalize(fc);
        }
        self.finish_fn(id, &mut ctx)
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
            };
            fg.block(&mut b, body)?;
            fg.emit_return(&mut b, Vec::new());
            b.seal_all_blocks();
            b.finalize(fc);
        }
        self.finish_fn(id, &mut ctx)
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
        let tys = self.leaves(self.info().local_types[local.0 as usize]);
        let v: Vec<Variable> = tys.into_iter().map(|t| b.declare_var(t)).collect();
        self.vars.insert(local, v.clone());
        v
    }

    fn read_local(&mut self, b: &mut FunctionBuilder, local: LocalId) -> Vals {
        self.vars(b, local).into_iter().map(|v| b.use_var(v)).collect()
    }

    fn write_local(&mut self, b: &mut FunctionBuilder, local: LocalId, offset: usize, vals: &[Value]) {
        let vars = self.vars(b, local);
        for (v, &x) in vars[offset..].iter().zip(vals) {
            b.def_var(*v, x);
        }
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
        self.leaves(ty).into_iter().map(|t| b.ins().iconst(t, 0)).collect()
    }

    /// After a terminator, continue emitting into a fresh unreachable block
    /// so that any (dead) code that follows still has somewhere to go.
    fn start_dead_block(&mut self, b: &mut FunctionBuilder) {
        let dead = b.create_block();
        b.switch_to_block(dead);
    }

    fn emit_return(&mut self, b: &mut FunctionBuilder, mut vals: Vals) {
        if self.is_main {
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
        let p = self.str_ptr(b, msg)?;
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

    /// `(local, leaf offset, leaf count)` of a place expression.
    fn place(&self, e: &Expr) -> Option<(LocalId, usize, usize)> {
        match &e.kind {
            ExprKind::Ident(_) => {
                let local = *self.info().ident_locals.get(&e.id)?;
                Some((local, 0, self.leaves(self.info().local_types[local.0 as usize]).len()))
            }
            ExprKind::Field { base, .. } => {
                let (local, offset, _) = self.place(base)?;
                let Ty::Struct(sid) = self.info().ty(base) else { return None };
                let (o, n) = field_range(self.info(), sid, *self.info().field_index.get(&e.id)?);
                Some((local, offset + o, n))
            }
            _ => None,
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
            v.push(if t == types::I64 { x } else { b.ins().uextend(types::I64, x) });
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
                if t == types::I64 {
                    slot
                } else {
                    b.ins().ireduce(t, slot)
                }
            })
            .collect()
    }

    fn expr(&mut self, b: &mut FunctionBuilder, e: &Expr) -> R<Vals> {
        let ty = self.info().ty(e);
        Ok(match &e.kind {
            ExprKind::Error => return Err("internal error: code generation reached an error node".into()),
            ExprKind::Int(v) => vec![b.ins().iconst(scalar_ty(ty).unwrap(), *v as u64 as i64)],
            ExprKind::Bool(v) => vec![b.ins().iconst(types::I8, *v as i64)],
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
                let tty = self.info().ty(target);
                let (local, offset, _) = self.place(target).ok_or("internal error: invalid assignment target")?;
                let v = self.expr_as(b, value, tty)?;
                let v = match op {
                    Some(op) => {
                        let cur = self.expr_as(b, target, tty)?[0];
                        vec![self.arith(b, *op, tty, cur, v[0])?]
                    }
                    None => v,
                };
                self.write_local(b, local, offset, &v);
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
                        let mut vals = self.expr_as(b, receiver, self_ty)?;
                        vals.extend(self.args(b, args, &sig.params)?);
                        let mut results = self.call_fn(b, &key, &vals);
                        if recv == Receiver::RefMut {
                            let n = self.leaves(sig.ret).len();
                            let updated = results.split_off(n);
                            let (local, offset, _) =
                                self.place(receiver).ok_or("internal error: `&mut self` on a temporary")?;
                            self.write_local(b, local, offset, &updated);
                        }
                        results
                    }
                }
            }
            ExprKind::Field { base, .. } => {
                if let Some(Resolved::Variant { enum_id, index }) = self.info().resolved.get(&e.id).cloned() {
                    return Ok(self.construct_variant(b, enum_id, index, Vec::new()));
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
        })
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
        let lv = self.scalar(b, l, operand_ty)?;
        let rv = self.scalar(b, r, operand_ty)?;
        if op.is_arithmetic() {
            return Ok(vec![self.arith(b, op, operand_ty, lv, rv)?]);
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
            Ty::Str => {
                let p = self.func_ref(b, self.g.rt().print_str);
                b.ins().call(p, &[v]);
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

    fn print_expr(&mut self, b: &mut FunctionBuilder, x: &Expr) -> R<()> {
        let ty = self.info().ty(x);
        let v = self.expr(b, x)?;
        if let (Some(&v), false) = (v.first(), ty == Ty::Never) {
            self.print_value(b, ty, v)?;
        }
        Ok(())
    }

    fn builtin(&mut self, b: &mut FunctionBuilder, builtin: Builtin, arg: &Expr, call: &Expr) -> R<()> {
        match builtin {
            Builtin::Say => {
                if let ExprKind::Str(parts) = &arg.kind {
                    for p in parts {
                        match p {
                            StrPart::Lit(s) if s.is_empty() => {}
                            StrPart::Lit(s) => {
                                let ptr = self.str_ptr(b, s)?;
                                self.print_value(b, Ty::Str, ptr)?;
                            }
                            StrPart::Expr(x) => self.print_expr(b, x)?,
                        }
                    }
                } else {
                    self.print_expr(b, arg)?;
                }
                let nl = self.str_ptr(b, "\n")?;
                self.print_value(b, Ty::Str, nl)?;
            }
            Builtin::Assert => {
                let c = self.scalar(b, arg, Ty::Bool)?;
                let failed = b.ins().icmp_imm_s(IntCC::Equal, c, 0);
                let msg = format!("assertion failed at {}", (self.g.locate)(call.span));
                self.panic_if(b, failed, &msg)?;
            }
        }
        Ok(())
    }
}
