-- Vatti Malaysia — schema. Compiled to .data/vatti.db by scripts/db-build.mjs.
-- Read at BUILD TIME ONLY. There is no database at runtime.
--
-- ponytail: no FTS5. Node's bundled SQLite ships without the extension, and a
-- static site has no runtime DB to query anyway — site search must be a
-- client-side index generated at build. Add that when search is actually built.

PRAGMA foreign_keys = ON;

-- One row per asset. Doubles as the R2 migration manifest: legacy_url is the
-- WordPress path we must keep 301-ing, url is where it lives now.
CREATE TABLE image (
  id         INTEGER PRIMARY KEY,
  url        TEXT NOT NULL,
  legacy_url TEXT UNIQUE,
  alt        TEXT,
  width      INTEGER,
  height     INTEGER
);

-- The 5 live category pages. Note oven + combi-steam oven + microwave all sit
-- under combi-and-steam-oven-in-malaysia, so kind is NOT unique here — it lives
-- on product instead.
CREATE TABLE product_category (
  id               INTEGER PRIMARY KEY,
  slug             TEXT NOT NULL UNIQUE,   -- 'kitchen-hood-in-malaysia'
  name             TEXT NOT NULL,          -- 'Kitchen Hood'
  h1               TEXT,
  seo_title        TEXT,
  meta_description TEXT,
  intro_md         TEXT,
  sort_order       INTEGER NOT NULL DEFAULT 0,
  -- 0 is a draft: no page in any edition, and out of the sitemap, menus, lists,
  -- hreflang. A query that lists categories must filter on it; src/lib/queries/
  -- category.ts does. One switch for all editions.
  is_published     INTEGER NOT NULL DEFAULT 1 CHECK (is_published IN (0,1)),
  -- Optional block under the summary band: headings, paragraphs and a table, in
  -- the markdown `Markdown` renders. For a category whose comparison is text
  -- (type, cut-out) rather than facets. NULL renders nothing.
  overview_md      TEXT,
  -- The model the category leads with. Editorial: there is no sales data, and
  -- "first by sort_order" picks the oldest hood, not the one worth showing.
  -- Set in category-content.sql, which runs after products.sql — the FK is
  -- resolved at UPDATE time, not at CREATE TABLE time.
  signature_product_id INTEGER REFERENCES product(id),
  -- Decorative backdrops: one behind the hero, one behind the "tell us about
  -- your kitchen" band. Plain URLs rather than FKs into `image`: nothing reads
  -- their alt (they are backgrounds, so they ship alt=""), nothing reads their
  -- intrinsic size, and every id in `image` is handed out by the generated
  -- products.sql — a hand-authored row in there would be squatting on a number
  -- the next scrape wants back. NULL means that band renders flat, which is
  -- what four of the five categories do.
  --
  -- Two columns rather than one category_image(slot, url): the same call the
  -- category content blocks made a few tables down. Two slots is not a
  -- taxonomy, and a slot column buys nothing but a join.
  hero_image_url   TEXT,
  finder_image_url TEXT,
  -- The product shot beside the hero headline. Not decorative — it is the
  -- picture the page is about, so it carries real alt text. Lived in a
  -- CATEGORY_SCENE record inside CategoryView until it moved here; the record
  -- held exactly one entry and a hardcoded public/ path, which the images rule
  -- in CLAUDE.md does not allow for anything new.
  hero_product_image_url TEXT,
  hero_product_image_alt TEXT,
  -- Where the contained shot sits in the hero column, as a CSS
  -- object-position. NULL centres it, which is both the CSS default and what
  -- a wide appliance wants — it floats in the middle of the banner. The hood
  -- is the exception and says so: its cut-out is tall and is pinned to the top
  -- so the canopy meets the header instead of drifting down beside the copy.
  hero_product_image_focus TEXT,
  -- The photograph the signature band is built on: the category's lead model
  -- installed and working. Same move as the two columns above, out of a
  -- SIGNATURE_SCENE record in CategoryView that held one entry and a public/
  -- path. NULL falls back to SignaturePlate, the studio cut-out on a white
  -- well, which is what three of the five categories still get.
  --
  -- Not decorative: it is the model the section is selling, so it carries real
  -- alt text like hero_product_image_url does.
  --
  -- _focus is the CSS object-position the crop is anchored on ('38% 38%').
  -- It has to travel with the picture rather than sit in the component: the
  -- band is a full-height frame and cover-crops hard on a phone, so the point
  -- that must survive is the appliance, and that is somewhere different in
  -- every photograph. NULL centres it.
  signature_image_url   TEXT,
  signature_image_alt   TEXT,
  signature_image_focus TEXT
);

