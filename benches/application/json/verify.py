import json, hashlib
def walk(x):
    if isinstance(x,bool) or x is None: return 0
    if isinstance(x,int): return x
    if isinstance(x,str): return sum(x.encode("ascii"))
    if isinstance(x,list): return sum(map(walk,x))
    if isinstance(x,dict): return sum(walk(k)+walk(v) for k,v in x.items())
    raise ValueError(type(x))
b=open("input.json","rb").read()
assert len(b)==34901
assert hashlib.sha256(b).hexdigest()=="df6880a619834a5cc886492ce00173647711b549c0431820bd47c4bbbf6baa2e"
print(500*walk(json.loads(b)))
