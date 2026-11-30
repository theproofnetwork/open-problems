#!/usr/bin/env python3
"""Open markets on entries of index.json, through a qedmarket site's public API.

    QEDMARKET_TOKEN=px_live_… python3 -I scripts/create_markets.py \
        --base https://staging.qedmarket.com --commit <full sha of this repository> --due 2026-12-27 --due 2027-06-30 \
        [--verifier SLUG] [--write] [--wait 900] (THEOREM | MODULE | tag:TAG) …

- Selects the entries whose theorem or module is named, or that have the tag (`tag:erdos problems`).
- Without `--write` it only prints what it would send. With it, for each entry it posts `POST /api/v1/markets` with a
  new challenge: this repository at `--commit`, the entry's module and theorem, its title and a description with the
  statement's source and licence. The creator pays the market's collateral when it opens.
- A new challenge is checked by the verifier first (`202`, a pending market): with `--wait` the script waits up to that
  many seconds for it to open, then sets the problem's tags (`PUT /problems/{id}/tags`). A challenge that exists
  already (same locator) gets another market; the platform keeps one problem per challenge.
- `--commit` must be a commit of https://github.com/theproofnetwork/open-problems that has the entry. Use the commit
  whose index.json you read: the script refuses when the local checkout is at another commit or has changes.

The token is an API key with the `trade` scope of the account that should create the markets (on the platform's
own account only after deciding so). It is read from the environment, never from the command line.
"""
import argparse
import json
import os
import subprocess
import sys
import time
import urllib.error
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
REPO_URL = "https://github.com/theproofnetwork/open-problems"


def call(base, token, method, path, body=None):
    req = urllib.request.Request(f"{base}/api/v1{path}", method=method,
                                 data=None if body is None else json.dumps(body).encode(),
                                 headers={"Authorization": f"Bearer {token}", "Content-Type": "application/json",
                                          "Accept": "application/json", "User-Agent": "open-problems-importer"})
    try:
        with urllib.request.urlopen(req, timeout=60) as res:
            return res.status, json.loads(res.read() or b"null")
    except urllib.error.HTTPError as e:
        try:
            return e.code, json.loads(e.read() or b"null")
        except ValueError:
            return e.code, None


def description(e):
    src = e["source"]
    parts = []
    if e.get("docstring"):
        parts.append(e["docstring"].strip())
    if e.get("question") == "yes_no":
        parts.append("The source asks this as a yes-or-no question; so the statement may as well be false.")
    if src["name"] == "formal-conjectures":
        parts.append(f"Statement from [google-deepmind/formal-conjectures]({src['url']}) at commit "
                     f"`{src['commit'][:12]}`, licensed {e['license']}; ported to Lean v4.34.0-rc2 / Mathlib 85e3a25 "
                     f"in [open-problems]({REPO_URL}).")
    else:
        lemmas = src.get("openLemmas") or []
        if lemmas:
            shown = ", ".join(f"`{n}`" for n in lemmas[:5])
            more = src.get("openLemmasTotal", len(lemmas)) - min(len(lemmas), 5)
            parts.append(f"On Prove2Me this is already proved from lemmas that are still open: {shown}"
                         + (f" and {more} more" if more > 0 else "") +
                         f" (as of {src['openLemmasAt']}; see [the mission]({src['mission']})). A proof of those "
                         "would prove it.")
        parts.append(f"Statement from [Prove2Me]({src['url']}) (theorem `{src['id']}`), licensed {e['license']}; "
                     f"copied into [open-problems]({REPO_URL}).")
    return "\n\n".join(parts)[:20_000]


