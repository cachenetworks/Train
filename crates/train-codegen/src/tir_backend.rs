//! Code generation from TIR (see docs/TIR.md). Values use the same flattened
//! representation as the AST backend: scalar leaves in SSA variables, and
//! stack slots for locals that contain arrays.

use cranelift_codegen::ir::condcodes::{FloatCC, IntCC};
use cranelift_codegen::ir::{types, Block, InstBuilder, MemFlagsData, Type, Value};
use cranelift_codegen::Context;
use cranelift_frontend::{FunctionBuilder, FunctionBuilderContext};
use cranelift_module::{Linkage, Module};
use train_ast::{BinOp, Receiver};
use train_tir::Intrinsic;
use train_tir::{AggKind, Body, Const, Operand, Place as TPlace, Proj, Rvalue, StmtKind, Terminator};
use train_types::{BuiltinOp as Op, LocalId, RawOp, Ty};

use crate::{field_range, scalar_ty, FnGen, Gen, Pieces, Place, Vals, R};

/// Flag in a collection op's width: elements may hold buffer pointers.
const SCAN: usize = 1 << 62;

// Each thunk has the same native signature, independent of its Train worker.
// The runtime owns the packed argument array until the worker has joined.
impl Gen<'_> {
    pub(crate) fn define_worker_thunks(&mut self) -> R<()> {
        use train_types::Native;
        let mut workers: Vec<_> = self
            .info
            .native
            .iter()
            .filter_map(|(key, kind)| matches!(kind, Native::Worker).then_some(key.clone()))
            .collect();
        workers.sort();
        for (i, key) in workers.into_iter().enumerate() {
            let sig = self.sig(&[types::I64], &[types::I64]);
            let id = self
                .module
                .declare_function(&format!("__train_worker_thunk_{i}"), Linkage::Local, &sig)
                .map_err(|e| e.to_string())?;
            let mut ctx = self.module.make_context();
            ctx.func.signature = sig;
            let mut fctx = FunctionBuilderContext::new();
            let fc = self.module.isa().frontend_config();
            {
                let mut b = FunctionBuilder::new(&mut ctx.func, &mut fctx);
                let entry = b.create_block();
                b.append_block_params_for_function_params(entry);
                b.switch_to_block(entry);
                let addr = b.block_params(entry)[0];
                let worker_sig = &self.info.fns[&key];
                let mut args = vec![];
                for (j, ty) in worker_sig.params.iter().copied().enumerate() {
                    let bits =
                        b.ins().load(types::I64, cranelift_codegen::ir::MemFlagsData::trusted(), addr, j as i32 * 8);
                    args.push(unpack_scalar(&mut b, bits, ty)?);
                }
                let callee = self.module.declare_func_in_func(self.fns[&key], b.func);
                let call = b.ins().call(callee, &args);
                let result = b.inst_results(call)[0];
                let bits = pack_scalar(&mut b, result, worker_sig.ret);
                b.ins().return_(&[bits]);
                b.seal_all_blocks();
                b.finalize(fc);
            }
            self.finish_fn(id, &mut ctx)?;
            self.worker_thunks.insert(key, id);
        }
        Ok(())
    }

    pub(crate) fn define_tir_body(&mut self, body: &Body) -> Result<(), String> {
        let fc = self.module.isa().frontend_config();
        let (id, sig) = if body.is_main {
            let sig = self.sig(&[], &[types::I32]);
            let id = self.module.declare_function("main", Linkage::Export, &sig).map_err(|e| e.to_string())?;
            (id, sig)
        } else {
            let (params, rets) = self.user_sig_types(&body.key);
            (self.fns[&body.key], self.sig(&params, &rets))
        };
        let mut ctx: Context = self.module.make_context();
        ctx.func.signature = sig;
        if let Some(debug) = &mut self.debug {
            ctx.func.collect_debug_info();
            let locals = body
                .locals
                .iter()
                .enumerate()
                .map(|(i, l)| crate::DebugLocal {
                    name: l.name.clone().unwrap_or_default(),
                    ty: l.ty,
                    parameter: i > 0 && i <= body.arg_count,
                    ranges: vec![],
                })
                .collect();
            debug.locals.insert(id, locals);
        }
        let mut fctx = FunctionBuilderContext::new();
        {
            let mut b = FunctionBuilder::new(&mut ctx.func, &mut fctx);
            let entry = b.create_block();
            b.append_block_params_for_function_params(entry);
            b.switch_to_block(entry);
            let mut fg = FnGen {
                g: self,
                vars: Default::default(),
                loops: Vec::new(),
                ret_ty: body.locals[0].ty,
                writeback: body.writeback.then_some(LocalId(1)),
                is_main: body.is_main,
                calls: Default::default(),
                slots: Default::default(),
                scratch: Default::default(),
                tir_types: body.locals.iter().map(|l| l.ty).collect(),
            };
            if let Some(loc) = fg.g.srcloc(body.span) {
                b.set_srcloc(loc);
            }
            if body.is_main {
                fg.g.binary_streams(&mut b)?;
            }
            // The marker is this frame's depth in the runtime's buffer list.
            // A callee only updates a caller's buffer in place through a
            // `&mut self` receiver; buffers it stores there join the
            // caller's frame (see collections.c).
            let frame = if body.locals.iter().any(|l| fg.info().needs_drop(l.ty)) {
                let zero = b.ins().iconst(types::I64, 0);
                Some(fg.collection(&mut b, 14, [zero; 3], 0)?)
            } else {
                None
            };
            let mut args = b.block_params(entry).to_vec().into_iter();
            for (i, local) in body.locals.iter().enumerate().take(body.arg_count + 1).skip(1) {
                let n = fg.leaves(local.ty).len();
                let vals: Vals = args.by_ref().take(n).collect();
                fg.write_local(&mut b, LocalId(i as u32), 0, &vals);
            }
            let cleanups = frame.map(|_| train_tir::cleanup_points(body, fg.info()));
            let blocks: Vec<Block> = body.blocks.iter().map(|_| b.create_block()).collect();
            b.ins().jump(blocks[0], &[]);
            for (bi, block) in body.blocks.iter().enumerate() {
                b.switch_to_block(blocks[bi]);
                let mut points = cleanups.as_ref().into_iter().flat_map(|p| p[bi].iter()).peekable();
                for index in 0..=block.stmts.len() {
                    if let Some((_, locals)) = points.next_if(|(at, _)| *at == index) {
                        let mut roots = vec![];
                        for local in locals {
                            roots.extend(fg.read_local(&mut b, LocalId(local.0)));
                        }
                        fg.release(&mut b, frame.unwrap(), roots, false)?;
                    }
                    let Some(s) = block.stmts.get(index) else { break };
                    if let Some(loc) = fg.g.srcloc(s.span) {
                        b.set_srcloc(loc);
                    }
                    fg.tir_stmt(&mut b, body, &s.kind)?;
                }
                fg.tir_term(&mut b, body, &block.term, &blocks, frame)?;
            }
            b.seal_all_blocks();
            b.finalize(fc);
        }
        // A core function is shown under its carriage's name, as trainself
        // shows it, not under the checker's internal module name.
        let core = body.key.strip_prefix(train_types::PRELUDE_MODULE).map(|rest| format!("core.prelude{rest}"));
        let name = if body.is_main { "depart" } else { core.as_deref().unwrap_or(body.key.as_str()) };
        self.finish_user_fn(id, &mut ctx, name)
    }
}

