#!/usr/bin/env python3
"""Unroll the project's existing portable SHA-256 compression, using its own
64 round constants and standard modular i32 operations. No external runtime."""
import re,sys
from pathlib import Path
src=Path(sys.argv[1]).read_text()
const=re.search(r'@sha\.k = .*?\[64 x i32\] \[(.*?)\]',src,re.S)
assert const
ks=list(map(int,re.findall(r'i32 (\d+)',const[1])))
assert len(ks)==64
lines=['; Unrolled portable SHA-256. Schedule words are expanded immediately before','; use, retaining only the prior 16; this avoids variable-indexed stack words.','define internal void @sha.compress(ptr %block) {','entry:']
count=0
def op(expr):
 global count
 n=f'%v{count}';count+=1;lines.append(f'  {n} = {expr}');return n
def rot(v,n):
 a=op(f'lshr i32 {v}, {n}')
 b=op(f'shl i32 {v}, {32-n}')
 return op(f'or i32 {a}, {b}')
def combine(v,a,b,c,small=False):
 x,y=rot(v,a),rot(v,b)
 z=op(f'lshr i32 {v}, {c}') if small else rot(v,c)
 return op(f'xor i32 {op(f"xor i32 {x}, {y}")}, {z}')
def add(*xs):
 v=xs[0]
 for x in xs[1:]:v=op(f'add i32 {v}, {x}')
 return v
hs=[];ps=[]
for i in range(8):
 p=op(f'getelementptr [8 x i32], ptr @sha.h, i64 0, i64 {i}');ps.append(p)
 hs.append(op(f'load i32, ptr {p}, align 4'))
state=hs.copy();w=[]
for t in range(64):
 if t<16:
  xs=[]
  for j in range(4):
   p=op(f'getelementptr i8, ptr %block, i64 {t*4+j}')
   v=op(f'load i8, ptr {p}, align 1')
   x=op(f'zext i8 {v} to i32')
   xs.append(op(f'shl i32 {x}, {24-8*j}') if j<3 else x)
  word=op(f'or i32 {op(f"or i32 {xs[0]}, {xs[1]}")}, {op(f"or i32 {xs[2]}, {xs[3]}")}')
 else:
  s0=combine(w[t-15],7,18,3,small=True)
  s1=combine(w[t-2],17,19,10,small=True)
  word=add(w[t-16],s0,w[t-7],s1)
 w.append(word)
 a,b,c,d,e,f,g,h=state
 s1=combine(e,6,11,25)
 # Ch = g XOR (e AND (f XOR g)); equivalent to standard SHA-256 Ch.
 fg=op(f"xor i32 {f}, {g}")
 ef=op(f"and i32 {e}, {fg}")
 ch=op(f"xor i32 {g}, {ef}")
 t1=add(h,s1,ch,str(ks[t]),word)
 s0=combine(a,2,13,22)
 # Maj = (a AND b) XOR (c AND (a XOR b)).
 ab=op(f"and i32 {a}, {b}")
 axb=op(f"xor i32 {a}, {b}")
 caxb=op(f"and i32 {c}, {axb}")
 maj=op(f"xor i32 {ab}, {caxb}")
 t2=add(s0,maj)
 state=[add(t1,t2),a,b,c,add(d,t1),e,f,g]
for p,h,v in zip(ps,hs,state):
 final=add(h,v);lines.append(f'  store i32 {final}, ptr {p}, align 4')
lines.extend(['  ret void','}'])
a=src.index('define internal void @sha.compress(ptr %block) {')
b=src.index('\ndefine void @loco_sha_init()',a)
Path(sys.argv[2]).write_text(src[:a]+'\n'.join(lines)+'\n'+src[b:])
