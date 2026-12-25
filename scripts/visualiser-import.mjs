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
// pixel shows.
//
// The hob view is one folder for all four kitchens: an empty counter, its drawer
// variants and one render per hob, combined by scripts/visualiser-hob.mjs into
// every kitchen. Its keys are <kitchen>-hob-<model>.webp. The oven views are one
// folder too, built the same way by scripts/visualiser-oven.mjs, keyed
// <kitchen>-<angle>-<model>.webp. Keys are new under 2026/12/kitchen-visualiser/, per CLAUDE.md
// § Images. Re-encoding is skipped when the output exists; the SQL is always
// rewritten whole from what the folder holds, like the other importers.
import { existsSync, mkdirSync, readdirSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";
import { DatabaseSync } from "node:sqlite";

import sharp from "sharp";

import { CDN } from "./cdn.mjs";
import { lockRoom } from "./visualiser-align.mjs";
import { hobRooms, patchHob } from "./visualiser-hob.mjs";
import { flop, mirrorOven, ovenOpening, ovenRooms, patchOven } from "./visualiser-oven.mjs";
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
  // The L kitchens (owner, 2026-12-24): their own rooms, every hood carried in
  // from its Modern Grey render, so the hood is the same pixels as there. The
  // files arrive finished, made by scripts/visualiser-transplant.mjs from the
  // jobs in the delivery's "L kitchen source" folder, and are encoded as they are.
  // `rev` ends every key of a folder whose pictures were redone after upload: the
  // side views got their end panels and lip back (2026-12-25), so they are "-r2".
  "Front Full Sage": { kitchen: "sage-l-shape", angle: "front", noise: ["front", "full", "sage"] },
  "Side view Sage": { kitchen: "sage-l-shape", angle: "side", noise: ["side", "view", "sage"], rev: "r2" },
  "Front Full Cream": { kitchen: "cream-l-shape", angle: "front", noise: ["front", "full", "cream"] },
  "Side view Cream": { kitchen: "cream-l-shape", angle: "side", noise: ["side", "view", "cream"], rev: "r2" },
  // Every kitchen from one folder: `rooms` names each kitchen's empty counter,
  // the master (the room every hob was rendered into) first.
  "Hob view": {
    angle: "hob",
    noise: ["hob"],
    rooms: { "modern-grey": "room.png", "warm-beige": "room beige.png", "light-oak": "room brown.png", "dark-walnut": "room walnut.png" },
    // The L kitchens are their own rooms, with the return run in frame, so their
    // rooms are used whole. They were rebuilt L-shaped on 2026-12-25 ("-r2"), and
    // their corners redrawn to the hob's perspective on 2026-12-26 ("-r3").
    whole: { "sage-l-shape": "room sage.png", "cream-l-shape": "room cream.png" },
    rev: { "sage-l-shape": "r3", "cream-l-shape": "r3" },
  },
  // Three views from one folder. Each closed view's rooms are "room <word>"
  // plus the kitchen's word, and have the `master` oven built in; every other
  // oven is "<code> <word>.png". The open view is "<code> open.png", built on
  // the front rooms. `box` is where the oven and its door can be, as fractions
  // of the frame; `doors` is the row of each open door's front edge (its
  // handle on the VA06), read off the render.
  "Oven view": {
    oven: {
      master: "va06",
      kitchens: { "modern-grey": "", "warm-beige": " beige", "light-oak": " brown", "dark-walnut": " walnut", "sage-l-shape": " sage", "cream-l-shape": " cream" },
      views: {
        oven: { word: "front", box: { x0: 0.3, x1: 0.7, y0: 0.1, y1: 0.8 } },
        "oven-side": { word: "side", box: { x0: 0.06, x1: 0.45, y0: 0.12, y1: 0.75 } },
      },
      open: { angle: "oven-open", on: "oven" },
      doors: { "va06 open.png": 1106, "va05 open.png": 1034 },
      // A left-L kitchen has its oven column at the other end of the run, so its
      // rooms are the master layout flipped: see mirrorOven.
      mirror: ["sage-l-shape"],
      // The L kitchens' oven rooms were rebuilt L-shaped on 2026-12-25.
      rev: { "sage-l-shape": "r2", "cream-l-shape": "r2" },
    },
  },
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
// Published width in mm, which the hob view sizes each hob to.
const widths = new Map(
  db
    .prepare(
      `SELECT p.slug, d.min_mm FROM product_dimension d JOIN product p ON p.id = d.product_id
        WHERE d.metric = 'width' AND d.min_mm IS NOT NULL`
    )
    .all()
    .map((r) => [r.slug, r.min_mm])
);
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
  if (where.rooms) {
    await importHobView(dir, folder, where);
    continue;
  }
  if (where.oven) {
    await importOvenViews(dir, folder, where.oven);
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
    const name = [where.kitchen, where.angle, code, colour && slugify(colour), fixed && "fix", moved && "locked", where.rev].filter(Boolean).join("-");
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

// One render per hob file, carried into every kitchen in `where.rooms`.
async function importHobView(dir, folder, where) {
  const kitchens = { ...where.rooms, ...where.whole };
  const roomFiles = new Set(Object.values(kitchens));
  let made; // the rooms, loaded only if some picture needs making
  for (const file of readdirSync(dir).filter((f) => /\.(png|jpe?g|webp)$/i.test(f) && !roomFiles.has(f)).sort()) {
    const words = file.replace(/\.[^.]+$/, "").toLowerCase().split(/\s+/).filter(Boolean);
    const code = MISNAMED[`${folder}/${file}`] ?? words.shift();
    const colour = words.filter((w) => !where.noise.includes(w)).join(" ");
    const r = resolve(code, colour);
    if (r.skip) {
      skipped.push(`${folder}/${file}: ${r.skip}`);
      continue;
    }
    const widthMm = widths.get(r.slug);
    if (!widthMm) throw new Error(`${folder}/${file}: ${r.slug} has no published width, which the hob view sizes it by`);
    let hob;
    for (const kitchen of Object.keys(kitchens)) {
      const key = `${KEY_DIR}/${[kitchen, where.angle, code, colour && slugify(colour), where.rev?.[kitchen]].filter(Boolean).join("-")}.webp`;
      const out = join(root, "old-media", key);
      if (!existsSync(out)) {
        made ??= await hobRooms(dir, where.rooms, where.whole);
        hob ??= await rgb(join(dir, file));
        const { data, note } = await patchHob({ master: made.master, hob, target: made.rooms[kitchen], widthMm });
        mkdirSync(dirname(out), { recursive: true });
        await sharp(data, { raw: { width: hob.W, height: hob.H, channels: 3 } }).webp({ quality: 82, effort: 5 }).toFile(out);
        console.log(`wrote ${key} (${note})`);
      }
      const { width, height } = await sharp(out).metadata();
      rows.push({ ...r, kitchen, angle: where.angle, url: `${CDN}/${key}`, width, height });
    }
  }
}

// Every oven in every kitchen at every oven view: see scripts/visualiser-oven.mjs.
async function importOvenViews(dir, folder, cfg) {
  const files = readdirSync(dir).filter((f) => /\.(png|jpe?g|webp)$/i.test(f) && !f.startsWith("room "));
  const ofWord = (word) =>
    files.map((f) => f.match(new RegExp(`^(\\S+) ${word}\\.png$`, "i"))).filter(Boolean).map((m) => ({ file: m[0], code: m[1].toLowerCase() }));
  const loaded = {}; // view word -> { master, rooms, opening }, loaded only if some picture needs making
  const load = async (angle) => {
    const { word, box } = cfg.views[angle];
    if (loaded[word]) return loaded[word];
    const { master, rooms } = await ovenRooms(dir, Object.fromEntries(Object.entries(cfg.kitchens).map(([k, w]) => [k, `room ${word}${w}.png`])));
    const [other] = ofWord(word);
    if (!other) throw new Error(`${folder}: no oven but the master at the ${word} view, so no way to find its opening`);
    const opening = await ovenOpening(master, await rgb(join(dir, other.file)), box);
    // A mirrored kitchen's room flipped back is the layout every oven was edited
    // into: the oven is patched there, then carried into the room as it is.
    const real = {};
    for (const k of cfg.mirror ?? []) [real[k], rooms[k]] = [rooms[k], flop(rooms[k])];
    return (loaded[word] = { master, rooms, real, opening, box });
  };
  const jobs = [];
  for (const angle of Object.keys(cfg.views)) {
    const word = cfg.views[angle].word;
    jobs.push({ angle, code: cfg.master, file: null, on: angle });
    for (const o of ofWord(word)) jobs.push({ angle, code: o.code, file: o.file, on: angle });
  }
  for (const o of ofWord("open")) jobs.push({ angle: cfg.open.angle, code: o.code, file: o.file, on: cfg.open.on, doorTo: cfg.doors[o.file] });
  for (const job of jobs) {
    const r = resolve(job.code, "");
    if (r.skip) {
      skipped.push(`${folder}/${job.file ?? `room ${cfg.views[job.on].word}.png`}: ${r.skip}`);
      continue;
    }
    if (job.doorTo === undefined && job.angle === cfg.open.angle) throw new Error(`${folder}/${job.file}: no door edge under "doors" in visualiser-import.mjs`);
    let product;
    for (const kitchen of Object.keys(cfg.kitchens)) {
      const key = `${KEY_DIR}/${[kitchen, job.angle, job.code, cfg.rev?.[kitchen]].filter(Boolean).join("-")}.webp`;
      const out = join(root, "old-media", key);
      if (!existsSync(out)) {
        const view = await load(job.on);
        product ??= job.file ? await rgb(join(dir, job.file)) : view.master;
        let { data, note, alpha } = await patchOven({ ...view, product, target: view.rooms[kitchen], doorTo: job.doorTo ?? null });
        if (view.real[kitchen]) {
          data = await mirrorOven({ patched: data, virtual: view.rooms[kitchen], room: view.real[kitchen], opening: view.opening, alpha });
          note += ", mirrored";
        }
        mkdirSync(dirname(out), { recursive: true });
        await sharp(data, { raw: { width: view.master.W, height: view.master.H, channels: 3 } }).webp({ quality: 82, effort: 5 }).toFile(out);
        console.log(`wrote ${key} (${note})`);
      }
      const { width, height } = await sharp(out).metadata();
      rows.push({ ...r, kitchen, angle: job.angle, url: `${CDN}/${key}`, width, height });
    }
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
