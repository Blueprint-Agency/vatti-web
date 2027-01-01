-- N22, how to clean an oven, English edition (content schedule, January 2027).
-- The Malay and Chinese editions are
-- translation-n22-how-to-clean-an-oven-{ms,zh}.sql, sharing translation_key
-- 'how-to-clean-an-oven'. Supports the oven pillar,
-- /combi-and-steam-oven-in-malaysia/, and the O7559, VA05 and VA06.
--
-- Published 2027-01-01 on the owner's approval, with the old oven racks article
-- retired into it: see refresh-n22-oven-racks-merge.sql.
--
-- Target (Ubersuggest MY en, 2027-01-01): `how to clean an oven` / `clean oven`
-- 260 (SD 28). Supporting: clean oven with baking soda 260 (SD 33), oven cleaner
-- 260 (SD 12, shopping intent, so a section only), oven cleaner with baking soda
-- 30, and the steam, no-chemicals and dishwasher tablet searches at about 10.
--
-- Oven racks article (id 37): 0 clicks and 1 impression in Search Console from
-- 1 Sep 2025 to 31 Dec 2026, so nothing is lost by merging. Its soapy soak and
-- drying advice is in the racks section; its vinegar, baking soda, steel wool and
-- dishwasher advice is not, because the manuals rule those out or are silent.
--
-- Results page (owner's collection 2026-12-02; pages read 2027-01-01): AI
-- Overview, short videos, People Also Ask, a video, a forum, a home site and
-- appliance makers' guides. They cover racks, glass, baking soda and vinegar.
-- None says what changes between an enamel and a stainless steam cavity, or
-- covers the water tank, the seal without detergent, or Malaysian dishes.
--
-- VATTI facts, all read in the PDFs the product pages link to: O7559 pages 2 to
-- 4, 6 to 8; VA05 pages 3 to 5, 8, 12, 24, 25; VA06 pages 3 to 5, 9, 14, 22, 26, 27;
-- M626 page 14. Descaling: neither combi manual gives steps or a
-- schedule. The owner's answer on 2027-01-01 was to leave it for now, so the page
-- asks readers who see scale to message us.
--
-- No other brand, price, running cost or installation copy. Outside sources are
-- in References at the foot of the page.
--
-- Cover: the old racks article's own photo. The steam clean picture is the VA06
-- product feature's; it has no image row of its own, so it gets one here (9163).

INSERT INTO image (id, url, legacy_url, alt, width, height) VALUES
  (9163, 'https://cdn.vattimalaysia.com/2026/08/va06-auto-clean.webp', NULL,
   'A combi oven cavity in two halves: steam and heat loosening the grease on the left, brown grease spots still on the back wall on the right', 1040, 533);

INSERT INTO article (id, slug, path, section, title, h1, meta_description, body_md, word_count, reading_minutes, author, featured_image_id, published_at, modified_at, schema_disabled, is_published, lang, translation_key, featured_image_alt)
VALUES (174, 'how-to-clean-an-oven', 'tips-tricks/how-to-clean-an-oven', 'tips-tricks',
'How to Clean an Oven: Grease, Racks, Glass and Baking Soda',
'How to Clean an Oven Without Damaging It',
'How to clean an oven safely: cool it, wipe with soapy water, then tackle burnt grease, racks, door glass and seal. See when baking soda or vinegar is ruled out.',
'To clean an oven, let it cool, switch it off at the wall, take out the racks and wipe the inside with a soft cloth and a little neutral washing-up liquid. Wipe the soap away and dry it well. What you do about burnt-on grease depends on the oven: VATTI''s combi ovens have their own steam clean, while an enamel oven may allow a product made for ovens. Check the manual before you use baking soda or vinegar.

### Quick answer

- **Every oven:** Cool, switch off, wipe with a soft cloth and neutral washing-up liquid, wipe again with plain water, then dry.
- **Burnt-on grease in a VATTI combi oven:** Wipe up the spills first, then run the steam clean and wipe again.
- **Burnt-on grease in the VATTI O7559:** Use a product made for ovens and follow its label.
- **Racks:** Soak in warm soapy water, rub with a soft sponge, rinse and dry.
- **Door seal:** Wipe with a sponge and warm water only.
- **Do not use:** Steel wool, scouring pads, vinegar, or foil on the oven floor. Baking soda is ruled out inside VATTI''s combi ovens.
- **How often:** After use if you can, and a full wipe-down once a week if you roast or grill often.

[Ask us about cleaning your VATTI oven on WhatsApp](https://wa.me/60123366082)

## Before you clean an oven: cool it, switch it off, open a window

1. **Let it cool to room temperature.** The walls and heating elements stay hot long after cooking, and cold water on hot door glass can break it.
2. **Switch it off at the wall.** VATTI''s manuals say to disconnect the oven from the power before any cleaning. If you cannot reach the switch, use the breaker.
3. **Open a window and turn on the cooker hood.** Put on gloves if you are using anything stronger than washing-up liquid.
4. **Use one product at a time.** Bleach mixed with vinegar, lemon juice, ammonia or oven cleaner gives off poisonous gas. Rinse one product away completely before you try another.
5. **Keep children away** until everything is wiped, dry and put away.

## What VATTI''s manuals say about cleaning each oven

The inside of the oven decides the method. The O7559 has an enamel cavity. The manuals for the two combi ovens describe a stainless steel one, with stricter rules.

| | [O7559 air fryer oven](/vatti-built-in-air-fryer-oven-07559/) | [VA05 combi oven](/built-in-combi-oven-va05/) | [VA06 combi oven](/vatti-magic-series-combi-oven-va06/) |
| --- | --- | --- | --- |
| Inside | Enamel | Stainless steel, its manual says | Stainless steel, its manual says |
| Everyday clean | Damp soft cloth with soap, wipe the soap away, dry | Neutral detergent and a wet cloth, once cool | Neutral detergent and a wet cloth, once cool |
| Cleaning function | None in its manual | Steam self-clean, and a separate drying function | Steam clean, and a separate drying function |
| Tough grease | A product made for ovens, used as its label says | Steam self-clean, then neutral detergent | Steam clean, then neutral detergent |
| Never use inside | Cleaning powders, abrasive sponges, acids such as limescale remover | Cleaners with alkali, soda, acid or chlorine, cleaning sprays, dishwasher cleaners, scouring pads, wire brushes | The same list as the VA05 |
| Door glass | Non-abrasive product and sponge. The door comes off | Neutral detergent, no steel wool, dry with a cloth | Neutral detergent, no steel wool, dry with a cloth |
| Door seal | Nothing abrasive | Warm water only, then dry | Warm water only, then dry |
| Water tank | None | Empty it after every use | Empty it after every use |

All three manuals also say not to use a steam cleaner, meaning a separate machine that sprays steam. The steam clean built into the combi ovens is different, and is there to be used.

[![VATTI O7559 built-in air fryer oven](https://cdn.vattimalaysia.com/2024/08/Built-in-air-fryer-oven-07559-product-photo.webp)](/vatti-built-in-air-fryer-oven-07559/)
[![VATTI VA05 built-in combi oven](https://cdn.vattimalaysia.com/2026/08/built-in-combi-oven-va05-front.webp)](/built-in-combi-oven-va05/)
[![VATTI VA06 combi oven](https://cdn.vattimalaysia.com/2026/08/vatti-magic-series-combi-oven-va06-front.webp)](/vatti-magic-series-combi-oven-va06/)

## How to clean an oven step by step

This is the basic clean, and it suits all three ovens. You need two soft cloths, a soft sponge and neutral washing-up liquid.

1. With the oven cool and switched off, take out the racks and trays.
2. Pick up crumbs and loose burnt bits with a dry cloth or paper towel.
3. Put a few drops of washing-up liquid on a damp cloth. Wipe the ceiling first, then the walls, then the floor. Go gently around the heating elements and the fan cover.
4. For a stuck spot, lay the damp, soapy cloth on it for a few minutes until it softens, then wipe. Do not scrape it with metal.
5. Wipe again with a clean damp cloth until no soap is left.
6. Dry with a soft cloth and leave the door open until the inside is fully dry.

### Door glass

Wipe the glass with neutral washing-up liquid on a soft sponge, then dry it. Harsh abrasive cleaners and metal scrapers can scratch the glass, and scratched glass can shatter.

The O7559''s door comes off for a deeper clean. Open it fully, lift and turn the small lever on each hinge, then pull the door towards you, holding it with both hands. Page 7 of its manual shows this in pictures, along with how to take out the inner glass.

### Door seal

The seal keeps heat and steam in. On the VA05 and VA06, wipe it after each use with a sponge and warm water, then dry it. Leave out the detergent, because the manual says some ingredients can corrode the seal. If the seal is cracked or torn, it needs replacing. The O7559''s manual says to stop using the oven until a damaged seal is repaired.

## How to steam clean a combi oven

If you were going to put a bowl of steaming water in the oven, the VA05 and VA06 do that job for you. Steam softens the grease, and then you wipe it off.

![A combi oven cavity in two halves: steam and heat loosening the grease on the left, brown grease spots still on the back wall on the right](https://cdn.vattimalaysia.com/2026/08/va06-auto-clean.webp)

1. With the oven cool and switched off at the wall, wipe up any spills. Both manuals ask for this before the steam clean. Take out the trays and racks so that you can reach the walls.
2. Dry your hands and switch the power back on. Press the power key, then the water tank key, and the tank springs out. Fill it with clean water, no higher than the MAX line, and push it back in.
3. Close the door and choose the function. **VA05:** press the additional functions key, turn the knob until the bottle icon lights up, then press the knob. The display in its manual shows 30 minutes. **VA06:** press AUXILIARY, use the arrows to choose clean, then press OK. Its manual gives no time.
4. Keep away from the hot air vent. When it ends, stand back as you open the door, because hot steam comes out.
5. Let the oven cool. Press the water tank key, pour out the water that is left and push the tank back in. Then switch the oven off at the wall.
6. Wipe the softened grease away. Use neutral detergent on what is left, then a clean damp cloth.
7. With dry hands, switch the power back on, close the door and run the drying function. Or leave the power off and the door open until the inside is dry. Drying is the water drop icon on the VA05, set to 20 minutes on its display, and is under AUXILIARY on the VA06.

### The water tank and limescale

Empty the tank after every use, before you switch off at the wall, because its key needs power. Water left in it can overflow into the cabinet, form condensation or grow bacteria.

Neither manual gives descaling steps, and both rule out acid cleaners. So do not put vinegar, citric acid or descaler in the tank. If you see white scale, [send us a photo](https://wa.me/60123366082) and we will advise you for your model.

## How to clean an oven with baking soda

Do not use this method inside a VATTI oven. The VA05 and VA06 manuals rule out cleaners that contain soda. The O7559 manual does not name baking soda, but it does rule out cleaning powders and abrasive detergents.

If you have another oven with an enamel cavity, and its manual allows baking soda, this is the usual method:

1. Cool the oven, switch it off and take out the racks.
2. Mix about half a cup of baking soda with 3 tablespoons of water into a paste.
3. Wearing gloves, spread it on the greasy areas. Keep it off the heating elements, the fan, the door seal and any vents.
4. Leave it overnight.
5. Wipe it away with a wet sponge. Rinse the sponge often and repeat until no white powder is left.
6. Dry the oven well.

Many guides, including the two we list for this method, add a vinegar spray, steel wool or a scraper. Leave those out unless your oven''s manual allows them: acid and scratching can both damage enamel.

## Oven cleaner, vinegar and dishwasher tablets: what the manuals allow

| Method | O7559 | VA05 and VA06 |
| --- | --- | --- |
| Washing-up liquid on a soft cloth | Yes | Yes, a neutral one. Not on the door seal |
| Oven cleaner | Only for tough grease, and only as the label says | No. Alkali cleaners and sprays are ruled out |
| Baking soda | Best avoided. Cleaning powders are ruled out | No. Soda is ruled out |
| Vinegar or lemon | No. Acids can damage the enamel | No. Acids are ruled out |
| Dishwasher tablet | Best avoided. The manual does not mention it, but rules out abrasive detergents | No. Dishwasher cleaners are named in the ban |
| Steel wool or scouring pad | No | No |
| Foil on the oven floor | No. It traps heat and can damage the enamel | Leave it out. The manuals do not mention foil, but say not to stand cooking containers on the oven floor |

**If you use oven cleaner in the O7559.** Most oven cleaners are highly caustic, which means they can burn skin and eyes. Choose one whose label says it is safe for enamel. Wear gloves and eye protection, open the windows, and do not use a product made for restaurants. Keep it off the heating elements, the fan and the door seal, then wipe the oven until no cleaner is left.

**Why we would skip the dishwasher tablet.** The idea is to wet a tablet and rub it on the glass or the oven floor. Dishwasher detergent can contain alkalis and chlorine compounds, both on the banned list for the VA05 and VA06. It is made to be used inside a closed machine, not in your hand.

For what foil can and cannot do in an oven, see our guide to [using aluminium foil](/tips-tricks/how-to-unstick-food-from-aluminum-foil-handy-tips/).

## How to clean oven racks and trays

VATTI''s manuals do not give a separate method for racks, so these steps keep to their rules on detergents and scouring.

1. Take the racks out once they are cool. If your O7559 has side racks to hold the shelves, they come out too: lift at the back and pull.
2. Lay an old towel in a large basin or the sink so the metal does not scratch.
3. Soak in warm water with neutral washing-up liquid until the grease softens, or overnight if it is thick.
4. Rub along each bar with a soft sponge. An old soft toothbrush reaches the corners.
5. Rinse, then dry every bar with a cloth. Damp racks can rust.

Do not use steel wool, even if other guides suggest it. The manuals do not say the racks are dishwasher safe, so wash them by hand. If a rack is rusty or its coating is flaking, stop using it and ask us about a replacement. For separate baking trays you bought yourself, see [how to clean baking sheets](/tips-tricks/clean-baking-sheets/).

## A weekly oven wipe-down for Malaysian cooking

Marinades with sugar and turmeric are harder to remove once they have been baked on a second time. Wipe them up before the next meal goes in.

| After cooking | What it leaves | What to do |
| --- | --- | --- |
| Satay, honey or kicap chicken | Sugary drips that burn hard | Put a tray on the shelf below the food. Wipe drips once the oven is cool |
| Roast chicken or lamb | Fat on the ceiling, walls and glass | Neutral detergent, then the steam clean on a combi oven |
| Curry, sambal or turmeric fish | Yellow or red oil, often on the seal | Wipe the same day, with warm water only on a combi oven''s seal |
| Belacan or grilled fish | Smell | Wash the tray and rack, wipe the walls and glass, and leave the door open to dry |
| Steamed fish or kuih | Water on the walls and in the tank | Wipe dry, leave the door open and empty the tank |

If you use the oven most days, do this once a week:

1. On a combi oven, empty the tank first. Then let the oven cool and switch it off.
2. Wash the racks and trays.
3. Wipe the ceiling, walls, floor and glass with soapy water, then plain water.
4. Wipe the door seal and look for cracks.
5. Dry everything, including the seal.

## Oven cleaning FAQs

**How do I clean an oven without oven cleaner?**
Use neutral washing-up liquid, a soft cloth and time. Lay the damp cloth on burnt spots for a few minutes until they soften, then wipe. On a VA05 or VA06, run the steam clean first.

**Can I use vinegar or lemon to clean an oven?**
Not in a VATTI oven. All three manuals rule out acids, and the O7559''s says they can damage enamel and stain stainless steel. The bowl of lemon water is a microwave method: the manual for our [M626 microwave](/built-in-microwave-m626/) suggests it for removing smells.

**Do VATTI ovens clean themselves?**
Partly. The VA05 and VA06 have a steam clean that softens grease and a drying function, but you still wipe up before and after. The O7559 manual lists no cleaning function. None of the three manuals describes a high-heat cycle that burns grease to ash. Our guide to [auto clean](/tips-tricks/what-is-auto-clean/) explains the difference.

**How often should I clean my oven?**
VATTI''s manuals say after use, once it has cooled. If that is too often, wipe up spills the same day and do the rest weekly. Clean it sooner if it smokes or smells of old food as it heats up.

**Should I turn the oven on after cleaning it?**
Only after every trace of cleaner has been wiped off. Drying with a cloth and an open door is usually enough. On the combi ovens you can run the drying function.

**Can I put foil on the oven floor to catch drips?**
No. The O7559 manual says heat builds up under foil, which can spoil the cooking and damage the enamel. Put a tray on the shelf below the food. In the O7559, use the lowest shelf for the drip tray only when you grill or use the rotisserie.

**Why does my oven smell after cleaning?**
There may be cleaner or loosened grease left inside. Let it cool, wipe it again with plain water, dry it and leave the door open. If there is a burning smell from the oven itself, switch it off and [contact us](https://wa.me/60123366082).

## Final thoughts

The easiest oven to clean is one that is wiped before the grease is baked on again. Start with a soft cloth and neutral washing-up liquid. Use the steam clean on a combi oven, and keep oven cleaner for tough grease in the O7559. Leave the vinegar and steel wool in the cupboard. If you are choosing a new oven, compare the [VATTI built-in ovens](/combi-and-steam-oven-in-malaysia/), or read [what a steam oven does](/buying-guide/what-is-a-steam-oven/).

[Compare VATTI built-in ovens](/combi-and-steam-oven-in-malaysia/)

## References

- VATTI O7559, [instruction manual](https://cdn.vattimalaysia.com/2024/09/O7559-instruction-manual.pdf), pages 2 to 4 and 6 to 8.
- VATTI VA05, [instruction manual](https://cdn.vattimalaysia.com/2023/08/VA05-instruction-manual.pdf), pages 3 to 5, 8, 12, 24 and 25.
- VATTI VA06, [instruction manual](https://cdn.vattimalaysia.com/2024/03/Megic-Series-Combi-Oven-VA06-Instruction-Manual.pdf), pages 3 to 5, 9, 14, 22, 26 and 27.
- VATTI M626, [instruction manual](https://cdn.vattimalaysia.com/2023/07/M626-instruction-manual.pdf), page 14: lemon water for smells.
- University of Georgia Extension, [Green Spring Cleaning](https://extension.uga.edu/county-offices/banks/family-and-consumer-sciences/green-spring-cleaning.html): baking soda paste, amounts.
- Michigan State University Extension, [Kitchen spring cleaning, part 2](https://www.canr.msu.edu/news/kitchen_spring_cleaning_part_2): baking soda paste left overnight.
- Poison Control, [Using oven cleaners safely](https://www.poison.org/articles/using-oven-cleaners-safely-211): burns, gloves, ventilation and restaurant products.
- New Jersey Department of Health, [Mixing cleaners hazard alert](https://nj.gov/health/workplacehealthandsafety/occupational-health-surveillance/Hazard_Alert-Mixing-Cleaners.pdf): bleach with acids, ammonia and oven cleaner.
- American Cleaning Institute, [Understanding Dishwashers](https://www.cleaninginstitute.org/cleaning-tips/dishes/understanding-dishwashers): what is in dishwasher detergent.
', 2723, 12, 'Vatti Malaysia', (SELECT id FROM image WHERE url = 'https://cdn.vattimalaysia.com/2024/03/how-to-clean-oven-racks.webp'), '2027-01-01T12:45:00+08:00', '2027-01-01T12:45:00+08:00', 0, 1, 'en-MY', 'how-to-clean-an-oven',
'Hands in green rubber gloves wiping an oven rack with a blue cloth, with the oven door open.');
INSERT INTO article_category (article_id, category_id, is_primary) VALUES (174, (SELECT id FROM blog_category WHERE slug = 'tips-tricks'), 1);
INSERT INTO article_image (article_id, image_id, position) VALUES (174, 9163, 1);

-- The three body pictures, on R2 since 2027-01-01. Ids 9160 to 9162 are kept for
-- the N21 pictures.

INSERT INTO image (id, url, legacy_url, alt, width, height) VALUES
  (9164, 'https://cdn.vattimalaysia.com/2027/01/wiping-oven-wall-soft-cloth.webp', NULL,
   'A hand wiping the inside wall of a cool, empty oven with a soft damp cloth.', 1344, 752),
  (9165, 'https://cdn.vattimalaysia.com/2027/01/wiping-oven-door-seal.webp', NULL,
   'A sponge wiping the rubber seal around an oven opening.', 1344, 752),
  (9166, 'https://cdn.vattimalaysia.com/2027/01/oven-rack-soaking-soapy-water.webp', NULL,
   'An oven rack soaking in soapy water in a sink, with a towel under it.', 1344, 752);
UPDATE article SET body_md = replace(replace(replace(body_md,
  '## How to clean an oven step by step' || char(10) || char(10),
  '## How to clean an oven step by step' || char(10) || char(10) || '![A hand wiping the inside wall of a cool, empty oven with a soft damp cloth.](https://cdn.vattimalaysia.com/2027/01/wiping-oven-wall-soft-cloth.webp)' || char(10) || char(10)),
  '### Door seal' || char(10) || char(10),
  '### Door seal' || char(10) || char(10) || '![A sponge wiping the rubber seal around an oven opening.](https://cdn.vattimalaysia.com/2027/01/wiping-oven-door-seal.webp)' || char(10) || char(10)),
  '## How to clean oven racks and trays' || char(10) || char(10),
  '## How to clean oven racks and trays' || char(10) || char(10) || '![An oven rack soaking in soapy water in a sink, with a towel under it.](https://cdn.vattimalaysia.com/2027/01/oven-rack-soaking-soapy-water.webp)' || char(10) || char(10))
  WHERE id = 174 AND lang = 'en-MY';
INSERT INTO article_image (article_id, image_id, position) VALUES (174, 9164, 2), (174, 9165, 3), (174, 9166, 4);
