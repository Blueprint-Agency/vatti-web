// Integrity assertions over .data/vatti.db. Run before commit.
//   node scripts/db-check.mjs            structural checks only (fast, offline)
//   node scripts/db-check.mjs --assets   also HEAD every image and PDF (network)

import { existsSync, readFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";
import { DatabaseSync } from "node:sqlite";

import { CDN } from "./cdn.mjs";

const root = join(dirname(fileURLToPath(import.meta.url)), "..");
const file = join(root, ".data/vatti.db");
if (!existsSync(file)) {
  console.error("no .data/vatti.db — run `pnpm db:build` first");
  process.exit(1);
}

const db = new DatabaseSync(file, { readOnly: true });
const failures = [];
const check = (name, sql, explain) => {
  const rows = db.prepare(sql).all();
  if (rows.length) {
    failures.push({ name, rows, explain });
    console.log(`FAIL  ${name} (${rows.length})`);
    for (const r of rows.slice(0, 8)) console.log(`        ${JSON.stringify(r)}`);
    if (rows.length > 8) console.log(`        ...and ${rows.length - 8} more`);
  } else {
    console.log(`ok    ${name}`);
  }
};

// SQLite's own FK verification
const fk = db.prepare("PRAGMA foreign_key_check").all();
if (fk.length) {
  failures.push({ name: "foreign keys", rows: fk });
  console.log(`FAIL  foreign keys (${fk.length})`);
} else {
  console.log("ok    foreign keys");
}

check("duplicate product slugs", `
  SELECT slug, count(*) n FROM product GROUP BY slug HAVING n > 1`);

check("duplicate category slugs", `
  SELECT slug, count(*) n FROM product_category GROUP BY slug HAVING n > 1`);

check("products with no category", `
  SELECT p.slug FROM product p
   LEFT JOIN product_category c ON c.id = p.category_id WHERE c.id IS NULL`);

check("products with no images", `
  SELECT p.slug FROM product p
   LEFT JOIN product_image pi ON pi.product_id = p.id
   WHERE pi.product_id IS NULL GROUP BY p.slug`);

check("self-referencing related products", `
  SELECT product_id FROM product_related WHERE product_id = related_id`);

// Every owner of an image_id has to appear here or its rows read as orphans.
check("orphan images (in image, unused)", `
  SELECT i.url FROM image i WHERE i.id NOT IN (
    SELECT image_id FROM product_image
    UNION SELECT hero_image_id FROM product WHERE hero_image_id IS NOT NULL
    UNION SELECT image_id FROM article_image
    UNION SELECT featured_image_id FROM article WHERE featured_image_id IS NOT NULL
    UNION SELECT hero_image_id FROM recipe WHERE hero_image_id IS NOT NULL
    UNION SELECT image_id FROM store WHERE image_id IS NOT NULL)`);

check("facets pointing at a missing spec row", `
  SELECT f.product_id, f.facet FROM product_facet f
   LEFT JOIN product_spec s
     ON s.product_id = f.product_id AND s.position = f.source_position
   WHERE s.id IS NULL`);

// The category page fronts this model. A signature from outside the category's
// own list renders a hood at the top of the dishwasher page. A model listed there
// as its second category counts as inside.
check("signature product outside its own category", `
  SELECT c.slug, p.slug AS product
    FROM product_category c JOIN product p ON p.id = c.signature_product_id
   WHERE p.is_published = 0
      OR (p.category_id <> c.id
          AND NOT EXISTS (SELECT 1 FROM product_extra_category e
                           WHERE e.product_id = p.id AND e.category_id = c.id))`);

// The row would do nothing, and would read as if the product had moved.
check("product listed a second time in its own main category", `
  SELECT p.slug, c.slug AS category FROM product_extra_category e
    JOIN product p ON p.id = e.product_id
    JOIN product_category c ON c.id = e.category_id
   WHERE p.category_id = e.category_id`);

// Its breadcrumb, schema and "back to" link would all point at a 404.
check("published product whose main category is unpublished", `
  SELECT p.slug, c.slug AS category FROM product p
    JOIN product_category c ON c.id = p.category_id
   WHERE p.is_published = 1 AND c.is_published = 0`);

// The series filter is the primary way the grid is browsed, so a published
// model in no term is a model that disappears whichever chip is pressed. Only
// enforced on categories that HAVE a taxonomy — four of the five do not.
check("published product missing from its category's series taxonomy", `
  SELECT p.slug FROM product p
   WHERE p.is_published = 1
     AND EXISTS (SELECT 1 FROM product_collection c WHERE c.category_id = p.category_id)
     AND NOT EXISTS (
       SELECT 1 FROM product_collection_member m
         JOIN product_collection c ON c.id = m.collection_id
        WHERE m.product_id = p.id AND c.category_id = p.category_id)`);

// A term borrowed across categories would put a hood in the hob filter.
check("series member filed under another category", `
  SELECT c.slug AS series, p.slug AS product
    FROM product_collection_member m
    JOIN product_collection c ON c.id = m.collection_id
    JOIN product p ON p.id = m.product_id
   WHERE p.category_id <> c.category_id`);

check("category content for a category with no products", `
  SELECT c.slug FROM product_category c
   WHERE NOT EXISTS (
           SELECT 1 FROM product p
            WHERE p.is_published = 1
              AND (p.category_id = c.id
                   OR p.id IN (SELECT product_id FROM product_extra_category e WHERE e.category_id = c.id)))
     AND ((SELECT count(*) FROM category_guide g WHERE g.category_id = c.id) > 0
       OR (SELECT count(*) FROM category_faq f WHERE f.category_id = c.id) > 0)`);

// Per edition: a Chinese article keeps its English slug and path, so the pair
// (lang, slug) is the identity. The schema's UNIQUEs enforce it too; this names
// the offender when a rebuild fails on them.
check("duplicate article slugs within an edition", `
  SELECT lang, slug, count(*) n FROM article GROUP BY lang, slug HAVING n > 1`);

check("duplicate article paths within an edition", `
  SELECT lang, path, count(*) n FROM article GROUP BY lang, path HAVING n > 1`);

// path is the URL that must resolve 200 (with the /ms/ or /zh/ prefix added
// from lang); its first segment is the section's segment in that edition:
// the section id in English, section_i18n.slug in Malay and Chinese.
check("article path not under its section", `
  SELECT a.lang, a.slug, a.section, a.path FROM article a
    LEFT JOIN section_i18n si ON si.section = a.section AND si.lang = a.lang
   WHERE a.path <> (CASE WHEN a.lang = 'en-MY' THEN a.section ELSE si.slug END) || '/' || a.slug
      OR (a.lang <> 'en-MY' AND si.slug IS NULL)`);

check("non-English article in a section with no translated name", `
  SELECT a.lang, a.path FROM article a
    LEFT JOIN section_i18n si ON si.section = a.section AND si.lang = a.lang
   WHERE a.lang <> 'en-MY' AND si.section IS NULL`);

// The editions of one piece are one piece: same section, so the archive, the
// breadcrumb and hreflang all agree on where it lives.
// Paths and slugs are unique per language, so an UPDATE keyed on path alone
// rewrites every edition at that path. It happened on 2026-10-03: a September
// English refresh overwrote the Chinese ducted-or-ductless guide, title and
// body. Every UPDATE of an English article must say AND lang = 'en-MY'; this
// catches the one that does not.
check("translated article carrying its English edition's title or body", `
  SELECT t.lang, t.path FROM article t
    JOIN article e ON e.translation_key = t.translation_key AND e.lang = 'en-MY'
   WHERE t.lang <> 'en-MY' AND (t.title = e.title OR t.body_md = e.body_md)`);

check("translation set split across sections", `
  SELECT translation_key, count(DISTINCT section) n FROM article
   WHERE translation_key IS NOT NULL
   GROUP BY translation_key HAVING n > 1`);

check("articles with no primary category", `
  SELECT a.slug FROM article a
   LEFT JOIN article_category ac ON ac.article_id = a.id AND ac.is_primary = 1
   WHERE ac.article_id IS NULL`);

// The whole point of article_category: the URL wins over the WordPress filing.
check("primary category disagreeing with the URL section", `
  SELECT a.slug, a.section, c.slug AS primary_category
    FROM article a
    JOIN article_category ac ON ac.article_id = a.id AND ac.is_primary = 1
    JOIN blog_category c ON c.id = ac.category_id
   WHERE a.section <> c.slug AND a.section <> 'uncategorized'`);

check("recipes hanging off a non-recipe article", `
  SELECT a.slug FROM recipe r JOIN article a ON a.id = r.article_id
   WHERE a.section <> 'recipe'`);

check("recipes with no ingredients or no steps", `
  SELECT r.id FROM recipe r
   LEFT JOIN recipe_ingredient i ON i.recipe_id = r.id
   LEFT JOIN recipe_step s ON s.recipe_id = r.id
   GROUP BY r.id HAVING count(DISTINCT i.position) = 0 OR count(DISTINCT s.position) = 0`);

// Keyed on the href, not on kind: the scrape files some offsite links (YouTube,
// Pinterest share buttons) as 'other-page', and 'home' has no slug by design.
check("internal article links with no target slug", `
  SELECT article_id, href FROM article_link
   WHERE kind <> 'home'
     AND href LIKE 'https://vattimalaysia.com/_%'
     AND target_slug IS NULL`);

check("duplicate store slugs", `
  SELECT slug, count(*) n FROM store GROUP BY slug HAVING n > 1`);

check("stores with no image", `
  SELECT slug FROM store WHERE image_id IS NULL`);

// Dealer pages live under /store/, from the WP REST slug. research/stores.json's
// root-level permalinks are stale and 301 to the homepage — building from them
// would 404 61 of 75. See the note on `store` in schema.sql.
check("store path not /store/<slug>", `
  SELECT slug, path FROM store WHERE path <> 'store/' || slug`);

// wp_id is provenance from the scrape, so it is the evidence that the join in
// import-stores.mjs produced this row. Dealers appointed since the scrape have
// no CPT page and legitimately have none — every OTHER row must still carry one.
const localSlugs = JSON.parse(
  readFileSync(join(root, "research/stores-local.json"), "utf8")
).stores.map((s) => `'${s.slug.replace(/'/g, "''")}'`);
check("stores missing their WordPress id", `
  SELECT slug FROM store
   WHERE wp_id IS NULL AND slug NOT IN (${localSlugs.join(", ") || "''"})`);

// The eWarranty selects. An appliance type with no models renders a chooser
// with nothing in it, and the field is required — the visitor cannot finish the
// form and nothing on the page says why.
check("warranty product types with no models", `
  SELECT t.name FROM warranty_product_type t
   LEFT JOIN warranty_model m ON m.type_id = t.id
   WHERE m.id IS NULL`);

// Every product on sale must be choosable on the eWarranty form: model is a
// required field, so its buyer otherwise cannot register. Three models went
// missing this way by 2026-12. An option is the model code alone or the code
// followed by a colour or companion unit: "V917 (White)", "WDHG01 + V818WD".
// The reverse is not checked: retired models stay on the form for past buyers.
check("published products missing from the eWarranty model list", `
  SELECT p.slug, p.model_code FROM product p
   WHERE p.is_published = 1
     AND NOT EXISTS (
       SELECT 1 FROM warranty_model m
        WHERE m.code = p.model_code
           OR substr(m.code, 1, length(p.model_code) + 1) = p.model_code || ' ')`);

// Two dealers whose names differ only by case or trailing punctuation read as
// duplicates in a 79-option select, and the UNIQUE on name does not catch it.
check("near-duplicate warranty dealers", `
  SELECT a.name, b.name AS other FROM warranty_dealer a
   JOIN warranty_dealer b
     ON a.id < b.id
    AND replace(replace(lower(a.name), '.', ''), ' ', '')
      = replace(replace(lower(b.name), '.', ''), ' ', '')`);

// Every dealer with a store page must be choosable on the eWarranty form: a
// buyer who walks out of a listed shop and cannot find it in the dropdown either
// gives up or picks a wrong one. The two lists stay separate tables (CLAUDE.md §
// Stack), so this is the only thing keeping them in step.
//
// The list has ONE option per dealer, not per branch (client, 2026-11-04): a
// buyer from Filken Puchong picks FILKEN. So a store page matches an option when
// its name, with case, punctuation and "Sdn Bhd" ignored, starts with the
// option's name. A new branch of a listed dealer therefore needs no edit at all.
// A new dealer needs its option added to data/sql/warranty.sql in the same
// change. Where a branch's page is named so that it does not start with its
// dealer's option, the pairing is named below by store slug.
//
// The reverse is NOT checked: a warranty dealer with no store page stays on the
// form for past buyers.
{
  const WARRANTY_ALIAS = {
    "ltl-global-kota-bayuemas": "LTL Global",
    "klang-valley-urbanez-sdn-bhd-klang": "URBANEZ SDN BHD",
    "klang-valley-urbanez-sdn-bhd-kota-damansara": "URBANEZ SDN BHD",
    "klang-valley-xam-max-kitchen": "XAM-MAX ENTERPRISE SDN BHD",
    "southern-region-thye-hin-trading": "THYE HIN TRADING (M) SDN BHD",
    "southern-region-darson-xtra-muar": "DARSON ELECTRONICS SDN BHD",
    "southern-region-grand-filken-setia-indah": "FILKEN",
    "klang-valley-kbo-total-home-diy-sdn-bhd": "KBO Kuche Bath Outlet",
    "southern-region-tanradio-johor-jaya": "TANRADIO.COM ELECTRICAL SDN BHD",
    "tanradio-com-batu-pahat": "TANRADIO.COM ELECTRICAL SDN BHD",
    "southern-region-tanradio-com-kulai": "TANRADIO.COM ELECTRICAL SDN BHD",
    "southern-region-tanradio-com-seri-alam": "TANRADIO.COM ELECTRICAL SDN BHD",
    "southern-region-tanradio-com-tun-aminah": "TANRADIO.COM ELECTRICAL SDN BHD",
  };
  const norm = (s) => s.toLowerCase().replace(/sdn\.?\s*bhd\.?/g, "").replace(/[^a-z0-9]/g, "");
  const dealers = db.prepare("SELECT name FROM warranty_dealer").all().map((r) => r.name);
  const prefixes = dealers.map(norm);
  const missing = db
    .prepare("SELECT slug, name FROM store ORDER BY name COLLATE NOCASE")
    .all()
    .filter((s) =>
      s.slug in WARRANTY_ALIAS
        ? !dealers.includes(WARRANTY_ALIAS[s.slug])
        : !prefixes.some((p) => norm(s.name).startsWith(p))
    )
    .map((s) => ({ slug: s.slug, name: s.name }));
  if (missing.length) {
    failures.push({ name: "store pages missing from the eWarranty dealer list", rows: missing });
    console.log(`FAIL  store pages missing from the eWarranty dealer list (${missing.length})`);
    for (const r of missing) console.log(`        ${JSON.stringify(r)}`);
  } else {
    console.log("ok    store pages missing from the eWarranty dealer list");
  }
}

// Products and categories share one root [slug] route segment, so a collision
// is a page that silently shadows another. Stores are NOT in this namespace.
check("slug collisions across the root namespace", `
  SELECT slug, count(*) n FROM (
    SELECT slug FROM product
    UNION ALL SELECT slug FROM product_category)
   GROUP BY slug HAVING n > 1`);

// Hand-authored copy is the one place a link is typed rather than derived, and
// a 404 inside an FAQ answer is invisible until somebody clicks it. Checked
// here rather than by the crawler because the crawler needs a built site.
{
  // Every path that builds, without surrounding slashes, in every edition.
  const prefixOf = { "en-MY": "", "ms-MY": "ms/", "zh-MY": "zh/" };
  const paths = new Set([
    ...db.prepare("SELECT slug FROM product WHERE is_published = 1").all().map((r) => r.slug),
    ...db.prepare("SELECT slug FROM product_category WHERE is_published = 1").all().map((r) => r.slug),
    ...db
      .prepare("SELECT lang, path FROM article WHERE is_published = 1")
      .all()
      .map((r) => prefixOf[r.lang] + r.path),
    ...db.prepare("SELECT path FROM store").all().map((r) => r.path),
    // Translated category pages.
    ...db
      .prepare(
        `SELECT i.lang, i.slug FROM product_category_i18n i
           JOIN product_category c ON c.id = i.category_id WHERE c.is_published = 1`
      )
      .all()
      .map((r) => prefixOf[r.lang] + r.slug),
    // from_path is stored with both slashes ('/oven/'); strip them like the
    // links below. Until 2026-10-03 this line added '/oven/' as-is, so no
    // link ever matched a redirect and the branch was dead.
    ...db.prepare("SELECT from_path FROM redirect").all().map((r) => r.from_path.replace(/^\/|\/$/g, "")),
    // Blog archives (page 1), English and translated.
    ...db.prepare("SELECT slug FROM blog_category").all().map((r) => `category/${r.slug}`),
    ...db
      .prepare(
        `SELECT DISTINCT si.lang, si.slug FROM section_i18n si
           JOIN article a ON a.section = si.section AND a.lang = si.lang AND a.is_published = 1`
      )
      .all()
      .map((r) => `${prefixOf[r.lang]}category/${r.slug}`),
    // Static routes, which have no table.
    // "" is the home page.
    "", "about-us", "contact-us", "store-locations", "vatti-ewarranty", "vatti-pay", "instruction-manual",
    // Built in all three editions (src/lib/routes.ts).
    "kitchen-visualiser", "ms/kitchen-visualiser", "zh/kitchen-visualiser",
  ]);
  const broken = [];
  const rows = [
    ...db.prepare("SELECT category_id, question AS ctx, answer_md AS md FROM category_faq").all(),
    ...db.prepare("SELECT category_id, heading AS ctx, body_md AS md FROM category_guide").all(),
    ...db.prepare("SELECT category_id, title AS ctx, body_md AS md FROM category_reason").all(),
    ...db
      .prepare(
        `SELECT slug AS ctx, overview_md AS md FROM product_category WHERE overview_md IS NOT NULL
         UNION ALL SELECT lang || ' ' || slug, overview_md FROM product_category_i18n WHERE overview_md IS NOT NULL`
      )
      .all(),
    // Product FAQ answers send readers to the model that IS the right answer
    // when this one is not, so they carry internal links like the copy above.
    ...db.prepare("SELECT product_id, question AS ctx, answer_md AS md FROM product_faq").all(),
    // Every edition: an article may link to a category that is still a draft.
    ...db
      .prepare("SELECT lang || ' ' || path AS ctx, body_md AS md FROM article WHERE is_published = 1")
      .all(),
  ];
  for (const row of rows) {
    for (const m of row.md.matchAll(/\]\((\/[^)\s]*)\)/g)) {
      const path = m[1].replace(/^\/|\/$/g, "");
      if (!paths.has(path)) broken.push({ ctx: row.ctx, href: m[1] });
    }
  }
  if (broken.length) {
    failures.push({ name: "hand-authored copy linking to a page that does not exist", rows: broken });
    console.log(`FAIL  hand-authored copy linking to a page that does not exist (${broken.length})`);
    for (const b of broken) console.log(`        ${JSON.stringify(b)}`);
  } else {
    console.log("ok    hand-authored copy linking to a page that does not exist");
  }
}

