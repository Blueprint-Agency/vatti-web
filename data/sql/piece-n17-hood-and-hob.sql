-- N17, hood and hob: how to match a cooker hood to your hob, English edition
-- (content schedule, December). The Malay and Chinese editions are
-- translation-n17-hood-and-hob-{ms,zh}.sql, sharing translation_key
-- 'hood-and-hob'.
--
-- Target (Ubersuggest MY en, 2026-12-02): `hood and hob` 1,900 (SD 11),
-- `kitchen hood and hob` 1,300 (SD 10), `cooking hood and hob` 390 and
-- `cooker hood hob` 390. The title carries kitchen hood and hob, the H1 cooker
-- hood and hob. Search Console: the site already shows without a page.
-- `kitchen hood and hob` 261 impressions at 7.1 and `best hood and hob brand in
-- malaysia` 84 at 11.2, both on /buying-guide/best-kitchen-hood-malaysia/;
-- `hood and hob` 64 at 26.4. This page takes the pairing intent from N3, which
-- keeps best kitchen hood; it does not target kitchen hood, cooker hood, range
-- hood or gas hob alone, which belong to the two category pages, N3 and N5.
--
-- Page one (Ubersuggest MY, cached 2026-09-15 and 2026-11-26): AI Overview,
-- popular-products packs, images, People Also Ask, then brand category pages
-- titled "Hood & Hob" and one brand how-to, written for a festive season, that
-- gives no width, power or airflow figure and never mentions hood and hob
-- linking. So the page leads with the three numbers that decide a pairing and
-- a pairing table, and every FAQ answer stands alone.
--
-- Every VATTI figure is published for that model: widths are product_dimension
-- (hoods 895 to 898 mm, hobs 580 to 900 mm), power, airflow, pressure, noise
-- and oil capture are product_facet, and "Ducted or recycled" and Smart Auto
-- Link are product_spec rows. The only named Smart Auto Link pair is the V929
-- with the C836G, from the V929's own page (product_feature and product_faq);
-- every other linked pair is left to the reader to ask about. No relation
-- between hob kW and hood m³/h is claimed, because VATTI publishes none. No
-- price, running cost or installation copy, except one height: since 1 January
-- 2027 the FAQ gives the 650 mm minimum that all 13 hood manuals print (p.2).
--
-- Featured image: the V929 Smart Auto Link picture, already on R2 as a
-- product_feature image on the V929 page, given an image row (9140) so an
-- article can point at it. The honeycomb filter picture is image 9117's URL.

INSERT INTO image (id, url, legacy_url, alt, width, height) VALUES
  (9140, 'https://cdn.vattimalaysia.com/2026/08/v929-ai-auto-link.webp', NULL,
   'A VATTI V929 cooker hood switching itself on above a lit VATTI gas hob, with a link signal drawn between the burner and the hood.', 1080, 837);