// Preserve float bit patterns, including f32 NaNs and signed zero, without
// converting through another floating-point format.
fn pack_scalar(b: &mut FunctionBuilder, v: Value, ty: Ty) -> Value {
    let flags = cranelift_codegen::ir::MemFlagsData::new();
    if ty == Ty::F32 {
        let bits = b.ins().bitcast(types::I32, flags, v);
        b.ins().uextend(types::I64, bits)
    } else if ty == Ty::F64 {
        b.ins().bitcast(types::I64, flags, v)
    } else if b.func.dfg.value_type(v) == types::I64 {
        v
    } else {
        b.ins().uextend(types::I64, v)
    }
}

fn unpack_scalar(b: &mut FunctionBuilder, bits: Value, ty: Ty) -> R<Value> {
    let flags = cranelift_codegen::ir::MemFlagsData::new();
    Ok(if ty == Ty::F32 {
        let low = b.ins().ireduce(types::I32, bits);
        b.ins().bitcast(types::F32, flags, low)
    } else if ty == Ty::F64 {
        b.ins().bitcast(types::F64, flags, bits)
    } else {
        let t = scalar_ty(ty).ok_or("invalid native scalar type")?;
        if t == types::I64 {
            bits
        } else {
            b.ins().ireduce(t, bits)
        }
    })
}

impl FnGen<'_, '_> {
    /// Free the frame's unreachable buffers; on `exit` the survivors pass to
    /// the caller's frame.
    fn release(&mut self, b: &mut FunctionBuilder, marker: Value, mut roots: Vals, exit: bool) -> R<()> {
        // All pointer leaves, including packed enum payloads, are 64-bit cells.
        roots.retain(|&v| b.func.dfg.value_type(v) == types::I64);
        let count = b.ins().iconst(types::I64, roots.len() as i64);
        let address = if roots.is_empty() {
            count
        } else {
            let addr = self.scratch(b, roots.len());
            Self::store_cells(b, addr, &roots);
            addr
        };
        self.collection(b, if exit { 16 } else { 15 }, [marker, address, count], 0)?;
        Ok(())
    }

    /// A stack slot of `cells` cells whose contents only live until the next
    /// runtime call.
    fn scratch(&mut self, b: &mut FunctionBuilder, cells: usize) -> Value {
        let cells = cells.max(1);
        let slot = match self.scratch.get(&cells) {
            Some(&s) => s,
            None => {
                let s = Self::new_slot(b, cells);
                self.scratch.insert(cells, s);
                s
            }
        };
        b.ins().stack_addr(types::I64, slot, 0)
    }

    /// Mark the buffers named by copied pointer leaves shared, so the next
    /// write through either copy works on a clone. Scalar leaves that equal a
    /// buffer address only cost an extra clone.
    fn share(&mut self, b: &mut FunctionBuilder, vals: &[Value]) -> R<()> {
        let cells: Vals = vals.iter().copied().filter(|&v| b.func.dfg.value_type(v) == types::I64).collect();
        if cells.is_empty() {
            return Ok(());
        }
        let addr = self.scratch(b, cells.len());
        Self::store_cells(b, addr, &cells);
        let count = b.ins().iconst(types::I64, cells.len() as i64);
        self.collection(b, 19, [addr, count, count], 0)?;
        Ok(())
    }

