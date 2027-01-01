#!/usr/bin/env python3
"""Compile and run the parsed-arena codec's direct positive/negative probe.

Linux x86-64. The source-root points at the experimental compiler source,
fixtures-root at the exact baseline fixture checkout, and compiler at an
installed known-good Train compiler. All fixture digests are checked.
"""
import argparse, hashlib, json, pathlib, subprocess, tempfile
from pathlib import Path

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--compiler',required=True,type=Path)
    p.add_argument('--source-root',required=True,type=Path)
    p.add_argument('--fixtures-root',required=True,type=Path)
    p.add_argument('--backend',choices=['native','clang'],default='native')
    a=p.parse_args()
    here=Path(__file__).resolve().parent
    source=a.source_root.resolve(strict=True)
    fixtures=a.fixtures_root.resolve(strict=True)
    rows=json.loads((here/'probe-fixtures.json').read_text())
    calls=[]
    for f in rows:
        path=(fixtures/f['path']).resolve(strict=True)
        if fixtures not in path.parents or hashlib.sha256(path.read_bytes()).hexdigest()!=f['sha256']:
            raise RuntimeError(f"fixture mismatch: {f['path']}")
        # String interpolation uses doubled braces in Train string literals.
        literal=json.dumps(str(path)).replace('{','{{').replace('}','}}')
        calls.append(f'    if roundtrip(String.from({literal})) {{ n += 1; }}')
    text=(here/'codec-probe-template.train').read_text().replace('    // GENERATED_CALLS','\n'.join(calls))
    with tempfile.NamedTemporaryFile(prefix='codec-probe-',suffix='.train',dir=source/'selfhost/src',mode='w',delete=False) as f:
        f.write(text); entry=Path(f.name)
    try:
        with tempfile.TemporaryDirectory(prefix='train-codec-probe-') as td:
            output=Path(td)/'probe'
            links=sum((['--link',str(source/'selfhost/rt'/name)] for name in ['fs.ll','fs_unix.ll','io.ll','cli.ll']),[])
            subprocess.run([str(a.compiler.resolve(strict=True)),'--backend',a.backend,str(entry),*links,'-o',str(output)],check=True)
            result=subprocess.run([str(output)],capture_output=True,text=True,check=True)
            assert 'malformed, cyclic and out-of-range records refused' in result.stdout
            assert f'roundtrip accepted {len(rows)} / {len(rows)}' in result.stdout,result.stdout
            print(result.stdout,end='')
    finally:
        entry.unlink(missing_ok=True)

if __name__=='__main__':
    main()