INSERT INTO article (id, slug, path, section, title, h1, meta_description, body_md, word_count, reading_minutes, author, featured_image_id, published_at, modified_at, schema_disabled, is_published, lang, translation_key)
VALUES (159, 'hood-and-hob', 'buying-guide/hood-and-hob', 'buying-guide',
'Hood and Hob: How to Match a Kitchen Hood to Your Hob',
'Hood and Hob: How to Match a Cooker Hood to Your Hob',
'Matching a hood and hob comes down to width, burner power and where the smoke goes. Five VATTI kitchen hood and hob pairings, each with the figures behind it.',
'To match a hood and hob, choose a hood at least as wide as the hob, with enough pull for the hob''s strongest burner, and decide whether the hood will vent through a duct or recycle the air. Width is the easy part with VATTI: every VATTI cooker hood is a 90 cm hood, 895 to 898 mm wide, and every VATTI hob is 580 to 900 mm wide. What separates one pairing from another is power. A wok burner at 5 to 6 kW puts out far more smoke and heat than a ceramic zone, and the hood above it should be chosen for that.

### Quick answer

- **Width:** the hood should be at least as wide as the hob. Every VATTI hood is 895 to 898 mm wide; ten of VATTI''s twelve hobs are narrower, and the two widest, the C830G and ER5902T, are 900 mm, the same 90 cm size.
- **Power:** the stronger the hob, the more airflow the hood needs. The strongest burners on VATTI gas hobs run from 4.5 to 6.0 kW; VATTI hoods move 1,860 to 3,690 m³/h.
- **Duct:** every VATTI hood runs ducted or recycled. A strong gas hob used for daily wok frying is better ducted where the building allows it.
- **Link:** the [V929](/vatti-aetheris-series-cooker-hood-v929/) hood and the [C836G](/vatti-flexi-hob-c836g/) hob are the pair VATTI names for Smart Auto Link: light the hob and the hood starts by itself.

[Ask us which pair fits your kitchen](https://wa.me/60123366082)

## 1. Match the width

A hood catches smoke over the area it covers. Smoke from the outer burners rises at the edges of the hob, so a hood narrower than the hob lets it past, however strong the motor. The rule is simple: **the hood at least as wide as the hob, and a little wider is better.**

Every VATTI cooker hood is 895 to 898 mm wide, so the question is only how much of the hob it covers. Against a 896 mm VATTI hood:

| Hob | Type | Hob width | Burner power | Against a 896 mm hood |
| --- | --- | --- | --- | --- |
| [C830G](/vatti-3-burner-gas-hob-c830g/) | Gas, 3 burners | 900 mm | 6.0 kW | Same 90 cm size (hob 4 mm wider) |
| [ER5902T](/ceramic-cooker-hob-er5902t/) | Ceramic, 5 zones | 900 mm | 700 to 2,200 W per zone | Same 90 cm size (hob 4 mm wider) |
| [C836G](/vatti-flexi-hob-c836g/) | Gas, 2 burners | 860 mm | 5.5 kW | Hood 36 mm wider |
| [C861G](/vatti-magic-series-cooker-hob-c861g/) | Gas, 2 burners | 820 mm | 4.8 kW | Hood 76 mm wider |
| [C720S](/professional-series-c720s/) | Gas, 3 burners | 780 mm | 5.2 kW | Hood 116 mm wider |
| [C822G](/vatti-flexi-hob-c822g/) | Gas, 2 burners | 780 mm | 5.2 kW | Hood 116 mm wider |
| [C835G](/vatti-ai-hob-c835g/) | Gas, 2 burners | 780 mm | 4.5 kW | Hood 116 mm wider |
| [M822G](/vatti-oylimpic-hob-m822g/) | Gas and infrared | 780 mm | 4.5 kW, plus 3.8 kW infrared | Hood 116 mm wider |
| [C821G](/professional-series-c821g/) | Gas, 2 burners | 750 mm | 4.8 kW | Hood 146 mm wider |
| [C823G](/vatti-flexi-hob-c823g/) | Gas, 2 burners | 750 mm | 4.8 kW | Hood 146 mm wider |
| [VH-IC9-LA](/vatti-cooker-hob-vh-ic9-la/) | Induction and ceramic | 750 mm | 2,000 / 2,300 W induction | Hood 146 mm wider |
| [ER3601T](/ceramic-cooker-hob-er3601t/) | Ceramic, 3 zones | 580 mm | 1,000 to 2,200 W per zone | Hood 316 mm wider |

Widths are from each model''s published drawing. For hoods from other ranges and how to measure, see our guide to [what hood size you need](/tips-tricks/how-to-measure-suction-power/).

## 2. Match the hood''s pull to the hob''s power

Width decides where the hood catches smoke; power decides how much smoke there is. A gas burner at full flame under a wok sends up heat, steam and oil mist far faster than a pot simmering on a ceramic zone, and a hood that keeps up with one may not keep up with the other.

The strongest burners on VATTI''s gas hobs run from **4.5 kW to 6.0 kW**, the ceramic and induction hobs from **700 W to 2,300 W** per zone. VATTI''s hoods move **1,860 to 3,690 m³/h** of air against **420 to 1,700 Pa** of static pressure, and hold back **85% to 95%** of the oil. VATTI does not publish a formula linking the two, so read the hob first, then the hood figure that matters for it:

| If your hob is | Read this on the hood | VATTI hoods that lead on it |
| --- | --- | --- |
| Gas, 5 kW or more, wok every day | Airflow and oil capture | [V960](/vatti-stellar-series-cooker-hood-v960/) 3,690 m³/h, [V938](/vatti-hidden-series-range-hood-v938/) 3,650 m³/h, [V919](/vatti-magic-series-cooker-hood-v919/) 3,050 m³/h; [V959](/vatti-cooker-hood-v959/) 95% oil capture |
| Gas, 4.5 to 4.8 kW, everyday cooking | Airflow, then noise and features | [V997](/vatti-range-hood-v997/) 2,800 m³/h at 48 dB, [V999](/athena-series-lifting-type-range-hood-v999/) 2,500 m³/h |
| Ceramic or induction | Noise and oil capture | [V929](/vatti-aetheris-series-cooker-hood-v929/) 46.5 dB, the quietest VATTI hood |
| Any hob, with a long or shared duct | Static pressure | V960 1,700 Pa, V938 1,600 Pa |

An electric hob has no flame, so less heat rises from it, but the food on it still smokes: frying on induction needs a hood as much as frying on gas.

## 3. Decide where the smoke goes: ducted or recycled

A ducted hood sends the smoke outside. A recycled hood, also called ductless, filters the air and returns it to the kitchen. Every VATTI hood can run **ducted or recycled**: to run recycled it uses a honeycomb recirculation filter on its outlet in place of the duct, a round filter about 200 mm across and 215 mm tall, made for condos where the kitchen wall cannot be drilled.

![The VATTI honeycomb recirculation filter, a round black mesh cylinder, beside a drawing of it on the hood''s outlet: 200 mm across the top, 170 mm at the base, 215 mm tall.](https://cdn.vattimalaysia.com/2026/11/hood-honeycomb-filter-photo-and-size.webp)

The choice changes the pairing. A recycled hood removes oil and smell but returns the heat and steam to the room, so the stronger the hob, the more a duct is worth. Over a recycled hood, oil capture and noise matter more than pressure; over a ducted hood in a high-rise, pressure matters most. Our guide to [ducted or ductless range hoods](/buying-guide/which-is-better-ducted-or-ductless-range-hood/) explains what changes.

## 4. Hoods and hobs that switch on together

Some VATTI hoods and hobs carry **Smart Auto Link**: light the hob and the hood starts by itself, so the first minute of smoke is caught rather than missed. VATTI lists it on these models, each "with selected models" of the other appliance:

- **Hoods:** [V929](/vatti-aetheris-series-cooker-hood-v929/), [V938](/vatti-hidden-series-range-hood-v938/), [V959](/vatti-cooker-hood-v959/), [V960](/vatti-stellar-series-cooker-hood-v960/) and [V997](/vatti-range-hood-v997/).
- **Hobs:** [C836G](/vatti-flexi-hob-c836g/) and [VH-IC9-LA](/vatti-cooker-hob-vh-ic9-la/).

The one pair VATTI names is the **V929 with the C836G**. For any other pair, [ask us](https://wa.me/60123366082) before you buy. Without the link, any VATTI hood still vents any hob; you start it by hand or with a wave at the hand sensor every VATTI hood carries.

## VATTI hood and hob pairings by kitchen

Five pairings, each matched on width, power and where the smoke goes. Every figure is VATTI''s own for that model.

| Kitchen | Hob | Hood | Why they match |
| --- | --- | --- | --- |
| Wet kitchen, wok every night | [C822G](/vatti-flexi-hob-c822g/), 780 mm, 5.2 kW per burner | [V959](/vatti-cooker-hood-v959/), 896 mm | 2,825 m³/h at 1,100 Pa, and the highest oil capture in the range, 95% |
| Wet kitchen, three dishes at once | [C830G](/vatti-3-burner-gas-hob-c830g/), 900 mm, three burners, 6.0 kW | [V960](/vatti-stellar-series-cooker-hood-v960/), 896 mm | The most power on the hob under the most airflow in the range, 3,690 m³/h |
| High-floor condo, long shared duct | [C861G](/vatti-magic-series-cooker-hob-c861g/), 820 mm, 4.8 kW | [V938](/vatti-hidden-series-range-hood-v938/), 896 mm | 1,600 Pa of static pressure for a long duct, hidden in the wall cabinet |
| Condo with no duct | [VH-IC9-LA](/vatti-cooker-hob-vh-ic9-la/), 750 mm, induction and ceramic | [V919](/vatti-magic-series-cooker-hood-v919/), 896 mm, recycled | No flame on the hob; 3,050 m³/h and 92% oil capture before the air returns |
| Open dry kitchen | [C836G](/vatti-flexi-hob-c836g/), 860 mm, 5.5 kW, 73% efficiency | [V929](/vatti-aetheris-series-cooker-hood-v929/), 896 mm | The quietest VATTI hood, 46.5 dB, and VATTI''s named Smart Auto Link pair |

### Wet kitchen, wok every night: C822G and V959

[![VATTI C822G gas hob](https://cdn.vattimalaysia.com/2026/08/vatti-flexi-hob-c822g-front.webp)](/vatti-flexi-hob-c822g/)
[![VATTI V959 cooker hood](https://cdn.vattimalaysia.com/2026/08/vatti-cooker-hood-v959-front.webp)](/vatti-cooker-hood-v959/)

The [C822G](/vatti-flexi-hob-c822g/) puts 5.2 kW through each of its two brass burners, on a cast iron stand. That much flame under a wok every night means oil, and the [V959](/vatti-cooker-hood-v959/) holds back 95% of it, the highest figure VATTI publishes, while moving 2,825 m³/h at 1,100 Pa. At 780 mm the hob sits well inside the hood''s 896 mm.

### Wet kitchen, three dishes at once: C830G and V960

[![VATTI C830G gas hob](https://cdn.vattimalaysia.com/2026/08/vatti-3-burner-gas-hob-c830g-front.webp)](/vatti-3-burner-gas-hob-c830g/)
[![VATTI V960 cooker hood](https://cdn.vattimalaysia.com/2026/08/vatti-stellar-series-cooker-hood-v960-front.webp)](/vatti-stellar-series-cooker-hood-v960/)

The [C830G](/vatti-3-burner-gas-hob-c830g/) is 900 mm wide with three brass burners and 6.0 kW, the highest power figure among VATTI hobs. Three pans at once means smoke across the whole width, so it goes under the hood with the most airflow, the [V960](/vatti-stellar-series-cooker-hood-v960/) at 3,690 m³/h and 1,700 Pa. The two are the same 90 cm size.

### High-floor condo with a long shared duct: C861G and V938

[![VATTI C861G gas hob](https://cdn.vattimalaysia.com/2026/08/vatti-magic-series-cooker-hob-c861g-front.webp)](/vatti-magic-series-cooker-hob-c861g/)
[![VATTI V938 cooker hood](https://cdn.vattimalaysia.com/2026/08/vatti-hidden-series-range-hood-v938-front.webp)](/vatti-hidden-series-range-hood-v938/)

High up, the duct is the problem: long, bent and shared with every unit on the riser. The [V938](/vatti-hidden-series-range-hood-v938/) pushes against it with 1,600 Pa and 3,650 m³/h, and sits inside the wall cabinet, which suits a condo kitchen that opens onto the living room. Below it, the [C861G](/vatti-magic-series-cooker-hob-c861g/) gives 4.8 kW at 65% thermal efficiency, and its burners flip up 90 degrees, so the glass wipes clean in one pass.

### Condo with no duct: VH-IC9-LA and V919

[![VATTI VH-IC9-LA induction and ceramic hob](https://cdn.vattimalaysia.com/2026/08/vatti-cooker-hob-vh-ic09al-front.webp)](/vatti-cooker-hob-vh-ic9-la/)
[![VATTI V919 cooker hood](https://cdn.vattimalaysia.com/2026/08/vatti-magic-series-cooker-hood-v919-front.webp)](/vatti-magic-series-cooker-hood-v919/)

When the wall cannot be drilled, the hood runs recycled and everything it misses stays in the kitchen. The [VH-IC9-LA](/vatti-cooker-hob-vh-ic9-la/) cooks with no flame, an induction zone of 2,000 W (2,300 W on booster) beside a ceramic zone of 1,000 / 2,200 W. Above it, the [V919](/vatti-magic-series-cooker-hood-v919/) moves 3,050 m³/h, takes 92% of the oil out, and has a delay-off function that keeps it running for a while after you switch it off.

### Open dry kitchen: C836G and V929

[![VATTI C836G gas hob](https://cdn.vattimalaysia.com/2026/08/vatti-flexi-hob-c836g-front.webp)](/vatti-flexi-hob-c836g/)
[![VATTI V929 cooker hood](https://cdn.vattimalaysia.com/2026/08/vatti-aetheris-series-cooker-hood-v929-front.webp)](/vatti-aetheris-series-cooker-hood-v929/)

In a kitchen open to the dining table, the hood is heard as much as used. The [V929](/vatti-aetheris-series-cooker-hood-v929/) is the quietest VATTI hood at 46.5 dB and still moves 3,125 m³/h at 1,300 Pa. The [C836G](/vatti-flexi-hob-c836g/) under it is 860 mm wide, 5.5 kW, and publishes 73% thermal efficiency, the highest among VATTI hobs. It is the pair VATTI names for Smart Auto Link: light the hob and the V929 starts by itself.

For the layout behind these kitchens, see our guide to the [wet kitchen and dry kitchen](/buying-guide/wet-kitchen-vs-dry-kitchen/).

## Hood and hob FAQs

**Should the hood be the same size as the hob?**
The hood should be at least as wide as the hob, and a little wider is better, because smoke from the outer burners rises at the edges. Every VATTI cooker hood is 895 to 898 mm wide, the same 90 cm size as VATTI''s widest hobs and wider than all the others.

**Do the hood and hob have to be the same brand?**
No. A hood vents whatever hob sits under it. The one thing that needs a matching pair is a hood that switches on when the hob is lit: on VATTI that is Smart Auto Link, and the pair VATTI names is the V929 hood with the C836G hob.

**How powerful should a hood be for a gas hob?**
The stronger the hob, the more airflow the hood needs. The strongest burners on VATTI gas hobs run from 4.5 to 6.0 kW, and every VATTI hood moves at least 1,860 m³/h; for daily wok frying on 5 kW or more, the V960 (3,690 m³/h), V938 (3,650 m³/h) and V919 (3,050 m³/h) lead the range.

**How high should the hood be above the hob?**
At least 650 mm for any VATTI hood, measured from the surface the pans stand on to the lowest part of the hood. Every VATTI hood manual gives that minimum and says to follow the hob''s own height requirement if it is larger. Confirm the height with your dealer before you drill.

**Can a ductless hood go over a gas hob?**
Yes. Every VATTI hood can run recycled through a honeycomb filter, which removes oil and smell, but it returns the heat and steam to the kitchen. For daily wok frying on a strong gas hob, a duct is better wherever the building allows one.

**What is a hood and hob set?**
A cooker hood and a hob chosen to work together: the hob cooks, the hood above it takes away the smoke, steam and oil. A good set matches on width, has a hood strong enough for the hob''s burners, and, on selected VATTI models, links so the hood starts when the hob is lit.

## Final thoughts

Match the width first, then the hood''s pull to the hob''s power, then decide where the smoke goes. With VATTI the width takes care of itself, so the real choice is a hood strong enough for the way you cook. To go deeper on either half, read our guides to the [best kitchen hood in Malaysia](/buying-guide/best-kitchen-hood-malaysia/) and the [best gas hob in Malaysia](/buying-guide/best-gas-hob-malaysia/), or compare the full ranges of [VATTI kitchen hoods](/kitchen-hood-in-malaysia/) and [VATTI cooker hobs](/cooker-hob-in-malaysia/).

[Compare VATTI kitchen hoods](/kitchen-hood-in-malaysia/)
', 2200, 10, 'Vatti Malaysia', 9140, '2026-12-05T12:00:00+08:00', '2026-12-05T12:00:00+08:00', 0, 1, 'en-MY', 'hood-and-hob');
INSERT INTO article_category (article_id, category_id, is_primary) VALUES (159, (SELECT id FROM blog_category WHERE slug = 'buying-guide'), 1);
