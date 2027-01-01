-- Improvement 33 (content schedule, January 2027): rewrite
-- buying-guide/convection-oven-or-regular-oven for `convection oven and
-- conventional oven`. Same URL. The Malay and Chinese editions are new:
-- translation-r-convection-oven-{ms,zh}.sql.
--
-- Approved by the owner and published on 1 January 2027.
--
-- Search Console (sc-domain, 15 Sep 2025 to 31 Dec 2026): 5 impressions at 12.8,
-- no query reported. URL inspection on 1 Jan 2027 says "Crawled - currently not
-- indexed", last crawled 8 July 2026, so there was no ranking to protect.
--
-- Target (Ubersuggest MY en, 1 Jan 2027): `convection oven and conventional
-- oven` 1,900 (SD 22). Supporting: conventional oven and convection oven 390
-- (SD 25), convection oven vs regular oven 170 (SD 31), convection oven vs
-- standard 170 (SD 22), explain convection oven 170 (SD 40). Not targeted:
-- `convection oven` alone (1,900, SD 15, shoppers) and anything with air fryer:
-- air-fryer-vs-convection-oven holds those (144 impressions at 7.8 for its head
-- term) and this page links to it once.
--
-- Results page (Firecrawl KL, 1 Jan 2027; Ubersuggest has no cached one): US
-- appliance brands and retailers, a forum and one professional maker. All say
-- the fan is the difference, faster and more even, 25F lower, fan off for
-- delicate cakes. None gives times for the same food in both modes, uses
-- Celsius first, or names Malaysian bakes. None is Malaysian.
--
-- Corrected against the manuals and the range: the old page recommended the
-- O7549 and O755P, both retired; said convection ovens are "compact, saving
-- space" (VATTI's are the same 60 cm) and cook faster without exception (the
-- O7559 manual shows ghee biscuits and toast do not); and treated the two as
-- separate appliances, when all three current ovens do both. Prices are gone.
--
-- VATTI facts: the O7559 manual, pages 4 to 12 (modes, 50 to 250 degrees, one
-- rack without the fan and two with it, shelf advice, the cooking table, foil);
-- the VA05 manual page 19 and the VA06 manual page 21 (mode, default temperature,
-- suggested dish), read from the icons; product_spec and product_dimension for
-- litres, widths, steam and air fry. Outside sources are in References. No
-- wattage: none is given for the O7559 until the owner supplies the figure.
--
-- Cover: the oven pillar's signature scene, on R2 already. The old cover showed
-- another maker's oven. Both pictures get their own rows (9172, 9173) because the
-- rows that hold the same files, 9133 and 9134, load after this file.

INSERT INTO image (id, url, legacy_url, alt, width, height) VALUES
  (9172, 'https://cdn.vattimalaysia.com/2026/08/combi-oven-signature-scene.jpg', NULL,
   'A VATTI built-in combi oven in a dark walnut cabinet, the convection fan visible on the back wall through its glass door.', 1376, 768),
  (9173, 'https://cdn.vattimalaysia.com/2026/12/oven-symbols-chart.webp', NULL,
   'Oven symbols chart: conventional heat is two lines, convection is a fan in a circle.', 1600, 790);

DELETE FROM article_image WHERE article_id = (SELECT id FROM article WHERE path = 'buying-guide/convection-oven-or-regular-oven' AND lang = 'en-MY');
INSERT INTO article_image (article_id, image_id, position)
SELECT id, 9172, 0 FROM article WHERE path = 'buying-guide/convection-oven-or-regular-oven' AND lang = 'en-MY';
INSERT INTO article_image (article_id, image_id, position)
SELECT id, 9173, 1 FROM article WHERE path = 'buying-guide/convection-oven-or-regular-oven' AND lang = 'en-MY';

-- The old cover, now used by nothing (db:check flags an orphan row). The file
-- stays on R2.
UPDATE article SET featured_image_id = 9172 WHERE path = 'buying-guide/convection-oven-or-regular-oven' AND lang = 'en-MY';
DELETE FROM image WHERE id = 489;

-- The scraped link index still listed the old body's one link. The body below
-- carries its own.
DELETE FROM article_link WHERE article_id = (SELECT id FROM article WHERE path = 'buying-guide/convection-oven-or-regular-oven' AND lang = 'en-MY');

