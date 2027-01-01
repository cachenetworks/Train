#!/usr/bin/env python3
"""Generate the experimental versioned module arena codec from AST declarations.

Only the checked-in syntax AST declarations are accepted, no arbitrary runtime
reflection. Explicit cross-arena id validation is below. Re-run and inspect any
schema change before changing the format version.
"""
import re, pathlib, sys
root=pathlib.Path(__file__).resolve().parent
source=pathlib.Path(sys.argv[1] if len(sys.argv)>1 else root/'src/ast.carriage')
out=pathlib.Path(sys.argv[2] if len(sys.argv)>2 else root/'src/astcodec.carriage')
s=re.sub(r'//[^\n]*','',source.read_text())
def split(text):
    parts=[];depth=0;start=0
    for i,c in enumerate(text):
        if c in '(<':depth+=1
        elif c in ')>':depth-=1
        elif c==',' and depth==0:parts.append(text[start:i].strip());start=i+1
    if text[start:].strip():parts.append(text[start:].strip())
    return parts
types={}
for match in re.finditer(r'pub\s+(struct|enum)\s+(\w+)\s*\{([^}]*)\}',s,re.S):
    k,n,b=match.groups()
    # Extra AST helper structs belong to name resolution, not the parser arena.
    if n=='Ast':
        arena=[]
        for f in split(b):
            m=re.fullmatch(r'pub\s+(\w+)\s*:\s*(.+)',f,re.S)
            if not m:raise ValueError(f)
            name,typ=m.groups()
            if name.startswith('core_'):continue
            arena.append((name,typ.strip()))
        continue
    if k=='struct':
        fields=[]
        for f in split(b):
            m=re.fullmatch(r'pub\s+(\w+)\s*:\s*(.+)',f,re.S)
            if not m:raise ValueError(f)
            fields.append((m[1],m[2].strip()))
        types[n]=(k,fields)
    else:
        variants=[]
        for v in split(b):
            m=re.fullmatch(r'(\w+)(?:\((.*)\))?',v,re.S)
            if not m:raise ValueError(v)
            variants.append((m[1],split(m[2]) if m[2] else []))
        types[n]=(k,variants)
# DFS only types transitively contained in module-local syntax AST.
seen=set();vecs=set()
def visit(t):
    if t.startswith('Vec<'):
        if t in vecs:return
        vecs.add(t);visit(t[4:-1]);return
    if t in ['u32','u64','bool','String','token.Span']:return
    if t in seen:return
    seen.add(t)
    k,fields=types[t]
    for _,ft in fields:
        if k=='struct':visit(ft)
        else:
            for x in ft:visit(x)
for _,t in arena:visit(t)
def nm(t):
    if t.startswith('Vec<'):return 'list_'+nm(t[4:-1])
    return {'String':'text','token.Span':'span','u32':'small','u64':'word','bool':'flag'}.get(t,t.lower())
def tt(t):
    if t.startswith('Vec<'):return 'Vec<'+tt(t[4:-1])+'>'
    return 'ast.'+t if t in seen else t
