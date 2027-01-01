#!/usr/bin/env python3
"""Compare Rust compiler profiles, keeping generated Train tests unchanged.
Build the two compiler profiles separately. Use a quiet Linux host. The
selected cases run twice per profile; the optimized checked compiler then
runs every named frontend ticket. There is no test outcome cache.
"""
import argparse, hashlib, json, os, pathlib, re, subprocess, time, statistics
p=argparse.ArgumentParser(description=__doc__)
p.add_argument('--source',required=True,type=pathlib.Path)
p.add_argument('--source-commit',required=True)
p.add_argument('--debug',required=True,type=pathlib.Path)
p.add_argument('--checked-opt',required=True,type=pathlib.Path)
p.add_argument('--report',required=True,type=pathlib.Path)
p.add_argument('--cpu',type=int,default=0)
a=p.parse_args()
source=a.source.resolve(); bins={'debug':a.debug.resolve(),'checked-opt':a.checked_opt.resolve()}
filters=['test_missing_entry_point','test_keyword_brace_eof','test_fn_and_depart']
all_names=sorted(f'tests/{f.name}::{name}' for f in (source/'selfhost/tests').glob('*.ticket') for name in re.findall(r'^fn (test_\w+)\(',f.read_text(),re.M))
assert len(all_names)==57,all_names
expected=sorted(n for n in all_names if any(s in n for s in filters))
os.sched_setaffinity(0,{a.cpu})
def run(label, selected):
    args=[str(bins[label]),'test','--message-format','json',*selected]
    start=time.monotonic_ns();r=subprocess.run(args,cwd=source/'selfhost',capture_output=True,text=True,timeout=3600); wall=(time.monotonic_ns()-start)/1e9
    if r.returncode: raise RuntimeError(f'{label}: {r.returncode}: {r.stderr[-2000:]} {r.stdout[-2000:]}')
    rows=[json.loads(l) for l in r.stdout.splitlines() if l.startswith('{')]
    names=sorted(x['ticket'] for x in rows if x['status']=='passed')
    assert len(rows)==len(names) and names==(expected if selected else all_names), (label,rows)
    print(label,'filtered' if selected else 'all',len(names),f'{wall:.3f}s',flush=True)
    return {'wall_s':wall,'tickets':rows}
report={'source_commit':a.source_commit,'cpu':a.cpu,'profiles':{k:{'sha256':hashlib.sha256(v.read_bytes()).hexdigest(),'runs':[]} for k,v in bins.items()},'flags':{'debug':'default Cargo dev','checked-opt':'Cargo release opt-level=1, debug-assertions=true, overflow-checks=true'},'selected':expected}
def checkpoint():
    # Partial evidence is deliberately distinct from the final complete report.
    partial=a.report.with_suffix('.partial.json')
    temp=partial.with_suffix('.tmp')
    temp.write_text(json.dumps(report,indent=2)+'\n')
    temp.replace(partial)
for order in [('debug','checked-opt'),('checked-opt','debug')]:
    for k in order:
        report['profiles'][k]['runs'].append(run(k,filters))
        checkpoint()
for k in bins: report['profiles'][k]['median_s']=statistics.median(x['wall_s'] for x in report['profiles'][k]['runs'])
checkpoint()
report['full_checked_opt']=run('checked-opt',[])
a.report.write_text(json.dumps(report,indent=2)+'\n')
print('median selected speedup',report['profiles']['debug']['median_s']/report['profiles']['checked-opt']['median_s'],flush=True)