    /// Write a place. Pointers stored into a buffer element must live as long
    /// as that buffer, so the runtime moves what they reach into its frame.
    fn store(&mut self, b: &mut FunctionBuilder, place: &Place, vals: &[Value]) -> R<()> {
        self.write_place(b, place, vals);
        if let Some((addr, t, buf)) = place.heap {
            if self.info().needs_drop(t) && vals.iter().any(|&v| b.func.dfg.value_type(v) == types::I64) {
                let ptr = Self::heap_addr(b, addr, place);
                let count = b.ins().iconst(types::I64, vals.len() as i64);
                self.collection(b, 17, [buf, ptr, count], 0)?;
            }
        }
        Ok(())
    }
    fn collection(&mut self, b: &mut FunctionBuilder, op: i64, args: [Value; 3], width: usize) -> R<Value> {
        let sig = self.g.sig(&[types::I64; 5], &[types::I64]);
        let id =
            self.g.module.declare_function("train_collection", Linkage::Import, &sig).map_err(|e| e.to_string())?;
        let f = self.func_ref(b, id);
        let code = b.ins().iconst(types::I64, op);
        let size = b.ins().iconst(types::I64, width as i64);
        let call = b.ins().call(f, &[code, args[0], args[1], args[2], size]);
        Ok(b.inst_results(call)[0])
    }
    fn width(&self, t: Ty) -> usize {
        self.info().elem(t).map_or(1, |e| self.leaves(e).len() * 8)
    }
    /// The runtime's width operand: element bytes, plus [`SCAN`] when the
    /// elements may hold buffer pointers the collector must follow.
    fn layout(&self, t: Ty) -> usize {
        let scan = self.info().elem(t).is_some_and(|e| self.info().needs_drop(e));
        self.width(t) | if scan { SCAN } else { 0 }
    }
    fn wide(b: &mut FunctionBuilder, v: Value, t: Ty) -> Value {
        if t.is_float() {
            let x = if t == Ty::F32 { b.ins().fpromote(types::F64, v) } else { v };
            b.ins().bitcast(types::I64, cranelift_codegen::ir::MemFlagsData::new(), x)
        } else if b.func.dfg.value_type(v) == types::I64 {
            v
        } else if t.is_signed() {
            b.ins().sextend(types::I64, v)
        } else {
            b.ins().uextend(types::I64, v)
        }
    }
    // The runtime scans full 8-byte cells when following nested buffers.
    // Initialize padding as well as the narrow scalar in each cell.
    fn store_buffer_cells(b: &mut FunctionBuilder, addr: Value, vals: &[Value]) {
        let zero = b.ins().iconst(types::I64, 0);
        for (i, &value) in vals.iter().enumerate() {
            if b.func.dfg.value_type(value).bytes() < 8 {
                b.ins().store(cranelift_codegen::ir::MemFlagsData::trusted(), zero, addr, i as i32 * 8);
            }
        }
        Self::store_cells(b, addr, vals);
    }
    fn tir_stmt(&mut self, b: &mut FunctionBuilder, body: &Body, s: &StmtKind) -> R<()> {
        match s {
            StmtKind::MutIntrinsic { op, place, args, dest } => {
                let ty = body.place_ty(self.info(), place);
                let target = self.tir_place(b, body, place)?;
                let ptr = self.read_place(b, &target)[0];
                let mut z = b.ins().iconst(types::I64, 0);
                let (code, arg) = if let Some(a) = args.first() {
                    let at = body.operand_ty(self.info(), a);
                    if at == Ty::F32 {
                        // Only as many digits as an `f32` needs.
                        z = b.ins().iconst(types::I64, 1);
                    }
                    let vals = self.tir_operand(b, body, a, at)?;
                    if matches!(op, Intrinsic::Op(Op::VecPush)) {
                        let addr = self.scratch(b, vals.len());
                        Self::store_buffer_cells(b, addr, &vals);
                        (7, addr)
                    } else {
                        let code = match at {
                            Ty::Str | Ty::String => 8,
                            Ty::Char => 9,
                            Ty::Bool => 10,
                            t if t.is_signed() && !t.is_float() => 11,
                            t if t.is_float() => 13,
                            _ => 12,
                        };
                        (code, Self::wide(b, *vals.first().ok_or("missing display operand")?, at))
                    }
                } else {
                    let cells = self.width(ty) / 8;
                    (3, self.scratch(b, cells))
                };
                let new = self.collection(b, code, [ptr, arg, z], self.layout(ty))?;
                self.store(b, &target, &[new])?;
                if let Some(dst) = dest {
                    let vals = Self::load_cells(b, arg, &self.leaves(body.place_ty(self.info(), dst)));
                    let out = self.tir_place(b, body, dst)?;
                    self.store(b, &out, &vals)?;
                }
            }
            StmtKind::Assign(p, rv) => {
                let ty = body.place_ty(self.info(), p);
                let vals = self.tir_rvalue(b, body, rv, ty)?;
                // A copied value now has two owners.
                if matches!(rv, Rvalue::Use(_) | Rvalue::Aggregate(..) | Rvalue::Repeat(..) | Rvalue::Capture(_))
                    && self.info().needs_drop(ty)
                {
                    self.share(b, &vals)?;
                }
                let place = self.tir_place(b, body, p)?;
                self.store(b, &place, &vals)?;
            }
            StmtKind::Print(ops) => {
                let mut line = Vec::new();
                for op in ops {
                    let ty = body.operand_ty(self.info(), op);
                    if !matches!(ty, Ty::Never | Ty::Unit) {
                        line.push((ty, self.tir_operand(b, body, op, ty)?[0]));
                    }
                }
                self.print_line(b, &line)?;
            }
            StmtKind::Read(_) | StmtKind::Moved(_) | StmtKind::StorageLive(_) | StmtKind::StorageDead(_) => {}
        }
        Ok(())
    }

