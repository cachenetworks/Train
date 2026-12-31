#!/usr/bin/env python3
"""Compare portable O2, host CPU, Thin/Full LTO and trained IR PGO locally.

Same fixture, same checked semantics, same Train compiler. PGO is trained on
these deterministic inputs (in-sample); not an out-of-sample workload claim.
Do not time during concurrent builds or measurements. --verify-only performs
real builds, training/profile merge and checksum checks, with no speed claim.
"""
import argparse
import hashlib
import json
import math
import os
from pathlib import Path
import platform
import statistics
import subprocess
import tempfile
import time
from run import EXPECTED

ROOT = Path(__file__).resolve().parent
WORKLOADS = {k: (ROOT/f'{k}.train', v) for k,v in EXPECTED.items()}
WORKLOADS.update({'application-json': (ROOT/'application/json/benchmark.train','14460656000'),
                  'application-sort': (ROOT/'application/sort/sort.train','250000 458994699 0')})
PROFILES = {'portable-o2': ['--opt-level','2','--cpu','portable'],
            'native-cpu-o2': ['--opt-level','2','--cpu','native'],
            'thin-lto-o2': ['--opt-level','2','--lto','thin'],
            'full-lto-o2': ['--opt-level','2','--lto','full']}


def sha(path): return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def timed(argv, cwd, env, expected=None):
    start=time.perf_counter_ns()
    p=subprocess.run([str(x) for x in argv],cwd=cwd,env=env,capture_output=True,text=True,timeout=180)
    ms=(time.perf_counter_ns()-start)/1e6
    if p.returncode or (expected is not None and p.stdout.strip()!=expected):
        raise RuntimeError(f'{argv}: status {p.returncode}, expected {expected!r}\n{p.stdout}\n{p.stderr}')
    return ms,p.stdout


def stats(samples):
    return {'samples_ms':samples,'median_ms':statistics.median(samples),'p95_ms':sorted(samples)[math.ceil(len(samples)*.95)-1]}


def cohort(name,source,expected,compiler,profdata,root,env,runs,warmups,verify):
    work=root/name; work.mkdir()
    records={}; binaries={}
    for label,flags in PROFILES.items():
        out=work/label; argv=[compiler,source,'--backend','clang',*flags,'-o',out]
        elapsed,_=timed(argv,work,env); timed([out],work,env,expected)
        records[label]={'flags':flags,'size_bytes':out.stat().st_size,'sha256':sha(out),'checksum_ok':True}
        if not verify: records[label]['compile_ms']=elapsed
        binaries[label]=out
    # Genuine IR instrumentation; keep training cost distinct from build/run.
    raw=work/'raw'; raw.mkdir(); instrumented=work/'instrumented'; merged=work/'trained.profdata'; out=work/'pgo-o2'
    build_ms,_=timed([compiler,source,'--backend','clang','--opt-level','2','--pgo-generate',raw,'-o',instrumented],work,env)
    train_ms,_=timed([instrumented],work,env,expected)
    raws=sorted(raw.glob('*.profraw')); assert raws, 'compiler produced no raw profile'
    _,shown=timed([profdata,'show','--all-functions','--counts',raws[0]],work,env)
    assert 'Instrumentation level: IR' in shown and 'Total functions: 0' not in shown, 'not a real IR profile'
    merge_ms,_=timed([profdata,'merge',*raws,'-o',merged],work,env)
    pgo_flags=['--opt-level','2','--pgo-use',str(merged)]
    pgo_ms,_=timed([compiler,source,'--backend','clang',*pgo_flags,'-o',out],work,env)
    timed([out],work,env,expected)
    records['pgo-o2']={'flags':['--opt-level','2','--pgo-use','<merged IR profile>'],'size_bytes':out.stat().st_size,'sha256':sha(out),'checksum_ok':True,'profile_sha256':sha(merged),'training':'same checksummed fixture; in-sample'}
    if not verify: records['pgo-o2'].update(compile_ms=pgo_ms,instrument_compile_ms=build_ms,training_ms=train_ms,profile_merge_ms=merge_ms)
    binaries['pgo-o2']=out
    if not verify:
        order=list(binaries); times={k:[] for k in order}
        for n in range(warmups+runs):
            rotate=n%len(order)
            for k in order[rotate:]+order[:rotate]:
                elapsed,_=timed([binaries[k]],work,env,expected)
                if n>=warmups: times[k].append(elapsed)
        for k in order: records[k]['runtime']=stats(times[k])
    print(f'{name}: all {len(binaries)} profiles match',flush=True)
    return {'source_sha256':sha(source),'expected_stdout':expected,'profiles':records}


def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--trainself',required=True,type=Path)
    p.add_argument('--profdata',default=os.getenv('TRAIN_LLVM_PROFDATA','llvm-profdata'));p.add_argument('--runs',type=int,default=10)
    p.add_argument('--warmups',type=int,default=2);p.add_argument('--only',choices=tuple(WORKLOADS),action='append');p.add_argument('--verify-only',action='store_true');p.add_argument('--report',required=True,type=Path)
    a=p.parse_args()
    if a.runs<1 or a.warmups<0:p.error('runs must be positive and warmups nonnegative')
    compiler=a.trainself.resolve(strict=True);env=dict(os.environ);env.pop('LLVM_PROFILE_FILE',None)
    clang=os.environ.get('TRAIN_CLANG','clang')
    cpu=platform.processor()
    if Path('/proc/cpuinfo').exists():cpu=next((l.split(':',1)[1].strip() for l in Path('/proc/cpuinfo').read_text().splitlines() if l.startswith('model name')),cpu)
    report={'schema':1,'verify_only':a.verify_only,'trainself_sha256':sha(compiler),'clang_version':'\n'.join(line for line in subprocess.check_output([clang,'--version'],text=True).splitlines() if not line.startswith('InstalledDir:')),'profdata_version':subprocess.check_output([a.profdata,'--version'],text=True),'platform':platform.platform(),'cpu':cpu,'cpu_affinity':sorted(os.sched_getaffinity(0)) if hasattr(os,'sched_getaffinity') else None,'runs':a.runs if not a.verify_only else 0,'warmups':a.warmups if not a.verify_only else 0,'workloads':{}}
    with tempfile.TemporaryDirectory(prefix='train-llvm-cohort-') as td:
        for name in dict.fromkeys(a.only or WORKLOADS):
            src,expected=WORKLOADS[name];report['workloads'][name]=cohort(name,src,expected,compiler,a.profdata,Path(td),env,a.runs,a.warmups,a.verify_only)
    a.report.parent.mkdir(parents=True,exist_ok=True);a.report.write_text(json.dumps(report,indent=2)+'\n')

if __name__=='__main__':main()