prim='''carriage astcodec;
// Versioned, bounded module-local syntax tree codec. A record contains only
// successful parsing results, never diagnostics or resolved/checked trees.
board ast;
board token;
board lexer;

pub fn source_limit() -> u64 { 262144 }
fn payload_limit() -> u64 { 4194304 }
fn magic() -> Vec<i64> { Vec.from([84, 82, 65, 83, 84, 49]) }

struct Writer { bytes: Vec<i64>, ok: bool }
impl Writer {
    fn byte(&mut self, b: i64) {
        if self.bytes.len() < payload_limit() { self.bytes.push(b); }
        else { self.ok = false; }
    }
    fn word(&mut self, value: u64) {
        let mut n = value;
        while n >= 128 {
            self.byte((n % 128 + 128) as i64); n /= 128;
        }
        self.byte(n as i64);
    }
    fn small(&mut self, n: u32) { self.word(n as u64); }
    fn flag(&mut self, n: bool) { self.byte(if n { 1 } else { 0 }); }
    fn span(&mut self, n: token.Span) { self.word(n.start); self.word(n.end); }
    fn text(&mut self, s: String) {
        self.word(s.len());
        let mut i: u64 = 0;
        while self.ok && i < s.len() { self.byte(s.byte(i) as i64); i += 1; }
    }
}
struct Reader { bytes: Vec<i64>, at: u64, ok: bool, source: u64 }
impl Reader {
    fn byte(&mut self) -> i64 {
        if !self.ok || self.at >= self.bytes.len() { self.ok = false; return 0; }
        let b = self.bytes[self.at]; self.at += 1;
        if b < 0 || b > 255 { self.ok = false; return 0; }
        b
    }
    fn word(&mut self) -> u64 {
        if !self.ok { return 0; }
        let mut result: u64 = 0;
        let mut scale: u64 = 1;
        let mut i: u64 = 0;
        while i < 10 {
            let b = self.byte();
            if !self.ok { return 0; }
            let n = (b % 128) as u64;
            if n > (18446744073709551615 - result) / scale { self.ok = false; return 0; }
            result += n * scale;
            if b < 128 {
                if i > 0 && n == 0 { self.ok = false; return 0; }
                return result;
            }
            if i == 9 { self.ok = false; return 0; }
            scale *= 128; i += 1;
        }
        self.ok = false; 0
    }
    fn small(&mut self) -> u32 {
        let n = self.word();
        if n > 4294967295 { self.ok = false; return 0; }
        n as u32
    }
    fn flag(&mut self) -> bool {
        let n = self.byte();
        if n > 1 { self.ok = false; }
        n == 1
    }
    fn span(&mut self) -> token.Span {
        let a = self.word(); let b = self.word();
        if a > b || b > self.source { self.ok = false; }
        token.Span { start: a, end: b }
    }
    fn count(&mut self) -> u64 {
        let n = self.word();
        if !self.ok || self.at > self.bytes.len() || n > 262144 || n > self.bytes.len() - self.at {
            self.ok = false; return 0;
        }
        n
    }
    fn text(&mut self) -> String {
        let n = self.count();
        if !self.ok { return String.new(); }
        let end = self.at + n;
        let mut s = String.new();
        while self.ok && self.at < end {
            let first = self.byte();
            let width = lexer.utf8_width(first);
            if width - 1 > end - self.at { self.ok = false; return String.new(); }
            let b = if width >= 2 { self.byte() } else { 0 };
            let c = if width >= 3 { self.byte() } else { 0 };
            let d = if width >= 4 { self.byte() } else { 0 };
            let cp = lexer.decode_utf8(first, b, c, d);
            if cp < 0 { self.ok = false; return String.new(); }
            s.push(cp as u32 as char);
        }
        s
    }
}
'''
# Each generated method is small, explicit, and auditable.
w=['impl Writer {'];r=['impl Reader {']
def default(t):
    if t.startswith('Vec<'):return 'Vec.new()'
    if t=='String':return 'String.new()'
    if t=='bool':return 'false'
    if t in ['u32','u64']:return '0'
    if t=='token.Span':return 'token.Span { start: 0, end: 0 }'
    k,v=types[t]
    if k=='struct':return 'ast.'+t+' { '+', '.join(f'{n}: {default(ft)}' for n,ft in v)+' }'
    n,fs=v[0]
    return 'ast.'+t+'.'+n+('('+', '.join(default(ft) for ft in fs)+')' if fs else '')