    fn native_call(&mut self, b: &mut FunctionBuilder, key: &str, args: &[Value], ret: Ty) -> R<Vals> {
        use train_types::Native;
        let (symbol, params) = match self.info().native.get(key).cloned() {
            Some(Native::Start(worker)) => {
                let f = self.func_ref(b, self.g.worker_thunks[&worker]);
                let addr = b.ins().func_addr(types::I64, f);
                let count = b.ins().iconst(types::I64, args.len() as i64);
                let input = if args.is_empty() {
                    count
                } else {
                    let packed: Vec<_> = args
                        .iter()
                        .zip(&self.info().fns[&worker].params)
                        .map(|(&v, &ty)| pack_scalar(b, v, ty))
                        .collect();
                    let slot = Self::new_slot(b, packed.len());
                    let input = b.ins().stack_addr(types::I64, slot, 0);
                    Self::store_cells(b, input, &packed);
                    input
                };
                ("train_spawn", vec![addr, input, count])
            }
            Some(Native::Join(_)) => ("train_join", args.to_vec()),
            Some(Native::Cancel(_)) => ("train_cancel", args.to_vec()),
            Some(Native::Cancelled) => ("train_cancelled", Vec::new()),
            Some(Native::Emit(id)) => {
                let channel = b.ins().iconst(types::I64, id);
                let ty = self.info().fns[key].params[0];
                let payload = if ty == Ty::F32 {
                    let bits = b.ins().bitcast(types::I32, cranelift_codegen::ir::MemFlagsData::new(), args[0]);
                    b.ins().uextend(types::I64, bits)
                } else {
                    Self::wide(b, args[0], ty)
                };
                ("train_emit", vec![channel, payload])
            }
            Some(Native::Listen(id)) => ("train_listen", vec![b.ins().iconst(types::I64, id)]),
            _ => return Ok(self.call_fn(b, key, args)),
        };
        let sig = self.g.sig(&vec![types::I64; params.len()], if ret == Ty::Unit { &[] } else { &[types::I64] });
        let id = self.g.module.declare_function(symbol, Linkage::Import, &sig).map_err(|e| e.to_string())?;
        let f = self.func_ref(b, id);
        let call = b.ins().call(f, &params);
        if ret == Ty::Unit {
            return Ok(vec![]);
        }
        let v = b.inst_results(call)[0];
        let v = if ret == Ty::F32 {
            let bits = b.ins().ireduce(types::I32, v);
            b.ins().bitcast(types::F32, cranelift_codegen::ir::MemFlagsData::new(), bits)
        } else if ret == Ty::F64 {
            b.ins().bitcast(types::F64, cranelift_codegen::ir::MemFlagsData::new(), v)
        } else {
            let ty = scalar_ty(ret).ok_or("invalid native result type")?;
            if ty == types::I64 {
                v
            } else {
                b.ins().ireduce(ty, v)
            }
        };
        Ok(vec![v])
    }
    /// The value of the C type `ty` at `addr`.
    fn c_load(&self, b: &mut FunctionBuilder, ty: Ty, addr: Value) -> R<Vals> {
        let flags = cranelift_codegen::ir::MemFlagsData::new();
        let mut out = Vec::new();
        for (at, leaf) in self.info().c_layout(ty).leaves {
            let ty = *self.leaves(leaf).first().ok_or("load of no C type")?;
            let v = b.ins().load(ty, flags, addr, at as i32);
            // Any nonzero byte is true.
            out.push(if leaf == Ty::Bool { b.ins().icmp_imm_s(IntCC::NotEqual, v, 0) } else { v });
        }
        Ok(out)
    }

    /// Write a value of the C type `ty` to `addr`. A `bool` in a union may stand
    /// for any nonzero byte, so the members that know the byte come after it.
    fn c_store(&self, b: &mut FunctionBuilder, ty: Ty, addr: Value, vals: &[Value]) {
        let flags = cranelift_codegen::ir::MemFlagsData::new();
        let leaves = self.info().c_layout(ty).leaves;
        for bools in [true, false] {
            for ((at, leaf), v) in leaves.iter().zip(vals) {
                if (*leaf == Ty::Bool) == bools {
                    b.ins().store(flags, *v, addr, *at as i32);
                }
            }
        }
    }

    /// Call a C function that takes or returns structs by value.
    fn by_value_call(&mut self, b: &mut FunctionBuilder, key: &str, args: &[Value]) -> R<Vals> {
        if self.g.module.isa().triple().architecture != target_lexicon::Architecture::X86_64 {
            return Err("trainc passes C structs by value on x86-64 only; use trainself, or a pointer".into());
        }
        let sig = self.info().fns[key].clone();
        let pieces = self.g.c_pieces(key);
        let flags = cranelift_codegen::ir::MemFlagsData::new();
        // Whole words, because the registers are loaded eight bytes at a time.
        let room = |fg: &Self, b: &mut FunctionBuilder, ty: Ty| {
            let slot = Self::new_slot(b, fg.info().c_layout(ty).size.div_ceil(8) as usize);
            b.ins().stack_addr(types::I64, slot, 0)
        };
        let ret = pieces.last().ok_or("no result")?;
        let mut vals = Vec::new();
        let mut back = None;
        if matches!(ret, Pieces::Address) {
            let at = room(self, b, sig.ret);
            vals.push(at);
            back = Some(at);
        }
        let mut rest = args;
        for (&ty, piece) in sig.params.iter().zip(&pieces) {
            // A callback is only its code address here.
            let count = if matches!(ty, Ty::Fn(_)) { 1 } else { self.leaves(ty).len() };
            let (mine, others) = rest.split_at(count);
            rest = others;
            if matches!(piece, Pieces::Plain) {
                vals.extend(mine);
                continue;
            }
            let at = room(self, b, ty);
            self.c_store(b, ty, at, mine);
            match piece {
                Pieces::Words(words) => {
                    for (i, &t) in words.iter().enumerate() {
                        vals.push(b.ins().load(t, flags, at, i as i32 * 8));
                    }
                }
                _ => vals.push(at),
            }
        }
        let results = self.call_fn(b, key, &vals);
        let Pieces::Words(_) = ret else {
            return match back {
                Some(at) => self.c_load(b, sig.ret, at),
                None => Ok(results),
            };
        };
        let at = room(self, b, sig.ret);
        for (i, v) in results.iter().enumerate() {
            b.ins().store(flags, *v, at, i as i32 * 8);
        }
        self.c_load(b, sig.ret, at)
    }

