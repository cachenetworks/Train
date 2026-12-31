import json, random
rng=random.Random(42)
records=[]
for i in range(256):
 records.append({"id": 100000+i, "name": f"Event {i} \"demo\"" if i%7==0 else f"Event {i}", "region":rng.choice(["AU","US","EU","JP"]), "active":bool(i%2), "value":rng.randrange(10000), "tags":[rng.choice(["dev","prod","edge","api"]),f"v{i%5}"], "latency":[rng.randrange(1000) for _ in range(4)], "error":None})
data=json.dumps(records,separators=(',',':'), ensure_ascii=True)
open("input.json","w").write(data)
# Input is same JSON literal for all 3. Scan fixed corpus repeatedly for comparable in-memory throughput.
open("input.train","w").write("fn corpus() -> String { String.from("+json.dumps(data).replace("{","{{").replace("}","}}")+") }\n")
open("input.hpp","w").write('const std::string data=R"TRAINJSON('+data+')TRAINJSON";\n')
open("input.rs","w").write('const DATA: &str=r#"'+data+'"#;\n')
