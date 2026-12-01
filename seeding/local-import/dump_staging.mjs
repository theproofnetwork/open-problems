// Reads the challenges (and their finished repository copies) of staging that the import will cover.
// PG_PATH: the platform's node_modules/pg/lib/index.js (the DATABASE_URL comes from the environment)
const { default: pg } = await import(process.env.PG_PATH ?? "pg");
import { writeFileSync } from "node:fs";
const c = new pg.Client({ connectionString: process.env.DATABASE_URL });
await c.connect();
const COMMIT = "860a535dad62fcdaca841e3b8f33547f078b70ea";
const REPO = "https://github.com/theproofnetwork/open-problems";
const ch = await c.query(
  `select id, slug, title, description, repo_url, "commit", sha256, bundle_sha256, sources_sha256, source, statement, source_lines, params, created_at
   from challenges where repo_url = $1 and "commit" = $2 order by created_at`, [REPO, COMMIT]);
const keep = new Set(ch.rows.map((r) => r.source));
const f = await c.query(
  `select repo_url, "commit", keep_file, status::text status, result, created_at, ended_at
   from verify.fetches where repo_url = $1 and "commit" = $2 and status::text = 'done' and for_run = false`, [REPO, COMMIT]);
writeFileSync("challenges.json", JSON.stringify(ch.rows));
writeFileSync("fetches.json", JSON.stringify(f.rows));
console.log(ch.rowCount, "challenges;", f.rowCount, "fetches;", keep.size, "distinct kept files");
await c.end();
