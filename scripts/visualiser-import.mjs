// A folder of kitchen renders -> old-media/ + data/sql/visualiser-shots.sql
//
//   node scripts/visualiser-import.mjs "<delivery folder>"     (then: pnpm media:upload)
//
// The renders arrive as one sub-folder per kitchen-and-angle, one PNG per model,
// named the way a person names files:
//
//   Front Full/v929 front.png
//   Front Full/v917 front batik white.png
//   Front Full Beige/v997 black front beige.png
//   Side view/v997 grey side.png
//
// FOLDERS below says which kitchen and angle each sub-folder is; a new batch in
// a new kitchen or at a new angle is a line here plus its rows in
// data/sql/visualiser-kitchens.sql. Within a file name the first token is the
// model code, the words FOLDERS lists as noise are dropped, and whatever is left
// is the colour:
//
//   - a model whose colours are separate products (V917, joined by
//     variant_group) resolves to the product whose colour_variant matches;
//   - a model whose colours share a page (V997, product_colourway) resolves to
//     its one product, with the colourway whose name contains the word as finish.
//
// A file that names no published product (a retired model, a code the site does
// not carry) is reported and skipped, never guessed. So is an unmatched colour.
// A file the delivery named wrongly is corrected in MISNAMED, never by renaming
// the owner's file. A render with a fault in the room (another oven, missing
// handles) is repaired from a sibling render as listed in
// data/visualiser-fixes.json (scripts/visualiser-fix.mjs), and its key gets a
// "-fix" suffix so a repaired picture never reuses a key already served. A
// folder listed under "align" in the same file shows every hood in its master
// render's room (scripts/visualiser-align.mjs, and visualiser-side.mjs for the
// side views), and those keys end in "-locked". A model under "made" there has a
// picture finished by hand: it is downloaded from the CDN, never rebuilt.
//
// Output is WebP at the source's own size: the image optimizer resizes per
// device, and the fullscreen view on a 27-inch display is the one place every
// pixel shows. Keys are new under 2026/12/kitchen-visualiser/, per CLAUDE.md
// § Images. Re-encoding is skipped when the output exists; the SQL is always
// rewritten whole from what the folder holds, like the other importers.
import { existsSync, mkdirSync, readdirSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";
import { DatabaseSync } from "node:sqlite";

import sharp from "sharp";

import { CDN } from "./cdn.mjs";
import { lockRoom } from "./visualiser-align.mjs";
import { lockSide } from "./visualiser-side.mjs";
import { applyFixes, readAligned, readFixes, rgb } from "./visualiser-fix.mjs";

const root = join(dirname(fileURLToPath(import.meta.url)), "..");
const KEY_DIR = "2026/12/kitchen-visualiser";

// Sub-folder name -> where its renders belong, and the words in its file names
// that describe the folder rather than the product.
const FOLDERS = {
  "Front Full": { kitchen: "modern-grey", angle: "front", noise: ["front", "full"] },
  "Side view": { kitchen: "modern-grey", angle: "side", noise: ["side", "view"] },
  "Front Full Beige": { kitchen: "warm-beige", angle: "front", noise: ["front", "full", "beige"] },
  "Front Full Brown": { kitchen: "light-oak", angle: "front", noise: ["front", "full", "brown"] },
  "Front Full Walnut": { kitchen: "dark-walnut", angle: "front", noise: ["front", "full", "walnut"] },
  "Side view Beige": { kitchen: "warm-beige", angle: "side", noise: ["side", "view", "beige"] },
  "Side view Brown": { kitchen: "light-oak", angle: "side", noise: ["side", "view", "brown"] },
  "Side view Walnut": { kitchen: "dark-walnut", angle: "side", noise: ["side", "view", "walnut"] },
};

// "<folder>/<file>" -> the model code the picture actually shows.
const MISNAMED = {
  // Named V913, shows a V931; confirmed by the owner, 2026-12-13.
  "Side view/v913 side.png": "v931",
};

// "<code> <colour in the file name>" -> the product's colour_variant, where the
// delivery calls a finish something else. The render's key keeps the file's word.
const COLOUR_ALIAS = {
  "v917 carbon black": "carbon grey",
};

const src = process.argv[2];
if (!src || !existsSync(src)) {
  console.error('usage: node scripts/visualiser-import.mjs "<delivery folder>"');
  process.exit(1);
}
const dbFile = join(root, ".data/vatti.db");
if (!existsSync(dbFile)) {
  console.error("no .data/vatti.db — run `pnpm db:build` first");
  process.exit(1);
}

const db = new DatabaseSync(dbFile, { readOnly: true });
const products = db
  .prepare(
    `SELECT slug, lower(model_code) AS code, lower(coalesce(colour_variant, '')) AS colour
       FROM product WHERE is_published = 1`
  )
  .all();
const colourways = db
  .prepare(
    `SELECT p.slug, c.name FROM product_colourway c JOIN product p ON p.id = c.product_id
      WHERE p.is_published = 1 ORDER BY c.position`
  )
  .all();

function resolve(code, colour) {
  const models = products.filter((p) => p.code === code);
  if (!models.length) return { skip: `no published product ${code.toUpperCase()}` };
  if (models.length > 1) {
    const want = COLOUR_ALIAS[`${code} ${colour}`] ?? colour;
    const hit = models.find((p) => want && p.colour === want);
    return hit ? { slug: hit.slug, finish: null } : { skip: `colour "${colour}" matches no ${code.toUpperCase()} product` };
  }
  const [p] = models;
  const finishes = colourways.filter((c) => c.slug === p.slug);
  if (!finishes.length) return colour ? { skip: `${code.toUpperCase()} has no colour "${colour}"` } : { slug: p.slug, finish: null };
  if (!colour) return { skip: `${code.toUpperCase()} has finishes; the file names none` };
  const hit = finishes.find((c) => colour.split(" ").every((w) => c.name.toLowerCase().includes(w)));
  return hit ? { slug: p.slug, finish: hit.name } : { skip: `${code.toUpperCase()} has no finish matching "${colour}"` };
}

const slugify = (s) => s.toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "");
const sql = (v) => (v === null ? "NULL" : `'${String(v).replace(/'/g, "''")}'`);

