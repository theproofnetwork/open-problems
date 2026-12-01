"""Fixes the run id each challenge's imported check gets (so the upload and the DB import agree), in plan.json."""
import json, os, uuid
ch = json.load(open("challenges.json")); ex = json.load(open("exports.json"))
plan = json.load(open("plan.json")) if os.path.exists("plan.json") else {}
for c in ch:
    assert c["id"] in ex, c["id"]
    plan.setdefault(c["id"], {"run": str(uuid.uuid4()), "sha256": ex[c["id"]]["sha256"], "bytes": ex[c["id"]]["bytes"]})
json.dump(plan, open("plan.json", "w"))
print(len(plan), "planned")
