"""Exports every challenge of challenges.json locally (export_one.sh), N at a time; resumes where it stopped.
Writes exports/<challenge id>.export and exports.json {id: {sha256, bytes}}."""
import json, os, subprocess, sys, threading
from concurrent.futures import ThreadPoolExecutor
W = os.path.expanduser("~/Projects/open-problems-work")
N = int(sys.argv[1]) if len(sys.argv) > 1 else 8
rows = json.load(open("challenges.json"))
done_file = "exports.json"
done = json.load(open(done_file)) if os.path.exists(done_file) else {}
lock = threading.Lock()
failed = []

def one(r):
    cid = r["id"]
    if cid in done: return
    p = r["params"]; out = f"{W}/exports/{cid}.export"
    res = subprocess.run([os.path.join(os.path.dirname(os.path.abspath(__file__)), "export_one.sh"), p["module"], p["theorem"], out, str(p.get("constructive", "")).lower()],
                         capture_output=True, text=True)
    line = res.stdout.strip().splitlines()[-1] if res.stdout.strip() else ""
    with lock:
        if res.returncode == 0 and line.startswith("ok "):
            _, size, sha = line.split()
            done[cid] = {"sha256": sha, "bytes": int(size)}
            json.dump(done, open(done_file + ".tmp", "w")); os.replace(done_file + ".tmp", done_file)
        else:
            failed.append(cid); print("FAILED", p["theorem"], line[:200] or res.stderr[-200:], flush=True)
        print(len(done), "done,", len(failed), "failed", flush=True)

with ThreadPoolExecutor(N) as ex:
    list(ex.map(one, rows))
print("finished:", len(done), "done,", len(failed), "failed")
