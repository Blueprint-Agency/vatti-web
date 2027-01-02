# CLAUDE.md — Vatti Malaysia

Rebuild of `vattimalaysia.com` (WordPress + Elementor) as a statically-generated Next.js site
backed by SQLite. **Existing URLs must not change.**

## The one rule

Every URL in `data/sql/redirects.sql` and every path in the legacy sitemap must resolve 200 or
301 — never 404. The site earns ~10.8k organic clicks per 90 days and several PDFs rank on their
own. Before you touch routing, read `docs/REBUILD-PLAN.md` § URL Contract.

Legacy URLs have **trailing slashes**. `trailingSlash: true` is set in `next.config.ts`. Do not
remove it.

## Stack

- Next.js (App Router), TypeScript, Tailwind
- SQLite via **`node:sqlite`** (stdlib), queried **at build time only**. Not `better-sqlite3` —
  it needs a native build, has no prebuild for current Node, and the stdlib module covers every
  read we make. Requires Node ≥23.4 (`engines` enforces it); set the same on Vercel.
  Caveat: Node's bundled SQLite has **no FTS5**. Site search must be a client-side index generated
  at build, which is what a static site needs anyway.
- Every page is statically generated. **Do not set `output: 'export'`** — it disables route
  handlers, and the two form endpoints need them. Plain Next.js on Vercel already emits static HTML
  for every page here.
- Deployed on Vercel. **All** media on Cloudflare R2 behind a CDN — see § Images.

One serverless route handler exists: `/api/ewarranty`, which emails the registration via Resend
(plain `fetch`, no SDK) and **never writes to SQLite** — the filesystem is read-only at runtime, so
the email is the record. `/api/enquiry` was planned and is not built: every other conversion path
ends in WhatsApp by the owner's decision. See `src/lib/site.ts`.

The eWarranty form is therefore the only form on the site. Its two big selects are data, not code:
`warranty_dealer` (55 authorised dealers) and `warranty_model` (45 codes under 8 appliance types).
Every published product needs a model option there (`db:check` fails otherwise); retired ones stay.
Appointing a dealer is a SQL edit in `data/sql/warranty.sql`. That list is deliberately **not** the
same table as `store` (55 dealers against 79 branch pages). Do not "unify" them.

**One option per dealer, not per branch** (client decision, 2026-11-04). FILKEN, not Filken
Puchong. Never add a branch name to an option and never split one by location; the branch options
were merged on that date, 88 to 55, and the header of `warranty.sql` lists what went where.

