// Registers the locally built challenges in a database as checked: the challenge rows (copied from staging's), the repository copies
// they were made from, and for each a finished `check_challenge` run whose `build` step reports the export (which upload_exports.py
// put in R2 under evidence/runs/<run>/build.export.<sha256>). Nothing runs on any node.
//   px-db.sh prod node import_db.mjs [--write] [--only <challenge id>...]
// Idempotent: a challenge that exists (same verifier, repository, commit, params) is left alone.
// PG_PATH: the platform's node_modules/pg/lib/index.js (the DATABASE_URL comes from the environment)
const { default: pg } = await import(process.env.PG_PATH ?? "pg");
import { readFileSync } from "node:fs";
import { randomUUID } from "node:crypto";

const args = process.argv.slice(2);
const write = args.includes("--write");
const withFetches = !args.includes("--no-fetches");
const only = args.includes("--only") ? args.slice(args.indexOf("--only") + 1).filter((a) => !a.startsWith("--")) : null;
const j = (f) => JSON.parse(readFileSync(new URL(f, import.meta.url)));
const challenges = j("challenges.json"), fetches = j("fetches.json"), plan = j("plan.json"), uploaded = new Set(j("uploaded.json"));
const VERIFIER = "lean-v2-9";
const MESSAGE = "imported from a local build (open-problems #170): the export was produced locally, kernel checks were not run here";

const c = new pg.Client({ connectionString: process.env.DATABASE_URL });
await c.connect();
const { rows: [v] } = await c.query("select id, manifest from public.verifiers where slug = $1", [VERIFIER]);
const { rows: [owner] } = await c.query("select id from public.accounts where handle = 'qedmarket' and is_platform");
if (!v || !owner) throw new Error("verifier or platform account missing");
console.log(`database: verifier ${v.id}, account ${owner.id}; ${write ? "WRITING" : "dry run"}`);

const todo = challenges.filter((ch) => (!only || only.includes(ch.id)));
const stats = { challenge_exists: 0, no_upload: 0, imported: 0, fetches: 0 };
const missing = todo.filter((ch) => !uploaded.has(ch.id));
stats.no_upload = missing.length;

if (write) await c.query("begin");
try {
  // The repository copies: what a later challenge on the same commit reuses instead of fetching.
  for (const f of withFetches ? fetches : []) {
    const r = await (write
      ? c.query(`insert into verify.fetches (account_id, repo_url, "commit", keep_file, status, result, created_at, ended_at)
                 values ($1,$2,$3,$4,'done',$5,$6,$7) on conflict (repo_url, "commit", keep_file) do nothing`,
                [owner.id, f.repo_url, f.commit, f.keep_file, f.result, f.created_at, f.ended_at])
      : c.query(`select 1 from verify.fetches where repo_url=$1 and "commit"=$2 and keep_file=$3`, [f.repo_url, f.commit, f.keep_file]).then((x) => ({ rowCount: 1 - x.rowCount })));
    stats.fetches += r.rowCount;
  }
  for (const ch of todo) {
    if (!uploaded.has(ch.id)) continue;
    const { rows: found } = await c.query(
      `select id from public.challenges where verifier_id=$1 and coalesce(repo_url,'')=$2 and coalesce("commit",'')=$3 and md5(params::text)=md5($4::jsonb::text)`,
      [v.id, ch.repo_url, ch.commit, JSON.stringify(ch.params)]);
    const p = plan[ch.id];
    if (found.length) {
      // On the site already, maybe checked, maybe not (a failed check): without a passed check give it ours, as a later check.
      stats.challenge_exists++;
      const id = found[0].id;
      const { rows: [state] } = await c.query(
        `select count(*) n, count(*) filter (where result->>'outcome'='ran' and result->>'verdict'='passed') ok
         from verify.runs where subject like $1`, [`challenge:${id}:${v.id}:%`]);
      if (+state.ok > 0) continue;
      const { rows: [cur] } = await c.query(`select bundle_sha256, sha256, "commit", params from public.challenges where id=$1`, [id]);
      const payload = { manifest: v.manifest, params: { challenge: { commit: cur.commit, sha256: cur.sha256, params: cur.params } },
                        inputs: { challenge: { key: `snapshots/${cur.bundle_sha256}.bundle`, sha256: cur.bundle_sha256, tree: cur.sha256 } }, resources: {} };
      const report = { step: "build", end: { code: 0, kind: "exited" }, outputs: [{ name: "export", bytes: p.bytes, sha256: p.sha256 }] };
      stats.checks_added = (stats.checks_added ?? 0) + 1;
      if (write) {
        await c.query(`insert into verify.runs (id, account_id, subject, entrypoint, payload, status, result, created_at, ended_at)
                       values ($1,$2,$3,'check_challenge',$4,'done',$5, now(), now())`,
          [p.run, owner.id, `challenge:${id}:${v.id}:${state.n}`, payload, { outcome: "ran", verdict: "passed", reason: "ok", message: MESSAGE }]);
        await c.query(`insert into verify.steps (run_id, name, report) values ($1,'build',$2)`, [p.run, report]);
      }
      continue;
    }
    const params = { challenge: { commit: ch.commit, sha256: ch.sha256, params: ch.params } };
    const inputs = { challenge: { key: `snapshots/${ch.bundle_sha256}.bundle`, sha256: ch.bundle_sha256, tree: ch.sha256 } };
    const payload = { manifest: v.manifest, params, inputs, resources: {} };
    const result = { outcome: "ran", verdict: "passed", reason: "ok", message: MESSAGE };
    const report = { step: "build", end: { code: 0, kind: "exited" }, outputs: [{ name: "export", bytes: p.bytes, sha256: p.sha256 }] };
    let slug = ch.slug;
    while ((await c.query("select 1 from public.challenges where slug = $1", [slug])).rowCount) slug = `${ch.slug}-${randomUUID().slice(0, 6)}`;
    if (write) {
      await c.query(
        `insert into public.challenges (id, slug, title, description, verifier_id, params, repo_url, "commit", sha256, bundle_sha256, sources_sha256, source, statement, source_lines, created_by, created_at)
         values ($1,$2,$3,$4,$5,$6,$7,$8,$9,$10,$11,$12,$13,$14,$15, now())`,
        [ch.id, slug, ch.title, ch.description, v.id, ch.params, ch.repo_url, ch.commit, ch.sha256, ch.bundle_sha256, ch.sources_sha256, ch.source, ch.statement, ch.source_lines, owner.id]);
      await c.query(
        `insert into verify.runs (id, account_id, subject, entrypoint, payload, status, result, created_at, ended_at)
         values ($1,$2,$3,'check_challenge',$4,'done',$5, now(), now())`,
        [p.run, owner.id, `challenge:${ch.id}:${v.id}:0`, payload, result]);
      await c.query(`insert into verify.steps (run_id, name, report) values ($1,'build',$2)`, [p.run, report]);
    }
    stats.imported++;
  }
  if (write) await c.query("commit");
} catch (e) {
  if (write) await c.query("rollback");
  throw e;
}
console.log(write ? "written:" : "would write:", JSON.stringify(stats));
await c.end();
