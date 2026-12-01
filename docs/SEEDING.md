# Seeding a site with every problem

What has to be true on the site before `scripts/create_markets.py` is run for all of `index.json`. Written after the
first full seed of staging (issue #170 in proofexchange.org); the numbers are what that run measured. A single problem
or a tag needs none of the big-run items (nodes, funds), only the account, the verifier and the commit.

## Checklist

1. **The official verifier is registered and ready** (`GET /api/v1/verifiers` lists exactly one that is `official` and
   `ready`; the script uses it). Its Mathlib archives are seeded for that verifier version: archive keys include the
   image, so a new verifier version needs its own seed, or the first check compiles Mathlib.
2. **The official account makes the markets**: the platform account `@qedmarket` (`accounts.is_platform`), with an API key
   with the `trade` scope in `QEDMARKET_TOKEN`. Its markets carry the official tick. Never a personal account.
3. **Queue limits are off for that account**, or the seed stops after a handful of problems:
   - open checks: `accounts.max_open_runs` is `NULL` for `@qedmarket` (default for others: 10, then
     `429 too_many_runs`). Deployed with proofexchange.org #249.
   - repository copies: every challenge needs its own copy of this repository (it keeps one file), and an account may
     ask for 100 a day, 5 at a time, and use 20 minutes of fetch-node time a day (`429 too_many_snapshots`). The
     platform account has none of these since #252/#253, and the `verify` database role must read
     `accounts(id, is_platform)` (grant, #254). Without that grant leasing fails with a permission error and nothing
     is fetched.
   - the per-account API rate limit (`429 rate_limited`) stays; the script waits out `retryAfterSeconds`.
4. **Node limits fit the AWS quota.** Every node is its own EC2 VM (`m7i-flex.large`, 2 vCPUs); compute and fetch
   nodes share the account's vCPU quota. On staging that was 16 vCPUs, i.e. 8 nodes in all. Over it, `RunInstances`
   fails with `VcpuLimitExceeded` and that pool waits 10 minutes before trying again; if compute holds the whole
   quota no fetch node starts and nothing is fetched. So set, in the database (no deploy, proofexchange.org #255):

       npm run pool:max -- --pool compute --max 6
       npm run pool:max -- --pool fetch --max 2

   with `2 × (compute + fetch)` at most the vCPU quota, and at least one fetch node. Raise the quota in AWS first
   if the seed should go faster. `npm run pool:max` shows what is set; `--clear` goes back to the Worker's default.
5. **Enough play money for the collateral.** Each market costs its creator 100 play-dollars, and a problem gets two
   markets (two due dates): the full set needs about 400,000. The platform account on staging had 3.97 million.
6. **Enough verification money.** Checks are paid from the account's compute wallet (real money): about $0.009 per
   challenge on staging, so about $20 for all of them, and a challenge's two markets share one check. The wallet's free
   quota is $1 and refills over 30 days, so set a credit limit that covers the seed (staging: $40). The platform's own
   monthly cloud-spend cap (BACKEND.md in proofexchange.org: $80, of it $15 for fetching) must have room for the node
   hours: about 12 jobs and two minutes of node time per challenge.
7. **One commit, kept.** Challenges are pinned to a commit of this repository, and every new commit means new
   repository copies for every challenge. Pick the commit (the script requires the checkout to be at it, with
   `index.json` unchanged) and don't move it during the seed. Re-running with the same commit reuses the copies and
   skips markets that exist (found by module, theorem and due date).

## Running it

    # from a checkout at the commit, with QEDMARKET_TOKEN in the environment; N copies side by side
    for i in 0 1 2 3 4 5; do
      python3 -I -u scripts/create_markets.py --base https://staging.qedmarket.com --commit "$(git rev-parse HEAD)" \
          --due 2026-12-27 --due 2027-06-30 --write --wait 172800 --limit 5000 --shard $i/6 all > seed-$i.log 2>&1 &
    done

- Submitting is quick (about 100 markets a minute with 6 shards, which hits the account's rate limit now and then); the
  checks are the slow part. A market opens only when its check has passed, so the market count stays flat while the
  nodes work through the early steps (`ask`, `plan`, `toolchain`) of the whole queue.
- Measured on staging with 6 compute nodes: about 12 jobs and 3 challenges a minute, so about 10 hours for the
  1,985 problems; 20 compute nodes would take about 3.5.
- It is safe to run again: pending and open markets are found and not made twice, and a shard that gave up (8 network
  failures in a row, e.g. while no fetch node ran) picks up where it was.
- The scaler's `queue_stuck` alarm (work waited 15 minutes and no machine asks for it) is real: look at the Worker's
  log for `a node could not be started`.

## Production

The same list, on qedmarket.com: check each item there first, give the official account its play money and wallet
credit, and open one problem before the rest to see that the verifier's archives match (`--limit 1`).

### Without the site's nodes

The nodes' check can be replaced by an export made on a trusted machine and registered directly, which is what was done
for qedmarket.com's 1,985 problems (#170): about 85 GB of exports uploaded to R2, rows written to the database, and no
job run. The procedure and its scripts are in [seeding/local-import](../seeding/local-import/README.md). It is a direct
write with an operator's credentials, so the recorded check says so; the kernel checks of the verifier were not run.
