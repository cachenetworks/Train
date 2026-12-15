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
use train_types::{qualified, Builtin, LocalId, Ty, TypeInfo};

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
    g.declare_user_fns(modules)?;
    g.define_runtime()?;
    for m in modules {
        for item in &m.items {
            match item {
                Item::Fn(f) => g.define_fn(&qualified(&m.name, &f.name), f)?,
                Item::Depart { body, .. } => g.define_main(body)?,
                Item::Carriage { .. } | Item::Board { .. } => {}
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
    let isa = cranelift_native::builder().map_err(|e| format!("unsupported host: {e}"))?;
    isa.finish(settings::Flags::new(flags)).map_err(|e| e.to_string())
}

/// Lowered representation of a Train type, or `None` for `()` / `!`.
fn clif_ty(ty: Ty) -> Option<Type> {
    match ty {
        Ty::I8 | Ty::U8 | Ty::Bool => Some(types::I8),
        Ty::I16 | Ty::U16 => Some(types::I16),
        Ty::I32 | Ty::U32 => Some(types::I32),
        Ty::I64 | Ty::U64 | Ty::Str => Some(types::I64),
        Ty::Unit | Ty::Never | Ty::Error => None,
    }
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

    fn sig(&self, params: &[Type], ret: Option<Type>) -> Signature {
        let mut s = Signature::new(self.call_conv());
        s.params.extend(params.iter().map(|&t| AbiParam::new(t)));
        s.returns.extend(ret.map(AbiParam::new));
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
        let write_sig = self.sig(&[types::I32, ptr, len_ty], Some(len_ty));
        let exit_sig = self.sig(&[types::I32], None);
        let m = &mut self.module;
        let e = |e: cranelift_module::ModuleError| e.to_string();
        let write = m.declare_function(write_name, Linkage::Import, &write_sig).map_err(e)?;
        let exit = m.declare_function("exit", Linkage::Import, &exit_sig).map_err(e)?;
        let s_u64 = self.sig(&[types::I64], None);
        let s_ptr = self.sig(&[ptr], None);
        let m = &mut self.module;
        let print_u64 = m.declare_function("__train_print_u64", Linkage::Local, &s_u64).map_err(e)?;
        let print_i64 = m.declare_function("__train_print_i64", Linkage::Local, &s_u64).map_err(e)?;
        let print_str = m.declare_function("__train_print_str", Linkage::Local, &s_ptr).map_err(e)?;
        let panic = m.declare_function("__train_panic", Linkage::Local, &s_ptr).map_err(e)?;
        self.rt = Some(Runtime { write, exit, print_u64, print_i64, print_str, panic });
        Ok(())
    }

    fn declare_user_fns(&mut self, modules: &[AstModule]) -> Result<(), String> {
        for item in modules.iter().flat_map(|m| m.items.iter().map(move |i| (m, i))) {
            if let (m, Item::Fn(f)) = item {
                let key = qualified(&m.name, &f.name);
                let sig_t = &self.info.fns[&key];
                let params: Vec<Type> = sig_t.params.iter().filter_map(|&t| clif_ty(t)).collect();
                let sig = self.sig(&params, clif_ty(sig_t.ret));
                // Prefixed and module-qualified so user functions never
                // collide with C symbols or with each other.
                let id = self
                    .module
                    .declare_function(&format!("train_{}__{}", m.name, f.name), Linkage::Local, &sig)
                    .map_err(|e| e.to_string())?;
                self.fns.insert(key, id);
            }
        }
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
        ctx.func.signature = self.sig(&[types::I64], None);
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
        ctx.func.signature = self.sig(&[types::I64], None);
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
            ctx.func.signature = self.sig(&[types::I64], None);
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
        let ret = clif_ty(sig_t.ret);
        let params: Vec<Type> = sig_t.params.iter().filter_map(|&t| clif_ty(t)).collect();
        let mut ctx = self.module.make_context();
        ctx.func.signature = self.sig(&params, ret);
        let mut fctx = FunctionBuilderContext::new();
        {
            let mut b = FunctionBuilder::new(&mut ctx.func, &mut fctx);
            let entry = b.create_block();
            b.append_block_params_for_function_params(entry);
            b.switch_to_block(entry);
            let mut fg = FnGen { g: self, vars: HashMap::new(), loops: Vec::new(), ret, calls: HashMap::new() };
            let args = b.block_params(entry).to_vec();
            for (local, arg) in fg.g.info.param_locals[key].iter().zip(args) {
                let var = fg.var(&mut b, *local);
                b.def_var(var, arg);
            }
            let v = fg.block(&mut b, &f.body)?;
            fg.emit_return(&mut b, v);
            b.seal_all_blocks();
            b.finalize(fc);
        }
        self.finish_fn(id, &mut ctx)
    }

    fn define_main(&mut self, body: &train_ast::Block) -> Result<(), String> {
        let fc = self.module.isa().frontend_config();
        let sig = self.sig(&[], Some(types::I32));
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
                ret: Some(types::I32),
                calls: HashMap::new(),
            };
            fg.block(&mut b, body)?;
            let zero = b.ins().iconst(types::I32, 0);
            b.ins().return_(&[zero]);
            b.seal_all_blocks();
            b.finalize(fc);
        }
        self.finish_fn(id, &mut ctx)
    }
}