    /// A C function with `...`. Cranelift has no variadic calls, so the
    /// runtime makes them: `train_variadic` takes the arguments as words.
    fn variadic_call(
        &mut self,
        b: &mut FunctionBuilder,
        key: &str,
        args: &[Value],
        types: &[Ty],
        named: usize,
        ret: Ty,
    ) -> R<Vals> {
        let words: Vec<Value> = args
            .iter()
            .zip(types)
            .map(|(&v, &t)| if self.info().pointee(t).is_some() { v } else { Self::wide(b, v, t) })
            .collect();
        let floats = types.iter().enumerate().filter(|(_, t)| t.is_float()).fold(0i64, |m, (i, _)| m | 1 << i);
        let slot = Self::new_slot(b, words.len());
        let list = b.ins().stack_addr(types::I64, slot, 0);
        Self::store_cells(b, list, &words);
        let f = self.func_ref(b, self.g.fns[key]);
        let mut params = vec![b.ins().func_addr(types::I64, f)];
        params.extend([named, args.len()].map(|n| b.ins().iconst(types::I64, n as i64)));
        params.push(list);
        params.push(b.ins().iconst(types::I64, floats));
        let sig = self.g.sig(&[types::I64; 5], &[types::I64]);
        let id = self.g.module.declare_function("train_variadic", Linkage::Import, &sig).map_err(|e| e.to_string())?;
        let f = self.func_ref(b, id);
        let call = b.ins().call(f, &params);
        let v = b.inst_results(call)[0];
        Ok(match self.leaves(ret).first() {
            None => vec![],
            Some(&t) if t == types::I64 => vec![v],
            Some(&t) => vec![b.ins().ireduce(t, v)],
        })
    }
    fn tir_term(
        &mut self,
        b: &mut FunctionBuilder,
        body: &Body,
        t: &Terminator,
        blocks: &[Block],
        frame: Option<Value>,
    ) -> R<()> {
        match t {
            Terminator::Goto(target) => {
                b.ins().jump(blocks[target.0 as usize], &[]);
            }
            Terminator::If { cond, then, else_ } => {
                let c = self.tir_operand(b, body, cond, Ty::Bool)?[0];
                b.ins().brif(c, blocks[then.0 as usize], &[], blocks[else_.0 as usize], &[]);
            }
            Terminator::Call { args, dest, indirect: Some(callee), next, .. } => {
                let Ty::Fn(id) = body.place_ty(self.info(), callee) else {
                    return Err("internal error: indirect call of a non-function".into());
                };
                let (params, ret) = self.info().fn_types[id as usize].clone();
                let f = self.tir_read(b, body, callee)?;
                let mut vals = vec![f[1]];
                for (a, &p) in args.iter().zip(&params) {
                    let v = self.tir_operand(b, body, a, p)?;
                    if self.info().needs_drop(p) {
                        self.share(b, &v)?;
                    }
                    vals.extend(v);
                }
                let mut param_tys = vec![types::I64];
                for &p in &params {
                    param_tys.extend(self.leaves(p));
                }
                let sig = self.g.sig(&param_tys, &self.leaves(ret));
                let sig = b.import_signature(sig);
                let call = b.ins().call_indirect(sig, f[0], &vals);
                let results = b.inst_results(call).to_vec();
                let place = self.tir_place(b, body, dest)?;
                self.store(b, &place, &results)?;
                b.ins().jump(blocks[next.0 as usize], &[]);
            }
            Terminator::Call { func, args, dest, writeback, next, .. } => {
                let sig = self.info().fns[func].clone();
                let mut wants: Vec<Ty> = sig.receiver.iter().map(|r| r.1).collect();
                wants.extend(&sig.params);
                let foreign = matches!(self.info().native.get(func), Some(train_types::Native::Import(_)));
                if foreign {
                    self.g.emit_flush(b);
                }
                // A `&mut self` receiver is written back after the call, so
                // the callee may update its buffers in place. Make the path to
                // the receiver unique first, so no other value sees that.
                let by_ref = matches!(sig.receiver, Some((Receiver::Ref | Receiver::RefMut, _)));
                if let (Some(w), Some((Receiver::RefMut, _))) = (writeback, sig.receiver) {
                    self.tir_place(b, body, w)?;
                }
                // The rest of a variadic call; C gets these types too.
                for a in args.iter().skip(wants.len()) {
                    wants.push(body.operand_ty(self.info(), a));
                }
                let mut vals = Vec::new();
                for (i, (a, &w)) in args.iter().zip(&wants).enumerate() {
                    let v = self.tir_operand(b, body, a, w)?;
                    if !(i == 0 && by_ref) && self.info().needs_drop(w) {
                        self.share(b, &v)?;
                    }
                    // A `str` points at `[len: u64][bytes][0]`; C gets the bytes.
                    if foreign && w == Ty::Str {
                        vals.push(b.ins().iadd_imm_s(v[0], 8));
                    } else {
                        vals.extend(v);
                    }
                }
                let mut results = if self.info().variadic.contains(func) {
                    self.variadic_call(b, func, &vals, &wants, sig.params.len(), sig.ret)?
                } else if foreign && sig.params.iter().chain([&sig.ret]).any(|&t| self.info().c_by_value(t)) {
                    self.by_value_call(b, func, &vals)?
                } else {
                    self.native_call(b, func, &vals, sig.ret)?
                };
                if foreign {
                    let fflush = self.g.module.declare_func_in_func(self.g.rt().fflush, b.func);
                    let all = b.ins().iconst(types::I64, 0);
                    b.ins().call(fflush, &[all]);
                }
                if foreign && sig.ret == Ty::Bool {
                    // C `_Bool` is 0 or 1 in the low byte; normalise defensively.
                    results[0] = b.ins().icmp_imm_s(IntCC::NotEqual, results[0], 0);
                }
                if let (Some(w), Some((Receiver::RefMut, _))) = (writeback, sig.receiver) {
                    let n = self.leaves(sig.ret).len();
                    let updated = results.split_off(n);
                    let place = self.tir_place(b, body, w)?;
                    self.store(b, &place, &updated)?;
                }
                let place = self.tir_place(b, body, dest)?;
                self.store(b, &place, &results)?;
                b.ins().jump(blocks[next.0 as usize], &[]);
            }
            Terminator::Assert { cond, message, next, .. } => {
                let c = self.tir_operand(b, body, cond, Ty::Bool)?[0];
                let failed = b.ins().icmp_imm_s(IntCC::Equal, c, 0);
                self.panic_if(b, failed, message)?;
                b.ins().jump(blocks[next.0 as usize], &[]);
            }
            Terminator::Return => {
                let vals = if self.is_main { Vec::new() } else { self.read_local(b, LocalId(0)) };
                if let Some(marker) = frame {
                    let mut roots = vec![];
                    if self.info().needs_drop(self.ret_ty) {
                        roots.extend_from_slice(&vals);
                    }
                    if let Some(id) = self.writeback {
                        if self.info().needs_drop(self.local_ty(id)) {
                            roots.extend(self.read_local(b, id));
                        }
                    }
                    self.release(b, marker, roots, true)?;
                }
                self.emit_return(b, vals);
            }
            Terminator::Unreachable => {
                b.ins().trap(cranelift_codegen::ir::TrapCode::unwrap_user(3));
            }
        }
        Ok(())
    }

