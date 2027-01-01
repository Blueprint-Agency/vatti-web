-- Content schedule improvement 19 (2026-12-08): merge the two hood sizing posts.
--
-- tips-tricks/what-hood-size-do-i-need (id 105) folds into
-- tips-tricks/how-to-measure-suction-power (id 99), which keeps its URL and
-- now covers both halves of the choice: width, then suction. This file must
-- sort after refresh-tier1-2026-11-hoods.sql, which last rewrote id 99; that
-- is the whole reason for its name.
--
-- Search Console (sc-domain, 8 Sep to 7 Dec 2026), the baseline to re-check
-- from mid January:
--   id 99, suction: about 250 impressions, 1 click. kitchen hood suction power
--     37 at 4.8, hood suction power 30 at 4.6, suction hood 19 at 5.1, range
--     hood suction power 18 at 18.6.
--   id 105, size: 5 impressions, 0 clicks, all long questions ("how do i
--     choose the right cooker hood size for my hob?", 3 at 9.7).
--   Size queries site-wide go to the hood category page instead: hood size 24
--     at 9.0, kitchen hood size 7 at 10.4, cooker hood size 7 at 11.0, kitchen
--     hood small size 7 at 2.6. So the suction URL is the stronger page and the
--     survivor (playbook section 3: fold into the stronger page, 301 the other).
--
-- Target: kitchen hood size (110, SD 43), cooker hood size (110), range hood
-- size (110), Ubersuggest MY en 2026-12-08, beside the suction terms the page
-- already ranks for. The title leads with kitchen hood size and keeps suction
-- power; the H1 keeps the exact kitchen hood suction power phrase.
--
-- Page one (Ubersuggest MY, 2026-12-08; web search the same day): Pinterest
-- size charts, an AI Overview, popular-products packs, People Also Ask and a
-- video. Behind them, retailer and brand buying guides that all give the same
-- rule (the hood at least as wide as the hob, ideally wider) and a 60, 90 or
-- 120 cm list, and spec listings quoting airflow and Pa with no way to read
-- them. None gives a model-by-model width and depth beside airflow and
-- pressure, which is what this page adds.
--
-- Taken from id 105: the width rule and the capture-zone reasoning, how to
-- measure the hob, and its diagram (image 585, on R2 since the import).
-- Left behind: the mounting-height figures (65 to 75 cm, 55 to 65 cm: generic
-- installation copy, and VATTI publishes each hood's own clearance on its
-- page), the 100 cm+ and inch sizes (VATTI makes neither), and "650 to 800
-- m³/h works well", which contradicted the airflow table below.
--
-- Every VATTI figure is product_dimension (width, depth) or product_facet
-- (airflow, pressure). Hob widths are product_dimension, as in N17. No price,
-- running cost, installation copy or rival brand. English only: the size post
-- had no translations, and the Malay and Chinese editions are Phase 4.

UPDATE article SET
  title = 'Kitchen Hood Size and Suction Power Guide',
  h1 = 'Kitchen Hood Size and Suction Power: How to Measure What You Need',
  meta_description = 'A kitchen hood should be at least as wide as the hob. Suction is airflow (m³/h) plus pressure (Pa). Size both for your kitchen, with every VATTI hood''s figures.',
  word_count = 2370,
  reading_minutes = 12,
  modified_at = '2026-12-08T12:00:00+08:00',
  body_md = 'Choose a kitchen hood at least as wide as your hob, a little wider if the wall allows: every VATTI hood is a 90 cm hood, 895 to 898 mm across. Then match its suction, two figures read together: airflow in m³/h, set by your kitchen''s size and cooking, and air pressure in Pa, set by your duct.

Showrooms sell hoods on **big suction numbers**: 1,500 m³/h, 2,500 m³/h, sometimes far higher. A bigger number does not guarantee a better hood, and a strong hood that is narrower than the hob still lets smoke past its edges. This guide covers both halves of the choice: the size of the hood, then how much suction your kitchen needs and how to test it at home.

![How to Measure the Suction Power of a Kitchen Hood](https://cdn.vattimalaysia.com/2026/05/How-to-Measure-the-Suction-Power-of-a-Kitchen-Hood.webp)

### Quick answer

- **Hood size:** At least as wide as the hob, and a little wider is better. Every VATTI hood is 895 to 898 mm wide; VATTI hobs are 580 to 900 mm.

- **Hood depth:** VATTI hoods come out 315 mm (V995) to 500 mm (V931 and V937) from the wall, so check the space between your wall cabinets.

- **What suction power means:** Two figures together: airflow in m³/h (how much air the hood moves) and air pressure in Pa (how hard it pushes that air through filters and ducting).

- **How much airflow you need:** Multiply the kitchen''s volume (length × width × height in metres) by 10 to 15 air changes an hour, then allow three to four times that for daily wok cooking.

- **Air pressure for condos:** Long shared ducts in high-rise units call for 1,000 Pa or more.

- **How to test at home:** On full speed, a tissue held under the filter should cling, and incense smoke or kettle steam should rise straight into the hood.

[Ask us which hood size and suction suit your kitchen](https://wa.me/60123366082)

## What size kitchen hood do I need?

Your kitchen hood should be **at least as wide as your hob, and ideally a little wider**. A hood catches smoke over the area it covers, its capture zone. Smoke from the outer burners rises at the edges of the hob, so a hood narrower than the hob lets it past and into the room, however strong the motor. Over time that means greasy walls and cabinets and smells that linger.

![A diagram of a 90 cm VATTI hood over a narrower hob, with dotted lines showing the hood wider than the hob on both sides, under the heading What Hood Size Do I Need?](https://cdn.vattimalaysia.com/2026/06/hood-size-hero.webp)

So a 90 cm hob takes a 90 cm hood at the least. Hoods are commonly sold in 60, 90 and 120 cm widths; every VATTI hood is the 90 cm size. A wider hood never hurts if the wall has room for it. What to avoid is the opposite: a 60 cm hood over a 90 cm hob always leaves gaps at the sides.

## How to measure your hob for a kitchen hood

Measure the **full width of the hob**, from outer edge to outer edge, with a tape measure. That is the smallest hood width to consider.

1. **Measure the hob.** Edge to edge across its top, in millimetres.
2. **Measure the wall.** The width free above the hob, between any wall cabinets, windows or corners either side.
3. **Check the depth.** How far the hood may come out from the wall without crowding the cabinets beside it or the person cooking.
4. **Compare with the product page.** Every VATTI hood page gives the model''s own width and depth, and the minimum height above the hob from its manual: 650 mm, or the hob''s own requirement if that is larger. Confirm the height with your dealer before you drill.

VATTI''s twelve hobs run from 580 mm (the [ER3601T](/ceramic-cooker-hob-er3601t/)) to 900 mm (the [C830G](/vatti-3-burner-gas-hob-c830g/) and [ER5902T](/ceramic-cooker-hob-er5902t/)). Every one is the 90 cm size or smaller, so each suits a 90 cm VATTI hood; against the two 900 mm hobs the hood is 2 to 5 mm narrower, within the same nominal size. Our guide to [matching a hood and hob](/buying-guide/hood-and-hob/) lists each hob''s width against the hood.

## VATTI kitchen hood sizes, with suction

Every VATTI hood is the same 90 cm size, so width does not separate them. Depth and suction do. Each figure is from the model''s own drawing and spec sheet:

| Hood | Width | Depth | Airflow | Air pressure |
| --- | --- | --- | --- | --- |
| [V919](/vatti-magic-series-cooker-hood-v919/) | 896 mm | 330 mm with the front panel open (315 mm at the chimney, 215 mm body) | 3,050 m³/h | 1,300 Pa |
| [V960](/vatti-stellar-series-cooker-hood-v960/) | 896 mm | 320 mm at the chimney (225 mm front body, 350 mm with the panel open) | 3,690 m³/h | 1,700 Pa |
| [V959](/vatti-cooker-hood-v959/) | 896 mm | 324 mm | 2,825 m³/h | 1,100 Pa |
| [V995](/slim-series-type-range-hood-v995/) | 898 mm | 315 mm | 2,050 m³/h | 450 Pa |
| [V998](/vatti-smart-oxygen-range-hood-v998/) | 898 mm | 320 mm | 2,850 m³/h | 1,250 Pa |
| [V938](/vatti-hidden-series-range-hood-v938/) | 896 mm | 321 mm (362 mm with the canopy open) | 3,650 m³/h | 1,600 Pa |
| [V929](/vatti-aetheris-series-cooker-hood-v929/) | 896 mm | 354 mm | 3,125 m³/h | 1,300 Pa |
| [V997](/vatti-range-hood-v997/) | 896 mm | 360 mm | 2,800 m³/h | 1,200 Pa |
| [V917](/vatti-cooker-hood-v917-carbon-grey/) | 896 mm | 367 mm (305 mm at the chimney; allow at least 330 mm of cabinet depth) | 2,250 m³/h | 900 Pa |
| [V999](/athena-series-lifting-type-range-hood-v999/) | 895 mm | 400 mm | 2,500 m³/h | 1,000 Pa |
| [V993](/athena-series-lifting-type-range-hood-v993/) | 896 mm | 420 mm | 2,500 m³/h | 850 Pa |
| [V931](/artemis-series-t-type-range-hood-v931/) | 896 mm | 500 mm | 1,860 m³/h | 420 Pa |
| [V937](/triple-intake-series-t-type-cooker-hood-v937/) | 896 mm | 500 mm | 2,500 m³/h | 1,050 Pa |

The rest of this guide is about reading the last two columns.

## What does suction power actually mean?

When people say suction power, they mean how strongly a kitchen hood pulls smoke and air away from the hob. That strength comes from two things: **how much air the hood can move** and **how forcefully it can move that air** past filters, ducting and bends.

In Malaysia this matters more than most homeowners realise. **High-rise condos often use long, shared service ducts**, and landed homes have ducts of different lengths to an outside wall. A hood with strong airflow on paper can still underperform if it lacks the pressure to push air through those real conditions.

## The two suction numbers on the spec sheet

- **Airflow (m³/h):** Cubic metres of air moved per hour at full speed. The higher the number, the more air the motor shifts. Airflow is the most quoted figure, but on its own it does not tell the full story.

- **Air pressure (Pa):** Measured in pascals, it tells you how forcefully the hood pushes air against resistance. Filters, long duct runs, bends and wind at the outlet all reduce airflow, and a hood with high pressure keeps pulling through them. VATTI hoods run from 420 Pa to 1,700 Pa. In a condo, this number matters even more than airflow.

## How to work out the suction your kitchen needs

The standard method is to multiply your kitchen''s volume by the number of air changes an hour you want. For kitchens, that is **10 to 15 air changes an hour**, depending on how hard you cook.

1. **Measure the kitchen.** Note the length, width and ceiling height in metres, for example 3 m × 4 m × 2.7 m.
2. **Work out the volume.** 3 × 4 × 2.7 = 32.4 cubic metres.
3. **Apply the air change rate.** 32.4 × 10 = 324 m³/h for light cooking, and 32.4 × 15 = 486 m³/h for heavier cooking.
4. **Add a Malaysian cooking allowance.** Those baselines assume mild cooking. For wok stir-frying, deep-frying and grilling, multiply by three or four: four times the light figure, or three times the heavier one. The same 32.4 m³ kitchen used for daily wok cooking realistically needs around 1,300 to 1,500 m³/h.

That is why most hoods sold for Malaysian kitchens are rated well above 1,500 m³/h: local cooking produces far more smoke and oil than the baseline formula assumes.

## How hood airflow figures are measured

Not every airflow figure is measured the same way, which is why two hoods with the same headline number can perform differently at home.

- **Maximum airflow:** The fan is measured with nothing in its way, no filter and no duct. It gives the biggest number, and it is the figure most often printed in marketing.

- **Airflow against resistance:** The hood is tested with its filters in place and a duct attached. The figure is lower, but it is closer to what you will get in a real kitchen.

When you compare two models, look at the air pressure as well as the airflow. A hood with a high pressure figure loses less of its airflow once the duct and filter are in the way. If a spec sheet does not say how its airflow was measured, ask.

## How to test the suction power of a hood at home

You cannot measure exact m³/h or Pa without lab equipment, but four quick checks tell you whether a hood is doing its job:

- **The tissue test:** Turn the hood to its highest setting and hold a piece of tissue just under the filter. It should cling firmly. If it drops away, the hood is underpowered or the filter is clogged.

- **The incense or steam test:** Light a stick of incense, or boil a kettle, directly under the hood on full speed. The smoke or steam should be drawn up cleanly, not drift sideways or hover.

- **The smoke clearance test:** After a heavy stir-fry, time how long the hood takes to clear the visible smoke. A well-sized hood should clear most of it within 30 to 60 seconds.

- **The side-leak check:** Hold your hand near the edge of the hood while it runs. You should feel air drawn upward. Air spilling sideways means the hood is too narrow for the hob or short on pressure.

If a hood that used to pass these tests now fails them, clean the filter first. See [how to clean a kitchen hood filter](/tips-tricks/how-to-clean-kitchen-hood-filter/).

## Recommended suction power for Malaysian kitchens

These benchmarks are based on Malaysian cooking habits and kitchen layouts. Use them as a starting point when comparing models:

| Cooking style | Recommended airflow (m³/h) | Recommended air pressure (Pa) |
| --- | --- | --- |
| Light cooking (occasional stir-fry, mainly boiling and reheating) | 800 to 1,000 | 400 to 600 |
| Average family wok cooking | 1,000 to 1,500 | 600 to 800 |
| Heavy daily Asian cooking (deep-frying, grilling, daily wok) | 1,500 to 2,500 | 800 to 1,300 |
| High-rise condo (any cooking style, long shared duct) | 1,200 to 2,000 | 1,000 and above (prioritise this) |

How the VATTI range lines up against that table: for tight spaces and lighter cooking, the [VATTI Slim Series V995](/slim-series-type-range-hood-v995/) gives 2,050 m³/h at 450 Pa. For heavy daily cooking across a wide hob, the [VATTI Triple Intake V937](/triple-intake-series-t-type-cooker-hood-v937/) delivers 2,500 m³/h at 1,050 Pa. For heavy wok cooking and open kitchens, the [VATTI Aetheris V929](/vatti-aetheris-series-cooker-hood-v929/) moves 3,125 m³/h at 1,300 Pa. For long ducts and high-rise units, the [VATTI Stellar V960](/vatti-stellar-series-cooker-hood-v960/) has the highest airflow and pressure in the range, 3,690 m³/h and 1,700 Pa.

[![VATTI V995 cooker hood](https://cdn.vattimalaysia.com/2026/08/slim-series-type-range-hood-v995-front.webp)](/slim-series-type-range-hood-v995/)
[![VATTI V937 cooker hood](https://cdn.vattimalaysia.com/2023/11/VATTI_V937_front_NEW.webp)](/triple-intake-series-t-type-cooker-hood-v937/)
[![VATTI V929 cooker hood](https://cdn.vattimalaysia.com/2026/08/vatti-aetheris-series-cooker-hood-v929-front.webp)](/vatti-aetheris-series-cooker-hood-v929/)
[![VATTI V960 cooker hood](https://cdn.vattimalaysia.com/2026/08/vatti-stellar-series-cooker-hood-v960-front.webp)](/vatti-stellar-series-cooker-hood-v960/)

## Other factors that affect real-world suction

Even with the right size and figures on paper, a hood''s real performance depends on the kitchen it works in:

- **Duct length and bends:** Every metre of duct and every bend takes away some of the airflow. The longer and more winding the run, the more air pressure the hood needs.

- **Filter type and condition:** Baffle filters let air through more freely than mesh, but both clog with oil, and a grease-loaded filter can halve the real suction.

- **Distance from the pan:** The further the hood sits above the hob, the more smoke escapes before it is caught, whatever the motor''s rating. Every VATTI hood manual sets a 650 mm minimum, so do not go lower than that, or much higher than you need to.

- **Hood width against hob width:** A 60 cm hood over a 90 cm hob lets smoke escape at the sides, which is why size comes first in this guide.

- **Motor type:** A BLDC (brushless DC) motor holds its suction more consistently over the years than a conventional motor.

- **Canopy design:** A hood with a wide capture area and well-shaped airflow can outperform a higher-rated hood with a poor design.

## Kitchen hood size and suction power FAQs

**How do I choose the right cooker hood size for my hob?**
Measure the hob from edge to edge and choose a hood at least that wide, a little wider if the wall has room. Then check the depth against your cabinets and the airflow and pressure against your kitchen and duct.

**What size hood do I need for a 90 cm hob?**
A 90 cm hood at the least. Every VATTI hood is 895 to 898 mm wide. The two widest VATTI hobs, the [C830G](/vatti-3-burner-gas-hob-c830g/) and [ER5902T](/ceramic-cooker-hob-er5902t/), are 900 mm: the same 90 cm size, with the hood 2 to 5 mm narrower.

**Is a 90 cm hood too big for a 60 cm hob?**
No. A hood wider than the hob is the right way round, as long as the wall between your cabinets fits it. Over the 580 mm [ER3601T](/ceramic-cooker-hob-er3601t/), a VATTI hood reaches about 16 cm past each side.

**How high should a kitchen hood be above the hob?**
At least 650 mm for any VATTI hood, measured from the surface the pans stand on to the lowest part of the hood. Every VATTI hood manual gives that minimum and says to follow the hob''s own height requirement if it is larger. Confirm the height with your dealer before you drill.

**What is a good suction power for a kitchen hood in Malaysia?**
For average family wok cooking, aim for 1,000 to 1,500 m³/h. For heavy daily frying, 1,500 m³/h and above. In a high-rise condo with a long shared duct, look for 1,000 Pa of air pressure or more as well.

**Is a higher m³/h always better?**
Not on its own. A hood with high airflow but low pressure loses much of that airflow once filters and a long duct are in the way. Compare the two figures together.

**What is the difference between m³/h and Pa?**
m³/h is the volume of air the hood moves in an hour. Pa is the pressure it can push that air with. Airflow tells you how much, pressure tells you how far.

**How do I convert CFM to m³/h?**
Multiply CFM by 1.7. A hood rated at 600 CFM moves about 1,020 m³/h.

**Why has my hood lost suction?**
Usually a clogged grease filter or oil built up on the fan. Wash the filter, run the auto-clean cycle if the hood has one, and if suction is still weak, have the duct checked. Our guide to [range hood maintenance](/tips-tricks/range-hood-maintenance/) covers the routine.

## Choosing a kitchen hood size and suction power

Size the hood first: at least as wide as the hob, with a depth that suits your cabinets. Then size its suction: airflow for your kitchen''s volume and the way you cook, with extra weight on pressure if you live in a condo. To compare every model''s figures side by side, see the [VATTI kitchen hoods in Malaysia](/kitchen-hood-in-malaysia/), or send us your hob width, kitchen size and cooking style for a recommendation.

[Ask us to match a hood to your kitchen](https://wa.me/60123366082)

[Explore VATTI Kitchen Hood](/kitchen-hood-in-malaysia/)'
WHERE path = 'tips-tricks/how-to-measure-suction-power' AND lang = 'en-MY';

-- ── merge: the hood size post (2026-12-08) ──────────────────────────────────
UPDATE article SET is_published = 0 WHERE path = 'tips-tricks/what-hood-size-do-i-need' AND lang = 'en-MY';
INSERT INTO redirect (from_path, to_path, code) VALUES
  ('/tips-tricks/what-hood-size-do-i-need/', '/tips-tricks/how-to-measure-suction-power/', 301);