check("redirect loops", `
  SELECT r.from_path FROM redirect r JOIN redirect r2
    ON r.to_path = r2.from_path AND r2.to_path = r.from_path`);

check("redirect pointing at itself", `
  SELECT from_path FROM redirect WHERE from_path = to_path`);

// The kitchen visualiser (visualiser_* in schema.sql). A render of a model the
// site no longer sells would offer a hood whose page 301s away; re-run
// scripts/visualiser-import.mjs after retiring one and its rows go.
check("visualiser renders of unpublished products", `
  SELECT s.url FROM visualiser_shot s JOIN product p ON p.slug = s.product_slug
   WHERE p.is_published = 0`);

// finish names a colourway on that product's own page, and a product with such
// colourways must say which one each render is, or two renders collide.
check("visualiser finish not a colourway of its product", `
  SELECT s.product_slug, s.finish FROM visualiser_shot s JOIN product p ON p.slug = s.product_slug
   WHERE s.finish IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM product_colourway c WHERE c.product_id = p.id AND c.name = s.finish)`);
check("visualiser render with no finish on a product with colourways", `
  SELECT s.url FROM visualiser_shot s JOIN product p ON p.slug = s.product_slug
   WHERE s.finish IS NULL AND EXISTS (SELECT 1 FROM product_colourway c WHERE c.product_id = p.id)`);