for t in sorted(vecs):
    u=t[4:-1]
    w.append(f'''    fn {nm(t)}(&mut self, ns: {tt(t)}) {{
        self.word(ns.len());
        for n in ns {{ if self.ok {{ self.{nm(u)}(n); }} }}
    }}''')
    r.append(f'''    fn {nm(t)}(&mut self) -> {tt(t)} {{
        let n = self.count();
        let mut out: {tt(t)} = Vec.new();
        let mut i: u64 = 0;
        while self.ok && i < n {{ out.push(self.{nm(u)}()); i += 1; }}
        out
    }}''')
for t in sorted(seen):
 k,fs=types[t]
 w.append(f'    fn {nm(t)}(&mut self, node: ast.{t}) {{')
 r.append(f'    fn {nm(t)}(&mut self) -> ast.{t} {{')
 if k=='struct':
    w.extend(f'        self.{nm(ft)}(node.{n});' for n,ft in fs)
    r.extend(f'        let v{i} = self.{nm(ft)}();' for i,(_,ft) in enumerate(fs))
    r.append('        ast.'+t+' { '+', '.join(f'{n}: v{i}' for i,(n,ft) in enumerate(fs))+' }')
 else:
    w.append('        match node {');r.append('        match self.word() {')
    for i,(n,fts) in enumerate(fs):
        v='ast.'+t+'.'+n
        lhs=v+('('+', '.join(f'v{j}' for j in range(len(fts)))+')' if fts else '')
        w.append(f'            {lhs} => {{ self.word({i}); '+''.join(f'self.{nm(ft)}(v{j}); ' for j,ft in enumerate(fts))+'},')
        rhs=v+('('+', '.join(f'v{j}' for j in range(len(fts)))+')' if fts else '')
        r.append(f'            {i} => {{ '+''.join(f'let v{j} = self.{nm(ft)}(); ' for j,ft in enumerate(fts))+rhs+' },')
    w.append('        }');r.append('            _ => { self.ok = false; '+default(t)+' },\n        }')
 w.append('    }');r.append('    }')
w.append('}');r.append('}')
last=['''pub fn encode(part: ast.Ast, source: u64) -> Vec<i64> {
    if source > source_limit() { return Vec.new(); }
    let mut w = Writer { bytes: magic(), ok: true };
''']
for n,t in arena:last.append(f'    w.{nm(t)}(part.{n});')
last.append('''    if w.ok { w.bytes } else { Vec.new() }
}

pub struct Decoded { pub ok: bool, pub tree: ast.Ast }

pub fn decode(bytes: Vec<i64>, source: u64) -> Decoded {
    let miss = Decoded { ok: false, tree: ast.new_ast() };
    if source > source_limit() || bytes.len() < 6 || bytes.len() > payload_limit() { return miss; }
    let m = magic();
    let mut i: u64 = 0;
    while i < m.len() {
        if bytes[i] != m[i] { return miss; }
        i += 1;
    }
    let mut r = Reader { bytes: bytes, at: 6, ok: true, source: source };
    let mut tree = ast.new_ast();''')
