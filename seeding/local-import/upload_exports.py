"""Uploads each export to prod R2 as evidence/runs/<run>/build.export.<sha256>, N at a time. Resume-safe: what is there stays.
   python3 -I upload_exports.py [--write] [--only <challenge id>...] [--threads N]   (r2-prod.env in the environment)
   Writes uploaded.json: the challenge ids whose export is in prod (checked by size)."""
import concurrent.futures, hashlib, json, os, sys, time
import os
WORK = os.path.expanduser(os.environ.get("WORK_DIR", "~/Projects/open-problems-work"))
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import r2lib
D = WORK
plan = json.load(open("plan.json"))
args = sys.argv[1:]
def after(flag):
    out = []
    for a in args[args.index(flag) + 1:]:
        if a.startswith("--"): break
        out.append(a)
    return out
only = after("--only") if "--only" in args else sorted(plan, key=lambda c: plan[c]["bytes"])  # smallest first: more challenges are done sooner
threads = int(args[args.index("--threads") + 1]) if "--threads" in args else 4
write = "--write" in args
done = set(json.load(open("uploaded.json"))) if os.path.exists("uploaded.json") else set()
t0, n = time.time(), 0

def one(cid):
    for attempt in range(6):
        try:
            return one_try(cid)
        except Exception as e:
            err = repr(e)[:120]; time.sleep(5 * 2 ** attempt)
    return cid, "FAILED " + err

def one_try(cid):
    p = plan[cid]; key = f"evidence/runs/{p['run']}/build.export.{p['sha256']}"
    f = f"{D}/exports/{cid}.export"
    if os.path.getsize(f) != p["bytes"]: return cid, "size differs locally"
    if r2lib.head("proofexchange-prod", key) == p["bytes"]: return cid, "there"
    if not write: return cid, "would upload"
    h = hashlib.sha256(open(f, "rb").read()).hexdigest()
    if h != p["sha256"]: return cid, "sha differs locally"
    r2lib.put_file("proofexchange-prod", key, f, h)
    return cid, "uploaded" if r2lib.head("proofexchange-prod", key) == p["bytes"] else "FAILED size"

with concurrent.futures.ThreadPoolExecutor(threads) as ex:
    for cid, st in ex.map(one, [c for c in only if c not in done]):
        n += 1
        if st in ("there", "uploaded"): done.add(cid)
        if st not in ("there", "uploaded", "would upload") or n % 25 == 0 or "--only" in args:
            print(f"{n} {cid} {st} {time.time()-t0:.0f}s", flush=True)
        if n % 25 == 0: json.dump(sorted(done), open("uploaded.json", "w"))
json.dump(sorted(done), open("uploaded.json", "w"))
print("in prod:", len(done), "of", len(only))