// Every kitchen and angle is named in every edition: a missing name would
// print a slug on a Malay or Chinese page.
check("visualiser kitchen or angle unnamed in an edition", `
  SELECT x.kind, x.slug, l.lang FROM
    (SELECT 'kitchen' AS kind, slug FROM visualiser_kitchen UNION ALL
     SELECT 'angle', slug FROM visualiser_angle) x
    CROSS JOIN (SELECT 'en-MY' AS lang UNION ALL SELECT 'ms-MY' UNION ALL SELECT 'zh-MY') l
   WHERE NOT EXISTS (SELECT 1 FROM visualiser_label v
                      WHERE v.kind = x.kind AND v.slug = x.slug AND v.lang = l.lang)`);

// A kitchen or angle with no render is a chip that is always disabled.
check("visualiser kitchen or angle with no render", `
  SELECT 'kitchen' AS kind, slug FROM visualiser_kitchen
   WHERE slug NOT IN (SELECT kitchen FROM visualiser_shot)
  UNION ALL
  SELECT 'angle', slug FROM visualiser_angle WHERE slug NOT IN (SELECT angle FROM visualiser_shot)`);

// An angle shows one category (visualiser_angle.category): a hob render under
// the front view would put a hob in the hood list, and the reverse.
check("visualiser render under another category's angle", `
  SELECT s.url, a.category FROM visualiser_shot s
    JOIN product p ON p.slug = s.product_slug
    JOIN product_category c ON c.id = p.category_id
    JOIN visualiser_angle a ON a.slug = s.angle
   WHERE c.slug <> a.category`);

