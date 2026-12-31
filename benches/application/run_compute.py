#!/usr/bin/env python3
"""Time checksum-verified complete processes, rotating order. Run only after builds finish."""
import argparse, json, os, pathlib, statistics, subprocess, time, platform, hashlib
root=pathlib.Path(__file__).resolve().parent
ap=argparse.ArgumentParser()
ap.add_argument('directory'); ap.add_argument('expected'); ap.add_argument('exes',nargs='+')
ap.add_argument('--cpus',default='0'); ap.add_argument('--runs',type=int,default=7); ap.add_argument('--warmups',type=int,default=2); ap.add_argument('--output',required=True)
args=ap.parse_args()
wd=root/args.directory
timings={x:[] for x in args.exes}; results=[]
def run(x):
  cmd=['taskset','-c',args.cpus,str(wd/x)]
  start=time.perf_counter_ns(); p=subprocess.run(cmd,cwd=wd,capture_output=True,text=True,timeout=120,check=True); ms=(time.perf_counter_ns()-start)/1e6
  if p.stdout.strip()!=args.expected: raise ValueError(f'{x}: {p.stdout!r} != {args.expected!r}')
  return ms
for _ in range(args.warmups):
 for x in args.exes: run(x)
for i in range(args.runs):
 for x in args.exes[i%len(args.exes):]+args.exes[:i%len(args.exes)]:
  ms=run(x); timings[x].append(ms); results.append({'round':i,'executable':x,'wall_ms':ms}); print(f'{args.directory} {i} {x} {ms:.2f} ms',flush=True)
out={'workload':args.directory,'expected_stdout':args.expected,'cpu_affinity':args.cpus,'hardware':next((l.split(':',1)[1].strip() for l in pathlib.Path('/proc/cpuinfo').read_text().splitlines() if l.startswith('model name')),'unknown'),'platform':platform.platform(),'runs':args.runs,'warmups':args.warmups,'executables':{x:{'sha256':hashlib.sha256((wd/x).read_bytes()).hexdigest(),'median_ms':statistics.median(v),'min_ms':min(v),'max_ms':max(v),'runs_ms':v} for x,v in timings.items()},'measurements':results}
(root/args.output).write_text(json.dumps(out,indent=2)+'\n')
print(json.dumps({x:statistics.median(v) for x,v in timings.items()}))
