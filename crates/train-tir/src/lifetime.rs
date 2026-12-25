//! Backward liveness for frame cleanup. Keep entire locals for projected
//! writes: the other elements (and the buffer itself) must survive.
use super::{Body, Local, Operand, Place, Proj, Rvalue, StmtKind, Terminator};
use std::collections::BTreeSet;
use train_types::TypeInfo;
type Live = BTreeSet<Local>;

fn use_place(live: &mut Live, p: &Place) {
    live.insert(p.local);
    for proj in &p.proj {
        if let Proj::Index(i) = proj {
            live.insert(*i);
        }
    }
}
fn write(live: &mut Live, p: &Place) {
    if p.proj.is_empty() {
        live.remove(&p.local);
    } else {
        use_place(live, p);
    }
}
fn read(live: &mut Live, o: &Operand) {
    if let Operand::Copy(p) = o {
        use_place(live, p);
    }
}
fn transfer(live: &mut Live, stmt: &StmtKind) {
    match stmt {
        StmtKind::Assign(dest, rv) => {
            write(live, dest);
            match rv {
                Rvalue::Use(o) | Rvalue::Neg(o) | Rvalue::Not(o) | Rvalue::Cast(o, _) | Rvalue::Repeat(o, _, _) => {
                    read(live, o)
                }
                Rvalue::Binary(_, x, y) => {
                    read(live, x);
                    read(live, y);
                }
                Rvalue::Aggregate(_, ops) | Rvalue::Intrinsic(_, ops) | Rvalue::Closure(_, ops) => {
                    for o in ops {
                        read(live, o);
                    }
                }
                Rvalue::Discriminant(p) => use_place(live, p),
                Rvalue::Capture(_) => {}
            }
        }
        StmtKind::MutIntrinsic { place, args, dest, .. } => {
            if let Some(d) = dest {
                write(live, d);
            }
            use_place(live, place);
            for o in args {
                read(live, o);
            }
        }
        StmtKind::Print(ops) => {
            for o in ops {
                read(live, o);
            }
        }
        StmtKind::StorageLive(_) | StmtKind::StorageDead(_) | StmtKind::Read(_) | StmtKind::Moved(_) => {}
    }
}
fn before_term(body: &Body, term: &Terminator, entries: &[Live]) -> Live {
    let mut live = Live::new();
    for next in Body::successors(term) {
        live.extend(&entries[next.0 as usize]);
    }
    match term {
        Terminator::If { cond, .. } | Terminator::Assert { cond, .. } => read(&mut live, cond),
        Terminator::Call { args, dest, writeback, indirect, .. } => {
            write(&mut live, dest);
            if let Some(p) = writeback {
                write(&mut live, p);
            }
            if let Some(p) = indirect {
                read(&mut live, &Operand::Copy(p.clone()));
            }
            for a in args {
                read(&mut live, a);
            }
        }
        Terminator::Return => {
            live.insert(Local(0));
            if body.writeback {
                live.insert(Local(1));
            }
        }
        Terminator::Goto(_) | Terminator::Unreachable => {}
    }
    live
}

/// For each block, return pairs of statement count and surviving heap roots.
/// Include back edges even when a continue bypasses StorageDead.
pub fn cleanup_points(body: &Body, info: &TypeInfo) -> Vec<Vec<(usize, Vec<Local>)>> {
    let mut entries = vec![Live::new(); body.blocks.len()];
    loop {
        let mut changed = false;
        for (i, block) in body.blocks.iter().enumerate().rev() {
            let mut live = before_term(body, &block.term, &entries);
            for s in block.stmts.iter().rev() {
                transfer(&mut live, &s.kind);
            }
            if live != entries[i] {
                entries[i] = live;
                changed = true;
            }
        }
        if !changed {
            break;
        }
    }
    let heap: Vec<_> = body.locals.iter().map(|l| info.needs_drop(l.ty)).collect();
    body.blocks
        .iter()
        .map(|block| {
            let mut live = before_term(body, &block.term, &entries);
            let mut points = vec![];
            let mut cleanup = matches!(block.term, Terminator::Goto(_));
            for index in (0..=block.stmts.len()).rev() {
                let dead = index > 0 && matches!(block.stmts[index - 1].kind, StmtKind::StorageDead(_));
                let grouped = block.stmts.get(index).is_some_and(|s| matches!(s.kind, StmtKind::StorageDead(_)));
                if cleanup
                    || (dead && !grouped && (index < block.stmts.len() || !matches!(block.term, Terminator::Return)))
                {
                    let roots = live.iter().copied().filter(|l| heap[l.0 as usize]).collect();
                    points.push((index, roots));
                }
                cleanup = false;
                if index > 0 {
                    transfer(&mut live, &block.stmts[index - 1].kind);
                }
            }
            points.reverse();
            points
        })
        .collect()
}