UPDATE article SET
  title = 'Convection Oven vs Conventional Oven: When to Use the Fan',
  h1 = 'Convection Oven and Conventional Oven: What Is the Difference?',
  meta_description = 'Convection oven and conventional oven compared: baking times for the same food with the fan on and off, a temperature chart, and when to turn the fan off.',
  translation_key = 'convection-oven-or-regular-oven',
  word_count = 2064,
  reading_minutes = 9,
  modified_at = '2027-01-01T12:25:00+08:00',
  body_md = 'A convection oven has a fan that moves hot air around the food. A conventional oven, also called a regular oven, heats with still air from the top and bottom. Use the fan for two trays of biscuits, fish, roasts and anything you want crisp. Turn it off for chiffon cakes and covered dishes. Many built-in ovens do both, so you choose a setting, not an oven.

### Quick answer

- **What is different:** the fan. The heating elements can be the same.
- **Convection suits:** two trays at once, fish, roast chicken with potatoes, lasagne, egg tarts and chips.
- **Conventional suits:** chiffon and sponge cakes, one tray of delicate biscuits, and casseroles with a lid.
- **Converting a recipe:** set the fan about 20°C lower than the conventional temperature, and check early.
- **Is the fan always faster?** No. With top and bottom heat and the fan, VATTI''s O7559 manual gives shorter times for small cakes, sponge cake, pizza and potato chips, but not for ghee biscuits or toast.