const half = async (i) => {
  const { data, info } = await sharp(i.data, { raw: { width: i.W, height: i.H, channels: 3 } })
    .resize(i.W / 2, i.H / 2)
    .raw()
    .toBuffer({ resolveWithObject: true });
  return { data, W: info.width, H: info.height };
};

const fixes = readFixes();
const aligned = readAligned();
const rows = [];
const skipped = [];
for (const [folder, where] of Object.entries(FOLDERS)) {
  const dir = join(src, folder);
  if (!existsSync(dir)) {
    console.warn(`(no "${folder}" in this delivery)`);
    continue;
  }
  for (const file of readdirSync(dir).filter((f) => /\.(png|jpe?g|webp)$/i.test(f)).sort()) {
    const words = file.replace(/\.[^.]+$/, "").toLowerCase().split(/\s+/).filter(Boolean);
    const first = words.shift();
    const code = MISNAMED[`${folder}/${file}`] ?? first;
    const colour = words.filter((w) => !where.noise.includes(w)).join(" ");
    const r = resolve(code, colour);
    if (r.skip) {
      skipped.push(`${folder}/${file}: ${r.skip}`);
      continue;
    }
    const fixed = Boolean(fixes[`${folder}/${file}`]);
    const set = aligned.sets[folder];
    const model = [code, colour].filter(Boolean).join(" ");
    const hoods = set?.side ? aligned.sideHoods : aligned.hoods, hood = hoods[model];
    const made = Boolean(set?.made?.includes(model));
    const moved = Boolean(set) && file !== set.master;
    if (moved && !made && !hood) throw new Error(`${folder}/${file}: no hood box under "${set.side ? "sideHoods" : "hoods"}" in data/visualiser-fixes.json`);
    const name = [where.kitchen, where.angle, code, colour && slugify(colour), fixed && "fix", moved && "locked"].filter(Boolean).join("-");
    const key = `${KEY_DIR}/${name}.webp`;
    const out = join(root, "old-media", key);
    if (!existsSync(out) && made) {
      const res = await fetch(`${CDN}/${key}`);
      if (!res.ok) throw new Error(`${folder}/${file}: made by hand, and ${CDN}/${key} answers ${res.status}`);
      mkdirSync(dirname(out), { recursive: true });
      writeFileSync(out, Buffer.from(await res.arrayBuffer()));
      console.log(`fetched ${key}`);
    } else if (!existsSync(out)) {
      mkdirSync(dirname(out), { recursive: true });
      let img = fixed && (await applyFixes(dir, folder, file, fixes, console.log));
      if (moved) {
        img = img || (await rgb(join(dir, file)));
        const load = async (f) => (await applyFixes(dir, folder, f, fixes)) || (await rgb(join(dir, f)));
        const wall = set.wall?.for.includes(model) && { donor: await load(set.wall.donor), hood: hoods[set.wall.model] };
        const given = { target: img, master: await load(set.master), hood, masterHood: hoods[set.model] };
        const { out: data, note } = set.side
          ? lockSide({ ...given, halfTarget: await half(img), halfMaster: await half(given.master), side: set.side })
          : lockRoom({ ...given, wall });
        console.log(`  ${folder}/${file}: in the room of ${set.master} (${note})`);
        img = { ...img, data };
      }
      const input = img ? sharp(img.data, { raw: { width: img.W, height: img.H, channels: 3 } }) : sharp(join(dir, file));
      await input.webp({ quality: 82, effort: 5 }).toFile(out);
      console.log(`wrote ${key}`);
    }
    const { width, height } = await sharp(out).metadata();
    rows.push({ ...r, kitchen: where.kitchen, angle: where.angle, url: `${CDN}/${key}`, width, height });
  }
}

const dupes = rows.filter(
  (r, i) => rows.findIndex((o) => o.slug === r.slug && o.finish === r.finish && o.kitchen === r.kitchen && o.angle === r.angle) !== i
);
if (dupes.length) {
  console.error("two files resolve to the same render:", dupes.map((d) => d.url));
  process.exit(1);
}

rows.sort((a, b) => a.url.localeCompare(b.url));
writeFileSync(
  join(root, "data/sql/visualiser-shots.sql"),
  `-- GENERATED by scripts/visualiser-import.mjs from the render delivery folder.
-- Do not edit by hand: re-run the importer. Kitchens and angles are in
-- visualiser-kitchens.sql; see visualiser_shot in schema.sql.

INSERT INTO visualiser_shot (product_slug, finish, kitchen, angle, url, width, height) VALUES
${rows
  .map((r) => `  (${[r.slug, r.finish, r.kitchen, r.angle, r.url].map(sql).join(", ")}, ${r.width}, ${r.height})`)
  .join(",\n")};
`
);

console.log(`\n${rows.length} renders -> data/sql/visualiser-shots.sql`);
if (skipped.length) {
  console.log(`skipped ${skipped.length}:`);
  for (const s of skipped) console.log(`  ${s}`);
}
