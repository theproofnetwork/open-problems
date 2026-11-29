#!/usr/bin/env python3
"""Copy formal-conjectures' open statements into this repository.

    python3 -I scripts/import_formal_conjectures.py <formal-conjectures checkout> [--drop FILE ...]

What it copies, from the checkout's current commit:
- every file under `FormalConjectures/` with a `@[category research open …]` declaration, and every
  statement file those import (their closure);
- all of `FormalConjecturesUtil/` and `FormalConjecturesForMathlib/` and their root files.

Module names are made plain dotted identifiers, as the official verifier and the platform take them
(`[A-Za-z_][A-Za-z0-9_]*` per segment): `ErdosProblems/61.lean` becomes `ErdosProblems/Erdos61.lean`,
`Arxiv/2610.08796/` becomes `Arxiv/arXiv_2610_08796/`. Imports are rewritten to match; nothing else in a file
changes, except for the patches in `patches/formal-conjectures/`, applied in order, which port the library to this
repository's Mathlib. `upstream.json` records the commit and, per copied file, its upstream path.

`--drop` leaves out a statement file (its upstream path) and every statement file that imports it, for files
that don't compile on this repository's Mathlib. Existing copies are replaced: the folders are deleted first.
"""
import json
import re
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LIBS = ("FormalConjectures", "FormalConjecturesUtil", "FormalConjecturesForMathlib")
# The prefix for a segment that starts with a digit, by the folder below FormalConjectures/.
PREFIX = {"ErdosProblems": "Erdos", "GreensOpenProblems": "Green", "OEIS": "A", "Arxiv": "arXiv_",
          "HilbertProblems": "Hilbert", "Kourovka": "Kourovka", "Mathoverflow": "MO", "LittProblems": "Litt",
          "OpenQuantumProblems": "OQP", "OptimizationConstants": "C", "WrittenOnTheWallII": "WOWII"}
IMPORT = re.compile(r"^((?:(?:public|private|meta)\s+)*import\s+)(\S+)(.*)$")
OPEN = re.compile(r"@\[[^\]]*category\s+research\s+open")
IDENT = re.compile(r"^[A-Za-z_][A-Za-z0-9_]*$")


def segments(name):
    """`A.«2610.08796».B` → ['A', '2610.08796', 'B']."""
    out, cur, quoted = [], "", False
    for ch in name:
        if ch == "«":
            quoted = True
        elif ch == "»":
            quoted = False
        elif ch == "." and not quoted:
            out.append(cur)
            cur = ""
        else:
            cur += ch
    return out + [cur]


def plain(segs):
    """Segments as the verifier accepts them."""
    out = []
    for i, s in enumerate(segs):
        if not IDENT.match(s):
            s = re.sub(r"[^A-Za-z0-9_]", "_", s)
            if s[0].isdigit():
                folder = segs[1] if segs[0] == "FormalConjectures" and len(segs) > 2 else ""
                s = PREFIX.get(folder, "P") + s
        out.append(s)
    return out


def module_of(path):
    return list(path.with_suffix("").parts)  # a folder may have a dot in its name (`Arxiv/0805.3777/`)


def imports(text):
    for line in text.splitlines():
        m = IMPORT.match(line)
        if m:
            yield tuple(segments(m.group(2)))


def main(argv):
    src = Path(argv[0]).resolve()
    drop = set()
    if "--drop" in argv:
        drop = {Path(p) for p in argv[argv.index("--drop") + 1:]}
    commit = subprocess.run(["git", "-C", str(src), "rev-parse", "HEAD"], check=True,
                            capture_output=True, text=True).stdout.strip()
    files = {}  # module segments → upstream path, relative
    for lib in LIBS:
        for p in sorted(src.glob(f"{lib}/**/*.lean")):
            files[tuple(module_of(p.relative_to(src)))] = p.relative_to(src)
        if (src / f"{lib}.lean").exists():
            files[(lib,)] = Path(f"{lib}.lean")
    text = {m: (src / p).read_text() for m, p in files.items()}
    statement = {m for m in files if m[0] == "FormalConjectures" and len(m) > 1}

    # Leave out the dropped files and whatever imports them.
    dropped = {m for m in statement if files[m] in drop}
    while True:
        more = {m for m in statement - dropped if any(i in dropped for i in imports(text[m]))}
        if not more:
            break
        dropped |= more

    wanted = [m for m in statement - dropped if OPEN.search(text[m])]
    keep, todo = set(), list(wanted)
    while todo:
        m = todo.pop()
        if m in keep:
            continue
        keep.add(m)
        todo += [i for i in imports(text[m]) if i in statement]
    keep |= {m for m in files if m[0] != "FormalConjectures"}

    new = {m: tuple(plain(list(m))) for m in files}
    if len(set(new.values())) != len(new):
        sys.exit("two modules got the same name")
    for lib in LIBS:
        shutil.rmtree(ROOT / lib, ignore_errors=True)
        (ROOT / f"{lib}.lean").unlink(missing_ok=True)

    def rewrite(line):
        m = IMPORT.match(line)
        if not m:
            return line
        segs = tuple(segments(m.group(2)))
        if segs not in new:
            return line
        return m.group(1) + ".".join(new[segs]) + m.group(3)

    record = {}
    for m in sorted(keep):
        if any(i in dropped for i in imports(text[m])):
            continue  # a library file importing a dropped statement: never happens upstream
        out = ROOT / Path(*new[m]).with_suffix(".lean")
        out.parent.mkdir(parents=True, exist_ok=True)
        body = "\n".join(rewrite(line) for line in text[m].split("\n"))
        out.write_text(body)
        record[".".join(new[m])] = str(files[m])
    # The fixes that port the files to this repository's Mathlib, made by hand: `git diff > patches/…` after a fix.
    for patch in sorted((ROOT / "patches/formal-conjectures").glob("*.patch")):
        subprocess.run(["git", "apply", "--whitespace=nowarn", str(patch)], cwd=ROOT, check=True)
        print(f"applied {patch.name}")
    (ROOT / "upstream.json").write_text(json.dumps({
        "repository": "https://github.com/google-deepmind/formal-conjectures",
        "commit": commit,
        "dropped": sorted(str(files[m]) for m in dropped),
        "modules": record,
    }, indent=1, ensure_ascii=False) + "\n")
    print(f"{len(wanted)} files with open statements, {len(keep)} files copied, {len(dropped)} dropped")


if __name__ == "__main__":
    main(sys.argv[1:])
