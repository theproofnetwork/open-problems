"""While upload_exports.py runs: imports what it has uploaded into prod's database and opens the markets for it, in batches.
Opens markets only for challenges imported here: a problem without one would be checked on prod's nodes.
   python3 -I -u pipeline.py            (uploads must run alongside; ends when they are all in and done)"""
import json, os, subprocess, sys, time
import os
WORK = os.path.expanduser(os.environ.get("WORK_DIR", "~/Projects/open-problems-work"))
D = WORK
SEED = f"{D}/seed"; COMMIT = "860a535dad62fcdaca841e3b8f33547f078b70ea"
ch = {c["id"]: c for c in json.load(open("challenges.json"))}
done_f = "pipeline-done.json"
done = set(json.load(open(done_f))) if os.path.exists(done_f) else set()
BATCH = 100

def env_of(path):
    e = dict(os.environ)
    for line in open(os.path.expanduser(path)):
        line = line.strip()
        if line and not line.startswith("#") and "=" in line:
            k, v = line.split("=", 1); e[k] = v.strip().strip('"').strip("'")
    return e

mk_env = env_of("~/.config/proofexchange/prod/qedmarket.env")
path = f"{os.path.expanduser('~/.cache/px-tools/node/bin')}:{os.path.expanduser('~/.cache/px-tools/bin')}:{os.environ['PATH']}"

def upload_running():
    return subprocess.run(["pgrep", "-f", "[u]pload_exports.py --write"], capture_output=True).returncode == 0

while True:
    uploaded = [i for i in json.load(open("uploaded.json")) if i not in done]
    finished = not upload_running()
    if len(uploaded) < BATCH and not (finished and uploaded):
        if finished: print("all done", len(done)); break
        time.sleep(120); continue
    ids = uploaded[:BATCH]
    print(time.strftime("%H:%M:%S"), "importing", len(ids), "of", len(uploaded), "waiting; done", len(done), flush=True)
    r = subprocess.run([f"{D}/px-db.sh", "prod", "node", os.path.join(os.path.dirname(os.path.abspath(__file__)), "import_db.mjs"), "--write", "--no-fetches", "--only", *ids],
                       capture_output=True, text=True, env={**os.environ, "PATH": path})
    print(r.stdout.strip()[-300:], r.stderr.strip()[-500:], flush=True)
    if r.returncode: sys.exit("import failed")
    theorems = [ch[i]["params"]["theorem"] for i in ids]
    r = subprocess.run(["python3", "-I", "-u", "scripts/create_markets.py", "--base", "https://qedmarket.com", "--commit", COMMIT,
                        "--due", "2026-12-27", "--due", "2027-06-30", "--write", "--wait", "300", "--limit", "5000", *theorems],
                       cwd=SEED, capture_output=True, text=True, env={**mk_env, "PATH": path})
    out = r.stdout.splitlines()
    print("markets:", sum(1 for l in out if l.startswith("opened")), "opened;", sum(1 for l in out if l.startswith("checking")), "checking;", "exit", r.returncode, flush=True)
    if r.returncode or any(l.startswith(("checking", "refused", "not finished")) or "not set" in l for l in out):
        print("\n".join(out[-8:]), r.stderr[-800:], flush=True)
        sys.exit("market creation did not go as planned: stopping")
    done.update(ids); json.dump(sorted(done), open(done_f, "w"))
