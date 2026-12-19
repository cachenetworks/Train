//! Forward may-be-moved analysis. A whole assignment kills a move on
//! that path. Union at joins also handles zero iterations and back edges.
use super::{Body, Program, StmtKind};
use std::collections::{HashSet, VecDeque};
use train_diagnostics::Diagnostic;

pub fn check_moves(program: &Program) -> Vec<Diagnostic> {
    let mut errors = vec![];
    let mut reported = HashSet::new();
    for body in &program.bodies {
        if !body.blocks.iter().flat_map(|b| &b.stmts).any(|s| matches!(s.kind, StmtKind::Moved(_))) {
            continue;
        }
        let mut incoming = vec![HashSet::new(); body.blocks.len()];
        let mut seen = vec![false; body.blocks.len()];
        let mut queue = VecDeque::from([0usize]);
        while let Some(i) = queue.pop_front() {
            seen[i] = true;
            let block = &body.blocks[i];
            let mut moved = incoming[i].clone();
            for stmt in &block.stmts {
                match &stmt.kind {
                    StmtKind::Moved(l) => {
                        moved.insert(*l);
                    }
                    StmtKind::Assign(p, _) if p.proj.is_empty() => {
                        moved.remove(&p.local);
                    }
                    StmtKind::Read(l)
                        if moved.contains(l) && reported.insert((stmt.span.file.0, stmt.span.start, stmt.span.end)) =>
                    {
                        let name = body.locals[l.0 as usize].name.as_deref().unwrap_or("value");
                        errors.push(
                            Diagnostic::error("T0080", format!("use of possibly moved value `{name}`"), stmt.span)
                                .help("Assign a new value on every incoming path before using this variable."),
                        );
                    }
                    _ => {}
                }
            }
            for successor in Body::successors(&block.term) {
                let j = successor.0 as usize;
                let before = incoming[j].len();
                incoming[j].extend(&moved);
                if !seen[j] || before != incoming[j].len() {
                    seen[j] = true;
                    queue.push_back(j);
                }
            }
        }
    }
    errors
}
