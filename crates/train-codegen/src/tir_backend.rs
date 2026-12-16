//! Code generation from TIR (see docs/TIR.md). Values use the same flattened
//! representation as the AST backend: scalar leaves in SSA variables, and
//! stack slots for locals that contain arrays.

use cranelift_codegen::ir::condcodes::{FloatCC, IntCC};
use cranelift_codegen::ir::{types, Block, InstBuilder, Value};
use cranelift_codegen::Context;
use cranelift_frontend::{FunctionBuilder, FunctionBuilderContext};
use cranelift_module::{Linkage, Module};
use train_ast::{BinOp, Receiver};
use train_tir::{AggKind, Body, Const, Operand, Place as TPlace, Proj, Rvalue, StmtKind, Terminator};
use train_types::{LocalId, Ty};

use crate::{field_range, scalar_ty, FnGen, Gen, Place, Vals, R};

impl Gen<'_> {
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
                tir_types: body.locals.iter().map(|l| l.ty).collect(),
            };
            if let Some(loc) = fg.g.srcloc(body.span) {
                b.set_srcloc(loc);
            }
            let mut args = b.block_params(entry).to_vec().into_iter();
            for i in 1..=body.arg_count {
                let n = fg.leaves(body.locals[i].ty).len();
                let vals: Vals = args.by_ref().take(n).collect();
                fg.write_local(&mut b, LocalId(i as u32), 0, &vals);
            }
            let blocks: Vec<Block> = body.blocks.iter().map(|_| b.create_block()).collect();
            b.ins().jump(blocks[0], &[]);
            for (bi, block) in body.blocks.iter().enumerate() {
                b.switch_to_block(blocks[bi]);
                for s in &block.stmts {
                    if let Some(loc) = fg.g.srcloc(s.span) {
                        b.set_srcloc(loc);
                    }
                    fg.tir_stmt(&mut b, body, &s.kind)?;
                }
                fg.tir_term(&mut b, body, &block.term, &blocks)?;
            }
            b.seal_all_blocks();
            b.finalize(fc);
        }
        let name = if body.is_main { "depart" } else { body.key.as_str() };
        self.finish_user_fn(id, &mut ctx, name)
    }
}

impl FnGen<'_, '_> {
    fn tir_stmt(&mut self, b: &mut FunctionBuilder, body: &Body, s: &StmtKind) -> R<()> {
        match s {
            StmtKind::Assign(p, rv) => {
                let ty = body.place_ty(self.info(), p);
                let vals = self.tir_rvalue(b, body, rv, ty)?;
                let place = self.tir_place(b, body, p)?;
                self.write_place(b, &place, &vals);
            }
            StmtKind::Print(op) => {
                let ty = body.operand_ty(self.info(), op);
                if !matches!(ty, Ty::Never | Ty::Unit) {
                    let v = self.tir_operand(b, body, op, ty)?;
                    self.print_value(b, ty, v[0])?;
                }
            }
            StmtKind::StorageLive(_) | StmtKind::StorageDead(_) => {}
        }
        Ok(())
    }

    fn tir_term(&mut self, b: &mut FunctionBuilder, body: &Body, t: &Terminator, blocks: &[Block]) -> R<()> {
        match t {
            Terminator::Goto(target) => {
                b.ins().jump(blocks[target.0 as usize], &[]);
            }
            Terminator::If { cond, then, else_ } => {
                let c = self.tir_operand(b, body, cond, Ty::Bool)?[0];
                b.ins().brif(c, blocks[then.0 as usize], &[], blocks[else_.0 as usize], &[]);
            }
            Terminator::Call { func, args, dest, writeback, next, .. } => {
                let sig = self.info().fns[func].clone();
                let mut wants: Vec<Ty> = sig.receiver.iter().map(|r| r.1).collect();
                wants.extend(&sig.params);
                let mut vals = Vec::new();
                for (a, &w) in args.iter().zip(&wants) {
                    vals.extend(self.tir_operand(b, body, a, w)?);
                }
                let mut results = self.call_fn(b, func, &vals);
                if let (Some(w), Some((Receiver::RefMut, _))) = (writeback, sig.receiver) {
                    let n = self.leaves(sig.ret).len();
                    let updated = results.split_off(n);
                    let place = self.tir_place(b, body, w)?;
                    self.write_place(b, &place, &updated);
                }
                let place = self.tir_place(b, body, dest)?;
                self.write_place(b, &place, &results);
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
        let place = self.tir_place(b, body, &base)?;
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
            },
        })
    }

    fn tir_rvalue(&mut self, b: &mut FunctionBuilder, body: &Body, rv: &Rvalue, ty: Ty) -> R<Vals> {
        let undef = |o: &Operand| matches!(o, Operand::Const(Const::Undef));
        Ok(match rv {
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
        })
    }

    fn tir_binary(&mut self, b: &mut FunctionBuilder, op: BinOp, ty: Ty, l: &[Value], r: &[Value]) -> R<Value> {
        if matches!(op, BinOp::And | BinOp::Or) {
            return Ok(if op == BinOp::And { b.ins().band(l[0], r[0]) } else { b.ins().bor(l[0], r[0]) });
        }
        if matches!(ty, Ty::Struct(_) | Ty::Enum(_) | Ty::Array(_)) {
            // Aggregate equality: every leaf equal (unused payload slots are zero).
            let mut all = b.ins().iconst(types::I8, 1);
            for (&x, &y) in l.iter().zip(r) {
                let eq = if b.func.dfg.value_type(x).is_float() {
                    b.ins().fcmp(FloatCC::Equal, x, y)
                } else {
                    b.ins().icmp(IntCC::Equal, x, y)
                };
                all = b.ins().band(all, eq);
            }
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