struct FnGen<'g, 'a> {
    g: &'g mut Gen<'a>,
    vars: HashMap<LocalId, Variable>,
    /// (continue target, break target) for each enclosing loop.
    loops: Vec<(Block, Block)>,
    ret: Option<Type>,
    calls: HashMap<FuncId, FuncRef>,
}

type R<T> = Result<T, String>;

impl FnGen<'_, '_> {
    fn var(&mut self, b: &mut FunctionBuilder, local: LocalId) -> Variable {
        if let Some(&v) = self.vars.get(&local) {
            return v;
        }
        let ty = clif_ty(self.g.info.local_types[local.0 as usize]).unwrap_or(types::I8);
        let v = b.declare_var(ty);
        self.vars.insert(local, v);
        v
    }

    fn func_ref(&mut self, b: &mut FunctionBuilder, id: FuncId) -> FuncRef {
        *self.calls.entry(id).or_insert_with(|| self.g.module.declare_func_in_func(id, b.func))
    }

    fn str_ptr(&mut self, b: &mut FunctionBuilder, s: &str) -> R<Value> {
        let data = self.g.string(s)?;
        let gv = self.g.module.declare_data_in_func(data, b.func);
        Ok(b.ins().symbol_value(types::I64, gv))
    }

    /// After a terminator, continue emitting into a fresh unreachable block
    /// so that any (dead) code that follows still has somewhere to go.
    fn start_dead_block(&mut self, b: &mut FunctionBuilder) {
        let dead = b.create_block();
        b.switch_to_block(dead);
    }

