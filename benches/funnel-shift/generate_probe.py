#!/usr/bin/env python3
"""Generate deterministic direct LLVM funnel/rotate property checks."""
from pathlib import Path
import random,sys
root=Path(sys.argv[1] if len(sys.argv)>1 else Path(__file__).resolve().parent/'tests')
root.mkdir(parents=True,exist_ok=True)
ll=[];train=[]
rng=random.Random(20270101)
cases=0
for width in (32,64):
 t=f'i{width}';u=f'u{width}';mask=(1<<width)-1
 for direction in ('l','r'):
  intr=f'llvm.fsh{direction}.{t}'
  ll.append(f'declare {t} @{intr}({t}, {t}, {t})')
  for mode in ('dynamic','same','constant','zero','wrap'):
   name=f'funnel_{direction}{width}_{mode}'
   args=f'{t} %a, {t} %b, {t} %c'
   av,bv,cv='%a','%b','%c'
   if mode=='same':bv=av
   elif mode=='constant':cv=str(7 if width==32 else 33)
   elif mode=='zero':cv='0'
   elif mode=='wrap':cv=str(width+1)
   ll.extend([f'define {t} @{name}({args}) {{','entry:',f'  %r = call {t} @{intr}({t} {av}, {t} {bv}, {t} {cv})',f'  ret {t} %r','}'])
   train.append(f'unsafe extern "C" fn {name}(a: {u}, b: {u}, c: {u}) -> {u};')
train.append('depart {')
for width in (32,64):
 mask=(1<<width)-1
 edge=[0,1,2,1<<(width-1),mask,mask-1,0xaaaaaaaa&mask,0x55555555&mask]
 if width==64:edge+=[0xFEDCBA9876543210,0x123456789abcdef0]
 for direction in ('l','r'):
  for mode in ('dynamic','same','constant','zero','wrap'):
   name=f'funnel_{direction}{width}_{mode}'
   # 40 fixed boundary/random probes per function, including maximal counts.
   checks=[(edge[i%len(edge)],edge[(i*3+1)%len(edge)],c) for i,c in enumerate([0,1,width-1,width,width+1,2*width-1,2*width,mask,mask-1,7,33])]
   checks+=[(rng.getrandbits(width),rng.getrandbits(width),rng.getrandbits(width)) for _ in range(30)]
   for a,b,c in checks:
    aa,bb,cc=a,b,c
    if mode=='same':bb=aa
    elif mode=='constant':cc=7 if width==32 else 33
    elif mode=='zero':cc=0
    elif mode=='wrap':cc=width+1
    n=cc%width
    if direction=='r':want=bb if n==0 else ((bb>>n)|(aa<<(width-n)))&mask
    else:want=aa if n==0 else ((aa<<n)|(bb>>(width-n)))&mask
    train.append(f'    assert(unsafe("independent funnel shift property") {{ {name}({a}, {b}, {c}) }} == {want});')
    cases+=1
train+= [f'    say("{cases} exact funnel/rotate cases passed");','}']
(root/'funnel.ll').write_text('\n'.join(ll)+'\n')
(root/'funnel.train').write_text('\n'.join(train)+'\n')
(root/'funnel.out').write_text(f'{cases} exact funnel/rotate cases passed\n')
