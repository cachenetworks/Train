import pathlib,sys,os,json,hashlib,statistics,argparse
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parents[1]))
import run as b
ap=argparse.ArgumentParser(description='Benchmark prebuilt equivalent executables in DIR; pin CPU externally.')
ap.add_argument('directory',type=pathlib.Path)
root=ap.parse_args().directory.resolve(strict=True)
result={'cpu_affinity':sorted(os.sched_getaffinity(0)), 'runs':15, 'warmups':3,'workloads':{}}
for w in ['format_int','literal_bulk']:
 labels=['baseline-baseline','baseline-decimal','reciprocal-baseline','reciprocal-decimal']
 builds=[(n,str(root/f'{w}-{n}'),0) for n in labels]
 data={}
 rows=list(b.bench_group(builds,15,b.EXPECTED[w],3,data))
 assert all(x[-1] for x in rows)
 for n,p,_ in builds: data[n]['executable_sha256']=hashlib.sha256(pathlib.Path(p).read_bytes()).hexdigest()
 result['workloads'][w]=data
 print(w,{row[0]:round(row[3]*1000,3) for row in rows},flush=True)
(root/f'additive-cpu{result["cpu_affinity"][0]}.json').write_text(json.dumps(result,indent=2)+'\n')