    /// The storage for a place whose projections are fields and indices.
    fn tir_place(&mut self, b: &mut FunctionBuilder, body: &Body, p: &TPlace) -> R<Place> {
        self.project(b, body, p, true)
    }
    fn project(&mut self, b: &mut FunctionBuilder, body: &Body, p: &TPlace, writing: bool) -> R<Place> {
        let local = LocalId(p.local.0);
        let mut place = self.whole(local);
        let mut ty = body.local_ty(p.local);
        for proj in &p.proj {
            match (proj, ty) {
                (Proj::Field(i), Ty::Struct(sid)) => {
                    let (o, n) = field_range(self.info(), sid, *i);
                    place = Place { offset: place.offset + o, count: n, ..place };
                    ty = self.info().structs[sid as usize].fields[*i as usize].1;
                }
                (Proj::Index(il), t) if self.info().elem(t).is_some() => {
                    let elem = self.info().elem(t).unwrap();
                    let raw = self.read_local(b, LocalId(il.0))[0];
                    let index = Self::wide(b, raw, body.local_ty(*il));
                    let mut ptr = self.read_place(b, &place)[0];
                    let width = self.width(t);
                    if writing {
                        // The buffer itself when no copy of it exists, else a clone.
                        ptr = self.collection(b, 18, [ptr, index, index], self.layout(t))?;
                        self.store(b, &place, &[ptr])?;
                    }
                    let addr = self.collection(b, 4, [ptr, index, index], width)?;
                    place = Place { heap: Some((addr, elem, ptr)), local, offset: 0, dynamic: None, count: width / 8 };
                    ty = elem;
                }
                (Proj::Index(il), t) => {
                    let (elem, len) = self.info().array(t).ok_or("internal error: index of a non-array")?;
                    let it = body.local_ty(*il);
                    let iv = self.read_local(b, LocalId(il.0))[0];
                    let i = self.check_index_value(b, iv, it, len)?;
                    let n = self.leaves(elem).len();
                    let shift = b.ins().imul_imm_s(i, n as i64);
                    let dynamic = match place.dynamic {
                        Some(d) => b.ins().iadd(d, shift),
                        None => shift,
                    };
                    place = Place { dynamic: Some(dynamic), count: n, ..place };
                    ty = elem;
                }
                _ => return Err("internal error: unsupported TIR place".into()),
            }
        }
        Ok(place)
    }

    /// Read a place, including payload fields of enum variants.
    fn tir_read(&mut self, b: &mut FunctionBuilder, body: &Body, p: &TPlace) -> R<Vals> {
        let split = p.proj.iter().position(|x| matches!(x, Proj::VariantField { .. })).unwrap_or(p.proj.len());
        let base = TPlace { local: p.local, proj: p.proj[..split].to_vec() };
        let mut ty = body.place_ty(self.info(), &base);
        let place = self.project(b, body, &base, false)?;
        let mut vals = self.read_place(b, &place);
        for proj in &p.proj[split..] {
            match (proj, ty) {
                (Proj::VariantField { variant, field }, Ty::Enum(eid)) => {
                    vals = self.variant_field(b, eid, *variant, *field as usize, &vals);
                    ty = self.info().enums[eid as usize].variants[*variant as usize].1[*field as usize];
                }
                (Proj::Field(i), Ty::Struct(sid)) => {
                    let (o, n) = field_range(self.info(), sid, *i);
                    vals = vals[o..o + n].to_vec();
                    ty = self.info().structs[sid as usize].fields[*i as usize].1;
                }
                _ => return Err("internal error: unsupported projection after a variant field".into()),
            }
        }
        Ok(vals)
    }