[Ask us which oven suits your kitchen](https://wa.me/60123366082)

## Convection oven and conventional oven compared

| | Convection oven | Conventional (regular) oven |
| --- | --- | --- |
| How heat moves | A fan pushes hot air around the food | Hot air rises slowly by itself |
| Heating elements | Top and bottom, or one around the fan | Top and bottom |
| Shelves at once | Two on the VATTI O7559 | One on the VATTI O7559 |
| Temperature | About 20°C below a conventional recipe | As the recipe says |
| Browning | Faster and more even | Gentler, stronger near the elements |
| Moisture | The surface dries sooner, so it crisps | The surface stays moist for longer |
| Symbol on the dial | A fan | Two flat lines, top and bottom |
| Sound | You can hear the fan | Quieter |

"Fan oven", "fan-assisted oven" and "convection oven" are used for the same idea. "Conventional", "regular", "standard" and "static" all mean heat without the fan.

## How convection and conventional ovens cook

**Conventional heat** comes from an element above the food and another below. The air hardly moves, so the top of the oven runs hotter than the middle, and the shelf you pick matters. That stillness helps a batter rise before its surface sets.

**Convection heat** adds a fan at the back. Moving air carries away the cool, damp layer around the food, so the surface dries, browns and crisps sooner. It also evens out the heat between shelves, which is why the fan is the setting for more than one tray.

## Is a convection oven faster? The same food with the fan on and off

Often, but not every time. The VATTI [O7559](/vatti-built-in-air-fryer-oven-07559/) has both kinds of heat, and its manual gives a time for the same food in each mode at the same temperature. The times are in minutes.

| Food | Set to | Conventional, no fan | Top and bottom heat with fan | Element around the fan |
| --- | --- | --- | --- | --- |
| Small cakes | 160°C | 30 to 35 | 18 to 23 | 20 to 25 |
| Sponge cake | 150°C | 42 to 47 | 33 to 38 | 36 to 41 |
| Pizza | 200°C | 20 to 25 | 13 to 18 | Not listed |
| Potato chips | 200°C | 50 to 55 | 34 to 41 | 34 to 41 |
| Ghee biscuits | 150°C | 19 to 24 | 21 to 26 | 23 to 28 |
| Bread slices | 200°C | 8 to 12 | 11 to 16 | 8 to 13 |
| Roast chicken, 1.2 kg | 180°C | 75 to 80 | 78 to 83 | 66 to 71 |

The oven is preheated first, for 4 minutes for the bread and 10 minutes for the rest. The chicken sits one level lower in the last column than in the other two. The manual calls the times approximate, and they are for this oven only. The manual''s table also covers two more fan modes, fan with grill and fan with bottom heat, which have their own times and are not shown here.

Three things stand out:

- **Cakes, pizza and chips gain most.** Small cakes finish 10 to 12 minutes sooner with the fan, and chips about 15 minutes sooner.
- **Ghee biscuits and toast gain nothing.** Both take slightly longer in these two fan modes.
- **Roast chicken depends on the fan mode.** With top and bottom heat and the fan it takes about the same time. With the element around the fan it is about 9 minutes quicker.

## How to convert a conventional recipe to a convection oven

Lower the temperature by about 20°C and keep the rest of the recipe. The UK consumer body Which? and the Australian consumer group CHOICE both give that figure.

| Recipe says (conventional) | Set the fan to |
| --- | --- |
| 160°C | 140°C |
| 180°C | 160°C |
| 190°C | 170°C |
| 200°C | 180°C |
| 220°C | 200°C |

1. Check whether the recipe already gives a fan temperature. If it does, do not lower it again. UK recipes that give only one temperature often mean a fan oven.
2. Set the fan mode and the lower temperature, then [preheat](/tips-tricks/how-long-to-preheat-oven/).
3. Leave a gap around each tin or tray so the air can move.
4. Look at the food about five minutes before the recipe time ends.
5. Write down what worked. Ovens differ, and your second batch will be closer.

If your oven''s manual gives a time and temperature for the dish, use that instead. The O7559 table above keeps the temperature the same and shortens the time, which is the other way to convert.

## When to use convection and when to turn it off

Use the fan when you want colour, crispness or two trays. Turn it off when you want a gentle rise or a moist surface.

| What you are cooking | Setting | Why |
| --- | --- | --- |
| Biscuits on two trays | Convection | Both trays colour at about the same rate |
| One tray of butter cookies | Conventional | The VA05 and VA06 manuals list them under heat without the fan, at 160°C |
| Chiffon cake | Conventional | The same two manuals list it with the fan off, at 160°C |
| Egg tarts, sweet potato, fish | Convection | Both manuals list them under heat with the fan, at 180°C |
| Roast chicken with potatoes, lasagne, pasta bakes | Convection | The O7559 manual recommends the fan for long cooking and a browned top |
| Braised beef, stews and casseroles with a lid | Conventional | The lid blocks the moving air anyway |
| Pizza | Fan with bottom heat | The base crisps while the top cooks |
| Custard and caramel pudding | Conventional | Moving air can ripple or dry the surface |

For exact cake settings by type, see [oven settings for cakes](/tips-tricks/baking-cake-oven-setting/).

## How many trays can you bake at once in a convection oven?

With the fan off, one. With the fan on, two. That is what the O7559 manual says, although the oven has five shelf levels. It advises the second and fourth levels from the bottom, with the food that needs more heat on the second. The top and bottom levels get the hot air directly, so delicate food can burn there.

If one tray is ready first, take it out and let the other finish. For Raya or Chinese New Year baking, that means planning in twos: two trays in the oven while the next two are being shaped.

## How to tell if your oven is convection

Look for two things: a round grille with a fan behind it on the back wall, and a fan symbol on the dial or screen. If you find only flat lines and zigzags, it is a conventional oven.

![Oven symbols chart: two lines is conventional bake, a fan in a circle is convection, a fan with a line beneath is fan with bottom heat, one line at the bottom is bottom heat, one line at the top is top heat, a zigzag is the grill, a zigzag with a fan is fan grill, a fan alone is defrost, a bulb is the light, and water drops are cleaning.](https://cdn.vattimalaysia.com/2026/12/oven-symbols-chart.webp)

- **Two flat lines, no fan:** conventional heat.
- **A fan between two flat lines:** top and bottom heat with the fan.
- **A fan inside a circle:** the element around the fan.
- **A fan on its own:** defrost, with no heat. The O7559 manual shows defrost as a snowflake with drops.

Go by the symbol, not the word. The O7559 manual calls the mode without the fan "conventional" on one page and "traditional convection" in its cooking table. Both mean the two flat lines. Our guide to [oven symbols](/tips-tricks/oven-symbols-and-meanings/) covers the rest.

## Fan-assisted and true convection: is there a difference?

Yes, a small one. A fan-assisted mode moves air heated by the top and bottom elements. True convection, sometimes called fan-forced, has its own element around the fan, so the air is heated as it is blown out.

The O7559 has both. Its manual says to use the element around the fan when you cook on more than one shelf, and says food on different shelves then keeps its own smell and taste. Top and bottom heat with the fan is the one it suggests for lasagne, roast chicken and fish.

## Which VATTI ovens have both settings?

All three built-in ovens in the current range let you bake with the fan on or off.

| | [O7559](/vatti-built-in-air-fryer-oven-07559/) | [VA05](/built-in-combi-oven-va05/) | [VA06](/vatti-magic-series-combi-oven-va06/) |
| --- | --- | --- | --- |
| Top and bottom heat, no fan | Yes, 50 to 250°C | Yes, 100 to 230°C | Yes, 100 to 230°C |
| Top and bottom heat with fan | Yes, 50 to 250°C | Yes, 100 to 230°C | Yes, 100 to 230°C |
| Air fry | Yes, with an air fry rack | Yes | Yes, 2 modes |
| Steam | No | 3 functions | 3 modes |
| Capacity | 75 litres | 70 litres | 70 litres |
| Width | 598 mm | 595 mm | 595 mm |

[![VATTI O7559 built-in air fryer oven](https://cdn.vattimalaysia.com/2024/08/Built-in-air-fryer-oven-07559-product-photo.webp)](/vatti-built-in-air-fryer-oven-07559/)
[![VATTI VA05 combi oven](https://cdn.vattimalaysia.com/2026/08/built-in-combi-oven-va05-front.webp)](/built-in-combi-oven-va05/)
[![VATTI VA06 combi oven](https://cdn.vattimalaysia.com/2026/08/vatti-magic-series-combi-oven-va06-front.webp)](/vatti-magic-series-combi-oven-va06/)

The O7559 suits a home that mostly bakes and roasts. The VA05 and VA06 add steam for fish, buns and kuih. If you are weighing a convection oven against a countertop air fryer instead, read our [air fryer and convection oven comparison](/buying-guide/air-fryer-vs-convection-oven/).

## Convection and conventional oven FAQs

**Is a convection oven better than a conventional oven?**
It is better for two trays, roasting and crisping. A conventional oven is better for cakes that need a gentle rise. An oven with both settings covers all of it, so check for that before you buy.

**How much faster is a convection oven?**
It depends on the food. In the O7559 manual, small cakes take 18 to 23 minutes with top and bottom heat and the fan, and 30 to 35 minutes without the fan, at the same 160°C. In that same fan mode, ghee biscuits take slightly longer.

**Is a convection oven good for baking cakes?**
Yes for cupcakes, small cakes and thin layers. For a tall sponge or chiffon cake, turn the fan off. Moving air can set the surface before the middle has risen, and then the top cracks or leans.

**What happens if I use the fan and do not lower the temperature?**
The outside can brown before the middle is cooked. If you forget, lower the temperature when you notice and cover the top loosely with foil.

**Is a fan oven the same as a convection oven?**
Yes, in everyday use. "Fan oven" is the British term and "convection oven" the American one. Malaysian shops use both.

**Is a convection oven the same as a microwave?**
No. A convection oven heats air and moves it with a fan, so food browns. A microwave heats the water inside food and does not brown it. See [microwave or oven](/buying-guide/microwave-vs-oven/) for what each one does.

**Can I use baking paper and foil with the fan on?**
Yes, if they are held down. Trim the paper to the tray and weigh it with the food, because the fan can lift loose edges. Never line the oven floor with foil: the O7559 manual warns that trapped heat can damage the enamel.

## Final thoughts

Convection and conventional are two ways to use heat, and a good built-in oven gives you both. Start with the fan for trays, roasts and fish, about 20°C lower than the recipe. Turn it off for tall cakes and anything with a lid. Then check your own oven''s manual, because its times beat any general rule. To compare sizes and settings, see the [VATTI built-in oven range](/combi-and-steam-oven-in-malaysia/).

[Compare VATTI built-in ovens](/combi-and-steam-oven-in-malaysia/)

## References

- VATTI, [O7559 instruction manual](https://cdn.vattimalaysia.com/2024/09/O7559-instruction-manual.pdf): heating modes, shelf positions, cooking times and care of the oven floor.
- VATTI, [VA05 instruction manual](https://cdn.vattimalaysia.com/2023/08/VA05-instruction-manual.pdf) and [VA06 instruction manual](https://cdn.vattimalaysia.com/2024/03/Megic-Series-Combi-Oven-VA06-Instruction-Manual.pdf), cooking lists: modes, default temperatures and suggested dishes.
- Which?, [Oven temperature conversion table](https://www.which.co.uk/reviews/built-in-ovens/article/oven-temperature-conversion-table-aA5Ol9b157On): fan temperatures about 20°C below conventional.
- CHOICE, [Common oven mistakes](https://www.choice.com.au/home-and-living/kitchen/ovens/articles/oven-mistakes-you-might-be-making): the 20°C rule, the fan for several shelves, and settings for pizza.
'
WHERE path = 'buying-guide/convection-oven-or-regular-oven' AND lang = 'en-MY';
