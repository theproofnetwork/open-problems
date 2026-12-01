import { readFileSync, writeFileSync } from 'node:fs';
// PLATFORM: a checkout of proofexchange.org's platform/ (its own functions make a challenge's statement and slug)
const P = process.env.PLATFORM!;
const { fullStatement, modulePath } = await import(`${P}/src/lib/statement`);
const { slugify } = await import(`${P}/src/lib/slug`);
const rows = JSON.parse(readFileSync('build63-in.json', 'utf8'));
const out = rows.map((r: any) => {
  const source = readFileSync(`${process.env.SEED}/${modulePath(r.module)}`, 'utf8');
  return { ...r, source, statement: fullStatement(source, r.theorem) ?? '', slugBase: slugify(r.title, 'challenge') };
});
writeFileSync('build63-out.json', JSON.stringify(out));
console.log(out.length);