    fn emit_return(&mut self, b: &mut FunctionBuilder, v: Option<Value>) {
        match (self.ret, v) {
            (None, _) => {
                b.ins().return_(&[]);
            }
            (Some(_), Some(v)) => {
                b.ins().return_(&[v]);
            }
            // Only reachable in dead code: the type checker guarantees a value.
            (Some(_), None) => {
                b.ins().trap(cranelift_codegen::ir::TrapCode::unwrap_user(2));
            }
        }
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

    fn block(&mut self, b: &mut FunctionBuilder, blk: &train_ast::Block) -> R<Option<Value>> {
        for s in &blk.stmts {
            match s {
                Stmt::Let { init, .. } => {
                    let v = self.expr(b, init)?;
                    let local = self.g.info.let_locals[&init.id];
                    if let Some(v) = v {
                        let var = self.var(b, local);
                        b.def_var(var, v);
                    }
                }
                Stmt::Expr(e) => {
                    self.expr(b, e)?;
                }
            }
        }
        match &blk.tail {
            Some(t) => self.expr(b, t),
            None => Ok(None),
        }
    }

    fn expr(&mut self, b: &mut FunctionBuilder, e: &Expr) -> R<Option<Value>> {
        let ty = self.g.info.ty(e);
        Ok(match &e.kind {
            ExprKind::Error => return Err("internal error: code generation reached an error node".into()),
            ExprKind::Int(v) => Some(b.ins().iconst(clif_ty(ty).unwrap(), *v as u64 as i64)),
            ExprKind::Bool(v) => Some(b.ins().iconst(types::I8, *v as i64)),
            ExprKind::Str(parts) => {
                let text: String = parts
                    .iter()
                    .map(|p| match p {
                        StrPart::Lit(s) => s.as_str(),
                        StrPart::Expr(_) => "",
                    })
                    .collect();
                Some(self.str_ptr(b, &text)?)
            }
            ExprKind::Ident(_) => {
                let local = self.g.info.ident_locals[&e.id];
                if clif_ty(ty).is_none() {
                    None
                } else {
                    let var = self.var(b, local);
                    Some(b.use_var(var))
                }
            }
            ExprKind::Unary(UnOp::Neg, inner) => {
                if let ExprKind::Int(v) = inner.kind {
                    let t = clif_ty(ty).unwrap();
                    return Ok(Some(b.ins().iconst(t, (v as i128).wrapping_neg() as i64)));
                }
                let x = self.expr(b, inner)?.unwrap();
                let xt = b.func.dfg.value_type(x);
                let zero = b.ins().iconst(xt, 0);
                let (r, of) = b.ins().ssub_overflow(zero, x);
                self.panic_if(b, of, "attempt to negate with overflow")?;
                Some(r)
            }
            ExprKind::Unary(UnOp::Not, inner) => {
                let x = self.expr(b, inner)?.unwrap();
                Some(b.ins().bxor_imm_u(x, 1))
            }
            ExprKind::Binary(op, l, r) => self.binary(b, *op, l, r)?,
            ExprKind::Assign { op, target, value } => {
                let local = self.g.info.ident_locals[&target.id];
                let tty = self.g.info.ty(target);
                let v = self.expr(b, value)?;
                if let Some(v) = v {
                    let var = self.var(b, local);
                    let v = match op {
                        Some(op) => {
                            let cur = b.use_var(var);
                            self.arith(b, *op, tty, cur, v)?
                        }
                        None => v,
                    };
                    b.def_var(var, v);
                }
                None
            }
            ExprKind::Call { module, callee, args, .. } => {
                if let Some(builtin) = Builtin::from_name(callee).filter(|_| module.is_none()) {
                    self.builtin(b, builtin, &args[0], e)?;
                    return Ok(None);
                }
                let mut vals = Vec::new();
                for a in args {
                    if let Some(v) = self.expr(b, a)? {
                        vals.push(v);
                    }
                }
                let id = self.g.fns[&self.g.info.call_targets[&e.id]];
                let f = self.func_ref(b, id);
                let call = b.ins().call(f, &vals);
                b.inst_results(call).first().copied()
            }
            ExprKind::If { cond, then, else_ } => {
                let c = self.expr(b, cond)?.unwrap();
                let then_b = b.create_block();
                let else_b = b.create_block();
                let merge = b.create_block();
                let rt = clif_ty(ty);
                if let Some(t) = rt {
                    b.append_block_param(merge, t);
                }
                b.ins().brif(c, then_b, &[], else_b, &[]);
                b.switch_to_block(then_b);
                let tv = self.block(b, then)?;
                self.jump_with(b, merge, rt, tv);
                b.switch_to_block(else_b);
                let ev = match else_ {
                    Some(e) => self.expr(b, e)?,
                    None => None,
                };
                self.jump_with(b, merge, rt, ev);
                b.switch_to_block(merge);
                if ty == Ty::Never {
                    // Both arms diverged; nothing can reach here.
                    None
                } else {
                    b.block_params(merge).first().copied()
                }
            }
            ExprKind::While { cond, body } => {
                let head = b.create_block();
                let body_b = b.create_block();
                let exit = b.create_block();
                b.ins().jump(head, &[]);
                b.switch_to_block(head);
                let c = self.expr(b, cond)?.unwrap();
                b.ins().brif(c, body_b, &[], exit, &[]);
                b.switch_to_block(body_b);
                self.loops.push((head, exit));
                self.block(b, body)?;
                self.loops.pop();
                b.ins().jump(head, &[]);
                b.switch_to_block(exit);
                None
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
                None
            }
            ExprKind::Break | ExprKind::Continue => {
                let (head, exit) = *self.loops.last().unwrap();
                let target = if matches!(e.kind, ExprKind::Break) { exit } else { head };
                b.ins().jump(target, &[]);
                self.start_dead_block(b);
                None
            }
            ExprKind::Return(value) => {
                let v = match value {
                    Some(v) => self.expr(b, v)?,
                    None => None,
                };
                // Inside `depart`, `return;` ends the program successfully.
                let v =
                    if self.ret == Some(types::I32) && v.is_none() { Some(b.ins().iconst(types::I32, 0)) } else { v };
                self.emit_return(b, v);
                self.start_dead_block(b);
                None
            }
            ExprKind::Block(blk) => self.block(b, blk)?,
        })
    }

    fn jump_with(&mut self, b: &mut FunctionBuilder, target: Block, ty: Option<Type>, v: Option<Value>) {
        match ty {
            Some(t) => {
                // A diverging arm yields no value; its jump is dead code.
                let v = v.unwrap_or_else(|| b.ins().iconst(t, 0));
                b.ins().jump(target, &[v.into()]);
            }
            None => {
                b.ins().jump(target, &[]);
            }
        }
    }

    fn binary(&mut self, b: &mut FunctionBuilder, op: BinOp, l: &Expr, r: &Expr) -> R<Option<Value>> {
        if matches!(op, BinOp::And | BinOp::Or) {
            let lv = self.expr(b, l)?.unwrap();
            let rhs_b = b.create_block();
            let merge = b.create_block();
            b.append_block_param(merge, types::I8);
            if op == BinOp::And {
                b.ins().brif(lv, rhs_b, &[], merge, &[lv.into()]);
            } else {
                b.ins().brif(lv, merge, &[lv.into()], rhs_b, &[]);
            }
            b.switch_to_block(rhs_b);
            let rv = self.expr(b, r)?.unwrap();
            b.ins().jump(merge, &[rv.into()]);
            b.switch_to_block(merge);
            return Ok(Some(b.block_params(merge)[0]));
        }
        let operand_ty = self.g.info.ty(l);
        let operand_ty = if operand_ty == Ty::Never { self.g.info.ty(r) } else { operand_ty };
        let lv = self.expr(b, l)?.unwrap();
        let rv = self.expr(b, r)?.unwrap();
        if op.is_arithmetic() {
            return Ok(Some(self.arith(b, op, operand_ty, lv, rv)?));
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
        Ok(Some(b.ins().icmp(cc, lv, rv)))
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
                            StrPart::Expr(x) => {
                                let ty = self.g.info.ty(x);
                                if let Some(v) = self.expr(b, x)? {
                                    self.print_value(b, ty, v)?;
                                }
                            }
                        }
                    }
                } else {
                    let ty = self.g.info.ty(arg);
                    if let Some(v) = self.expr(b, arg)? {
                        self.print_value(b, ty, v)?;
                    }
                }
                let nl = self.str_ptr(b, "\n")?;
                self.print_value(b, Ty::Str, nl)?;
            }
            Builtin::Assert => {
                let c = self.expr(b, arg)?.unwrap();
                let failed = b.ins().icmp_imm_s(IntCC::Equal, c, 0);
                let msg = format!("assertion failed at {}", (self.g.locate)(call.span));
                self.panic_if(b, failed, &msg)?;
            }
        }
        Ok(())
    }
}
