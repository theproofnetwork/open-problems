"""Copies the snapshot objects (source bundle and sources tar) of the challenges from the dev bucket to prod, inside R2.
   python3 -I r2_snapshots.py [--write]      credentials of r2-prod.env in the environment"""
import json, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import r2lib
ch = json.load(open("challenges.json"))
keys = sorted({f"snapshots/{c['bundle_sha256']}.bundle" for c in ch} | {f"snapshots/{c['sources_sha256']}.files.tar" for c in ch if c["sources_sha256"]})
for key in keys:
    src, dst = r2lib.head("proofexchange-dev", key), r2lib.head("proofexchange-prod", key)
    print(key, "dev", src, "prod", dst, end=" ")
    if src is None: sys.exit("missing in dev")
    if dst == src: print("already there"); continue
    if "--write" in sys.argv: r2lib.copy("proofexchange-dev", "proofexchange-prod", key); print("copied", r2lib.head("proofexchange-prod", key))
    else: print("would copy")
