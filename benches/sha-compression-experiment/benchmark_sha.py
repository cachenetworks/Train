#!/usr/bin/env python3
"""Time exact image hashing of equally sized padded native and LLVM ELF probes."""
import argparse, hashlib, json, os, pathlib, platform, statistics, subprocess, time
p=argparse.ArgumentParser(description=__doc__)
p.add_argument('--directory',type=pathlib.Path,required=True)
p.add_argument('--report',type=pathlib.Path,required=True)
p.add_argument('--runs',type=int,default=5)
p.add_argument('--warmups',type=int,default=1)
p.add_argument('--names',nargs='+',default=['baseline-native','candidate-native','baseline-clang','candidate-clang'])
a=p.parse_args()
names=a.names
probes={}
size=8*1024*1024
for name in names:
 exe=a.directory/name
 old=exe.read_bytes()
 if len(old)>size:raise RuntimeError('probe larger than fixed input size')
 exe.write_bytes(old+bytes(size-len(old)))
 probes[name]=(exe,hashlib.sha256(exe.read_bytes()).hexdigest())
results={n:[] for n in names}
for i in range(a.runs+a.warmups):
 for n in names[i%len(names):]+names[:i%len(names)]:
  exe,want=probes[n];t=time.perf_counter_ns()
  r=subprocess.run([str(exe.resolve())],capture_output=True,text=True,check=True)
  ms=(time.perf_counter_ns()-t)/1e6
  assert r.stdout.strip()==want,(n,r.stdout,want)
  if i>=a.warmups:results[n].append(ms)
data={'size_bytes_each':size,'sha256_rounds_per_run':4,'checked_expected_sha256':{n:want for n,(exe,want) in probes.items()},'cpu_affinity':sorted(os.sched_getaffinity(0)),'platform':platform.platform(),'runs':a.runs,'warmups':a.warmups,'measurements':{n:{'samples_ms':v,'median_ms':statistics.median(v)} for n,v in results.items()}}
a.report.write_text(json.dumps(data,indent=2)+'\n')
print({n:round(statistics.median(v),2) for n,v in results.items()},flush=True)
