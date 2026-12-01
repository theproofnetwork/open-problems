import json, random, sys
import os
WORK = os.path.expanduser(os.environ.get("WORK_DIR", "~/Projects/open-problems-work"))
sys.path.insert(0, os.path.join(WORK, "seed", "scripts"))
import create_markets as cm
idx = {e["theorem"]: e for e in json.load(open("../seed-2325d11/index.json"))["entries"]}
miss = json.load(open("missing63.json"))
ch = json.load(open("challenges.json")); random.seed(1)
sample = random.sample(ch, 60)
out = []
for t in miss: out.append({"kind": "new", "theorem": t})
for c in sample: out.append({"kind": "check", "theorem": c["params"]["theorem"], "id": c["id"]})
rows = []
for o in out:
    e = idx[o["theorem"]]
    rows.append({**o, "module": e["module"], "title": e["title"], "description": cm.description(e)})
json.dump(rows, open("build63-in.json", "w"))
print(len(rows))
