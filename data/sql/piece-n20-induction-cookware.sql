-- N20, induction cookware: which pots and pans work on an induction hob,
-- English edition (content schedule, January 2027). The Malay and Chinese
-- editions are translation-n20-induction-cookware-{ms,zh}.sql, sharing
-- translation_key 'induction-cookware'. Supports the hob pillar,
-- /cooker-hob-in-malaysia/, and the VH-IC9-LA.
--
-- Approved by the owner and published 1 January 2027.
--
-- Target (Ubersuggest MY en, 2026-12-31): `induction cookware` 720 (SD 22).
-- Supporting: induction pot 260 (SD 16), induction cookware compatible 260
-- (SD 18), induction cookware wok 260 (SD 20), induction cookware magnetic 110,
-- induction cookware symbol 90. Not targeted: ceramic vs induction (article
-- 20), induction cooker malaysia and vs gas (the gas stove comparison),
-- induction cooker problems (57) and induction vs electric (26). Search Console
-- (2026) has about 9 impressions for induction with pan, pot or cookware.
--
-- Results page (Ubersuggest SERP collected 2026-11-27; Firecrawl KL and pages
-- read 2026-12-31): AI Overview, a furniture shop's category page, product
-- packs, then Malaysian brand guides and US review sites. All give the magnet
-- test, the symbol, cast iron and steel, and "match the size". None gives a zone
-- diameter beside a pan rule, says what to do with the pots a Malaysian kitchen
-- already owns (claypot, aluminium pot, steamer, pressure cooker), explains why
-- a wok ring does not help, or offers a hob that takes both kinds of pot.
--
-- VATTI facts. The VH-IC9-LA is a hybrid: only its left zone is induction
-- (product_spec 458 to 460). VATTI publishes no zone diameter, minimum pan size,
-- cookware list or manual for it, and the page says so; nothing was estimated
-- from the pictures. ER3601T and ER5902T diameters and powers are
-- product_dimension and product_spec rows. The pan rule (thick, perfectly flat,
-- 25 mm wider than the marked circle; never cast iron or a rough bottom) is
-- section 7 of those two hobs' manuals and is labelled as theirs. The 225 mm
-- example is 200 + 25.
--
-- No other brand, price, running cost or installation copy. Outside sources are
-- in References at the foot of the page.
--
-- Cover: the VH-IC9-LA two-dishes picture, already on R2 as a product_feature
-- image, given an image row (9154) so an article can point at it.

INSERT INTO image (id, url, legacy_url, alt, width, height) VALUES
  (9154, 'https://cdn.vattimalaysia.com/2026/11/vh-ic9-la-two-dishes.webp', NULL,
   'A stainless steel pot of boiling water on the induction zone of a VATTI VH-IC9-LA hob, beside an enamelled pot of stew on its ceramic zone.', 1254, 715);

