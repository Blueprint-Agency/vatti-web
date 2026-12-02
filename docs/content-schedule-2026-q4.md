# Content schedule: October to December 2026

Source: `vatti-malaysia-seo-opportunity-workbook_1.html`, compiled 21 August 2026 from Search
Console (90 days to 21 August, URL-prefix property `https://vattimalaysia.com/`) and Ubersuggest
(Malaysia, English and Malay), SERP-verified against FOTILE Malaysia as the one direct competitor.
The workbook is the evidence; this file is the plan lifted out of it with a status column so
progress lives beside the code. The three months are calendar months: Month 1 is October 2026,
Month 2 is November and Month 3 is December. Work shipped before 1 October counts as a head start.

Status was scored on 23 September 2026 against `data/sql` and the commits since 23 August.
Re-planned on 7 October 2026 for the cadence below. On 19 October N4 (Vatti vs Fotile) was replaced
by a kitchen exhaust fan guide, and improvement 6 (the dropped price sections) by an RO water rework.
The same day the owner ruled out rival comparisons altogether: N6 and N13 were replaced, and N7 lost
its brand keywords. **No piece names another brand.** Update the column in the same commit as the
work, and name the SQL file that carries it.

## The cadence

**Five new pieces a month, each in English, Malay and Chinese: 15 new URLs a month.** Improvements
to pages that already exist are a separate list and do not count toward the five.

- A new piece is one topic, written three times to one outline, grouped by `translation_key` so
  the three editions form an hreflang set (`docs/i18n.md`). It is done when all three editions
  are published, not when the first one is.
- Each edition targets its own term, recorded in `data/sql/keyword-map.sql` **before** writing
  (CLAUDE.md § Languages). The Malay and Chinese terms below are where the evidence is today;
  "map first" means no term has been chosen yet. Ubersuggest measures almost nothing in Chinese for
  Malaysia, so most Chinese rows will be competitor-based.
- No prices, running costs or installation copy in any edition, comparisons included (client,
  3 October).
- Translating an existing English article into Malay and Chinese is Phase 4 of the i18n rollout,
  not a new piece: it adds two URLs, not three, and it does not count here.

