# Seeding a site from local builds

`scripts/create_markets.py` opens a market only after the verifier has checked the challenge, and that check is about
12 jobs on the site's nodes. For the whole list this repository builds every statement anyway, so these scripts make the
check's one result that matters, the statement's export (`build.export`), on a trusted machine, and register it on the
site as a finished check. Nothing runs on the site's nodes; the markets are then opened with `create_markets.py` as
usual (the site finds a passed check and opens each market at once).

This was done for qedmarket.com on 2026-12-01 (proofexchange.org #170): 1,985 problems, the kernel checks (`lean`,
`nanoda`, `eink0rn`) not run on the site. The import is **direct database and storage writes** with the credentials of
an operator, so what it records is "this operator's machine built the export", not "the verifier's nodes checked it":
the run's result says so in its message. Only do it from a machine you trust as much as the site's nodes.

## What a site needs

- The same official verifier (same commit and manifest) on the site as on the staging copy the rows come from.
- The platform account (`@qedmarket`) with play money for the collateral, as in `docs/SEEDING.md`.
- R2 credentials that can write the site's bucket, and a database role that can write `public.challenges` and
  `verify.{runs,steps,fetches}` (no schema changes). The scripts read both from the environment; none is in this
  repository.
- A local build of this repository at the commit (`lake build`) and the verifier's `lean4export` and `comparator`
  (from the `lean-build` and `lean-check` images), see `export_one.sh`.

## Steps

All scripts are run from one working directory (`$WORK_DIR`, default `~/Projects/open-problems-work`) that holds
`challenges.json`, `exports/` and the other state files; `seed/` is a checkout at the seed commit.

1. **Rows.** `dump_staging.mjs` reads the challenges and finished repository copies (`verify.fetches`) a site that
   seeded the same commit already made, into `challenges.json` and `fetches.json`. Problems the site doesn't have yet:
   `build63_in.py` and `build63.mts` make their rows with the platform's own `fullStatement` and `slugify`
   (`PLATFORM` = a checkout of `proofexchange.org/platform`, `SEED` = the seed checkout), and the rows are appended to
   `challenges.json`. Check this against rows the site made (it reproduced 60 of 60 byte for byte).
2. **Exports.** `export_all.py N` runs `export_one.sh` for every challenge, N at a time (about 50 CPU seconds each,
   about 3 hours for 1,922 on 8 cores), into `exports/<challenge id>.export` and `exports.json`. It resumes.
   `export_one.sh` is what the verifier's `build` step does: `lean4export` over the targets `comparator` names.
   Reproduce two real checks byte for byte before trusting a batch.
3. **Plan.** `plan.py` gives every challenge the id of the run that will record its check (`plan.json`).
4. **Snapshot.** `r2_snapshots.py --write` copies the repository snapshot objects from the other bucket (inside R2).
5. **Upload.** `upload_exports.py --write --threads 8` puts each export at
   `evidence/runs/<run>/build.export.<sha256>` (smallest first; resumes; the signed payload hash makes R2 refuse bytes
   that differ). The links are about 3 MB/s from a home line: 85 GB took about 3 hours.
6. **Register and open.** `pipeline.py` takes the uploaded ones in batches of 100: `import_db.mjs --write` inserts the
   challenge, a finished `check_challenge` run (subject `challenge:<id>:<verifier>:<n>`, result `passed`) and its
   `build` step report, and a challenge that exists without a passed check gets one added; then it runs
   `create_markets.py` for exactly those theorems. It stops when a market would start a real check (`checking`), is
   refused, or has tags not set. Never run `create_markets.py` for a problem that isn't imported: it would be checked
   on the site's nodes.

Everything is safe to run again: what exists is left alone. Check afterwards that every challenge has a passed check
and two markets, and that the job count did not move.