**Every store page must have an eWarranty option.** `db:check` fails otherwise ("store pages
missing from the eWarranty dealer list"). A store page matches the option its name starts with
(case, punctuation and "Sdn Bhd" ignored), so:
- **a new branch of a listed dealer** needs no warranty edit; it already points at the dealer's
  option. If its page name does not start with that option (TANRADIO (JOHOR JAYA) against
  TANRADIO.COM ELECTRICAL SDN BHD), pair its slug in `WARRANTY_ALIAS` in `scripts/db-check.mjs`;
- **a new dealer** gets one option in `data/sql/warranty.sql`, without a branch name, in the same
  commit as its store page.

The reverse is not required: a warranty dealer with no store page stays on the form for past buyers.

`RESEND_API_KEY`, `EWARRANTY_TO` and `EWARRANTY_FROM` configure delivery — see README § Environment.
Without the key the endpoint returns 503 and the form tells the visitor, rather than swallowing a
registration.

## Data flow

```
data/sql/*.sql   ← source of truth, committed, reviewable in PRs
      ↓  pnpm db:build
.data/vatti.db   ← build artifact, gitignored
      ↓  src/lib/db.ts (node:sqlite, read-only)
generateStaticParams / page components
      ↓  next build
static HTML
```

Content changes are SQL edits. Never edit `.data/vatti.db` directly — it is regenerated on every
build and your change will vanish.

`db:build` is called **explicitly** at the front of the `build` script, not via a `prebuild` hook.
pnpm does not reliably run pre/post lifecycle scripts in CI (`enable-pre-post-scripts`), and a
missing `.data/vatti.db` fails the build on Vercel while working fine locally. Do not "tidy" this
back into a `prebuild` entry.

Node is pinned to `24.x` in `engines`. `node:sqlite` is only unflagged from Node 23.4, and Vercel
must be set to the same major.

If a build fails with `EPERM` or `Device or resource busy` on `.data/vatti.db`, a dev/prod server is
still running and holding the file — stop it first.

## Commands

```bash
pnpm db:build     # data/sql/*.sql -> .data/vatti.db (idempotent, drops and recreates)
pnpm db:check     # FK + orphan + duplicate-slug + redirect-loop assertions; run before commit
pnpm dev
pnpm build
pnpm urls:check <base-url>   # the launch gate — see below
pnpm i18n:check <base-url>   # the language gate — see § Languages
```

`urls:check` replays every URL in `research/url-inventory.json` against a running site and fails
if any of them does not end at a 200. Run it against a real server, not the source tree:

```bash
pnpm build && pnpm start -p 3900     # or a preview deployment URL
pnpm urls:check http://localhost:3900
pnpm i18n:check http://localhost:3900
```

There is no `links:check`. An earlier draft of this file and of `docs/REBUILD-PLAN.md` promised
one that "crawls the built output"; it was never written, and `urls:check` is the stronger test —
it checks the URLs the *old* site actually served, which is the thing the contract is about.
Internal links are covered separately: `db:check` asserts that no hand-authored markdown links to
a path that does not build.

## Languages

The site has three editions: English, Malay and Simplified Chinese. The plan and its rollout
are in `docs/i18n.md`.

- **URLs.**
  - English keeps the bare URLs; the URL contract is untouched.
  - Malay lives under `/ms/`, with **Malay slugs** for categories, articles and blog sections
    (`/ms/panduan-membeli/hood-dapur/`).
  - Chinese lives under `/zh/` and keeps the English slugs, because Chinese slugs
    percent-encode into unreadable links when shared.
  - Products, stores and static pages keep their English slug in every edition.
  - Folder names never translate (`/ms/category/…`).
- **Routing.**
  - Three root layouts: `src/app/(en)/`, `(ms)/ms/`, `(zh)/zh/`. They exist because
    `<html lang>` lives in the root layout and a root layout cannot see the URL. They share
    `RootDocument`.
  - The static `ms`/`zh` segment outranks the English `[slug]`. A dynamic `[locale]` cannot
    work here: Next refuses two dynamic names at one level, even across route groups.
  - Route files are thin wrappers. The pages are in `src/views/` and take a `locale`.
  - An unmatched URL gets `src/app/global-not-found.tsx`, which needs
    `experimental.globalNotFound`.
- **Words.**
  - Chrome strings live in `src/i18n/{en,ms,zh}.ts`. The other two files are typed against
    `en.ts`, so a missing key fails `tsc`.
  - English values are the original strings verbatim: moving a string into the dictionary
    must not change an English page.
  - Content lives in `data/sql` with a `lang` column (`en-MY`, `ms-MY`, `zh-MY`).
- **Articles.**
  - `article.path` is language-free; the prefix comes from `lang`.
  - Slugs and paths are unique **per language**.
  - `translation_key` groups the editions of one piece, for hreflang and the switcher.
  - Blog section names and Malay segments are in `section_i18n`, and only there.
  - **Every `UPDATE article ... WHERE path/slug = ...` must add `AND lang = 'en-MY'`** (or
    the edition it means). A Chinese article shares its English path, so an unscoped update
    rewrites both. It happened once: a September refresh overwrote the Chinese ducted guide.
    `db-check` fails when a translation carries its English edition's title or body.
  - Files that insert translations sort after the files that create what they reference
    (`translation-*.sql`, not `i18n-*.sql`, for anything touching products).
- **Links.**
  - Menu links go through `src/lib/routes.ts`: the edition's own page if it exists, else
    English. A translated menu never links to a 404 mid-rollout.
  - When you add a hand-written page in an edition, add the edition to the list there in the
    same change.
- **hreflang.**
  - Built only from editions that exist (`src/lib/alternates.ts`), so a page never declares
    a translation that 404s. The page head and the sitemap use the same function.
  - `pnpm i18n:check` asserts that every sitemap URL is 200, that `<html lang>` matches the
    edition, and that hreflang is reciprocal. It gates a push alongside `urls:check`.
- **Translation is keyword-led, not literal.** Each translated page targets the term people
  actually search in that language (Ubersuggest, Malaysia, `ms`/`zh`); where nothing
  measures, it uses the term ranking competitors use. Record the choice in the keyword map
  before writing.
- **Not translated, on purpose.**
  - Google reviews (customer quotes).
  - Dealer, partner and warranty-dealer names, and addresses.
  - Model codes and series names.
  - `product_image.caption_md`, which renders nowhere.

## Writing a scheduled piece

Two checks bracket every piece in `docs/content-schedule-2026-q4.md`, new or improved.

**Before writing, read the results page, once per edition.** Search the edition's own term
from the keyword map: Google set to Malaysia, or Ubersuggest's SERP analysis (Malaysia). Open
the top three to five results and note:

- **Format**: a buying guide, a category page, a recipe carousel, a how-to, a video. Match it.
- **AI Overview, featured snippet, People Also Ask**: whether each appears, and what the AI
  Overview already says. A page that only repeats it earns no click. The People Also Ask
  questions are the FAQ's first candidates.
- **What every result covers**, which the reader expects, and **what is stale or missing**.
- **What only VATTI can add**: the model's own specs and dimension drawings, the fit checker,
  the steam and air fry modes, dealers near the reader.

Put the notes, five bullets per edition, in the commit message body (there are no PRs here).

**Before committing, a fresh session reviews the built page.** The session that wrote it
remembers what it meant to write, not what rendered. Give a subagent only the schedule row,
the results-page notes and the page on a running build (`pnpm build && pnpm start -p 3900`, or
a preview deployment). Not the drafting conversation. It reads every edition and checks:

1. The question is answered in the first paragraph.
2. No other brand is named, and there are no prices, running costs or installation copy.
3. Every figure is one VATTI publishes for that model, never borrowed from another model.
4. Every model mentioned links to its product page, and the piece links up to its pillar.
5. It covers what the results-page notes say every result covers, and has the thing only
   VATTI can add.
6. Each edition targets its own keyword-map term, and has the same blocks as the English:
   every table, FAQ, image and product link. A dropped block raises no error and only shows
   on the page.

It returns defects, each naming the section, what is wrong and the fix ("FAQ 2: the 90 cm
width is the V929's, not this hood's. Use its own drawing or cut it"), not "make it more
engaging". Fix only those sections, review them again, **two rounds at most**, and list
anything still open in the commit message under **Open** for the owner.

## Conventions

- **Queries live in `src/lib/queries/`**, one file per entity, each exporting plain functions that
  return typed rows. Components never open the database themselves.
- **A product has one main category and may be listed in others.** `product.category_id` is its
  home: breadcrumb, canonical, schema and "back to" read only that. A row in
  `product_extra_category` adds it to another category page's list and changes nothing else. A category made only of such rows
  gets no home or About card, so give it a menu or in-page link when it is published.
- **`product_category.is_published = 0` is a draft category**: 404 in every edition, and out of the
  sitemap, menus, lists and hreflang. Read categories through `src/lib/queries/category.ts`, which
  applies the filter; a raw `FROM product_category` elsewhere must add it.
- **Slugs are the join key**, not integer ids. The scraped WordPress ids are kept in
  `wp_id` columns for provenance only — never reference them in application code.
- Specs are an **ordered list of bullets with a nullable key**, not columns. The source site has no
  spec table; only 41 of 332 bullets parse as `Key: Value`. Do not "improve" this into a wide table —
  it would be ~90% NULL. See `product_specs`.
- **Product page content is four hand-authored tables**, all keyed on slug, all in
  `data/sql/product-*.sql`: `product_feature` (the story), `product_dimension` (the drawing as
  text), `product_faq` (per-model questions, answers may carry internal markdown links, which
  `db:check` verifies) and the metadata columns on `product_video`. The template renders whichever
  of them a product has. **All 39 published products are done.** Nothing is left on the caption
  stack; `product_image.caption_md` is now a transcription record rather than a rendering source.
  Every published product has its own figures, from the 2026 catalogue's drawings (pp. 20 to 22) or its
  manual. Check both, as page images, before writing that VATTI publishes none, and never borrow another
  model's numbers. The retired O7549 states only what its panels state. One retired hood, V936, has no published
  dimension drawing and therefore no `product_dimension` rows: the table and the fit checker stay
  off that page rather than being filled with a guess.
- **Cutting the picture out of a composite is a manifest, not a script.** Boxes live in
  `data/crops/<model>.json` as fractions of the source; `node scripts/feature-crop.mjs [model]`
  writes them into `old-media/` and `node scripts/media-upload.mjs` pushes them. Sources are cached
  under `.cache/crop-src/`, so re-cutting after nudging a box is free. Verify a batch by building a
  contact sheet of the OUTPUT and looking at it — a crop that still clips a letter is the one defect
  this whole exercise exists to remove.
- **Images live on R2, never in `public/`.** See § Images — it is a hard rule, not a default.
- Category pages exist in two parallel URL families (`/kitchen-hood/` and
  `/kitchen-hood-in-malaysia/`). Both stay live. The `-in-malaysia` page is canonical — it carries
  the traffic. See § Duplicate categories in the plan.

## Images

**Every image belongs on R2. `public/` is not for content images.** That covers product hero
shots, every image on a product page, category and article imagery, store photos, and PDFs. Do
not put a picture in `public/` because it is quicker — quicker is the whole reason the rule
exists.

Why: R2 is already the media host the URL contract points at. The `/wp-content/uploads/` prefix
301s there, 1,228 legacy objects live there, and several PDFs rank on their own. A second home
for media means two places to look, two cache stories, and image bytes in git.

The route in:

```bash
# 1. stage the file at the bucket key it should be served under
cp shot.webp old-media/2026/08/v929-detail-01.webp
# 2. upload — idempotent, skips anything already there at the same size
pnpm media:upload
# 3. reference https://<CDN_HOST>/2026/08/v929-detail-01.webp
```

`old-media/` is gitignored, and a file's path inside it **is** its bucket key. `next.config.ts`
already allows the CDN host in `images.remotePatterns`, so `next/image` needs nothing new.

- **Product and page images are data, not code.** Their URLs belong in `data/sql/*.sql` and are
  read from the DB. Never hardcode a product image path in a component.
- Legacy `i0.wp.com` (Jetpack) and `/wp-content/uploads/` URLs must not survive into the DB.
  `pnpm db:check` asserts this.
- Give a changed picture a **new key**. R2 is served with a long max-age and the image optimizer
  caches by path, so replacing the bytes under an existing key serves the old picture to everyone
  who has already seen the page.
- **The public host is code; only the credentials are secrets.** `scripts/cdn.mjs` states it once
  and **every other file reads it from there** — `next.config.ts` and the scripts import it
  directly; app code goes through `src/lib/cdn.ts`, which re-exports it and adds `cdn(key)`.
  `grep -rl "r2\.dev" data src scripts` must return nothing. If it ever returns a file, a host has
  been written down a second time and the next swap will miss it.
  **The cutover is done** (2026-09-11): the host is `cdn.vattimalaysia.com`, the bucket's custom
  domain, and the rate-limited `r2.dev` URL is out of the project entirely. Every URL in `data/sql`
  was rewritten from that one line — the three importers regenerate theirs, and the hand-authored
  files took a literal host swap. If the host ever changes again, that is the same job: edit
  `scripts/cdn.mjs`, re-run the importers, swap the literal in the hand-authored SQL.
- **Never write the CDN host into a component.** Page and product imagery is data: its URLs live in
  `data/sql` and are read from the DB. The few URLs that are genuinely code — the catalogue PDF and
  header wordmark in `src/lib/site.ts`, a manual in `src/lib/manuals.ts`, the one decorative
  backdrop in `src/app/page.tsx` — call `cdn("2026/08/some-key.webp")` and name only the bucket key.

**Uploads work.** `pnpm media:upload` needs `R2_ACCOUNT_ID`, `R2_ACCESS_KEY_ID`,
`R2_SECRET_ACCESS_KEY` and `R2_BUCKET_NAME` — copy `.env.example` to `.env.local` and fill it in
(the S3 endpoint is derived from the account id, and `process.env` wins over the file so CI can
pass the same names as secrets). If step 2 fails on a missing variable, the keys are in the
Cloudflare dashboard under R2 → Manage API tokens.

Upload **before** you push anything that references a new key. The build embeds the CDN URL in
static HTML, so a deploy that lands ahead of its objects serves a page with a hole in it, and the
optimizer caches the 404.

**`public/` holds no images, and it stays that way.** The 39 files that predated this rule are migrated
(2026-09). The 29 partner marks became `partner` rows; the home page's nine — the hero kitchen,
the V929 panel, three award marks and four showcase renders — went to `2026/09/` behind `cdn()`;
`google-mark.svg` was inlined as markup in `ReviewWall.tsx`, since a 1KB brand glyph is cheaper as
a path element than as a request.

The one file in `public/` is `google7ca2ed86e296bbc8.html`, the Search Console ownership token
(2026-10-07). It must be served at the site root, byte for byte, which is what `public/` is for.
Do not delete it: Search Console re-checks it, and the property loses verification without it.

So there is no longer a "quicker" precedent to point at. A new content image goes to R2, and its
URL goes in `data/sql` unless the picture genuinely belongs to a hand-authored template, in which
case it is a `cdn("...")` constant beside the markup that uses it.

`signature-v929-scene.webp` was the last shared literal and is done: it is on R2 under
`2026/08/kitchen-hood-signature-scene.webp` and its URL now lives in
`product_category.signature_image_url`, which is where a page picture belongs. That is the third
category image to leave `CategoryView.tsx` for a column, after the hero backdrops and the hero
product shot. There is no image record left in that file.

## Gotchas inherited from the source site

- `vatti-built-in-air-fryer-oven-07559` — the slug uses digit `0`, not letter `O`. It is wrong, and
  it is the live URL. Keep it; the letter-`O` spelling is a 301 source pointing at it. Only the
  address and file names keep the zero: everything a visitor reads says O7559 (2027-01-02). It was
  retired in `retired-products-2026-08.sql` for a month and restored on 2026-09-15 with the V937,
  the two ceramic hobs and the DWBB7, when the 2026 catalogue turned out to still carry all five;
  the file's header records which seven stay retired.
- V917 Carbon Grey and V917 White are the same product with byte-identical specs. Modelled as one
  product with two colourways via `variant_group`, but **both legacy URLs must still resolve**.
- 10 posts under `/tips-tricks/` are categorised as Buying Guide in WordPress. The URL wins; the
  category is corrected in the DB.
- `tips-tricks/clean-baking-sheets-2` is a true duplicate of `clean-baking-sheets` → 301.
- Product feature content is **baked into images** on the source site (5–20 full-width JPEGs per
  product, text rendered as pixels). `product_image.caption_md` transcribes that text verbatim for
  the products still on the old stack; `product_feature` replaces it, holding the copy as real text
  beside a crop of the same picture with the words cut off. A product with rows in
  `data/sql/product-features.sql` renders those blocks instead of the JPEG stack — see
  `ProductFeatures.tsx`. **V993 is the first one done**; the other 33 are still on captions.
  Cropping is a prep step, not a build step: cut the picture out of the composite, save it under a
  new key in `old-media/`, upload, and record the crop box in a comment on the row. It is the single
  biggest quality win available.

## Style

Match the surrounding code. No new dependency for something a few lines of SQL or stdlib can do.
Prefer deleting a template over adding a config flag to it.

<!-- BEGIN:seo-playbook -->
## SEO, AEO and GEO rules

Before writing, refreshing or restructuring a page, or adding a page type, read
`docs/seo-playbook.md` (the agency playbook, v1.0.0) and `docs/seo-playbook.local.md` (this client's
facts, overrides and open gaps). Precedence: the law and the client's written instructions, then
the local file and this repo's own rule docs, then the playbook. `docs/seo-playbook.md` is installed
from seo-client-tracker (`npm run playbook:install`) and replaced on every install: change it
there, not here.
<!-- END:seo-playbook -->