The workbook's own plan had 10 new pieces across the quarter, mostly English. The schedule now
needs 15, so seven topics were added on 7 October from Ubersuggest (Malaysia, `en` and `ms`, pulled
that day). Two workbook rows dropped out of the new list: the Malay best-of (old #13) is the Malay
edition of the best kitchen hood guide, not a piece of its own, and the hood size guide (old #19)
moved to the improvements list. Topics an existing article already covers were left out (hood
cleaning, hood sizing), and so were price-led terms.

Three of those added slots (a water dispenser guide, a Rinnai, Bosch and Elba hob comparison and a
built-in air fryer oven guide, 70 to 140 searches a month each) were swapped the same day for
recipes tied to the range: steamed fish, steamed egg and air-fried salmon. The reason is in Search
Console (1 April 2025 to 8 August 2026, `research/gsc-pages.json`): the 26 recipe posts earned about
330 clicks between them, because smoothie bowls and tacos compete with global recipe sites and lead
to nothing VATTI sells, while appliance-led how-tos earn thousands (the infrared gas stove post
5,690, the glass stovetop cleaning posts about 2,500). A recipe earns its slot only when the dish is
the reason to own the appliance. Each one is written for the VATTI steam or air fry mode first, with
a stovetop or countertop fallback, and links up to its pillar. They replace the generic recipes that
item 23 prunes rather than joining them.

Before writing any recipe piece, check its live SERP: recipe results carry carousels from large
recipe sites, which can sit above organic results whatever the difficulty score says.

## The argument in one paragraph

Vatti ranks for 2.4x more keywords than Fotile and has 5.6x more pages, and still gets half the
traffic: 3,704 Malaysian organic visits a month against 7,123. Fotile's whole figure comes from six
pages, mostly its category pages. Closing the gap by publishing at Vatti's current 21.9 visits per
page would take 156 new pages. Lifting yield on pages that already rank takes 23 pieces, 13 of them
reworks. So the reworks stay, and the new pieces go where a page does not exist yet. The one opening
Fotile cannot follow into is Malay and Chinese search, whose SERP incumbents run DA 5 to 18 and
where no brand, Fotile included, has Chinese pages.

## New pieces: 15 URLs a month

### Month 1, October: the hood cluster and the gas hob

| # | Piece | EN keyword | MS keyword | ZH keyword | Status | Evidence |
|---|---|---|---|---|---|---|
| N1 | Hood dapur tanpa tebuk dinding, ductless hood guide | ductless kitchen hood malaysia (existing article) | hood dapur tanpa tebuk dinding (210) | map first | Done 3 Oct | `/ms/panduan-membeli/hood-dapur-tanpa-tebuk-dinding/` in `refresh-articles-ms-2026-10.sql`; zh edition in `i18n-zh-guides.sql`. The English edition is the existing ducted-or-ductless article, not a new page (client decision 3 Oct, no cannibalisation), so this piece adds 2 URLs, not 3 |
| N2 | Hood dapur, panduan lengkap, hood pillar guide | existing English hood article | hood dapur (720) | 抽油烟机 (390) | Done 3 Oct | `/ms/panduan-membeli/hood-dapur/`, same files and same pairing as N1. 2 URLs |
| N3 | Best kitchen hood in Malaysia, 2026 buyer's guide | best kitchen hood malaysia (170, SD 10); best cooker hood malaysia (170) | cooker hood terbaik (110); hood dapur terbaik | 抽油烟机推荐 (competitor) | Done 7 Oct | `/buying-guide/best-kitchen-hood-malaysia/`, `/ms/panduan-membeli/hood-dapur-terbaik/`, `/zh/buying-guide/best-kitchen-hood-malaysia/` (`piece-n3-best-kitchen-hood.sql`, `translation-n3-*`). One VATTI pick per kitchen, from measured figures; no other brand named. GSC (sc-domain, 7 Jul to 5 Oct): the site ranked for no "best ... hood" query, so it competes with nothing. `hood dapur terbaik` returned no figure on 7 Oct; the schedule's 90 was an earlier pull |
| N4 | Kitchen exhaust fan or cooker hood | kitchen exhaust fan (1,900, SD 11) | exhaust fan dapur (110, SD 20) | 厨房抽风机 (competitor) | Done 19 Oct | Replaced Vatti vs Fotile on 19 Oct at the owner's request: no other brand is named. `/buying-guide/kitchen-exhaust-fan-vs-cooker-hood/`, `/ms/panduan-membeli/exhaust-fan-dapur/`, `/zh/buying-guide/kitchen-exhaust-fan-vs-cooker-hood/` (`piece-n4-kitchen-exhaust-fan.sql`, `translation-n4-*`). The highest volume for its difficulty left in the hood cluster, and GSC shows no exhaust fan query for the site. Risk: page one is fan sellers and marketplaces, with one retailer's hood page at 3; no page explains the difference |
| N5 | Best gas hob in Malaysia | gas stove malaysia (480, SD 14); built in gas stove (170, SD 18) | dapur gas terbaik (590, SD 18); jenama dapur gas terbaik (110) | 煤气炉推荐 (competitor) | Done 19 Oct | `/buying-guide/best-gas-hob-malaysia/`, `/ms/panduan-membeli/dapur-gas-terbaik/`, `/zh/buying-guide/best-gas-hob-malaysia/` (`piece-n5-best-gas-hob.sql`, `translation-n5-*`). One VATTI pick per kitchen, from facets and the drawings' efficiency and cut-out figures. Leaves `gas hob malaysia` and 煤气炉 to the category pages, which hold them (zh category at 4.7 for 煤气炉). Item 14, the hob pillar rewrite, is still open and N5 links up to it |

October lands at **13 new URLs**, not 15, because N1 and N2 pair with English articles that already
existed.

### Month 2, November: best-of buyers and the kitchen layout

| # | Piece | EN keyword | MS keyword | ZH keyword | Status | Evidence |
|---|---|---|---|---|---|---|
| N6 | Wet kitchen and dry kitchen: which appliance goes where | wet kitchen design (720, SD 13); wet kitchen (590, SD 16); dry kitchen design (480, SD 12); wet and dry kitchen (320, SD 13) | dapur basah (390, SD 20); design dapur basah (170); dapur kering (110) | 干湿厨房 (competitor) | Done 5 Nov | `/buying-guide/wet-kitchen-vs-dry-kitchen/`, `/ms/panduan-membeli/dapur-basah-dan-dapur-kering/`, `/zh/buying-guide/wet-kitchen-vs-dry-kitchen/` (`piece-n6-wet-dry-kitchen.sql`, `translation-n6-*`). Targets the "wet and dry kitchen" cluster (four variants at 110 to 320, SD 9 to 13), not the "design" terms, whose SERP leads with an image pack and Pinterest. Page one is cabinet makers on layout; none says which appliance goes where. Malay skips `barang dapur basah` (groceries) and the `ubahsuai` renovation terms. New 19 Oct, replacing Vatti vs Rubine (rival comparisons ruled out). The Malaysian two-kitchen layout decides which hood, hob and dishwasher go in which room, and no existing article covers it. Layout-led, not renovation: no installation or cost copy. Links to the hood, hob and dishwasher pillars and to N3, N4 and N5. Check the SERP first: `design dapur` results lean on image galleries |
| N13 | Hot water dispenser: which type suits a Malaysian home | hot water dispenser (1,000, SD 19); water dispenser malaysia (880, SD 16) | water dispenser air panas (measured as water dispenser hot, 1,000, SD 11); water dispenser with ro (210, SD 8) | 热水机 (210, SD 61); 饮水机 (1,000) | Done 5 Nov | `/buying-guide/hot-water-dispenser/`, `/ms/panduan-membeli/water-dispenser-air-panas/`, `/zh/buying-guide/hot-water-dispenser/` (`piece-n13-hot-water-dispenser.sql`, `translation-n13-*`). Moved from December into N7's slot on 5 Nov. A buyer's guide to the four types (countertop, bottled, plumbed, under-sink instant), since the SERP is all marketplace listings with no editorial guide; expect it to rank slower than an informational SERP would allow. The four modes and their uses are VATTI's own labels (100°C tea, 85°C coffee, 45°C milk, room temperature); the FAQ says there is no chilled setting, so `cold and hot water dispenser` (1,900) is not targeted. No three-second claim, filter intervals or prices (product_feature only, and prices are ruled out). Cover is VATTI's tap photo with its headline text removed. The purifier pillar earns no impressions for either English term, so nothing is cannibalised. Links up to the purifier pillar; N12 to link back |
| N8 | Moist chocolate steamed cake (kek kukus coklat moist), in a steam oven | kek kukus coklat moist (9,900 in the English data, SD 24) | kek kukus coklat moist (8,100, SD 25); resepi kek kukus (320); kek kukus milo (210); sukatan cawan (110) | 蒸巧克力蛋糕 (competitor) | Done 5 Nov | `/recipe/moist-chocolate-steamed-cake/`, `/ms/resipi/resepi-kek-kukus-coklat-moist/`, `/zh/recipe/moist-chocolate-steamed-cake/` (`piece-n8-kek-kukus-coklat.sql`, `translation-n8-*`). Swapped in 5 Nov for Best induction hob (VATTI sells one induction hob; seven induction articles exist; `induction cooker malaysia` went to improvement 25). Retargeted on writing from `resepi kek kukus` (320) to `kek kukus coklat moist`, which measures 8,100 and is the biggest recipe term on the schedule. One recipe card per edition (recipes 23 to 25), cup measures with grams, Milo variant and wok method in the notes. Photo generated in Higgsfield, food only |
| N9 | What is a steam oven, and what it cooks in a Malaysian kitchen | steam oven (880, SD 10); not steam oven malaysia (210), which the oven pillar holds | ketuhar stim (competitor); periuk kukus (590, SD 20) as a section | 蒸烤箱有必要买吗 (competitor) | Done 5 Nov | `/buying-guide/what-is-a-steam-oven/`, `/ms/panduan-membeli/apa-itu-ketuhar-stim/`, `/zh/buying-guide/what-is-a-steam-oven/` (`piece-n9-steam-oven.sql`, `translation-n9-*`). Retargeted from `steam oven malaysia` to `steam oven`: the pillar already ranks 10.1 for the former and 14.7 for `best steam oven malaysia` (Search Console, 5 Aug to 3 Nov), the baseline to re-check in December. The ms and zh pillars carry ketuhar stim and 蒸烤箱, so those editions lead with the question. Names the VA05 and VA06 only (the Z4501 is retired); no steam temperature, since no spec sheet states one. N10 to link back. New 7 Oct. No article on steam ovens exists. Guide format linking up to the combi oven pillar, which targets `combi oven malaysia`; check the pillar's ranking before and after to catch cannibalisation |
| N10 | Steamed fish, Cantonese and Malay lime styles, in a steam oven | steamed fish recipe (880, SD 38); steamed fish recipe cantonese (390); thai steamed fish recipe (210) | resepi ikan stim limau (720, SD 17); resepi ikan stim (390, SD 15); resepi ikan stim halia chinese style (390) | 清蒸鱼 (competitor) | Done 5 Nov | `/recipe/steamed-fish-recipe/`, `/ms/resipi/resepi-ikan-stim-limau/`, `/zh/recipe/steamed-fish-recipe/` (`piece-n10-steamed-fish.sql`, `translation-n10-*`). Two recipe cards per edition (recipes 17 to 22), so two Recipe JSON-LD nodes each; the Malay edition leads with the lime card and image, the others with Cantonese. Steam-oven method with the wok method in the card notes; steam settings named as VATTI names them, no oven temperature, calories left blank. The first Malay and Chinese recipes, so `/ms/category/resipi/` and `/zh/category/recipe/` now build. Photos generated in Higgsfield (the client has none), food only, no oven. N9 links forward to it in all three editions |

### Month 3, December: built-in oven, water, and the steam and air fry kitchen

| # | Piece | EN keyword | MS keyword | ZH keyword | Status | Evidence |
|---|---|---|---|---|---|---|
| N11 | Built-in oven pillar, a real money page | built in oven (720); built in oven malaysia (170) | ketuhar terbina dalam, map first | 嵌入式烤箱, map first | Moved 2 Dec | Became improvement 28. The oven category already is the built-in oven page: every oven on it is built in, and it ranks 1.1 for `vatti built in oven`. A second category page would split three ovens across two URLs competing for the same terms. Original note: a category page, not an article: `product_category` has five rows and none is a built-in oven. Fotile's /oven/ earns 204 visits a month. `wall-oven-sizes-how-to-choose-perfect-built-in-oven-size` and the oven-symbol posts become its spokes |
| N12 | Best water purifier in Malaysia | best water purifier malaysia (720, SD 20) | penapis air terbaik, map first | 净水器, map first | Dropped 2 Dec | Replaced by improvement 29. `best water purifier malaysia` measures 210 now (Ubersuggest MY), and page one is rival brand pages (Cuckoo, Coway, LG, SK Magic) and top-10 brand lists. With rival brands ruled out and one purifier on sale, a best-of has nothing to rank, the reason N7 was dropped. A types guide would compete with the purifier pillar, N13 and five existing filter posts, and the planned 净水器 is the Chinese pillar's own term. Original note: The workbook downgraded the purifier head term (Cuckoo, Coway, SK Magic, LG, Panasonic at DA 32 to 92). This is the buyer's-guide long tail, not the head term, and it is the riskiest piece on the list |
| N7 | Best dishwasher in Malaysia | built in dishwasher (210, SD 16); best dishwasher malaysia (110, SD 44) | | | Dropped 5 Nov | VATTI sells two dishwashers (DWBB7, DWID3), so a best-of has nothing to rank without naming rival brands. The fallback, `dishwasher size` (210, SD 22), is already covered by the dishwasher pillar in all three editions ("Size it by the meal", the 600 x 780 x 580 mm opening, the place-settings FAQ; the Chinese pillar ranks 2 for 洗碗机怎么选), and eight dishwasher articles exist. N13 took its November slot; `dishwasher size` moves to improvement 24. December has a free slot |
| N14 | Chinese steamed egg, smooth every time, in a steam oven | chinese steamed egg recipe (1,000, SD 24); steamed egg recipe (1,000, SD 45); steamed egg water ratio (140) | telur kukus (390, SD 24); resepi telur kukus (170, SD 14); steam egg loanword (2,900) in the title | 蒸蛋 (1,300, SD 42); 蒸水蛋 (720); 蒸蛋做法 (260) | Done 2 Dec, image pending | `/recipe/chinese-steamed-egg-recipe/`, `/ms/resipi/resepi-telur-kukus/`, `/zh/recipe/chinese-steamed-egg-recipe/` (`piece-n14-steamed-egg.sql`, `translation-n14-*`). One recipe card per edition (recipes 40 to 42), ratio measured by volume (1:1.5 to 1:2), three variations, six FAQs from the `steamed egg` questions. The precise-temperature premise was dropped: no VATTI sheet states a steam temperature, so the argument is the VA05's low steam and the VA06's low humidity and "no water dripping", and the page says VATTI publishes no steam temperature. 蒸蛋 is the first Chinese recipe term that measures. No photo yet: one food-only image to generate, then the commented rows at the foot of each file switch it on. N9 links forward to it in all three editions. New 7 Oct, replacing a Rinnai, Bosch and Elba hob comparison (80 combined) |
| N15 | Air fryer salmon, in a built-in air fryer oven | salmon air fryer recipes (480, SD 7); air fryer salmon recipe (720, SD 37) | resepi ikan salmon (720, SD 25); air fryer salmon (590, SD 20) as the loanword. Nothing Malay and air-fryer-specific measures | 空气炸锅三文鱼 (competitor) | Done 2 Dec | `/recipe/air-fryer-salmon/`, `/ms/resipi/resepi-salmon-air-fryer/`, `/zh/recipe/air-fryer-salmon/` (`piece-n15-air-fryer-salmon.sql`, `translation-n15-*`). Two recipe cards per edition (recipes 40 to 45), honey soy fillets and black pepper bites, so two Recipe JSON-LD nodes each; six FAQs from the Malaysian autocomplete questions. Names the O7559 (air fry rack, 75 L, a tray rather than a basket), the VA06 (two air-fryer modes) and the VA05 (air-fryer function); 200°C and the times are the recipe's, no VATTI air-fry temperature claimed. Links up to the oven pillar in all three editions. No photos yet: the image rows to add are in the English file's header. New 7 Oct, replacing a built-in air fryer oven guide (70). SD 7 is the lowest difficulty on the whole schedule. Links to `vatti-built-in-air-fryer-oven-07559` and N11. `air fryer recipes` (49,500, SD 52) is recipe-site territory and is not the target |

The reserve (resepi kek kukus) became N8 on 5 November. No reserve is held now.

## Improvements to existing pages

Not counted in the 15. Months are kept from the original plan.

| # | Piece | Primary keyword | Month | Status | Evidence |
|---|---|---|---|---|---|
| 1 | Dishwasher pillar, rewrite for the generic head term | dishwasher malaysia | Oct | Done 3 Oct | Brief: `docs/competitor-gap-dishwasher.md`. Guides, reasons, FAQ, meta description and hero intro rewritten for the two-model range in `category-content.sql`, led by capacity (17 and 20 place settings). Unsupported running-cost claims removed. Fotile's category page is not in the top 23 (Ubersuggest, 19 Sep), so this was not a head-to-head |
| 2 | Combi and steam oven pillar, rewrite and merge steam terms | combi oven malaysia | Oct | Done 3 Oct | Brief: `docs/competitor-gap-combi-oven.md`. The copy named five retired models as on sale (VA01, Z4501, VA03, O755P and the A+ claim); guides, reasons, FAQs 1, 3 and 7, meta and intro rewritten for the four on sale, led by steam set for local cooking, in `category-content.sql`. Page at 17 for the head term (Ubersuggest, 9 Sep) |
| 3 | Kitchen hood pillar, rewrite and route the hood posts to it | kitchen hood malaysia | Oct | Done 19 Oct | Brief: `docs/competitor-gap-kitchen-hood.md`. Done 3 Oct: decision 1, warranty line in the closing band (`warrantyLine` in `src/lib/warranty-terms.ts`, on every category it applies to); decision 3, article links repointed (`714c930`); decision 4, meta description led by measured pressure and noise (`category-content.sql`). Closed by the client on 3 Oct: no installation mention (decision 2) and no price bands (decision 5), so neither is built. Rescoped 19 Oct: the workbook's "absorb the 18 hood posts" is dropped, because the brief found the article cluster is the site's generic asset (the ducted-or-ductless guide ranks 8 to 12 across ~480/month) while the category page does not rank for the generic term. The posts stay and link up to the pillar, which is decision 3. The remaining lever, dealer backlinks, is item 22 |
| 6 | RO water: rework for the head term, merge the thin duplicate | ro water | Oct | Done 19 Oct | Replaced the price sections, dropped 3 Oct (the client will not publish price bands; do not re-propose). GSC (21 Jul to 19 Oct): `what-is-reverse-osmosis-water` at 5.6 for `ro water` and 5.1 for `reverse osmosis water`, 8 clicks from 1,006 impressions. Ubersuggest: 2,400 each, SD 11 and 23; `mineral water vs ro water` 260, SD 8. `refresh-ro-water-2026-10.sql`: retitled, RO vs mineral and vs distilled added, filter prices and cost per day removed; `/buying-guide/reverse-osmosis-water/` (a pasted hood intro, and wrong that the VATTI unit is not RO) unpublished and 301'd; the cost figure and an installation line cut from `drinking-filtered-water` |
| 7 | Geo-signal fix: hreflang, Malaysia targeting, internal-link routing | technical | Oct | Done 3 Oct | www prefix no longer splits the index (`28e5d52`); canonicals on every page; article links pointed past the 301s (`714c930`); `<html lang>` per edition and reciprocal hreflang built from the editions that exist (`src/lib/alternates.ts`), gated by `pnpm i18n:check` |
| 14 | Cooker hob pillar, rewrite to pass Fotile's #16 | gas hob malaysia | Nov | Done 5 Nov | GSC (sc-domain, 5 Aug to 3 Nov): brand queries only; absent for `gas hob malaysia` (590, SD 15), `built in gas hob malaysia` at 20.5 on 2 impressions. Page one is brand category pages titled "gas hob"; ours led on "cooker hob" (30/month). English title, H1, meta and intro now lead on built-in gas hob with the measured 3.8 to 6 kW (`category-content.sql`). In all three editions: eleven hobs corrected to twelve, the VH-IC9-LA's induction zone named, the installer line and the install-it-yourself FAQ replaced by a gas, ceramic or induction FAQ, links to N5 and N6, and a "Best for" line for the VH-IC9-LA (`new-products-2026-08.sql`, which loads after the product exists). Malay and Chinese heads untouched: they lead on dapur gas and 煤气炉, and the Chinese page ranks 4.0 for 煤气炉. Re-check position in GSC from early December |
| 15 | Induction vs ceramic hob, merge four posts into one | induction cooker vs ceramic cooker | Nov | Done 14 Sep | `refresh-articles-2026-09.sql`: merged into `which-is-better-induction-or-ceramic-cooker`, the other three unpublished and 301'd |
| 17 | Complete guide to oven symbols, merge five posts | oven symbols | Dec | Partly done | `oven-symbols-and-meanings` and `oven-symbol-for-baking` rewritten 14 Sep; the pizza, cookies and grill posts still stand as separate pages |
| 18 | Route the infrared gas stove cluster to the hob pillar | infrared gas stove | Dec | Done 15 Sep | `refresh-infrared-2026-09.sql`: three articles rewritten, one added, all routed to the M822G |
| 19 | Kitchen hood size and suction power, merge two posts into one | kitchen hood size | Dec | Not started | Was a new piece; moved here on 7 Oct because `what-hood-size-do-i-need` and `how-to-measure-suction-power` already cover it and a third page would compete with both. Merge, then translate in Phase 4 |
| 20 | Rework "What is not dishwasher safe" for commercial routing | dishwasher safe symbol | Dec | Not started | not among the ten refreshed on 14 Sep |
| 21 | Rework "How long to preheat oven" for intent and links | how long to preheat oven | Dec | Done 14 Sep | `refresh-articles-2026-09.sql` |
| 22 | Backlink push: 30 Malaysian directory, dealer and PR placements | authority | Dec | Not started | off-repo work; record placements here when they land |
| 23 | Recipe archive: prune, noindex or consolidate the 25 posts | housekeeping | Dec | Not started | 16 rows in `recipe` plus 23 recipe-titled articles, all published and indexable |
| 24 | Dishwasher pillar: add size, for `dishwasher size` | dishwasher size (210, SD 22) | Dec | Done 5 Nov | From N7, dropped 5 Nov. In all three editions (`category-content.sql`, `translation-{ms,zh}-categories.sql`): guide 1 retitled "Dishwasher size: go by the meal, not the kitchen" and given the 598 x 775 x 570 mm machine size and 45 cm against 60 cm; guide 5 now says both machines take the 600 x 780 x 580 mm opening; new FAQ 11, "What size is a dishwasher?". Figures are `product_dimension`. No fitting copy |
| 25 | Induction article: retarget for `induction cooker malaysia` | induction cooker malaysia (590) | Dec | Done 5 Nov | From N8, swapped 5 Nov. `buying-guide/induction-cooker-vs-gas-stove`, the only page showing for the term (18.2, and 11.9 for `induction stove malaysia`; 8.1 across all induction queries), rewritten in place (`refresh-induction-2026-11.sql`, 517 to 1,240 words). Wok-led comparison with the magnet test, claypots, power cuts and the both-kitchens answer. The old cover and caption showed and linked a rival brand's hob, and the copy argued on purchase price; both gone, cover now the VH-IC9-LA. Re-check position from early December |
| 26 | Water purifier pillar and One Tap page: fact fixes | accuracy | Nov | Done 5 Nov | Found writing N13. In all three editions of the pillar: the four temperatures are now room temperature, 45, 85 and 100°C with VATTI's labels (were cold, ambient, 45 and 100); "no chilled setting" said in the guide and FAQ 1; the 45°C baby-formula claim replaced by "use the temperature on the tin"; "holds water at 100°C" reworded; the English guide 6 retitled from "Filters are the running cost" as ms and zh already were. On the One Tap page the "What it costs to keep running" feature and the filter-price FAQ lose RM189, RM499 and RM24 a month (`product-features.sql`, `product-content.sql`). The tank mention stays: the spec sheet lists a SUS 304 water tank |
| 27 | Tier 1 refresh: the 21 old English posts that earn the old blog's clicks | CTR and answer extraction | Nov | Done 5 Nov | Old posts with 10+ clicks in 90 days (Search Console, 5 Aug to 3 Nov 2026), 807 clicks between them, about 87% of the old blog's. Most rank on page one with CTR of 0.2 to 1.7% (preheat: 16,974 impressions, 0.16%). Each gets a title and meta aimed at its top queries, a quick answer, five FAQs, VATTI product panels where a model fits, and the WordPress leftovers cleaned. Price, cost, installation and unsourced claims removed; two false ones corrected ("every VATTI hood is ducted", "premium hoods reach 1,300 Pa"). `refresh-tier1-2026-11-{hobs,ovens,hoods,care}.sql`, baselines in each header. Re-check clicks, CTR and position per page from mid December. `how-to-install-chimney-hood` (35 clicks) is left as it is: the client decided on 18 Nov to keep it for its traffic, the one exception to the no-installation rule. Malay and Chinese editions of ducted-or-ductless fixed 18 Nov (`refresh-tier1-2026-11-hoods-i18n.sql`): they had installation wording, not the cost or all-ducted claims first reported; now on the new layout with a V959 and V929 panel. Client confirmed 18 Nov that every VATTI hood runs ducted or recycled, recycled through a honeycomb filter (200 mm across, 215 mm tall) made for condos that cannot drill the wall. Every "13 hoods" and "V991 and V996 ducted only" line across N3, N4, N6 and the hood guides, in three editions, now says every hood; the filter, with the client's photo and drawing, is in the two English ductless guides and the Malay and Chinese ductless guide. The retired V996 in the suction-power panel is now the V995. The V991 and V996 (retired 7 Nov) are also out of N3 in three editions (small-kitchen pick, comparison table, panel), the Malay and Chinese hood guides and what-is-a-chimney-hood (now V995 and V999); only how-to-install-chimney-hood still names the V996, left as the client asked |
| 28 | Oven pillar: retarget for `built in oven malaysia` | built in oven (720, SD 10); built in oven malaysia (110) | Dec | Done 2 Dec | From N11, moved 2 Dec. Search Console (sc-domain, 1 Sep to 30 Nov): 65.3 for `built in oven`, 39.5 for `built in oven malaysia`, 10.0 for `combi oven malaysia` (75 impressions), 1.1 for `vatti built in oven`. Page one is brand category pages titled "Built-in Oven"; ours was titled "Combi Oven". English title, H1, meta and intro now lead on built-in oven and keep combi and steam (`category-content.sql`). Guide 3 is now the size section (60 cm, the 570 to 600 mm opening, depth per model) and three FAQs lead the list (what a built-in oven is, its size, the microwave), in all three editions; figures are `product_dimension`. Malay retargeted the same day from ketuhar kombi (no impressions in two months; `ketuhar` alone moved to the N9 guide on 6 Nov) to ketuhar terbina dalam with built-in oven and combi oven in the title; Chinese keeps 蒸烤箱 first (3.0) and adds 嵌入式 and 空气炸 (`keyword-map.sql`). Baselines, 2 Nov to 30 Nov: ms 0 clicks, 146 impressions; zh 17 clicks, 729 impressions, 5.9. `steam oven malaysia` fell from the 10.1 baseline to 27.9 before this change; N9 is not taking it (N9 shows only for `steam oven`, 9.7). Re-check `built in oven`, `built in oven malaysia` and `combi oven malaysia` from early January. Spoke rewritten 2 Dec (`refresh-oven-size-2026-12.sql`): `wall-oven-sizes-how-to-choose-perfect-built-in-oven-size` (no impressions in 90 days; it showed the VA05 as a 45 cm 20 to 40L oven, rival brands' photos and links, and a connections checklist) now targets built in oven size (170), dimensions of built in oven (210) and size of built in oven (170) with each model's drawing figures; the pillar's size FAQ links to it. English only |
| 29 | Purifier pillar: retarget for `water purifier malaysia` | water purifier malaysia (2,400, SD 25); under sink water filter malaysia (260, SD 10); water filter tap (720, SD 11) | Dec | Done 2 Dec | From N12, dropped 2 Dec. Search Console (sc-domain, 1 Sep to 30 Nov): the page never shows for the head term; under sink water filter malaysia 33.7 (181 impressions), water filter tap 11.1, tap water dispenser 8.4. Page one is brand category pages under an AI Overview. English title, H1, meta and intro (the meta and intro were the WordPress seed) now lead on water purifier and under-sink RO; "Dispenser" left the title so N13 keeps water dispenser (`category-content.sql`). Malay leads on penapis air bawah sinki with water filter in the title; Chinese keeps 净水器 first and drops 冷热 from its title, since the unit has no chilled setting (`translation-{ms,zh}-categories.sql`, `keyword-map.sql`). Three FAQs lead in all three editions (which purifier suits a Malaysian home, the space it needs, purifier vs filter), figures from the WDHG01's own rows. The English FAQ lost an installer line and two running-cost lines. Baseline 4 Oct to 30 Nov: ms 0 clicks; zh shows at 48 for 净水器. Re-check from early January |
| 30 | Malay dishwasher pillar: retarget for `mesin pencuci pinggan` | mesin pencuci pinggan (720, ms) | Dec | Done 2 Dec | Search Console (1 Oct to 30 Nov): `mesin pencuci pinggan` 3,371 impressions at 8.9 for 1 click, the largest wasted-impression figure on the site; `mesin basuh pinggan`, the term the head carried, 115 at 7.0. Ubersuggest MY ms: pencuci 720, basuh 140. Page one titles the product "Mesin pencuci pinggan" (IKEA, Wikipedia, Shopee, Lazada); this page sat at 14. Title, H1, meta, intro and the category name (headings, menus, breadcrumb) now lead on pencuci; basuh stays in the meta and the body. Slug unchanged. `translation-ms-categories.sql`, `keyword-map.sql`, `src/i18n/ms.ts`. Re-check clicks and CTR for both terms from early January |

Old #4 and #5 are N1 and N2. Old #8 to #13 are N3, N4, N6, N7, N8 and N3's Malay edition; N4 and N6 were replaced on 19 October. Old #16
is N11.

## Done outside the plan

Work since the workbook was compiled that it did not ask for but which serves the same end:

- The M822G's `power` facet corrected from 3.8 to 4.5 kW, 5 November. The importer takes the first kW
  figure on a sheet, and the M822G's first is its infrared plate. The burner range on the hob pillar
  (title, meta, intro and guide, three editions), in N5 (three editions) and on the M822G page now
  reads 4.5 to 6 kW on the main burner, as the spec sheets give it.

- Ten articles rewritten for the queries they already showed for, 14 September, including the
  ducted-or-ductless hood post that the workbook lists under "Defend".
- The kitchen hood competitor gap analysis, 14 September, which is the brief item 3 needs.
- Structured data for articles, recipes and category lists.
- A favicon, 18 September, so the brand mark shows beside every result.
- Malay and Chinese editions of the home page and the five category pages, 3 and 4 October
  (`docs/i18n.md` Phase 2). These are translations of existing pages, so they count toward neither
  list.

## Scorecard

New pieces, counted in URLs. Target 15 a month.

| | Pieces | URLs planned | URLs live | Done | Partly | Not started |
|---|---|---|---|---|---|---|
| Month 1, October | 5 | 13 | 13 | 5 | 0 | 0 |
| Month 2, November | 5 | 15 | 15 | 5 | 0 | 0 |
| Month 3, December | 2 | 6 | 6 | 2 | 0 | 0 |
| Quarter | 12 | 34 | 34 | 12 | 0 | 0 |

N7 was dropped on 5 November, N11 became improvement 28 on 2 December and N12 was dropped the same day for improvement 29, so December has three open slots.

Improvements: 21 rows, 16 done, 1 partly done, 4 not started.

October's new pieces and improvements are all done.

Every rival comparison is off the schedule (owner, 19 October). N4, N6 and N13 were replaced with
non-brand pieces, and N7 targets non-brand terms.