for n,t in arena:last.append(f'    tree.{n} = r.{nm(t)}();')
last.append('''    if !r.ok || r.at != r.bytes.len() || !valid(tree) || !acyclic(tree) { return miss; }
    Decoded { ok: true, tree: tree }
}''')
# Explicit shape and cross-arena id checks (stronger than the trusted-record
# envelope alone). Sentinel is only accepted where parser may use it.
last.append('''
fn ref(n: u32, limit: u64) -> bool { (n as u64) < limit }
fn optional(n: u32, limit: u64) -> bool { n == ast.none_id() || ref(n, limit) }
fn refs(ns: Vec<u32>, limit: u64) -> bool {
    for n in ns { if !ref(n, limit) { return false; } }
    true
}

fn valid(t: ast.Ast) -> bool {
    if t.wide.len() != t.exprs.len() || t.named.len() != t.exprs.len() ||
        t.eids.len() != t.exprs.len() || t.fn_names.len() != t.fns.len() ||
        t.fn_decls.len() != t.fns.len() || t.let_names.len() != t.lets.len() ||
        t.struct_names.len() != t.structs.len() || t.enum_names.len() != t.enums.len() ||
        t.trait_names.len() != t.traits.len() || t.pat_names.len() != t.pats.len() ||
        t.pat_types.len() != t.pats.len() || t.gen_names.len() != t.gen_spans.len() ||
        t.bound_names.len() != t.bound_spans.len() || t.bound_marks.len() != 1 ||
        t.gen_marks.len() != 1 || t.bound_marks[0] != 0 || t.gen_marks[0] != 0 { return false; }
    if t.next_eid > 1048576 { return false; }
    let mut first = true;
    let mut prev: u32 = 0;
    for n in t.eids {
        if n >= t.next_eid || (!first && n <= prev) { return false; }
        first = false; prev = n;
    }
    for n in t.exprs {
        let ok = match n.kind {
            ast.EKind.Str(parts) => { let mut good = true; for p in parts {
                match p { ast.StrPart.Hole(id) => { good = good && ref(id,t.exprs.len()); }, _ => {} }
            } good },
            ast.EKind.Unary(_, a) => ref(a,t.exprs.len()),
            ast.EKind.Binary(_,a,b) => ref(a,t.exprs.len()) && ref(b,t.exprs.len()),
            ast.EKind.Assign(a,b) => ref(a,t.exprs.len()) && ref(b,t.exprs.len()),
            ast.EKind.AssignOp(_,a,b) => ref(a,t.exprs.len()) && ref(b,t.exprs.len()),
            ast.EKind.Call(_,a) => refs(a,t.exprs.len()),
            ast.EKind.MethodCall(a,_,b) => ref(a,t.exprs.len()) && refs(b,t.exprs.len()),
            ast.EKind.Field(a,_) => ref(a,t.exprs.len()),
            ast.EKind.Index(a,b) => ref(a,t.exprs.len()) && ref(b,t.exprs.len()),
            ast.EKind.Cast(a,b) => ref(a,t.exprs.len()) && ref(b,t.types.len()),
            ast.EKind.If(a,b,c) => ref(a,t.exprs.len()) && ref(b,t.blocks.len()) && optional(c,t.exprs.len()),
            ast.EKind.While(a,b) => ref(a,t.exprs.len()) && ref(b,t.blocks.len()),
            ast.EKind.Loop(a) => ref(a,t.blocks.len()),
            ast.EKind.Block(a) => ref(a,t.blocks.len()),
            ast.EKind.Return(a) => optional(a,t.exprs.len()),
            ast.EKind.StructLit(_,_,a) => refs(a,t.field_inits.len()),
            ast.EKind.ArrayLit(a) => refs(a,t.exprs.len()),
            ast.EKind.ArrayRepeat(a,_) => ref(a,t.exprs.len()),
            ast.EKind.Match(a,b) => ref(a,t.exprs.len()) && refs(b,t.arms.len()),
            ast.EKind.For(a) => ref(a,t.fors.len()),
            ast.EKind.Closure(a,b) => refs(a,t.closure_params.len()) && ref(b,t.exprs.len()),
            ast.EKind.Try(a) => ref(a,t.exprs.len()),
            ast.EKind.Track(a) => ref(a,t.blocks.len()),
            ast.EKind.Task(_,_,a) => refs(a,t.exprs.len()),
            ast.EKind.Bad => false,
            ast.EKind.Char(a) => a <= 1114111 && !(a >= 55296 && a <= 57343),
            _ => true,
        };
        if !ok { return false; }
    }
    for n in t.stmts {
        let ok = match n.kind {
            ast.SKind.Let(a) => ref(a,t.lets.len()),
            ast.SKind.ExprStmt(a) => ref(a,t.exprs.len()),
        };
        if !ok { return false; }
    }
    for n in t.lets { if !optional(n.ty,t.types.len()) || (n.has_ty && !ref(n.ty,t.types.len())) || !ref(n.init,t.exprs.len()) { return false; } }
    for n in t.blocks { if !refs(n.stmts,t.stmts.len()) || !optional(n.tail,t.exprs.len()) || (n.has_tail && !ref(n.tail,t.exprs.len())) { return false; } }
    for n in t.types { if !refs(n.args,t.types.len()) || !optional(n.elem,t.types.len()) || (n.is_array && !ref(n.elem,t.types.len())) { return false; } }
    for n in t.params { if !ref(n.ty,t.types.len()) { return false; } }
    for n in t.fns { if !refs(n.params,t.params.len()) || !optional(n.ret,t.types.len()) || !optional(n.body,t.blocks.len()) || (n.has_ret && !ref(n.ret,t.types.len())) || n.receiver > 3 { return false; } }
    for n in t.items {
        let ok = match n.kind {
            ast.IKind.Signal(_,a) => ref(a,t.types.len()),
            ast.IKind.FnItem(a) => ref(a,t.fns.len()),
            ast.IKind.DepartItem(a) => ref(a,t.blocks.len()),
            ast.IKind.StructItem(a) => ref(a,t.structs.len()),
            ast.IKind.EnumItem(a) => ref(a,t.enums.len()),
            ast.IKind.TraitItem(a) => ref(a,t.traits.len()),
            ast.IKind.ImplItem(a) => ref(a,t.impls.len()),
            _ => true,
        };
        if !ok { return false; }
    }
    for n in t.field_inits { if !ref(n.value,t.exprs.len()) { return false; } }
    for n in t.fors {
        if !optional(n.start,t.exprs.len()) || !optional(n.end,t.exprs.len()) ||
            !optional(n.iterable,t.exprs.len()) || !ref(n.body,t.blocks.len()) { return false; }
    }
    for n in t.pats {
        match n.kind {
            ast.PatKind.Variant(_,_,a) => { if !refs(a,t.pats.len()) { return false; } },
            ast.PatKind.Char(a) => { if a > 1114111 || (a >= 55296 && a <= 57343) { return false; } },
            _ => {},
        }
    }
    for n in t.arms { if !ref(n.pat,t.pats.len()) || !ref(n.body,t.exprs.len()) { return false; } }
    for n in t.field_decls { if !ref(n.ty,t.types.len()) { return false; } }
    for n in t.structs { if !refs(n.fields,t.field_decls.len()) { return false; } }
    for n in t.variants { if !refs(n.fields,t.types.len()) { return false; } }
    for n in t.enums { if !refs(n.variants,t.variants.len()) { return false; } }
    for n in t.closure_params { if !optional(n.ty,t.types.len()) || (n.has_ty && !ref(n.ty,t.types.len())) { return false; } }
    for n in t.traits { if !refs(n.methods,t.fns.len()) || n.defaults.len() != n.methods.len() { return false; } }
    for n in t.impls { if !ref(n.ty,t.types.len()) || !optional(n.trait_ty,t.types.len()) || (n.has_trait && !ref(n.trait_ty,t.types.len())) || !refs(n.methods,t.fns.len()) { return false; } }
    true
}
''')
last.append('\n\nstruct Graph {\n    starts: Vec<u64>,\n    edges: Vec<u64>,\n    degree: Vec<u64>,\n    ok: bool,\n}\n\nimpl Graph {\n    fn begin(&mut self) { self.starts.push(self.edges.len()); }\n    fn link(&mut self, base: u64, n: u32) {\n        if n == ast.none_id() { return; }\n        let at = base + n as u64;\n        if at >= self.degree.len() || self.edges.len() >= 1048576 {\n            self.ok = false; return;\n        }\n        self.edges.push(at);\n        self.degree[at] += 1;\n    }\n    fn links(&mut self, base: u64, ns: Vec<u32>) {\n        for n in ns { self.link(base,n); }\n    }\n    fn finish(&mut self, nodes: u64) -> bool {\n        self.starts.push(self.edges.len());\n        if !self.ok || self.starts.len() != nodes + 1 { return false; }\n        let mut ready: Vec<u64> = Vec.new();\n        let mut i: u64 = 0;\n        while i < nodes {\n            if self.degree[i] == 0 { ready.push(i); }\n            i += 1;\n        }\n        let mut visited: u64 = 0;\n        while visited < ready.len() {\n            let n = ready[visited];\n            visited += 1;\n            let mut e = self.starts[n];\n            while e < self.starts[n+1] {\n                let child = self.edges[e];\n                if self.degree[child] == 0 { return false; }\n                self.degree[child] -= 1;\n                if self.degree[child] == 0 { ready.push(child); }\n                e += 1;\n            }\n        }\n        visited == nodes\n    }\n}\n\n// All accepted arena references form a DAG; reject a structurally valid\n// but cyclic payload rather than allowing recursive compiler traversal.\nfn acyclic(t: ast.Ast) -> bool {\n    let mut nodes: u64 = 0;\n    let exprs = nodes; nodes += t.exprs.len();\n    let stmts = nodes; nodes += t.stmts.len();\n    let lets = nodes; nodes += t.lets.len();\n    let blocks = nodes; nodes += t.blocks.len();\n    let types = nodes; nodes += t.types.len();\n    let params = nodes; nodes += t.params.len();\n    let fns = nodes; nodes += t.fns.len();\n    let items = nodes; nodes += t.items.len();\n    let field_inits = nodes; nodes += t.field_inits.len();\n    let fors = nodes; nodes += t.fors.len();\n    let pats = nodes; nodes += t.pats.len();\n    let arms = nodes; nodes += t.arms.len();\n    let field_decls = nodes; nodes += t.field_decls.len();\n    let structs = nodes; nodes += t.structs.len();\n    let variants = nodes; nodes += t.variants.len();\n    let enums = nodes; nodes += t.enums.len();\n    let closure_params = nodes; nodes += t.closure_params.len();\n    let traits = nodes; nodes += t.traits.len();\n    let impls = nodes; nodes += t.impls.len();\n    if nodes > 131072 { return false; }\n    let mut degree: Vec<u64> = Vec.new();\n    let mut i: u64 = 0;\n    while i < nodes { degree.push(0); i += 1; }\n    let mut g = Graph { starts: Vec.new(), edges: Vec.new(), degree: degree, ok: true };\n    for n in t.exprs {\n        g.begin();\n        match n.kind {\n            ast.EKind.Str(parts) => { for p in parts { match p { ast.StrPart.Hole(id) => { g.link(exprs,id); }, _ => {} } } },\n            ast.EKind.Unary(_,a) => { g.link(exprs,a); },\n            ast.EKind.Binary(_,a,b) => { g.link(exprs,a); g.link(exprs,b); },\n            ast.EKind.Assign(a,b) => { g.link(exprs,a); g.link(exprs,b); },\n            ast.EKind.AssignOp(_,a,b) => { g.link(exprs,a); g.link(exprs,b); },\n            ast.EKind.Call(_,a) => { g.links(exprs,a); },\n            ast.EKind.MethodCall(a,_,b) => { g.link(exprs,a); g.links(exprs,b); },\n            ast.EKind.Field(a,_) => { g.link(exprs,a); },\n            ast.EKind.Index(a,b) => { g.link(exprs,a); g.link(exprs,b); },\n            ast.EKind.Cast(a,b) => { g.link(exprs,a); g.link(types,b); },\n            ast.EKind.If(a,b,c) => { g.link(exprs,a); g.link(blocks,b); g.link(exprs,c); },\n            ast.EKind.While(a,b) => { g.link(exprs,a); g.link(blocks,b); },\n            ast.EKind.Loop(a) => { g.link(blocks,a); },\n            ast.EKind.Block(a) => { g.link(blocks,a); },\n            ast.EKind.Return(a) => { g.link(exprs,a); },\n            ast.EKind.StructLit(_,_,a) => { g.links(field_inits,a); },\n            ast.EKind.ArrayLit(a) => { g.links(exprs,a); },\n            ast.EKind.ArrayRepeat(a,_) => { g.link(exprs,a); },\n            ast.EKind.Match(a,b) => { g.link(exprs,a); g.links(arms,b); },\n            ast.EKind.For(a) => { g.link(fors,a); },\n            ast.EKind.Closure(a,b) => { g.links(closure_params,a); g.link(exprs,b); },\n            ast.EKind.Try(a) => { g.link(exprs,a); },\n            ast.EKind.Track(a) => { g.link(blocks,a); },\n            ast.EKind.Task(_,_,a) => { g.links(exprs,a); },\n            _ => {},\n        }\n    }\n    for n in t.stmts {\n        g.begin();\n        match n.kind { ast.SKind.Let(a) => { g.link(lets,a); }, ast.SKind.ExprStmt(a) => { g.link(exprs,a); } }\n    }\n    for n in t.lets {\n        g.begin();\n        g.link(types,n.ty); g.link(exprs,n.init);\n    }\n    for n in t.blocks {\n        g.begin();\n        g.links(stmts,n.stmts); g.link(exprs,n.tail);\n    }\n    for n in t.types {\n        g.begin();\n        g.links(types,n.args); g.link(types,n.elem);\n    }\n    for n in t.params {\n        g.begin();\n        g.link(types,n.ty);\n    }\n    for n in t.fns {\n        g.begin();\n        g.links(params,n.params); g.link(types,n.ret); g.link(blocks,n.body);\n    }\n    for n in t.items {\n        g.begin();\n        match n.kind {\n            ast.IKind.Signal(_,a) => { g.link(types,a); },\n            ast.IKind.FnItem(a) => { g.link(fns,a); },\n            ast.IKind.DepartItem(a) => { g.link(blocks,a); },\n            ast.IKind.StructItem(a) => { g.link(structs,a); },\n            ast.IKind.EnumItem(a) => { g.link(enums,a); },\n            ast.IKind.TraitItem(a) => { g.link(traits,a); },\n            ast.IKind.ImplItem(a) => { g.link(impls,a); },\n            _ => {},\n        }\n    }\n    for n in t.field_inits {\n        g.begin();\n        g.link(exprs,n.value);\n    }\n    for n in t.fors {\n        g.begin();\n        g.link(exprs,n.start); g.link(exprs,n.end); g.link(exprs,n.iterable); g.link(blocks,n.body);\n    }\n    for n in t.pats {\n        g.begin();\n        match n.kind { ast.PatKind.Variant(_,_,a) => { g.links(pats,a); }, _ => {} }\n    }\n    for n in t.arms {\n        g.begin();\n        g.link(pats,n.pat); g.link(exprs,n.body);\n    }\n    for n in t.field_decls {\n        g.begin();\n        g.link(types,n.ty);\n    }\n    for n in t.structs {\n        g.begin();\n        g.links(field_decls,n.fields);\n    }\n    for n in t.variants {\n        g.begin();\n        g.links(types,n.fields);\n    }\n    for n in t.enums {\n        g.begin();\n        g.links(variants,n.variants);\n    }\n    for n in t.closure_params {\n        g.begin();\n        g.link(types,n.ty);\n    }\n    for n in t.traits {\n        g.begin();\n        g.links(fns,n.methods);\n    }\n    for n in t.impls {\n        g.begin();\n        g.link(types,n.trait_ty); g.link(types,n.ty); g.links(fns,n.methods);\n    }\n    g.finish(nodes)\n}\n')
out.write_text('\n'.join([prim,*w,*r,*last])+'\n')