    fn check_index_value(&mut self, b: &mut FunctionBuilder, v: Value, it: Ty, len: u64) -> R<Value> {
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

    fn tir_operand(&mut self, b: &mut FunctionBuilder, body: &Body, op: &Operand, want: Ty) -> R<Vals> {
        Ok(match op {
            Operand::Copy(p) => self.tir_read(b, body, p)?,
            Operand::Const(c) => match c {
                Const::Int(t, v) => vec![b.ins().iconst(scalar_ty(*t).ok_or("internal error: int type")?, *v as i64)],
                Const::Float(Ty::F32, v) => vec![b.ins().f32const(*v as f32)],
                Const::Float(_, v) => vec![b.ins().f64const(*v)],
                Const::Bool(v) => vec![b.ins().iconst(types::I8, *v as i64)],
                Const::Char(c) => vec![b.ins().iconst(types::I32, *c as i64)],
                Const::Str(s) => vec![self.str_ptr(b, s)?],
                Const::Unit => Vec::new(),
                Const::Undef => self.dummy(b, want),
                Const::CFn(symbol, _) => {
                    let exports = &self.info().exports;
                    let key = exports.iter().find(|(s, _)| s == symbol).map(|(_, k)| k.clone());
                    let sig = self.g.foreign_sig(&key.ok_or("a callback that is not exported")?);
                    let id =
                        self.g.module.declare_function(symbol, Linkage::Export, &sig).map_err(|e| e.to_string())?;
                    let f = self.g.module.declare_func_in_func(id, b.func);
                    vec![b.ins().func_addr(types::I64, f)]
                }
            },
        })
    }

    fn tir_rvalue(&mut self, b: &mut FunctionBuilder, body: &Body, rv: &Rvalue, ty: Ty) -> R<Vals> {
        let undef = |o: &Operand| matches!(o, Operand::Const(Const::Undef));
        Ok(match rv {
            Rvalue::Intrinsic(Intrinsic::PushDisplay, _) => return Err("display requires a receiver".into()),
            Rvalue::Intrinsic(Intrinsic::Raw(op), args) => {
                let mut vals = Vec::new();
                let mut elem = Ty::Error; // of a `Ptr` argument
                for o in args {
                    let at = body.operand_ty(self.info(), o);
                    elem = self.info().pointee(at).filter(|_| vals.is_empty()).unwrap_or(elem);
                    let v = self.tir_operand(b, body, o, at)?;
                    if vals.is_empty() || *op != RawOp::Store {
                        vals.push(*v.first().ok_or("missing raw operand")?);
                    } else {
                        vals.extend(v);
                    }
                }
                let z = b.ins().iconst(types::I64, 0);
                // Raw addresses are unchecked: the caller's `unsafe` block vouches for them.
                let flags = cranelift_codegen::ir::MemFlagsData::new();
                match op {
                    RawOp::Alloc => vec![self.collection(b, 20, [vals[0], z, z], 0)?],
                    RawOp::Free => {
                        self.collection(b, 21, [vals[0], z, z], 0)?;
                        Vec::new()
                    }
                    RawOp::Copy => {
                        self.collection(b, 22, [vals[0], vals[1], vals[2]], 0)?;
                        Vec::new()
                    }
                    RawOp::Secret => vec![self.collection(b, 23, [z, z, z], 0)?],
                    RawOp::Read8 => vec![b.ins().load(types::I8, flags, vals[0], 0)],
                    RawOp::Read64 => vec![b.ins().load(types::I64, flags, vals[0], 0)],
                    RawOp::Write8 | RawOp::Write64 => {
                        b.ins().store(flags, vals[1], vals[0], 0);
                        Vec::new()
                    }
                    // A `String` is the address of its buffer: the length
                    // word, then the bytes.
                    RawOp::StringAddr => vec![b.ins().iadd_imm_u(vals[0], 8)],
                    RawOp::StringByte => {
                        let len = b.ins().load(types::I64, flags, vals[0], 0);
                        let bad = b.ins().icmp(IntCC::UnsignedGreaterThanOrEqual, vals[1], len);
                        self.panic_if(b, bad, "byte index out of bounds")?;
                        let data = b.ins().iadd_imm_u(vals[0], 8);
                        let addr = b.ins().iadd(data, vals[1]);
                        vec![b.ins().load(types::I8, flags, addr, 0)]
                    }
                    RawOp::StringFrom => vec![self.collection(b, 0, [z, vals[0], vals[1]], self.layout(Ty::String))?],
                    RawOp::Panic => return Err("`Raw.panic` is a terminator".into()),
                    RawOp::Size => vec![b.ins().iconst(types::I64, self.info().c_layout(elem).size as i64)],
                    RawOp::Load => self.c_load(b, elem, vals[0])?,
                    RawOp::Store => {
                        self.c_store(b, elem, vals[0], &vals[1..]);
                        Vec::new()
                    }
                }
            }
            Rvalue::Intrinsic(Intrinsic::Op(op), args) => {
                let z = b.ins().iconst(types::I64, 0);
                let mut params = [z; 3];
                for (i, o) in args.iter().enumerate() {
                    let at = body.operand_ty(self.info(), o);
                    let vals = self.tir_operand(b, body, o, at)?;
                    if let Some((_, len)) = self.info().array(at) {
                        params[1] = self.scratch(b, vals.len());
                        Self::store_buffer_cells(b, params[1], &vals);
                        params[2] = b.ins().iconst(types::I64, len as i64);
                    } else {
                        params[i] = Self::wide(b, *vals.first().ok_or("missing collection operand")?, at);
                    }
                }
                let code = match op {
                    Op::StringNew | Op::VecNew | Op::VecFrom => 0,
                    Op::StringFrom => 6,
                    Op::StringLen | Op::VecLen | Op::SliceLen => 1,
                    Op::VecSlice => 2,
                    _ => return Err("mutation requires a place".into()),
                };
                vec![self.collection(b, code, params, self.layout(ty))?]
            }
            Rvalue::Use(o) => self.tir_operand(b, body, o, ty)?,
            Rvalue::Binary(op, l, r) => {
                if undef(l) || undef(r) {
                    return Ok(self.dummy(b, ty));
                }
                let lt = body.operand_ty(self.info(), l);
                let lv = self.tir_operand(b, body, l, lt)?;
                let rv = self.tir_operand(b, body, r, lt)?;
                vec![self.tir_binary(b, *op, lt, &lv, &rv)?]
            }
            Rvalue::Neg(o) => {
                if undef(o) {
                    return Ok(self.dummy(b, ty));
                }
                let x = self.tir_operand(b, body, o, ty)?[0];
                if ty.is_float() {
                    vec![b.ins().fneg(x)]
                } else {
                    let xt = b.func.dfg.value_type(x);
                    let zero = b.ins().iconst(xt, 0);
                    let (r, of) = b.ins().ssub_overflow(zero, x);
                    self.panic_if(b, of, "attempt to negate with overflow")?;
                    vec![r]
                }
            }
            Rvalue::Not(o) => {
                let x = self.tir_operand(b, body, o, Ty::Bool)?[0];
                vec![b.ins().bxor_imm_u(x, 1)]
            }
            Rvalue::Cast(o, to) => {
                if undef(o) {
                    return Ok(self.dummy(b, ty));
                }
                let from = body.operand_ty(self.info(), o);
                let v = self.tir_operand(b, body, o, from)?[0];
                vec![self.convert(b, v, from, *to)?]
            }
            Rvalue::Aggregate(kind, ops) => match kind {
                AggKind::Struct(t) => {
                    let Ty::Struct(sid) = *t else { return Err("internal error: struct aggregate".into()) };
                    let fields: Vec<Ty> = self.info().structs[sid as usize].fields.iter().map(|f| f.1).collect();
                    if self.info().structs[sid as usize].union {
                        // The other members are what C reads from these bytes.
                        let given = ops.iter().position(|o| !matches!(o, Operand::Const(Const::Undef))).unwrap_or(0);
                        let vals = self.tir_operand(b, body, &ops[given], fields[given])?;
                        let words = self.info().c_layout(*t).size.div_ceil(8) as usize;
                        let slot = Self::new_slot(b, words);
                        let at = b.ins().stack_addr(types::I64, slot, 0);
                        let zero = b.ins().iconst(types::I64, 0);
                        Self::store_cells(b, at, &vec![zero; words]);
                        self.c_store(b, fields[given], at, &vals);
                        return self.c_load(b, *t, at);
                    }
                    let mut v = Vec::new();
                    for (o, f) in ops.iter().zip(fields) {
                        v.extend(self.tir_operand(b, body, o, f)?);
                    }
                    v
                }
                AggKind::Variant { enum_ty, index } => {
                    let Ty::Enum(eid) = *enum_ty else { return Err("internal error: variant aggregate".into()) };
                    let fields = self.info().enums[eid as usize].variants[*index as usize].1.clone();
                    let mut payload = Vec::new();
                    for (o, f) in ops.iter().zip(fields) {
                        payload.extend(self.tir_operand(b, body, o, f)?);
                    }
                    self.construct_variant(b, eid, *index, payload)
                }
                AggKind::Array(t) => {
                    let (elem, _) = self.info().array(*t).ok_or("internal error: array aggregate")?;
                    let mut v = Vec::new();
                    for o in ops {
                        v.extend(self.tir_operand(b, body, o, elem)?);
                    }
                    v
                }
            },
            Rvalue::Repeat(o, n, t) => {
                let (elem, _) = self.info().array(*t).ok_or("internal error: array repeat")?;
                let v = self.tir_operand(b, body, o, elem)?;
                v.repeat(*n as usize)
            }
            Rvalue::Discriminant(p) => vec![self.tir_read(b, body, p)?[0]],
            Rvalue::Closure(key, ops) => {
                // Captured leaves are widened to 64-bit cells in a heap
                // buffer, which the frame collector scans and frees.
                let mut cells = Vec::new();
                for o in ops {
                    let ty = body.operand_ty(self.info(), o);
                    for v in self.tir_operand(b, body, o, ty)? {
                        cells.push(to_cell(b, v));
                    }
                }
                let env = if cells.is_empty() {
                    b.ins().iconst(types::I64, 0)
                } else {
                    let addr = self.scratch(b, cells.len());
                    Self::store_cells(b, addr, &cells);
                    let none = b.ins().iconst(types::I64, 0);
                    let count = b.ins().iconst(types::I64, cells.len() as i64);
                    self.collection(b, 0, [none, addr, count], 8 | SCAN)?
                };
                let f = self.func_ref(b, self.g.fns[key]);
                let code = b.ins().func_addr(types::I64, f);
                vec![code, env]
            }
            Rvalue::Capture(leaf) => {
                // Environment layout: `[len: u64][cells...]`.
                let env = self.read_local(b, LocalId(1))[0];
                let tys = self.leaves(ty);
                tys.iter()
                    .enumerate()
                    .map(|(i, &t)| {
                        let at = 8 + 8 * (*leaf as i32 + i as i32);
                        let cell = b.ins().load(types::I64, MemFlagsData::trusted(), env, at);
                        from_cell(b, t, cell)
                    })
                    .collect()
            }
        })
    }

    fn tir_binary(&mut self, b: &mut FunctionBuilder, op: BinOp, ty: Ty, l: &[Value], r: &[Value]) -> R<Value> {
        if matches!(op, BinOp::And | BinOp::Or) {
            return Ok(if op == BinOp::And { b.ins().band(l[0], r[0]) } else { b.ins().bor(l[0], r[0]) });
        }
        if matches!(ty, Ty::Str | Ty::String) {
            let eq = self.collection(b, 5, [l[0], r[0], r[0]], 1)?;
            return Ok(b.ins().icmp_imm_s(if op == BinOp::Eq { IntCC::NotEqual } else { IntCC::Equal }, eq, 0));
        }
        if matches!(ty, Ty::Struct(_) | Ty::Enum(_) | Ty::Array(_)) {
            let all = self.same(b, ty, l, r);
            return Ok(if op == BinOp::Eq { all } else { b.ins().bxor_imm_u(all, 1) });
        }
        if op.is_arithmetic() {
            return self.arith(b, op, ty, l[0], r[0]);
        }
        if ty.is_float() {
            let cc = match op {
                BinOp::Eq => FloatCC::Equal,
                BinOp::Ne => FloatCC::NotEqual,
                BinOp::Lt => FloatCC::LessThan,
                BinOp::Le => FloatCC::LessThanOrEqual,
                BinOp::Gt => FloatCC::GreaterThan,
                _ => FloatCC::GreaterThanOrEqual,
            };
            return Ok(b.ins().fcmp(cc, l[0], r[0]));
        }
        let signed = ty.is_signed();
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
            _ => IntCC::UnsignedGreaterThanOrEqual,
        };
        Ok(b.ins().icmp(cc, l[0], r[0]))
    }
}

/// A leaf widened to a 64-bit cell.
fn to_cell(b: &mut FunctionBuilder, x: Value) -> Value {
    match b.func.dfg.value_type(x) {
        types::I64 => x,
        types::F64 => b.ins().bitcast(types::I64, MemFlagsData::new(), x),
        types::F32 => {
            let bits = b.ins().bitcast(types::I32, MemFlagsData::new(), x);
            b.ins().uextend(types::I64, bits)
        }
        _ => b.ins().uextend(types::I64, x),
    }
}

/// A 64-bit cell narrowed back to leaf type `t`.
pub(crate) fn from_cell(b: &mut FunctionBuilder, t: Type, cell: Value) -> Value {
    match t {
        types::I64 => cell,
        types::F64 => b.ins().bitcast(types::F64, MemFlagsData::new(), cell),
        types::F32 => {
            let bits = b.ins().ireduce(types::I32, cell);
            b.ins().bitcast(types::F32, MemFlagsData::new(), bits)
        }
        _ => b.ins().ireduce(t, cell),
    }
}
