from pathlib import Path
import sys
root=Path(__file__).resolve().parent
fields=['exprs','stmts','lets','blocks','types','params','fns','items','field_inits','fors','pats','arms','field_decls','structs','variants','enums','closure_params','traits','impls']
lines=['''carriage astsplice;

// A module-local parser arena has no references to another module. Rebase its
// ids when appending it to the program arena, leaving source spans untouched.
// This is a prerequisite for independently cached parsed modules, not a cache.
board ast;
board token;

fn id(n: u32, base: u32) -> u32 {
    if n == ast.none_id() { n } else { n + base }
}

fn ids(numbers: Vec<u32>, base: u32) -> Vec<u32> {
    let mut out: Vec<u32> = Vec.new();
    for n in numbers { out.push(id(n, base)); }
    out
}
''']
lines.append('struct Offsets {\n'+''.join(f'    {v}: u32,\n' for v in fields)+'}')
lines.append('''
fn parts(xs: Vec<ast.StrPart>, base: u32) -> Vec<ast.StrPart> {
    let mut out: Vec<ast.StrPart> = Vec.new();
    for x in xs {
        match x {
            ast.StrPart.Lit(s, cps) => { out.push(ast.StrPart.Lit(s, cps)); },
            ast.StrPart.Hole(e) => { out.push(ast.StrPart.Hole(id(e, base))); },
        }
    }
    out
}
''')
# Explicitly enumerate EVERY variant and map each reference to its arena.
# scalar values are passed unchanged; optional ids preserve the sentinel.
exprs=[
('Int', ['a','b']),('Float',['a']),('Char',['a']),('Bool',['a']),('Str',['parts(a, off.exprs)']),('Ident',['a']),
('Unary',['a','id(b, off.exprs)']),('Binary',['a','id(b, off.exprs)','id(c, off.exprs)']),
('Assign',['id(a, off.exprs)','id(b, off.exprs)']),('AssignOp',['a','id(b, off.exprs)','id(c, off.exprs)']),
('Call',['a','ids(b, off.exprs)']),('MethodCall',['id(a, off.exprs)','b','ids(c, off.exprs)']),
('Field',['id(a, off.exprs)','b']),('Index',['id(a, off.exprs)','id(b, off.exprs)']),
('Cast',['id(a, off.exprs)','id(b, off.types)']),('If',['id(a, off.exprs)','id(b, off.blocks)','id(c, off.exprs)']),
('While',['id(a, off.exprs)','id(b, off.blocks)']),('Loop',['id(a, off.blocks)']),('Block',['id(a, off.blocks)']),
('Return',['id(a, off.exprs)']),('Break',[]),('Continue',[]),('StructLit',['a','b','ids(c, off.field_inits)']),
('ArrayLit',['ids(a, off.exprs)']),('ArrayRepeat',['id(a, off.exprs)','b']),('Match',['id(a, off.exprs)','ids(b, off.arms)']),
('For',['id(a, off.fors)']),('Closure',['ids(a, off.closure_params)','id(b, off.exprs)']),
('Try',['id(a, off.exprs)']),('Track',['id(a, off.blocks)']),('Task',['a','b','ids(c, off.exprs)']),('Bad',[])]
items=[('Signal',['a','id(b, off.types)']),('FnItem',['id(a, off.fns)']),('DepartItem',['id(a, off.blocks)']),('BoardItem',['a']),('CarriageItem',['a']),('StructItem',['id(a, off.structs)']),('EnumItem',['id(a, off.enums)']),('TraitItem',['id(a, off.traits)']),('ImplItem',['id(a, off.impls)'])]
pats=[('Wild',[]),('Ident',['a']),('Int',['a','b','c']),('Bool',['a']),('Char',['a']),('Variant',['a','b','ids(c, off.pats)'])]
stmts=[('Let',['id(a, off.lets)']),('ExprStmt',['id(a, off.exprs)'])]
for kind,variants in [('EKind',exprs),('IKind',items),('PatKind',pats),('SKind',stmts)]:
 lines.append(f'fn {kind.lower()}(kind: ast.{kind}, off: Offsets) -> ast.{kind} {{\n    match kind {{')
 for name,args in variants:
  v=f'ast.{kind}.{name}'
  ls='('+', '.join('abc'[i] for i in range(len(args)))+')' if args else ''
  rs='('+', '.join(args)+')' if args else ''
  lines.append(f'        {v}{ls} => {v}{rs},')
 lines.append('    }\n}')
lines.append('''// A pristine parsed module has exactly one pair of generic-name marks and
// no resolved core declarations; all arenas are local until this splice.
pub fn append(shared: ast.Ast, part: ast.Ast) -> ast.Ast {
    let mut out = shared;
    let off = Offsets {''')
lines.extend(f'        {f}: out.{f}.len() as u32,' for f in fields)
lines.append('''    };
    let eid = out.next_eid;
    let gen = out.gen_names.len();
    let bound = out.bound_names.len();''')
mutations={
'exprs': ['n.kind = ekind(n.kind, off);'],
'stmts': ['n.kind = skind(n.kind, off);'],
'lets': ['n.ty = id(n.ty, off.types);','n.init = id(n.init, off.exprs);'],
'blocks': ['n.stmts = ids(n.stmts, off.stmts);','n.tail = id(n.tail, off.exprs);'],
'types': ['n.args = ids(n.args, off.types);','n.elem = id(n.elem, off.types);'],
'params': ['n.ty = id(n.ty, off.types);'],
'fns': ['n.params = ids(n.params, off.params);','n.ret = id(n.ret, off.types);','n.body = id(n.body, off.blocks);'],
'items': ['n.kind = ikind(n.kind, off);'],
'field_inits': ['n.value = id(n.value, off.exprs);'],
'fors': ['n.start = id(n.start, off.exprs);','n.end = id(n.end, off.exprs);','n.iterable = id(n.iterable, off.exprs);','n.body = id(n.body, off.blocks);'],
'pats': ['n.kind = patkind(n.kind, off);'],
'arms': ['n.pat = id(n.pat, off.pats);','n.body = id(n.body, off.exprs);'],
'field_decls': ['n.ty = id(n.ty, off.types);'],
'structs': ['n.fields = ids(n.fields, off.field_decls);'],
'variants': ['n.fields = ids(n.fields, off.types);'],
'enums': ['n.variants = ids(n.variants, off.variants);'],
'closure_params': ['n.ty = id(n.ty, off.types);'],
'traits': ['n.methods = ids(n.methods, off.fns);'],
'impls': ['n.trait_ty = id(n.trait_ty, off.types);','n.ty = id(n.ty, off.types);','n.methods = ids(n.methods, off.fns);']}
for f in fields:
 lines.append(f'    for node in part.{f} {{\n        let mut n = node;')
 lines.extend('        '+m for m in mutations[f])
 lines.append(f'        out.{f}.push(n);\n    }}')
for f in ['wide','named','fn_names','fn_decls','struct_names','enum_names','trait_names','let_names','bound_names','gen_names','gen_spans','bound_spans','pat_names','pat_types']:
 lines.append(f'    for n in part.{f} {{ out.{f}.push(n); }}')
lines.extend(['    for n in part.eids { out.eids.push(n + eid); }','    for n in part.bound_marks { out.bound_marks.push(n + bound); }','    for n in part.gen_marks { out.gen_marks.push(n + gen); }','    out.next_eid += part.next_eid;','    out','}'])
(Path(sys.argv[1]) if len(sys.argv)>1 else root/'src/astsplice.carriage').write_text('\n'.join(lines)+'\n')