def select(entries, wanted):
    out = []
    for e in entries:
        for w in wanted:
            if w.startswith("tag:") and w[4:] in e["tags"] or w in (e["theorem"], e["module"]):
                out.append(e)
                break
    return out


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--base", required=True, help="the site, e.g. https://staging.qedmarket.com")
    ap.add_argument("--commit", required=True, help="full commit of this repository to pin the challenges to")
    ap.add_argument("--due", required=True, action="append",
                    help="due date, ISO 8601 (a date means its end in UTC); repeat it for one market per date")
    ap.add_argument("--verifier", help="the verifier's id or slug (default: the site's official verifier that is ready)")
    ap.add_argument("--write", action="store_true", help="really create the markets")
    ap.add_argument("--wait", type=int, default=0, help="seconds to wait for each checked challenge to open")
    ap.add_argument("--limit", type=int, default=20, help="at most this many markets per run (default 20)")
    ap.add_argument("select", nargs="+")
    a = ap.parse_args()
    base = a.base.rstrip("/")
    dues = [d if "T" in d else d + "T23:59:59Z" for d in a.due]
    if len(a.commit) != 40:
        sys.exit("--commit must be a full 40-character commit")
    head = subprocess.run(["git", "-C", str(ROOT), "rev-parse", "HEAD"], capture_output=True, text=True).stdout.strip()
    dirty = subprocess.run(["git", "-C", str(ROOT), "status", "--porcelain", "index.json"],
                           capture_output=True, text=True).stdout.strip()
    if head != a.commit or dirty:
        sys.exit(f"the checkout is at {head or '?'}{' with changes to index.json' if dirty else ''}, not {a.commit}: "
                 "check out that commit so the index matches it")
    entries = select(json.loads((ROOT / "index.json").read_text())["entries"], a.select)
    for w in a.select:
        modules = {e["module"] for e in entries if e["theorem"] == w}
        if len(modules) > 1:
            sys.exit(f"{w} is in more than one module ({', '.join(sorted(modules))}): name the module instead")
    if not entries:
        sys.exit("no entry matches")
    if len(entries) > a.limit:
        sys.exit(f"{len(entries)} entries match, more than --limit {a.limit}")
    token = os.environ.get("QEDMARKET_TOKEN", "")
    if a.write and not token:
        sys.exit("set QEDMARKET_TOKEN")

    verifier = a.verifier
    if not verifier:
        _, res = call(base, token, "GET", "/verifiers")
        official = [v for v in (res or {}).get("items", []) if v.get("official") and v.get("state") == "ready"]
        if len(official) != 1:
            sys.exit("can't tell the official verifier; pass --verifier")
        verifier = official[0]["slug"]
        print(f"verifier: {verifier} ({official[0]['name']})", file=sys.stderr)

    # First every request, then the checks together: the verifier runs them side by side.
    waiting = []  # (entry, pending market id)
    tagged = set()

    def set_tags(e, problem):
        if problem in tagged or not e["tags"]:
            return
        tagged.add(problem)
        status, res = call(base, token, "PUT", f"/problems/{problem}/tags", {"tags": e["tags"]})
        if status != 200:
            print(f"  tags of {e['theorem']} not set: {status} {json.dumps(res)[:300]}")

    for e in entries:
        challenge = {"title": e["title"], "description": description(e),
                     "locator": {"git": {"repoUrl": REPO_URL, "commit": a.commit},
                                 "params": {"module": e["module"], "theorem": e["theorem"]}}}
        # One market per due date, all on the same challenge: the first request creates it (and its check), the
        # others find it by its locator. The platform keeps one problem page per challenge.
        bodies = [{"newChallenge": challenge, "verifier": verifier, "dueAt": due} for due in dues]
        if not a.write:
            print(json.dumps(bodies, indent=1, ensure_ascii=False))
            continue
        for body in bodies:
            status, res = call(base, token, "POST", "/markets", body)
            if status == 201:
                print(f"opened {e['theorem']} (due {body['dueAt'][:10]}): {res['url']}")
                set_tags(e, res["problem"]["id"])
            elif status == 202:
                print(f"checking {e['theorem']} (due {body['dueAt'][:10]}): {res['url']}")
                waiting.append((e, res["id"]))
            else:
                print(f"refused {e['theorem']} (due {body['dueAt'][:10]}): {status} {json.dumps(res)[:500]}")

    deadline = time.time() + a.wait
    while waiting and time.time() < deadline:
        time.sleep(20)
        for e, pid in list(waiting):
            _, res = call(base, token, "GET", f"/pending-markets/{pid}")
            if res and res["status"] == "opened":
                _, market = call(base, token, "GET", f"/markets/{res['market']['id']}")
                print(f"  opened {e['theorem']}: {res['market']['url']}")
                set_tags(e, market["problem"]["id"])
                waiting.remove((e, pid))
            elif res and res["status"] in ("failed", "cancelled"):
                print(f"  {res['status']} {e['theorem']}: {res.get('reason')}: {res.get('message')}")
                waiting.remove((e, pid))
    if waiting:
        print(f"{len(waiting)} still checking: " + ", ".join(sorted({e['theorem'] for e, _ in waiting}))
              + "; run again later to set their tags")


if __name__ == "__main__":
    main()