INSERT INTO article (id, slug, path, section, title, h1, meta_description, body_md, word_count, reading_minutes, author, featured_image_id, published_at, modified_at, schema_disabled, is_published, lang, translation_key)
VALUES (168, 'induction-cookware', 'buying-guide/induction-cookware', 'buying-guide',
'Induction Cookware: Which Pots and Pans Work on Induction',
'Induction Cookware: Which Pots and Pans Work on an Induction Hob',
'Induction cookware needs a flat base that a magnet sticks to. Test the pots you own, find the symbol, match the base to the zone and choose the right wok.',
'Induction cookware is any pot or pan with a flat base that a magnet sticks to. Cast iron, carbon steel and enamelled steel pass, stainless steel often does, and plain aluminium, copper, glass and clay do not. So test what you own before you buy anything: hold a fridge magnet to the base, look for the coil symbol, then check that the flat part fits the ring marked on the hob.

### Quick answer

- **Magnet test:** if a fridge magnet grips the base firmly, the pot is suitable for induction. If it does not stick, it is not.
- **Symbol:** a coil, drawn as a row of loops, stamped under the pot or printed on the box.
- **Base:** flat, and wide enough to cover the ring marked on the hob.
- **Wok:** flat-bottomed, in iron or steel. A round-bottomed wok belongs on gas.
- **Will not heat:** claypots, glass, copper and plain aluminium, unless a steel plate is built into the base.
- **Both kinds of pot at home:** a hob with one induction zone and one ceramic zone, such as the [VATTI VH-IC9-LA](/vatti-cooker-hob-vh-ic9-la/), saves you replacing everything.

[Ask us about your pots and hob](https://wa.me/60123366082)

## How to check whether a pot is induction cookware

### The magnet test

1. Turn the pot over and dry the base.
2. Put a fridge magnet on the middle of the base, then near the edge.
3. Pull gently. You want a firm grip in both places.

| What the magnet does | What it means |
| --- | --- |
| Grips firmly across the whole base | Works on induction |
| Grips in the middle only | Heats mainly where the magnet grips, so food may cook unevenly |
| Clings weakly or slides | May not be detected, or heats slowly |
| Does not stick | Will not heat on induction |

Test the base, not the side. Many pans have an aluminium or non-magnetic body with a steel plate under it, and it is the plate that does the work.

### The induction symbol

The induction cookware symbol looks like a coil: a row of loops on a line, often with the word "induction" under it. Look for it under the pot, on the box or in the maker''s leaflet, usually beside the marks for gas and ceramic hobs. No symbol does not rule a pot out. Older pots were often never marked, so let the magnet decide.

## Which materials work on induction?

An induction hob does not heat the glass and wait for the pot to warm up. It heats the metal in the base directly, and that needs a magnetic metal.

| Material | On induction | What to check |
| --- | --- | --- |
| Cast iron | Works | Heavy and rough underneath: lift it, never slide it across the glass |
| Carbon steel | Works | The base must be flat, which many woks are not |
| Enamelled steel or iron | Works | No chips or rust on the base |
| Stainless steel | Often works | Some grades are not magnetic, so test every pot |
| Non-stick or aluminium | Only with a steel plate in the base | Magnet on the base, not the side |
| Copper | Only with a magnetic base layer | Magnet on the base |
| Glass, claypot, stoneware | Does not work | Use gas only if the maker says the pot is safe on a flame |

If you are still choosing between the two kinds of glass hob, our guide to [induction or ceramic cookers](/buying-guide/which-is-better-induction-or-ceramic-cooker/) compares them.

## Pots Malaysian kitchens already own

Before you shop, take the magnet to your own cupboard. This is what usually turns up.

| Pot you own | On an induction zone | What to do |
| --- | --- | --- |
| Round-bottomed iron wok | Magnetic, but it rocks and touches the glass at one point | Keep it for gas |
| Flat-bottomed wok | Works if the magnet grips the flat part | Measure the flat part, not the rim |
| Thin aluminium curry or soup pot | Does not heat | Keep it for gas |
| Stainless steel stockpot | Often works | Test it; check the base has not bowed |
| Tiered steamer | Depends on the bottom pot only | Test the bottom pot |
| Pressure cooker | Steel ones often work, plain aluminium ones do not | Test the base and look for the symbol |
| Claypot | Does not heat | Keep it for gas |
| Non-stick frying pan | Depends on the plate under it | Magnet on the base |
| Stovetop kettle | Depends on the metal | Test the base |
| Rice cooker inner pot | Do not use it, even if a magnet sticks | It is shaped for its own cooker |

## Induction cookware for wok cooking

The wok is the pot most likely to fail, and the shape is usually the reason, not the metal. Most traditional woks are iron or carbon steel, so the magnet sticks. But an induction zone heats only the metal sitting on or just above the glass. A round base touches at one point, so the wok rocks and most of it stays cool. A wok ring does not fix that: it lifts the wok further from the glass.

Choose an induction wok by these four things:

- **A wide flat base.** That flat circle is the part that heats, so compare it with the ring on the hob. A 32 cm wok can have a much smaller flat base.
- **Iron or steel under the flat part.** Test it there, not on the side.
- **A base that stays flat.** Thin sheet steel can bow under high heat and start to rock.
- **A handle you can hold with one hand.** The wok stays down while you stir.

Then change the way you cook a little. Keep the wok on the glass and turn the food with a spatula, because the heat stops when the wok is lifted. Cook in smaller batches so the base stays hot. If you toss a wok over a high flame most nights, gas is still the better tool, and our comparison of the [induction cooker and gas stove](/buying-guide/induction-cooker-vs-gas-stove/) explains why. Many homes keep gas in the wet kitchen and induction in the dry one: see [wet kitchen and dry kitchen](/buying-guide/wet-kitchen-vs-dry-kitchen/).

## What pan size fits an induction hob?

Pan sizes are sold by the rim. An induction hob only cares about the flat base, which is smaller. Turn the pan over, measure the flat circle with a ruler, then measure the ring marked on the hob while the glass is cold. The base should cover the ring. A base much smaller than the ring may not be detected, and one much wider heats in the middle and stays cooler at the edge.

These are the zones on VATTI''s three electric hobs, with the zone diameters VATTI publishes for each model:

| VATTI hob | Zone | Power | Zone diameter | Magnetic pan needed? |
| --- | --- | --- | --- | --- |
| [VH-IC9-LA](/vatti-cooker-hob-vh-ic9-la/) | Left, induction | 2,000 W, 2,300 W on Booster | Not published: measure the ring | Yes |
| VH-IC9-LA | Right, ceramic | 1,000 / 2,200 W | Not published: measure the ring | No |
| [ER3601T](/ceramic-cooker-hob-er3601t/) | Two single ceramic zones | 1,200 W and 1,800 W | 165 mm and 200 mm | No |
| ER3601T | Dual ceramic zone | 1,000 / 2,200 W | 135 / 230 mm | No |
| [ER5902T](/ceramic-cooker-hob-er5902t/) | Three single ceramic zones | 1,200 W, 1,200 W and 1,800 W | 160 mm, 160 mm and 200 mm | No |
| ER5902T | Two dual ceramic zones | 700 / 1,700 W and 1,000 / 2,200 W | 120 / 200 mm and 130 / 230 mm | No |

For the two ceramic hobs, VATTI''s manuals also give a pan rule: a thick, perfectly flat base, 25 mm wider than the circle marked on the hob. On a 200 mm zone that is a pan with a 225 mm base. The rule is written for those ceramic hobs. VATTI publishes no minimum pan size for the VH-IC9-LA''s induction zone, so [ask us](https://wa.me/60123366082) before you buy a very small or very large pan for it.

## One hob for both kinds of pots: the VH-IC9-LA

[![VATTI VH-IC9-LA hob with an induction zone on the left and a ceramic zone on the right](https://cdn.vattimalaysia.com/2026/08/vatti-cooker-hob-vh-ic09al-front.webp)](/vatti-cooker-hob-vh-ic9-la/)

The [VATTI VH-IC9-LA](/vatti-cooker-hob-vh-ic9-la/) is not induction all the way across. The left zone is induction and the right zone is ceramic, on one 750 mm glass top, and both can run at once. The ceramic zone heats the glass, so the pan on it does not have to be magnetic. That gives your pots a simple order:

- **Passes the magnet test:** left zone, at 2,000 W, or 2,300 W on Booster for a faster boil.
- **Fails the test but has a smooth, flat base:** right zone, at 1,000 to 2,200 W. Aluminium and copper pans are typical.
- **Round, rough or uneven base:** neither zone. That covers round woks and rough claypots, which belong on gas.

A glass pot or a smooth-based claypot goes on the right zone only if its maker marks it for ceramic hobs.

Look after the glass on both sides. In the manuals for its ER3601T and ER5902T ceramic hobs, VATTI says never to use cast iron or a pan with a rough bottom, because they scratch. VATTI has not published a cookware list for the VH-IC9-LA, so ask before you put bare cast iron on it. The smooth base of an enamelled or stainless steel pot is the easier choice.

## What to check before buying induction cookware

- **Take a magnet to the shop.** It settles what the label does not.
- **Look for the coil symbol.** Check the base as well as the box.
- **Measure the flat base.** Compare it with the ring on your hob.
- **Lay a ruler across the base.** You should see no gap and feel no rocking.
- **Buy one pot first.** Try it on your own hob before you buy the set.
- **Fill the gaps only.** One saucepan, one frying pan and one flat-bottomed wok cover most meals, and some of them may already be in your cupboard.

## Induction cookware FAQs

**Does induction cookware have to be magnetic?**
Yes, at least in the base. The body can be aluminium or copper as long as a magnetic steel plate is built into the bottom. If a fridge magnet grips the base firmly, the pot works.

**Can I use a normal pot on an induction cooker?**
Yes, if a magnet sticks to its base and the base is flat. Many everyday stainless steel and enamel pots pass. Claypots, glass and plain aluminium pots do not.

**What happens if I use a non-induction pan on an induction hob?**
It does not heat. The hob finds no magnetic base, so the food stays cold, and depending on the model the zone beeps, shows a code or switches off.

**Why does my induction cooker not detect the pan?**
Check three things: the magnet grips the base, the base is flat and dry, and it covers the ring on the glass. If all three pass, try another pan that you know works. If that is not detected either, [ask us](https://wa.me/60123366082).

**Can induction cookware be used on a gas stove or a ceramic hob?**
Usually, yes. Most induction pots also work on gas and ceramic, because those only need the pot to take heat. Check the symbols under the pot for the maker''s own limits. One exception: VATTI''s manuals for the ER3601T and ER5902T ceramic hobs say never to use cast iron or a rough base.

**Does the base have to be perfectly flat?**
It should sit without rocking. A small dip may still heat, but unevenly. A pan that spins on the glass or shows light under a ruler has warped and is better kept for gas.

**Do induction converter discs work?**
They heat, but the disc becomes a hot plate and the pot warms from it, so you lose the quick response of induction. For a few non-magnetic pots, a ceramic zone or a gas burner is simpler.

**Why does my pan hum on induction?**
A light hum or buzz at high power is common, mostly from thin or layered bases. Turning the power down or using a heavier pan usually quietens it.

**Is every glass-top electric hob an induction hob?**
No. A ceramic hob looks the same, but its zone glows red and heats a flat pan whether or not it is magnetic. An induction hob does not heat a pan that a magnet will not stick to.

## Final thoughts

Test before you buy. A fridge magnet and a ruler will tell you which of your pots work on induction, and you may need to replace only a few. Keep the round wok and the claypot for gas, choose a flat-bottomed wok for the induction zone, and match the base to the ring on the glass. For more on the hob itself, read our guides to [induction cooker problems](/buying-guide/induction-cooker-problems/) and the [difference between induction and electric cookers](/buying-guide/difference-between-induction-and-electric-cooker/). To compare the hobs, see VATTI''s [electric hobs](/electric-hob-in-malaysia/), or the [cooker hob page](/cooker-hob-in-malaysia/) for gas.

[Compare VATTI cooker hobs](/cooker-hob-in-malaysia/)

## References

- U.S. Department of Energy, [Making the Switch to Induction Stoves or Cooktops](https://www.energy.gov/articles/making-switch-induction-stoves-or-cooktops): flat-bottomed, magnetic pans, and heating that stops when the pan is lifted.
- CHOICE, [How to buy the right pots and pans for induction cooking](https://www.choice.com.au/home-and-living/kitchen/cookware/buying-guides/induction-cookware): materials, the magnet test across the whole base, steel plates under aluminium pans, and pan noise.
- VATTI, instruction manuals for the [ER3601T](https://cdn.vattimalaysia.com/2024/08/ER3601T-Instructioin-Manual.pdf) and [ER5902T](https://cdn.vattimalaysia.com/2024/08/ER5902T-Instruction-Manual.pdf) ceramic hobs, section 7: flat, thick bases, the 25 mm rule, and no cast iron or rough bottoms.
', 2169, 10, 'Vatti Malaysia', 9154, '2027-01-01T12:23:00+08:00', '2027-01-01T12:23:00+08:00', 0, 1, 'en-MY', 'induction-cookware');
INSERT INTO article_category (article_id, category_id, is_primary) VALUES (168, (SELECT id FROM blog_category WHERE slug = 'buying-guide'), 1);

-- Body pictures: 1344 x 752, no brand and no text, on R2 under 2027/01/. The ms
-- and zh files place the same three images.

INSERT INTO image (id, url, legacy_url, alt, width, height) VALUES
  (9155, 'https://cdn.vattimalaysia.com/2027/01/induction-cookware-magnet-test.webp', NULL,
   'A red magnet stuck to the base of an upturned stainless steel pot, with a hand letting go of it.', 1344, 752),
  (9156, 'https://cdn.vattimalaysia.com/2027/01/induction-wok-flat-and-round-base.webp', NULL,
   'Two woks side by side on a glass surface: a flat-bottomed wok sitting level and a round-bottomed wok tilting to one side.', 1344, 752),
  (9157, 'https://cdn.vattimalaysia.com/2027/01/measure-pan-base-for-induction.webp', NULL,
   'A ruler laid across the flat base of an upturned saucepan to measure its width.', 1344, 752);
UPDATE article SET body_md = replace(replace(replace(body_md,
  '### The magnet test' || char(10) || char(10),
  '### The magnet test' || char(10) || char(10) || '![A red magnet stuck to the base of an upturned stainless steel pot, with a hand letting go of it.](https://cdn.vattimalaysia.com/2027/01/induction-cookware-magnet-test.webp)' || char(10) || char(10)),
  '## Induction cookware for wok cooking' || char(10) || char(10),
  '## Induction cookware for wok cooking' || char(10) || char(10) || '![Two woks side by side on a glass surface: a flat-bottomed wok sitting level and a round-bottomed wok tilting to one side.](https://cdn.vattimalaysia.com/2027/01/induction-wok-flat-and-round-base.webp)' || char(10) || char(10)),
  '## What pan size fits an induction hob?' || char(10) || char(10),
  '## What pan size fits an induction hob?' || char(10) || char(10) || '![A ruler laid across the flat base of an upturned saucepan to measure its width.](https://cdn.vattimalaysia.com/2027/01/measure-pan-base-for-induction.webp)' || char(10) || char(10))
  WHERE id = 168 AND lang = 'en-MY';
INSERT INTO article_image (article_id, image_id, position) VALUES (168, 9155, 1), (168, 9156, 2), (168, 9157, 3);