CREATE TABLE product (
  id               INTEGER PRIMARY KEY,
  slug             TEXT NOT NULL UNIQUE,
  category_id      INTEGER NOT NULL REFERENCES product_category(id),
  kind             TEXT NOT NULL CHECK (kind IN (
                     'range hood','hob','oven','combi-steam oven',
                     'microwave','dishwasher','water purifier')),
  model_code       TEXT NOT NULL,
  secondary_model  TEXT,
  name             TEXT NOT NULL,
  series           TEXT,
  colour_variant   TEXT,
  variant_group    TEXT,
  intro_md         TEXT,
  seo_title        TEXT,
  meta_description TEXT,
  -- The "Best for" row of the comparison table: who this model is the right
  -- answer for, in four or five words. Editorial and unavoidably so — it is a
  -- judgement across four measurements at once, which is exactly the judgement
  -- a buyer is trying to make and cannot make from the numbers alone. Written
  -- in category-content.sql, because products.sql is generated.
  best_for         TEXT,
  -- One line under "The space it goes in" on the product page, inline markdown.
  -- For a model whose published sizes have disagreed, so a buyer checks before
  -- building (the O7559 and M626, owner's decision 2027-01-01).
  space_note_md    TEXT,
  hero_image_id    INTEGER REFERENCES image(id),
  is_published     INTEGER NOT NULL DEFAULT 1,
  sort_order       INTEGER NOT NULL DEFAULT 0
);
CREATE INDEX product_category_idx ON product(category_id, sort_order);
CREATE INDEX product_variant_idx  ON product(variant_group);

-- A product listed in a second category. product.category_id stays its home:
-- breadcrumb, canonical, schema, the "back to" link and the comparison on its
-- own page all read that and never this. A row here only adds the product to
-- another category page's list. A category made only of such rows is a second
-- view of a range, so it gets no card on the home or About page.
CREATE TABLE product_extra_category (
  product_id  INTEGER NOT NULL REFERENCES product(id) ON DELETE CASCADE,
  category_id INTEGER NOT NULL REFERENCES product_category(id) ON DELETE CASCADE,
  PRIMARY KEY (product_id, category_id)
);
CREATE INDEX product_extra_category_idx ON product_extra_category(category_id);

-- The readout strip. One row per measured value, extracted from spec text at
-- import — 72% of the numbers live in UNKEYED bullets ("Low noise level 53db"),
-- so this cannot be read straight off a key/value column.
CREATE TABLE product_facet (
  product_id      INTEGER NOT NULL REFERENCES product(id) ON DELETE CASCADE,
  facet           TEXT NOT NULL,  -- airflow | pressure | noise | filtration | power | capacity | flow
  value           REAL NOT NULL,
  unit            TEXT NOT NULL,  -- m³/h | Pa | dB | % | kW | L | L/min
  label           TEXT NOT NULL,  -- 'Airflow'
  position        INTEGER NOT NULL,
  -- product_spec.position this was extracted from. The spec list hides these
  -- rows so the readout strip does not repeat itself two sections later.
  source_position INTEGER NOT NULL,
  PRIMARY KEY (product_id, facet)
);

-- Ordered bullets with a NULLABLE key. The source site has no spec table; only
-- 41 of 332 bullets parse as "Key: Value". Do not widen this into columns.
CREATE TABLE product_spec (
  id         INTEGER PRIMARY KEY,
  product_id INTEGER NOT NULL REFERENCES product(id) ON DELETE CASCADE,
  position   INTEGER NOT NULL,
  spec_key   TEXT,
  spec_value TEXT,
  raw_text   TEXT NOT NULL,
  UNIQUE (product_id, position)
);

CREATE TABLE product_image (
  product_id INTEGER NOT NULL REFERENCES product(id) ON DELETE CASCADE,
  image_id   INTEGER NOT NULL REFERENCES image(id),
  position   INTEGER NOT NULL,
  role       TEXT NOT NULL DEFAULT 'feature'
             CHECK (role IN ('hero','gallery','feature','dimension','lifestyle')),
  caption_md TEXT,   -- transcription of text baked into the source JPEG (Phase 6)
  PRIMARY KEY (product_id, position)
);

-- The colours ONE page offers, as a swatch row.
--
-- The second way to say "this model comes in more than one finish", and
-- deliberately not a replacement for the first. `product.variant_group` gives a
-- colourway its own product row and its own URL, which V917 needs (two legacy
-- URLs, both of which must keep resolving) and DWID3 shipped with. This table
-- is for the other case: one page, several finishes, no second URL.
--
-- Which to reach for is a traffic question, not a modelling one. A colourway
-- earns a URL when it already has one, or when its page would say something the
-- parent's does not. V997's three finishes and C836G's two say exactly what the
-- parent says, so splitting them would put near-identical specs, features and
-- FAQ on three URLs and divide the search traffic /vatti-range-hood-v997/
-- already earns. Swatches keep it whole.
--
-- image_id is the front shot of that finish, which is what the swatch shows and
-- what the gallery scrolls to. It is an image the product already carries.
CREATE TABLE product_colourway (
  product_id INTEGER NOT NULL REFERENCES product(id) ON DELETE CASCADE,
  position   INTEGER NOT NULL,
  name       TEXT NOT NULL,
  image_id   INTEGER NOT NULL REFERENCES image(id),
  PRIMARY KEY (product_id, position),
  UNIQUE (product_id, name)
);

-- The feature story as text rather than pixels.
--
-- The source site tells it in 5-20 full-width JPEGs per product with the copy
-- set INSIDE the picture. product_image.caption_md transcribes that copy, which
-- makes it readable, but the picture still carries the same words burnt in, so
-- the page says everything twice and the half a visitor could search, translate,
-- resize or have read aloud is the half that is not really there.
--
-- A feature row is the block those JPEGs were always trying to be: a heading, a
-- few lines of body, and the picture with the text cropped off. The crop is a
-- NEW R2 object under a new key. The original stays exactly where it is, because
-- /wp-content/uploads/ still 301s to it and the URL contract does not bend for a
-- redesign.
--
-- image_url/alt/width/height as plain columns rather than a FK into `image`:
-- the same call product_category.hero_image_url made. Every id in `image` is
-- handed out by the generated products.sql, so a hand-authored row there squats
-- on a number the next scrape wants back.
--
-- layout is a property of the PICTURE, not of the component, which is why it is
-- data. A wide in-kitchen shot wants the full column; a studio detail wants half
-- of it beside the words; the four panels cut out of one highlights composite
-- want to stay four panels. The component cannot know which it was handed.
CREATE TABLE product_feature (
  product_id INTEGER NOT NULL REFERENCES product(id) ON DELETE CASCADE,
  position   INTEGER NOT NULL,
  layout     TEXT NOT NULL DEFAULT 'split'
             CHECK (layout IN ('banner','split','card')),
  title      TEXT,
  body_md    TEXT,
  image_url  TEXT,
  image_alt  TEXT,
  image_w    INTEGER,
  image_h    INTEGER,
  PRIMARY KEY (product_id, position),
  -- A row with neither is a gap in the page nobody asked for.
  CHECK (title IS NOT NULL OR image_url IS NOT NULL)
);

-- The measured drawing, as text.
--
-- Every hood ships a dimension PDF and nothing else: 896mm, the 500-600mm
-- clearance over the hob, the 7 inch duct. A renovator asking whether it fits
-- the cabinet is asking the single most disqualifying question there is, and
-- today the answer is four megabytes behind a link, invisible to search and to
-- anything reading the page aloud.
--
-- `value` is TEXT, not a number with a unit column: half of these are ranges
-- ("500 to 600 mm"), one is a diameter, and none of them is ever arithmetic.
-- product_facet is the table for figures the site computes with; this one is
-- the drawing transcribed.
CREATE TABLE product_dimension (
  product_id INTEGER NOT NULL REFERENCES product(id) ON DELETE CASCADE,
  position   INTEGER NOT NULL,
  section    TEXT NOT NULL DEFAULT 'product'
             CHECK (section IN ('product','installation')),
  label      TEXT NOT NULL,
  value      TEXT NOT NULL,
  note       TEXT,
  -- The three columns below are the same figure again, in a form arithmetic can
  -- be done on. `value` stays the authority for what is PRINTED; these are what
  -- the fit checker adds to a visitor's counter height.
  --
  -- Only the rows the checker needs carry a metric. A row with none is display
  -- only, and a product with none gets no checker rather than a half-populated
  -- one — the component is not rendered unless every metric it reads is there.
  --
  -- 'duct_above_counter' is stated relative to the counter, not the floor, so
  -- the arithmetic holds for a kitchen that is not the drawing's 850mm.
  metric     TEXT CHECK (metric IN (
               'width','opening','clearance','duct_above_counter')),
  min_mm     INTEGER,
  max_mm     INTEGER,
  PRIMARY KEY (product_id, position),
  UNIQUE (product_id, metric)
);

-- Per-product questions. The category FAQ answers "which hood", this answers
-- "this hood", and the two must not be the same rows: a question about the
-- V993's duct size has no place on a page listing sixteen models.
--
-- Answers carry markdown links, and db-check.mjs asserts every internal one
-- resolves, the same guard the category copy gets.
CREATE TABLE product_faq (
  product_id INTEGER NOT NULL REFERENCES product(id) ON DELETE CASCADE,
  position   INTEGER NOT NULL,
  question   TEXT NOT NULL,
  answer_md  TEXT NOT NULL,
  PRIMARY KEY (product_id, position)
);

CREATE TABLE product_download (
  product_id INTEGER NOT NULL REFERENCES product(id) ON DELETE CASCADE,
  position   INTEGER NOT NULL,
  label      TEXT NOT NULL,
  url        TEXT NOT NULL,
  kind       TEXT NOT NULL DEFAULT 'other'
             CHECK (kind IN ('dimensions','manual','spec-sheet','other')),
  PRIMARY KEY (product_id, position)
);

-- The scrape gives the YouTube id and nothing else. The four columns after it
-- are hand-filled from the video's own page, and they exist so the embed is not
-- a hole in the text: an iframe says nothing to a crawler, to an answer engine
-- or to a reader who will not play it. They are also exactly what VideoObject
-- needs, which is why duration is stored in seconds and formatted at render.
--
-- A video can also be a file on R2 rather than a YouTube id: DWID3's clip
-- arrived as an MP4 from the brand with no channel to point at, and putting
-- it on the media host is the same route every other asset takes. Such a row
-- has src_url and poster_url and no video_id; width and height give the
-- player its aspect, since a phone-shot clip is portrait. Exactly one of the
-- two sources is set, and the page renders a <video> for one and an iframe
-- for the other. A YouTube Short sets width and height too, for the same
-- reason; a YouTube row without them is 16:9.
CREATE TABLE product_video (
  product_id       INTEGER NOT NULL REFERENCES product(id) ON DELETE CASCADE,
  position         INTEGER NOT NULL,
  video_id         TEXT,   -- YouTube id; NULL for a hosted file
  title            TEXT,
  summary          TEXT,
  published_on     TEXT,   -- ISO date
  duration_seconds INTEGER,
  src_url          TEXT,   -- MP4 on the CDN; NULL for YouTube
  poster_url       TEXT,
  width            INTEGER,
  height           INTEGER,
  PRIMARY KEY (product_id, position),
  CHECK ((video_id IS NOT NULL) <> (src_url IS NOT NULL)),
  CHECK (src_url IS NULL OR (poster_url IS NOT NULL AND width IS NOT NULL AND height IS NOT NULL))
);

CREATE TABLE product_related (
  product_id INTEGER NOT NULL REFERENCES product(id) ON DELETE CASCADE,
  related_id INTEGER NOT NULL REFERENCES product(id) ON DELETE CASCADE,
  position   INTEGER NOT NULL,
  PRIMARY KEY (product_id, related_id),
  CHECK (product_id <> related_id)   -- source has 5 self-references; rejected at import
);

-- The series a category is browsed by: 'Heavy-Duty Cooking Series', 'Small
-- Kitchen Series'. This is the WordPress `kitchen-hood-categor` taxonomy the
-- live category page filters on, and it is editorial — it groups models by the
-- job they are for, which is not derivable from any measurement. V960 and V937
-- are both High-Efficiency Air Capture and their airflow figures are 1,190
-- apart.
--
-- A join table rather than a column on `product`, because it is a taxonomy:
-- terms are named, ordered and shared, and WordPress permits a product in two
-- of them even though today every one carries exactly one.
CREATE TABLE product_collection (
  id          INTEGER PRIMARY KEY,
  category_id INTEGER NOT NULL REFERENCES product_category(id) ON DELETE CASCADE,
  slug        TEXT NOT NULL,          -- 'heavy-duty-cooking-series', from the live term
  name        TEXT NOT NULL,          -- 'Heavy-Duty Cooking Series'
  sort_order  INTEGER NOT NULL DEFAULT 0,
  UNIQUE (category_id, slug)
);

CREATE TABLE product_collection_member (
  collection_id INTEGER NOT NULL REFERENCES product_collection(id) ON DELETE CASCADE,
  product_id    INTEGER NOT NULL REFERENCES product(id) ON DELETE CASCADE,
  PRIMARY KEY (collection_id, product_id)
);
CREATE INDEX product_collection_member_idx ON product_collection_member(product_id);

-- ── category page content ──────────────────────────────────────────────────
-- The three hand-authored blocks the category template renders below the model
-- grid. Every one of them is optional: a category with no rows simply does not
-- render that section, which is how four of the five categories ship today.
--
-- Deliberately three narrow tables rather than one `category_block(kind, ...)`
-- bag. The blocks do not share a shape — a guide carries an optional measured
-- figure, a reason carries a claim, an FAQ carries a question — and a shared
-- table would be half NULL and would need a CHECK per kind to stay honest.

-- "How to choose one". Blocks WITH a figure render as readout tiles, blocks
-- without render as prose. Ducted vs ductless is two rows, not a special kind.
CREATE TABLE category_guide (
  category_id INTEGER NOT NULL REFERENCES product_category(id) ON DELETE CASCADE,
  position    INTEGER NOT NULL,
  heading     TEXT NOT NULL,
  body_md     TEXT NOT NULL,
  figure      TEXT,   -- TEXT, not REAL: '650-800' and 'up to 1,700' both exist
  figure_unit TEXT,
  -- en-MY rows are the originals; ms-MY and zh-MY rows are their editions.
  lang        TEXT NOT NULL DEFAULT 'en-MY' CHECK (lang IN ('en-MY','ms-MY','zh-MY')),
  PRIMARY KEY (category_id, lang, position)
);

-- "Why buy this category from VATTI". figure is the measured backing for the
-- claim where one exists in product_facet — never a number invented for copy.
--
-- `icon` names the SUBJECT, not a glyph: 'airflow', not 'wind'. The mapping to
-- an actual icon lives in the component, so swapping icon sets is a code
-- change and never a data migration. The CHECK is the contract between the two
-- — write a name the component does not know and the build fails here, loudly,
-- rather than rendering a reason with a hole where its icon should be.
CREATE TABLE category_reason (
  category_id INTEGER NOT NULL REFERENCES product_category(id) ON DELETE CASCADE,
  position    INTEGER NOT NULL,
  title       TEXT NOT NULL,
  body_md     TEXT NOT NULL,
  figure      TEXT,
  figure_unit TEXT,
  icon        TEXT CHECK (icon IN (
                'airflow','filtration','noise','motor','clean','controls',
                'power','safety','water','smart','heat')),
  -- en-MY rows are the originals; ms-MY and zh-MY rows are their editions.
  lang        TEXT NOT NULL DEFAULT 'en-MY' CHECK (lang IN ('en-MY','ms-MY','zh-MY')),
  PRIMARY KEY (category_id, lang, position)
);

-- Rendered as <details> and emitted as FAQPage JSON-LD. answer_md is inline
-- markdown only (links, bold) — no headings, no lists.
CREATE TABLE category_faq (
  category_id INTEGER NOT NULL REFERENCES product_category(id) ON DELETE CASCADE,
  position    INTEGER NOT NULL,
  question    TEXT NOT NULL,
  answer_md   TEXT NOT NULL,
  -- en-MY rows are the originals; ms-MY and zh-MY rows are their editions.
  lang        TEXT NOT NULL DEFAULT 'en-MY' CHECK (lang IN ('en-MY','ms-MY','zh-MY')),
  PRIMARY KEY (category_id, lang, position)
);

-- Google reviews, carried over verbatim from the Trustindex widget the live
-- site embeds. Site-wide, not per category: all of them are about the service,
-- which is the same service whichever appliance was bought.
--
-- rating and posted_at ARE in the widget markup, they are just not in the text
-- it renders: every card carries five filled star images and the wrapper
-- carries a `data-time` unix timestamp. Both are read out of that rather than
-- estimated. The aggregate count is a dated constant in src/lib/site.ts.
CREATE TABLE review (
  id        INTEGER PRIMARY KEY,
  position  INTEGER NOT NULL,
  author    TEXT NOT NULL,
  body      TEXT NOT NULL,
  rating    INTEGER NOT NULL CHECK (rating BETWEEN 1 AND 5),
  posted_at TEXT NOT NULL,          -- ISO date, from the widget's data-time
  source    TEXT NOT NULL DEFAULT 'Google'
);

-- ── editorial ──────────────────────────────────────────────────────────────
-- Only 3 categories exist and there are NO tags — the tag-like strings in the
-- scrape are Rank Math focus keywords (72 distinct, near 1:1 with posts). They
-- are not a taxonomy and are deliberately not imported.
CREATE TABLE blog_category (
  id         INTEGER PRIMARY KEY,
  slug       TEXT NOT NULL UNIQUE,   -- buying-guide | tips-tricks | recipe
  name       TEXT NOT NULL,          -- 'Tips & Tricks'
  sort_order INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE article (
  id                INTEGER PRIMARY KEY,
  -- Unique per language, not globally: a Chinese article keeps its English slug
  -- (CLAUDE.md § Languages), so the pair is the identity. See the UNIQUEs below.
  slug              TEXT NOT NULL,
  -- The canonical path, stored rather than derived. Several articles are also
  -- indexed at a ROOT path (/how-to-clean-white-spots-on-glass-stove-tops/ earns
  -- 976 clicks, the sectioned twin 398), so "one URL per article" is false on
  -- this site. This column is the one that resolves 200; every other variant is
  -- a row in `redirect`. No leading slash, no trailing slash.
  -- Language-free: the /ms/ or /zh/ prefix is added from `lang` when the URL
  -- is built. A Malay path carries the Malay section slug
  -- ('panduan-membeli/hood-dapur'); see section_i18n.
  path              TEXT NOT NULL,          -- 'tips-tricks/what-is-auto-clean'
  -- The URL prefix, and it is authoritative — see article_category for the 10
  -- posts WordPress files under a different category than their URL says.
  -- 'uncategorized' is one live legacy URL, not an editorial section.
  section           TEXT NOT NULL CHECK (section IN (
                      'buying-guide','tips-tricks','recipe','uncategorized')),
  title             TEXT NOT NULL,
  h1                TEXT,
  meta_description  TEXT,
  body_md           TEXT NOT NULL,
  word_count        INTEGER NOT NULL DEFAULT 0,
  reading_minutes   INTEGER,          -- source stores '5 minutes of reading'
  author            TEXT,             -- always 'Vatti Malaysia' or NULL; see below
  featured_image_id INTEGER REFERENCES image(id),
  published_at      TEXT NOT NULL,    -- ISO 8601 with +08:00 offset, as scraped
  modified_at       TEXT,             -- 3 of 106 have none
  -- 30 posts emit "@type":"Off" instead of BlogPosting — Rank Math schema was
  -- switched off in a bulk edit. Those same 30 are exactly the rows with a NULL
  -- author, because the author only ever existed inside that JSON-LD. Kept as a
  -- flag so Phase 5 can find them; the rebuild emits schema for all of them.
  schema_disabled   INTEGER NOT NULL DEFAULT 0,
  is_published      INTEGER NOT NULL DEFAULT 1,
  -- The edition this row belongs to: en-MY, ms-MY or zh-MY (src/i18n/config.ts
  -- TAG). Decides the URL prefix, <html lang>, hreflang and inLanguage.
  lang              TEXT NOT NULL DEFAULT 'en-MY' CHECK (lang IN ('en-MY','ms-MY','zh-MY')),
  -- Groups the editions of one piece, for hreflang and the language switcher.
  -- NULL on an article with no translation yet; the English path's leaf is the
  -- convention for the key ('hood-dapur' is the exception, born Malay).
  translation_key   TEXT,
  -- Overrides image.alt for this article's hero. The Malay guides reuse their
  -- English cousins' pictures, whose alt is English; the image row is shared,
  -- so the Malay alt lives here rather than on it. NULL means use image.alt.
  featured_image_alt TEXT,
  UNIQUE (lang, slug),
  UNIQUE (lang, path),
  -- One edition per language per piece.
  UNIQUE (translation_key, lang)
);
CREATE INDEX article_section_idx ON article(section, published_at DESC);

-- What a blog section is called, and its URL segment, in Malay and Chinese.
-- English needs no rows: its segment is the section id and its name is
-- blog_category.name. Chinese keeps the English segment (CLAUDE.md § Languages)
-- and only translates the name.
-- A category in Malay or Chinese. English stays on product_category; a row
-- here is what makes /ms/<slug>/ or /zh/<slug>/ exist. Malay slugs are
-- localised and keyword-led ('hood-dapur'); Chinese keeps the English slug.
-- Each field's keyword is recorded in keyword_map.
CREATE TABLE product_category_i18n (
  category_id         INTEGER NOT NULL REFERENCES product_category(id),
  lang                TEXT NOT NULL CHECK (lang IN ('ms-MY','zh-MY')),
  slug                TEXT NOT NULL,
  name                TEXT NOT NULL,   -- 'Hood Dapur': breadcrumb, headings, menus
  h1                  TEXT NOT NULL,
  seo_title           TEXT NOT NULL,
  meta_description    TEXT NOT NULL,
  intro_md            TEXT NOT NULL,
  overview_md         TEXT,            -- NULL renders nothing; English is not borrowed
  signature_image_alt TEXT,
  PRIMARY KEY (category_id, lang),
  UNIQUE (lang, slug)
);

-- A product's words in Malay or Chinese. Model codes, series names and every
-- figure stay on product and product_facet: they are the same in any language.
-- NULL fields fall back to English, which is how a product's category card can
-- be translated (name, best_for) before its page is (Phase 3).
CREATE TABLE product_i18n (
  product_id       INTEGER NOT NULL REFERENCES product(id),
  lang             TEXT NOT NULL CHECK (lang IN ('ms-MY','zh-MY')),
  name             TEXT NOT NULL,
  best_for         TEXT,
  intro_md         TEXT,
  seo_title        TEXT,
  meta_description TEXT,
  PRIMARY KEY (product_id, lang)
);

-- A spec bullet in Malay or Chinese, keyed on the English row's position so
-- product_facet.source_position keeps pointing at the same bullet.
CREATE TABLE product_spec_i18n (
  product_id INTEGER NOT NULL REFERENCES product(id),
  position   INTEGER NOT NULL,
  lang       TEXT NOT NULL CHECK (lang IN ('ms-MY','zh-MY')),
  raw_text   TEXT NOT NULL,
  PRIMARY KEY (product_id, position, lang)
);

-- Which search term each translated page targets, and why. The brief: target
-- the variant people actually search in that language; where nothing measures
-- (most Chinese terms in Malaysia), use the term ranking competitors use.
-- Every translated title, H1, meta description and Malay slug follows its row.
CREATE TABLE keyword_map (
  page      TEXT NOT NULL,   -- 'home' | 'category:<en slug>' | 'article:<translation_key>' | 'page:<en path segment>'
  lang      TEXT NOT NULL CHECK (lang IN ('ms-MY','zh-MY')),
  keyword   TEXT NOT NULL,
  secondary TEXT,            -- carried in the copy, not led with
  volume    INTEGER,         -- monthly; NULL when the tool returns no figure
  basis     TEXT NOT NULL CHECK (basis IN ('volume','competitor')),
  source    TEXT NOT NULL,   -- tool, location, language
  pulled_on TEXT NOT NULL,
  note      TEXT,
  PRIMARY KEY (page, lang)
);

CREATE TABLE section_i18n (
  section TEXT NOT NULL,   -- article.section
  lang    TEXT NOT NULL CHECK (lang IN ('ms-MY','zh-MY')),
  slug    TEXT NOT NULL,   -- URL segment: 'panduan-membeli'
  name    TEXT NOT NULL,   -- 'Panduan Membeli'
  PRIMARY KEY (section, lang),
  UNIQUE (lang, slug)
);

-- Many-to-many, because the URL section and the editorial category disagree on
-- 10 posts. is_primary always follows the URL — see CLAUDE.md, the URL wins.
CREATE TABLE article_category (
  article_id  INTEGER NOT NULL REFERENCES article(id) ON DELETE CASCADE,
  category_id INTEGER NOT NULL REFERENCES blog_category(id),
  is_primary  INTEGER NOT NULL DEFAULT 0,
  PRIMARY KEY (article_id, category_id)
);
CREATE UNIQUE INDEX article_primary_cat_idx
  ON article_category(article_id) WHERE is_primary = 1;

CREATE TABLE article_image (
  article_id INTEGER NOT NULL REFERENCES article(id) ON DELETE CASCADE,
  image_id   INTEGER NOT NULL REFERENCES image(id),
  position   INTEGER NOT NULL,
  PRIMARY KEY (article_id, position)
);

-- A navigation index, not a rendering source — body_md already carries every
-- link inline. This exists so cross-link modules (related products, related
-- reading) and the link audit can be built from SQL instead of by re-parsing
-- markdown. One row per link; where the source repeats an href under several
-- anchors, the first anchor wins.
CREATE TABLE article_link (
  article_id INTEGER NOT NULL REFERENCES article(id) ON DELETE CASCADE,
  position   INTEGER NOT NULL,
  kind       TEXT NOT NULL CHECK (kind IN (
               'product','product-category','article','wp-category',
               'home','other-page','external')),
  href       TEXT NOT NULL,
  target_slug TEXT,             -- internal targets only; NULL on external
  anchor     TEXT,
  PRIMARY KEY (article_id, position)
);
CREATE INDEX article_link_target_idx ON article_link(kind, target_slug);

-- 0..n per article. Only 16 of 26 recipe posts carry real Recipe JSON-LD; the
-- other 10 are '5-*' roundups holding several recipes each as prose, which is
-- why this hangs off article with a position instead of being 1:1.
CREATE TABLE recipe (
  id            INTEGER PRIMARY KEY,
  article_id    INTEGER NOT NULL REFERENCES article(id) ON DELETE CASCADE,
  position      INTEGER NOT NULL DEFAULT 1,
  name          TEXT NOT NULL,
  description   TEXT,
  prep_minutes  INTEGER,        -- PT30M parsed once, at import
  cook_minutes  INTEGER,
  total_minutes INTEGER,
  yield_qty     TEXT,           -- TEXT because '6-8' exists
  yield_label   TEXT,           -- '6-8 servings'
  cuisine       TEXT,           -- source is an array; joined, 0-2 values
  meal_category TEXT,
  calories      TEXT,           -- only nutrition field present; '200 - 300 kcal' exists
  -- The recipe card's '### Note' line. Not in the JSON-LD — it only ever existed
  -- in the card markup that the importer strips, so without this column it is
  -- lost. 15 of 16 have one; 14 are yield boilerplate and one (spicy-enoki)
  -- carries real method detail that appears nowhere else on the page.
  notes         TEXT,
  hero_image_id INTEGER REFERENCES image(id),
  -- The VATTI appliance the method is written for, as one line of inline
  -- markdown with links: '[VA05](/built-in-combi-oven-va05/) or [VA06](/…/)
  -- combi oven, high steam'. Shown on the card as "Suitable for" and, stripped of
  -- links, as the Recipe node's `tool`. NULL on the generic recipes that name
  -- no appliance; the card and the schema leave it out.
  appliance_md  TEXT,
  -- Comma-separated search terms for the Recipe node's `keywords`: the dish's
  -- other names (siakap stim, kek kukus) and the method. Not shown on the page.
  keywords      TEXT,
  UNIQUE (article_id, position)
);

CREATE TABLE recipe_ingredient (
  recipe_id INTEGER NOT NULL REFERENCES recipe(id) ON DELETE CASCADE,
  position  INTEGER NOT NULL,
  text      TEXT NOT NULL,      -- unparsed: 'All-purpose flour (210g)'
  PRIMARY KEY (recipe_id, position)
);

-- No heading column: the source's step `name` is byte-identical to `text` in all
-- 135 steps. No image column either: no step has one.
CREATE TABLE recipe_step (
  recipe_id INTEGER NOT NULL REFERENCES recipe(id) ON DELETE CASCADE,
  position  INTEGER NOT NULL,
  text      TEXT NOT NULL,
  PRIMARY KEY (recipe_id, position)
);

-- ── stores ─────────────────────────────────────────────────────────────────
-- The 75-dealer retail network. Live URLs are /store/<slug>/ and the slug comes
-- from the WP REST `store` CPT, NOT from research/stores.json — that scrape
-- records stale root-level permalinks (/adamas/) which 301 to the homepage
-- today, and its slugs agree with the real ones on only 14 of 75 rows.
-- Probing the stale paths looks like success because a 301 to nowhere is not a
-- 404. Verified live 8 Aug 2026:
--   /adamas/                                        301 -> homepage
--   /store/adamas/                                  404
--   /store/southern-region-adamas-trading-m-sdn-bhd/ 200
-- These 75 URLs are in no sitemap; they exist only via the REST API.
--
-- Because they live under /store/, stores do NOT share the root [slug] segment
-- with products and categories — they need their own route.
--
-- No is_warranty_dealer flag. The eWarranty dropdown has now been extracted,
-- but it lives in `warranty_dealer` below rather than as a column here — the
-- two lists do not line up row for row, and the reasoning is written down there.
CREATE TABLE store (
  id             INTEGER PRIMARY KEY,
  slug           TEXT NOT NULL UNIQUE,   -- authoritative, from WP REST
  path           TEXT NOT NULL UNIQUE,   -- 'store/<slug>' — the URL that resolves 200
  wp_id          INTEGER,                -- provenance only; never join on this
  name           TEXT NOT NULL,
  region         TEXT NOT NULL,          -- 'Klang Valley Malaysia'
  region_slug    TEXT NOT NULL CHECK (region_slug IN (
                   'klang-valley-malaysia','southern-region-malaysia',
                   'northern-region-malaysia','east-coast-malaysia','sabah-sarawak')),
  address        TEXT NOT NULL,
  phone          TEXT,
  directions_url TEXT,                   -- 74/75 have one
  image_id       INTEGER REFERENCES image(id),
  sort_order     INTEGER NOT NULL DEFAULT 0,
  -- Hand-set in store-locality-2026-11.sql. `locality` is the neighbourhood or
  -- town a shopper searches ('Kepong', 'Johor Jaya, Johor Bahru'); `state` the
  -- state; `postcode` the five digits from the address. They drive the page
  -- title, description, the "dealers nearby" list and the PostalAddress.
  locality       TEXT,
  state          TEXT,
  postcode       TEXT
);
CREATE INDEX store_region_idx ON store(region_slug, name);

-- ---------------------------------------------------------------------------
-- The retail partner wall on the homepage.
--
-- A third list of trade names, after `store` (77 shopfronts) and
-- `warranty_dealer` (81 dropdown entries). It does not line up with either, and
-- for the same reason they do not line up with each other: this one is whoever
-- the client put on the carousel, which is a marketing decision, not a record of
-- who sells the appliances. Do not join these three on name. See the note above
-- warranty_dealer.
--
-- It is a table and not a TypeScript array because appointing or dropping a
-- partner is a content change, and content changes on this site are SQL edits.
-- It was src/lib/partners.ts until 2026-09.
--
-- image_url/w/h as plain columns rather than a FK into `image`: the same call
-- product_category.hero_image_url and product_feature made. Every id in `image`
-- is handed out by the generated products.sql.
--
-- No alt column. A logo's alt text is the company's name and nothing else, and a
-- second copy of it is only somewhere for the two to disagree.
--
-- The intrinsic sizes are the file's own, and next/image needs them — these are
-- remote URLs, so there is no static import to measure. Every mark is dark
-- artwork on an opaque white plate, which is why the wall renders on white in
-- both themes.
--
-- sort_order is the order the live site's carousel ran in. It carries no
-- ranking, and alphabetising a wall of logos helps nobody — you cannot scan it
-- by first letter. The component deals the rows out alternately; how they are
-- split across the two rails is presentation and lives there.
CREATE TABLE partner (
  id         INTEGER PRIMARY KEY,
  name       TEXT NOT NULL UNIQUE,
  image_url  TEXT NOT NULL,
  image_w    INTEGER NOT NULL,
  image_h    INTEGER NOT NULL,
  sort_order INTEGER NOT NULL DEFAULT 0
);

-- ---------------------------------------------------------------------------
-- eWarranty registration.
--
-- The dropdowns behind /vatti-ewarranty/, extracted from the live WPForms
-- markup — see data/sql/warranty.sql for the reading and what was cleaned.
-- Deliberately NOT merged into `store`: 81 warranty dealers against 77 shop
-- records, and 15 of the 81 have no match in `store` even after case and
-- punctuation are normalised away. Some of those are the same business under a
-- shorter name (`URBANEZ SDN BHD` here, two branches there), some have no
-- shopfront page at all (`Vatti Flagship Store Atria Mall`, `ELLE ONNI
-- TRADING`), and telling the two apart is a judgement call about the client's
-- business, not a string comparison. A fuzzy join would silently drop dealers
-- off a warranty form, which is worse than carrying the list twice. The
-- unification in docs/REBUILD-PLAN.md § 6 needs the client to reconcile them
-- by hand first.
--
-- Nothing a visitor submits comes back here. The registration is emailed and
-- never persisted — SQLite is read-only at runtime; see § 9.4 of the plan.
CREATE TABLE warranty_dealer (
  id   INTEGER PRIMARY KEY,
  name TEXT NOT NULL UNIQUE
);

CREATE TABLE warranty_product_type (
  id         INTEGER PRIMARY KEY,
  name       TEXT NOT NULL UNIQUE,   -- 'Hood', 'One Tap Water Purifier'
  sort_order INTEGER NOT NULL DEFAULT 0
);

-- The model shown once a type is chosen. Not a FK to `product`: the form lists
-- V935 and M821G, which are no longer in the catalogue, and a warranty form
-- that cannot name a discontinued unit is useless to the person holding one.
CREATE TABLE warranty_model (
  id         INTEGER PRIMARY KEY,
  type_id    INTEGER NOT NULL REFERENCES warranty_product_type(id) ON DELETE CASCADE,
  code       TEXT NOT NULL,
  sort_order INTEGER NOT NULL DEFAULT 0,
  UNIQUE (type_id, code)
);

CREATE TABLE redirect (
  from_path TEXT PRIMARY KEY,
  to_path   TEXT NOT NULL,
  code      INTEGER NOT NULL DEFAULT 301
);

-- The kitchen visualiser (/kitchen-visualiser/): the same rendered kitchen with
-- only the appliance swapped, so a visitor can judge a model against cabinet
-- colour and layout before choosing it.
--
-- Three axes, all data. A new kitchen concept or camera angle is rows here and
-- in data/sql/visualiser-kitchens.sql; a new batch of renders is a re-run of
-- scripts/visualiser-import.mjs, which regenerates visualiser-shots.sql. No
-- component names a kitchen, an angle or a model.
--
-- Not every product has every kitchen at every angle (the Warm Beige kitchen
-- has no side view yet, the V931 has no side render). The page offers only the
-- combinations that exist, so a missing render is a disabled button, never a
-- hole in the picture.
CREATE TABLE visualiser_kitchen (
  slug     TEXT PRIMARY KEY,          -- 'modern-grey'; in the shareable ?k= link
  position INTEGER NOT NULL UNIQUE,
  -- The chip beside the name: lower and upper cabinet colour, sampled from the
  -- front render. Equal for a one-colour kitchen.
  swatch_lower TEXT NOT NULL,
  swatch_upper TEXT NOT NULL
);

-- An angle shows one kind of appliance: the front and side views are the hood
-- in the whole kitchen, the hob view looks down at the counter and shows no
-- hood. So an angle belongs to a category, the visualiser's model list is that
-- category's models, and db:check fails on a render filed under another
-- category's angle.
CREATE TABLE visualiser_angle (
  slug     TEXT PRIMARY KEY,          -- 'front', 'side', 'hob'; in the ?v= link
  position INTEGER NOT NULL UNIQUE,
  category TEXT NOT NULL REFERENCES product_category(slug)
);

-- Names per edition. A kitchen or angle missing a row in an edition fails
-- db:check rather than falling back to English inside a Malay page.
CREATE TABLE visualiser_label (
  kind TEXT NOT NULL CHECK (kind IN ('kitchen', 'angle')),
  slug TEXT NOT NULL,
  lang TEXT NOT NULL CHECK (lang IN ('en-MY', 'ms-MY', 'zh-MY')),
  name TEXT NOT NULL,
  PRIMARY KEY (kind, slug, lang)
);

-- One render. `finish` names a product_colourway row for models whose finishes
-- share one page (V997); it is NULL for models whose colours are separate
-- products (V917 Carbon Grey / Batik White, joined by variant_group), because
-- there the product slug already says which colour it is.
CREATE TABLE visualiser_shot (
  product_slug TEXT NOT NULL REFERENCES product(slug),
  finish       TEXT,
  kitchen      TEXT NOT NULL REFERENCES visualiser_kitchen(slug),
  angle        TEXT NOT NULL REFERENCES visualiser_angle(slug),
  url          TEXT NOT NULL UNIQUE,
  width        INTEGER NOT NULL,
  height       INTEGER NOT NULL
);
CREATE UNIQUE INDEX visualiser_shot_identity
  ON visualiser_shot (product_slug, coalesce(finish, ''), kitchen, angle);