check("visualiser render not on the CDN", `
  SELECT url FROM visualiser_shot WHERE url NOT LIKE '${CDN}/%'`);

// Post-migration guard. Fails once Phase 2 has repointed media at the CDN and
// any legacy WordPress URL reappears in image.url.
if (process.env.MEDIA_MIGRATED === "1") {
  check("legacy media URLs surviving into the DB", `
    SELECT url FROM image
     WHERE url LIKE '%/wp-content/uploads/%' OR url LIKE '%i0.wp.com%'`);

  // Article bodies are rendered as-is, so the same two hosts must be gone there
  // too — a surviving i0.wp.com src bypasses the CDN and the R2 migration.
  check("legacy media URLs surviving into article bodies", `
    SELECT slug FROM article
     WHERE body_md LIKE '%/wp-content/uploads/%' OR body_md LIKE '%i0.wp.com%'`);
}

if (process.argv.includes("--assets")) {
  const targets = [
    ...db.prepare("SELECT url FROM image").all().map((r) => ({ url: r.url, kind: "image" })),
    ...db.prepare("SELECT DISTINCT url FROM product_download").all().map((r) => ({ url: r.url, kind: "pdf" })),
    ...db.prepare("SELECT url FROM visualiser_shot").all().map((r) => ({ url: r.url, kind: "render" })),
  ];
  console.log(`\nchecking ${targets.length} assets over the network...`);
  const broken = [];
  let i = 0;
  const worker = async () => {
    while (i < targets.length) {
      const t = targets[i++];
      try {
        const res = await fetch(t.url, { method: "HEAD", headers: { "User-Agent": "vatti-db-check" } });
        if (res.status !== 200) broken.push(`${res.status} ${t.kind} ${t.url}`);
      } catch {
        broken.push(`ERR ${t.kind} ${t.url}`);
      }
    }
  };
  await Promise.all(Array.from({ length: 12 }, worker));
  if (broken.length) {
    failures.push({ name: "broken assets", rows: broken });
    console.log(`FAIL  broken assets (${broken.length})`);
    broken.forEach((b) => console.log(`        ${b}`));
  } else {
    console.log("ok    all assets resolve 200");
  }
}

db.close();
console.log(failures.length ? `\n${failures.length} check(s) failed` : "\nall checks passed");
process.exit(failures.length ? 1 : 0);
