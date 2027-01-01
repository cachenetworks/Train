#!/usr/bin/env python3
"""Maintain the existing bounded schedule, unroll groups of SHA rounds."""
import sys
from pathlib import Path
src=Path(sys.argv[1]).read_text(); group=int(sys.argv[2]); assert group in (1,2,4,8,16)
start=src.index('round:\n  %t = phi',src.index('define internal void @sha.compress'))
end=src.index('\ndefine void @loco_sha_init()',start)
lines=['round:',f'  %t = phi i32 [ 0, %rounds0 ], [ %tnext, %round ]']
names=['a','b','c','d','ee','f','g','h']
hashes=['ha','hb','hc','hd','he','hf','hg','hh']
# Make deterministic SSA, with the final group state feeding the next group.
for n,h in zip(names,hashes):lines.append(f'  %{n} = phi i32 [ %{h}, %rounds0 ], [ %final.{n}, %round ]')
k=0
def op(expr):
 global k
 n=f'%u{k}';k+=1;lines.append(f'  {n} = {expr}');return n
def rot(v,n):
 x=op(f'lshr i32 {v}, {n}');y=op(f'shl i32 {v}, {32-n}')
 return op(f'or i32 {x}, {y}')
def sigma(v,a,b,c):
 x,y,z=rot(v,a),rot(v,b),rot(v,c)
 xy=op(f'xor i32 {x}, {y}')
 return op(f'xor i32 {xy}, {z}')
def add(*xs):
 v=xs[0]
 for x in xs[1:]:v=op(f'add i32 {v}, {x}')
 return v
state=['%'+n for n in names]
for j in range(group):
 a,b,c,d,e,f,g,h=state
 idx='%t' if j==0 else op(f'add i32 %t, {j}')
 wi=op(f'zext i32 {idx} to i64')
 kp=op(f'getelementptr [64 x i32], ptr @sha.k, i64 0, i64 {wi}')
 wp=op(f'getelementptr [64 x i32], ptr %w, i64 0, i64 {wi}')
 kv=op(f'load i32, ptr {kp}, align 4');wv=op(f'load i32, ptr {wp}, align 4')
 s1=sigma(e,6,11,25);fg=op(f'xor i32 {f}, {g}');ef=op(f'and i32 {e}, {fg}');ch=op(f'xor i32 {g}, {ef}')
 t1=add(h,s1,ch,kv,wv)
 s0=sigma(a,2,13,22);ab=op(f'and i32 {a}, {b}');axb=op(f'xor i32 {a}, {b}');caxb=op(f'and i32 {c}, {axb}');maj=op(f'xor i32 {ab}, {caxb}')
 t2=add(s0,maj)
 state=[add(t1,t2),a,b,c,add(d,t1),e,f,g]
# Copy identities via add 0. LLVM optimizes these away; native emits identity
# lowering without risking a miswired loop phi.
for n,v in zip(names,state):lines.append(f'  %final.{n} = add i32 {v}, 0')
lines.extend([f'  %tnext = add i32 %t, {group}','  %more.rounds = icmp ult i32 %tnext, 64','  br i1 %more.rounds, label %round, label %fin','fin:'])
for n,h,p in zip(names,hashes,['@sha.h','%hbp','%hcp','%hdp','%hep','%hfp','%hgp','%hhp']):
 v=op(f'add i32 %{h}, %final.{n}')
 lines.append(f'  store i32 {v}, ptr {p}, align 4')
lines+=['  ret void','}','']
Path(sys.argv[3]).write_text(src[:start]+'\n'.join(lines)+src[end:])
