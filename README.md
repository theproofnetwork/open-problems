# Open problems

Open mathematical problems stated in Lean, ready to be challenges on [qedmarket](https://qedmarket.com) with the
official Lean verifier.

Each entry of [`index.json`](index.json) is a theorem stated with `sorry` in this repository: a module and a theorem
name. A market on it asks whether anyone submits a proof of exactly that statement before the due date.

| Folder | From | Licence of the statements |
|---|---|---|
| `FormalConjectures/` | [google-deepmind/formal-conjectures](https://github.com/google-deepmind/formal-conjectures), at the commit in [`upstream.json`](upstream.json) | CC-BY 4.0; CC BY-SA 4.0 for material from Wikipedia, MathOverflow and the OEIS; for arXiv, the paper's licence |
| [open-problems-support](https://github.com/theproofnetwork/open-problems-support) (a dependency) | the same repository's support library, `FormalConjecturesUtil` and `FormalConjecturesForMathlib` | Apache-2.0 |
| `Prove2Me/` | the main theorems of [Prove2Me](https://prove2.me)'s open-problem missions, with the definitions they import, see [`Prove2Me/upstream.json`](Prove2Me/upstream.json) | Apache-2.0, as Prove2Me's terms grant it ("to the extent you own them"); some files carry their own notice |
| `scripts/` | ours | Apache-2.0 |

The licence texts are in [`LICENSES/`](LICENSES/). Each index entry names its licence and links to its source.

## The Lean version

One Lake package on **Lean v4.34.0-rc2** and **Mathlib `85e3a25`**, the official verifier's. Mathlib fixes its
toolchain, so a challenge built for any other Lean is refused by the verifier. Both pins change only with a new
verifier release.

formal-conjectures' support library is the package
[open-problems-support](https://github.com/theproofnetwork/open-problems-support), required at a pinned commit: the
verifier then compiles it once into a shared archive, as it does Mathlib, and a challenge compiles only its own files.

formal-conjectures follows Mathlib's monthly releases, so its files are ported. The importer only renames modules and
rewrites imports: `ErdosProblems/61.lean` becomes `ErdosProblems/Erdos61.lean`, because the verifier and the platform
take dotted ASCII identifiers as module names. For the same reason a name part written with `«»` gets the same treatment: `Arxiv.«0805.3777».conjecture` becomes `Arxiv.arXiv_0805_3777.conjecture`, and a docstring's reference to a module names it as it is now called. Statements are otherwise unchanged. A file that doesn't compile
on this Mathlib is left out, together with every file that imports it (`dropped` in `upstream.json`).

## What is in the index

From formal-conjectures, every theorem tagged `@[category research open]`. From Prove2Me, the main theorem of every
mission of type `OpenProblem` that is still open there: "open" on Prove2Me only means "not proved there yet", and almost
all of its open theorems are lemmas of formalization projects, so those are left out, and so are missions whose
statement comes from formal-conjectures. Prove2Me's files keep their text; only imports are rewritten to
`Prove2Me.Definitions.…` and `Prove2Me.Theorems.…` and moved to the top. Of those, the index keeps the ones the
verifier can take as a challenge and that a proof could ever settle:

- its module and name are dotted identifiers;
- nothing it rests on has `sorry`, an axiom beyond `propext`, `Quot.sound` and `Classical.choice`, or a private
  declaration of its own module;
- it has no formal proof recorded upstream;
- it isn't a question for a value (a `<theorem>.answer` left as `sorry`, which no proof can fill).
- for an Erdős problem, erdosproblems.com doesn't list it as settled: a Lean proof linked there (a status ending in "(Lean)"), disproved, not provable or independent ([`metadata/erdos.json`](metadata/erdos.json)). One solved on paper stays, tagged `solved on paper`.

Everything else is in [`excluded.json`](excluded.json), with the reasons. A Prove2Me mission that states a problem formal-conjectures already has is left out, so each problem is here once ([`Prove2Me/duplicates.json`](Prove2Me/duplicates.json), kept by hand); where the two statements may differ, the Prove2Me entry stays and its index entry names the other one under `possibleDuplicateOf`. An entry with `"question": "yes_no"` is one of
the two answers to a yes-or-no question and may be false; then no proof exists and its market resolves NO.
`"constructive": true` means the statement doesn't rest on `Classical.choice`.

An entry's `tags` (at most 10, the platform's limit) are its source; its AMS class; for an Erdős problem,
erdosproblems.com's own tags and `erdos prize` where a prize is offered ([`metadata/erdos.json`](metadata/erdos.json),
from [teorth/erdosproblems](https://github.com/teorth/erdosproblems), Apache-2.0, refreshed with
`scripts/fetch_erdos_metadata.py`); topics from the Mathlib definitions its statement rests on (the table `TOPICS` in
`scripts/build_index.py`: `Nat.Prime` gives "prime numbers", `SimpleGraph` "graph theory", …); and `yes no question`.

**Nobody checked that a statement says what its title says.** formal-conjectures reviews its statements, but
misformalizations happen: a statement can be vacuous, easy by accident or false by accident. Traders judge that.

## Opening a market

    QEDMARKET_TOKEN=px_live_… python3 -I scripts/create_markets.py \
        --base https://staging.qedmarket.com --commit "$(git rev-parse HEAD)" --due 2027-12-31 \
        Erdos61.erdos_61          # or a module, or tag:erdos problems; add --write to send

Without `--write` it prints the requests. The token is an API key with the `trade` scope; the account pays each market's
collateral. The verifier checks a new challenge before its market opens (`--wait 900` waits for that and then sets the
problem's tags). On the website, the Create tab takes the same values: this repository, a full commit, the module and
the theorem.

To open every problem on a site, see [docs/SEEDING.md](docs/SEEDING.md) for what the site needs first (official
account, funds, queue limits, node limits within the cloud quota).

## Proving one

A submission is a Lake package of your own, on the same Lean, that requires this repository at the challenge's commit.
Its module may import what the challenge's module imports, but not the challenge's module itself (whose proof is
`sorry`). The simplest way: copy the challenge's file into a module of your own and replace the theorem's `sorry` with
a proof. The verifier compares the theorem and every definition it rests on with the challenge's, by name and content,
so keep those unchanged. Other `sorry`s in the copied file don't matter as long as the theorem doesn't use them.

## Updating

    python3 -I scripts/import_formal_conjectures.py <formal-conjectures checkout> \
        [--support <open-problems-support checkout>] [--drop <upstream path> …]
    # if open-problems-support changed: commit and push it, then move its `rev` in lakefile.toml and lake-manifest.json
    python3 -I scripts/import_prove2me.py            # needs a Prove2Me API key in ~/.config/proofexchange/prove2me/token
    lake build
    python3 -I scripts/build_index.py

Markets already open stay on the commit they were created with, so updating never changes them.
