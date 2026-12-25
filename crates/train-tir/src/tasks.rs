//! Validate the private task handles introduced by structured lowering.
//! A handle may be transferred between locals, but never duplicated, used
//! as a scalar, or left live when a normal control-flow path returns.
use super::{Body, Local, Operand, Place, Proj, Rvalue, StmtKind, Terminator};
use std::collections::{BTreeSet, HashMap, VecDeque};
use train_types::{Native, Ty, TypeInfo};

type Handles = BTreeSet<Local>;

enum Event {
    Start(Local),
    Transfer(Local, Local),
    Join(Local),
    Storage(Local),
}

fn whole(p: &Place) -> Result<Local, String> {
    if p.proj.is_empty() {
        Ok(p.local)
    } else {
        Err("projected task handle".into())
    }
}

fn ordinary_place(private: &Handles, p: &Place) -> Result<(), String> {
    if private.contains(&p.local) || p.proj.iter().any(|p| matches!(p, Proj::Index(i) if private.contains(i))) {
        return Err("task handle used as an ordinary value".into());
    }
    Ok(())
}

fn ordinary_operand(private: &Handles, o: &Operand) -> Result<(), String> {
    match o {
        Operand::Copy(p) => ordinary_place(private, p),
        Operand::Const(_) => Ok(()),
    }
}

fn ordinary_rvalue(private: &Handles, rv: &Rvalue) -> Result<(), String> {
    let op = |o: &Operand| ordinary_operand(private, o);
    match rv {
        Rvalue::Use(o) | Rvalue::Neg(o) | Rvalue::Not(o) | Rvalue::Cast(o, _) | Rvalue::Repeat(o, _, _) => op(o),
        Rvalue::Binary(_, a, b) => op(a).and_then(|_| op(b)),
        Rvalue::Aggregate(_, args) | Rvalue::Intrinsic(_, args) | Rvalue::Closure(_, args) => {
            args.iter().try_for_each(op)
        }
        Rvalue::Capture(_) => Ok(()),
        Rvalue::Discriminant(p) => ordinary_place(private, p),
    }
}

