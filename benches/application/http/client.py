#!/usr/bin/env python3
import argparse, hashlib, json, os, selectors, socket, subprocess, time, statistics
from pathlib import Path
REQ=b'GET /health HTTP/1.1\r\nHost: localhost\r\nConnection: close\r\n\r\n'
OK=b'HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nContent-Length: 15\r\nConnection: close\r\n\r\n{"status":"ok"}'
BAD=b'HTTP/1.1 400 Bad Request\r\nContent-Length: 0\r\nConnection: close\r\n\r\n'
def fetch(port,req=REQ,split=False):
    with socket.create_connection(('127.0.0.1',port),timeout=4) as sock:
        if split:
            sock.sendall(req[:20]); time.sleep(0.005); sock.sendall(req[20:])
        else: sock.sendall(req)
        chunks=[]
        while True:
            chunk=sock.recv(4096)
            if not chunk: break
            chunks.append(chunk)
        return b''.join(chunks)
def run(exe,n,warmup,server_cpu):
    cmd=[str(Path(exe).resolve())]
    if server_cpu is not None: cmd=['taskset','-c',str(server_cpu)]+cmd
    with subprocess.Popen(cmd,stdout=subprocess.PIPE,stderr=subprocess.PIPE,text=True) as p:
        try:
            with selectors.DefaultSelector() as sel:
                sel.register(p.stdout,selectors.EVENT_READ)
                if not sel.select(timeout=8): raise RuntimeError('server readiness timeout')
                line=p.stdout.readline().strip()
            if not line.isdigit(): raise RuntimeError('unexpected server readiness: '+line)
            port=int(line)
            assert fetch(port,split=True)==OK
            assert fetch(port,REQ.replace(b'/health',b'/broken'))==BAD
            for _ in range(warmup): assert fetch(port)==OK
            elapsed=[]
            digest=hashlib.sha256()
            t0=time.perf_counter_ns()
            for _ in range(n):
                t=time.perf_counter_ns(); response=fetch(port); elapsed.append(time.perf_counter_ns()-t)
                if response!=OK: raise ValueError(f'{exe} unexpected {response!r}')
                digest.update(response)
            duration=time.perf_counter_ns()-t0
            return {'executable':exe,'requests':n,'elapsed_ms':duration/1e6,'requests_per_second':n*1e9/duration,'latency_median_us':statistics.median(elapsed)/1000,'latency_p95_us':sorted(elapsed)[min(n-1,int(n*.95))]/1000,'response_checksum_sha256':digest.hexdigest()}
        finally:
            p.terminate()
            try:p.wait(timeout=3)
            except subprocess.TimeoutExpired:p.kill();p.wait()
if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('executable',nargs='+')
    ap.add_argument('--requests',type=int,default=3000)
    ap.add_argument('--warmup',type=int,default=100)
    ap.add_argument('--runs',type=int,default=5)
    ap.add_argument('--server-cpu',type=int)
    args=ap.parse_args()
    assert args.requests>0 and args.runs>0
    rows=[]
    for i in range(args.runs):
        exes=args.executable[i%len(args.executable):]+args.executable[:i%len(args.executable)]
        for exe in exes: rows.append(run(exe,args.requests,args.warmup,args.server_cpu))
    assert len({x['response_checksum_sha256'] for x in rows})==1
    print(json.dumps(rows,indent=2))