pub(super) fn validate_handles(body: &Body, info: &TypeInfo) -> Result<(), String> {
    let mut private = Handles::new();
    let mut copies: HashMap<Local, Vec<Local>> = HashMap::new();
    let mut has_join = false;
    for block in &body.blocks {
        if let Terminator::Call { func, dest, .. } = &block.term {
            match info.native.get(func) {
                Some(Native::Start(_)) => {
                    private.insert(whole(dest)?);
                }
                Some(Native::Join(_) | Native::Cancel(_)) => has_join = true,
                _ => {}
            }
        }
        for stmt in &block.stmts {
            if let StmtKind::Assign(dest, Rvalue::Use(Operand::Copy(src))) = &stmt.kind {
                if dest.proj.is_empty() && src.proj.is_empty() {
                    copies.entry(src.local).or_default().push(dest.local);
                }
            }
        }
    }
    if private.is_empty() && !has_join {
        return Ok(());
    }
    // Copies made by the existing builder are transfers of the unique handle.
    let mut queue: VecDeque<_> = private.iter().copied().collect();
    while let Some(src) = queue.pop_front() {
        for dest in copies.get(&src).into_iter().flatten() {
            if private.insert(*dest) {
                queue.push_back(*dest);
            }
        }
    }
    for l in &private {
        if l.0 as usize <= body.arg_count || body.local_ty(*l) != Ty::I64 {
            return Err("task handle must be a private i64 local".into());
        }
    }

    let place = |p: &Place| ordinary_place(&private, p);
    let op = |o: &Operand| ordinary_operand(&private, o);
    let mut events = Vec::with_capacity(body.blocks.len());
    for block in &body.blocks {
        let mut ev = vec![];
        for stmt in &block.stmts {
            match &stmt.kind {
                StmtKind::Assign(dest, Rvalue::Use(Operand::Copy(src))) if private.contains(&src.local) => {
                    ev.push(Event::Transfer(whole(src)?, whole(dest)?));
                }
                StmtKind::Assign(dest, rv) => {
                    place(dest)?;
                    ordinary_rvalue(&private, rv)?;
                }
                StmtKind::Print(ops) => ops.iter().try_for_each(op)?,
                StmtKind::MutIntrinsic { place: p, args, dest, .. } => {
                    place(p)?;
                    args.iter().try_for_each(op)?;
                    if let Some(d) = dest {
                        place(d)?;
                    }
                }
                StmtKind::Read(l) | StmtKind::Moved(l) => place(&Place::local(*l))?,
                StmtKind::StorageLive(l) | StmtKind::StorageDead(l) if private.contains(l) => {
                    ev.push(Event::Storage(*l))
                }
                StmtKind::StorageLive(_) | StmtKind::StorageDead(_) => {}
            }
        }
        match &block.term {
            Terminator::Call { func, args, dest, writeback, .. } => {
                if let Some(p) = writeback {
                    place(p)?;
                }
                match info.native.get(func) {
                    Some(Native::Start(worker)) => {
                        // Arguments must match the worker's declared parameters.
                        let params = info.fns.get(worker).map(|f| f.params.as_slice()).unwrap_or(&[]);
                        let fits = |(a, p): (&Operand, &Ty)| matches!(body.operand_ty(info, a), t if t == *p || t == Ty::Never);
                        if writeback.is_some()
                            || !info.fns.contains_key(worker)
                            || args.len() != params.len()
                            || !args.iter().zip(params).all(fits)
                            || body.place_ty(info, dest) != Ty::I64
                        {
                            return Err("invalid task launch signature".into());
                        }
                        args.iter().try_for_each(op)?;
                        ev.push(Event::Start(whole(dest)?));
                    }
                    Some(native @ (Native::Join(worker) | Native::Cancel(worker))) => {
                        let [Operand::Copy(src)] = args.as_slice() else {
                            return Err("join requires one private handle".into());
                        };
                        let src = whole(src)?;
                        // A join yields the worker's result; a cancel yields nothing.
                        let ret = match native {
                            Native::Cancel(_) => Some(Ty::Unit),
                            _ => info.fns.get(worker).map(|f| f.ret),
                        };
                        if writeback.is_some() || !private.contains(&src) || Some(body.place_ty(info, dest)) != ret {
                            return Err("invalid task join signature".into());
                        }
                        place(dest)?;
                        ev.push(Event::Join(src));
                    }
                    _ => {
                        args.iter().try_for_each(op)?;
                        place(dest)?;
                    }
                }
            }
            Terminator::If { cond, .. } | Terminator::Assert { cond, .. } => op(cond)?,
            _ => {}
        }
        events.push(ev);
    }

    // Equal live-handle sets are required at merges, including loop backedges.
    // Every reachable return must have consumed every started handle.
    let mut incoming = vec![None; body.blocks.len()];
    incoming[0] = Some(Handles::new());
    let mut pending = VecDeque::from([0usize]);
    while let Some(i) = pending.pop_front() {
        let mut active = incoming[i].clone().unwrap();
        for event in &events[i] {
            let valid = match *event {
                Event::Start(l) => active.insert(l),
                Event::Transfer(src, dest) => src != dest && active.remove(&src) && active.insert(dest),
                Event::Join(l) => active.remove(&l),
                Event::Storage(l) => !active.contains(&l),
            };
            if !valid {
                return Err(format!("bb{i}: duplicated, missing or overwritten live task handle"));
            }
        }
        let term = &body.blocks[i].term;
        if matches!(term, Terminator::Return) && !active.is_empty() {
            return Err(format!("bb{i}: return with unjoined tasks"));
        }
        for next in Body::successors(term) {
            let slot = &mut incoming[next.0 as usize];
            match slot {
                Some(previous) if *previous != active => {
                    return Err(format!("bb{}: inconsistent live task handles at merge", next.0))
                }
                Some(_) => {}
                None => {
                    *slot = Some(active.clone());
                    pending.push_back(next.0 as usize);
                }
            }
        }
    }
    Ok(())
}
