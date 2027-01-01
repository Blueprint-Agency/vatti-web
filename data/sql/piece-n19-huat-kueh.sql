-- N19, steamed huat kueh (fa gao, 发糕) in a VATTI combi oven, English edition
-- (content schedule, January 2027, for Chinese New Year on 6 February). The
-- Malay and Chinese editions are translation-n19-huat-kueh-{ms,zh}.sql, sharing
-- translation_key 'huat-kueh-recipe'. Links to the VA05 and VA06, to N9 (what a
-- steam oven is), N8, N10, N14 and N18, and up to the oven pillar,
-- /combi-and-steam-oven-in-malaysia/.
--
-- Published 2027-01-01 on the owner's decision, without waiting for a test batch.
-- Each edition says so beside the oven settings and on both recipe cards. Take that
-- line out once the times have been tested in a VATTI oven.
--
-- Target (Ubersuggest MY en, 2026-12-31): `huat kueh` 390 (SD 21). `huat kueh
-- recipe` and the spelling `huat kuih` have no figure in the English data but
-- share the results page, so both are carried.
--
-- Results page (Ubersuggest SERP MY en, collected 2026-11-17; pages read
-- 2026-12-31): AI Overview, short videos, recipe blogs, YouTube, images, People
-- Also Ask, Facebook. Every recipe says strong steam, do not lift the lid, 15 to
-- 20 minutes, fill the cup most of the way. They disagree on how full (75% to
-- the brim) and on paper cups, and none gives a time by cup size, a table of
-- failures or a steam oven method. Autocomplete asks: why huat kueh never huat,
-- with yeast, with self raising flour, with baking powder, can it be eaten, how
-- long can it last, for praying.
--
-- VATTI claims come from product_spec, product_feature, product_dimension, the
-- transcribed panels and the manuals only: VA05, low, mid and high steam (spec 518), two
-- steam outlets that fill the cavity quickly and reach the food from every
-- direction (feature 3), 70 L (311), internal cavity 480 x 370 x 430 mm
-- (dimension 7), fermentation (521); VA06, three humidity levels (spec 522,
-- feature 5), two direct-injection evaporators and a nozzle layout (feature 4),
-- "no water dripping" (328), 1.3 L tank (329), 70 L (323), fermentation (334).
-- From the two instruction manuals (scanned, linked on the product pages; read
-- 2026-12-31): three steam modes, the hottest 101 to 120°C with a default of
-- 110°C on the VA05 (p.19) and 120°C on the VA06 (p.21); steam volume set apart
-- from temperature on the VA06 (pp.9, 11); automatic preheating, then a start
-- after 1 minute (VA05 p.10, VA06 pp.11 and 12); programme H01, 12 buns at level
-- 2 (VA05 p.20, VA06 p.22); the MAX water line (VA05 p.25, VA06 p.27). Neither
-- gives a huat kueh setting, a pan size, the VA05's tank or the VA06's cavity,
-- and the page says so. 110°C is this recipe's choice. The O7559 lists no steam
-- function. The twelve-cup layout is arithmetic on the VA05's cavity: 4 x 7 cm
-- + 3 gaps of 3 cm = 37 cm of 48; 3 x 7 cm + 2 gaps of 3 cm = 27 cm of 43.
-- All times are the recipe's.
--
-- Raising agents by type, no brand ("fruit salt"). No egg, lard or alcohol.
-- Calories NULL. References: the two manuals and the WHO poster, for the 2-hour
-- limit. The recipe has not been test-cooked.
-- No prices, running costs, installation copy or em dashes.

INSERT INTO article (id, slug, path, section, title, h1, meta_description, body_md, word_count, reading_minutes, author, featured_image_id, published_at, modified_at, schema_disabled, is_published, lang, translation_key)
VALUES (165, 'huat-kueh-recipe', 'recipe/huat-kueh-recipe', 'recipe',
'Huat Kueh Recipe (Fa Gao): Soft Cakes With Tops That Split',
'Huat Kueh Recipe (发糕) for Chinese New Year, in a Steam Oven',
'Steam huat kueh for 18 to 20 minutes on high steam, in firm cups filled 90% full. Pink and gula melaka recipes in grams, and why the tops do not split.',
'Huat kueh (发糕, fa gao) splits on top when three things happen together: fresh baking powder, a firm cup filled 90% full, and strong steam from the first minute. Steam 100 ml cups for 18 to 20 minutes in the hottest steam mode and keep the door shut. This recipe makes six soft, eggless cakes, pink or gula melaka, in a VATTI combi oven or a wok, and shows what to change when the tops stay closed.

### At a glance

- **Batter (pink):** 200 g plain flour, 50 g rice flour and 1 tbsp (12 g) baking powder to 240 ml of liquid.
- **Cups:** firm 100 ml cups about 7 cm across, lined with paper cases, filled 90% full.
- **Steam:** the hottest steam mode at 110°C, fully preheated before the cups go in.
- **Time:** 18 to 20 minutes, door shut.
- **Done when:** the tops have split into three or four petals and a skewer comes out clean.
- **Makes:** 6 cakes. Double it for a tray of 12.
- **Keeps:** 3 days in the fridge or 1 month in the freezer. Refrigerate within 2 hours.

## Why huat kueh splits on top

Huat (发) means to rise and to prosper, which is why a cake that bursts open is the one people want at Chinese New Year. The split itself is simple. Steam sets the skin of the cake first, while the batter in the middle is still wet and rising. When the middle pushes up hard enough, the skin tears, usually into three or four petals.

So everything that helps the split helps the middle rise fast and straight up: lively baking powder, strong steam from the start, and a cup that does not bulge at the sides. A weak start lets the whole cake set at the same pace, and it finishes as a smooth dome.

## Why huat kueh does not split, and how to fix it

Look at the cake that came out and work back to the cause.

| What you see | Likely cause | What to change |
| --- | --- | --- |
| Smooth dome, no split | Steam too weak at the start, or the cups went in before the steam was up | Wait until the oven has preheated or the wok is at a rolling boil, then load the cups quickly |
| Flat and dense | Old baking powder, or batter left standing after mixing | Drop ½ tsp of the powder in hot water: it should fizz at once. Steam as soon as the cups are filled |
| Spread sideways like a muffin | A soft paper case on its own, or a cup less than three-quarters full | Set the paper case inside a metal or ceramic cup and fill it 90% full |
| Tight little cracks, chewy inside | Batter too thick, or overmixed | Stop stirring when the dry flour disappears. If the batter will not flow off the spoon, stir in 1 tbsp of water |
| Wet, pitted top | Water dripped onto the cakes | On the hob, wrap the lid in a cloth and tie the ends up on top. In the oven, leave the shelf above the cakes empty |
| Split, then sank | Door or lid opened early, or underdone in the middle | Keep it shut until the shortest time for your cup size, then test with a skewer |

## Steaming huat kueh in a VATTI combi oven

Two ovens in VATTI''s current range steam: the [VA05](/built-in-combi-oven-va05/) and the [VA06](/vatti-magic-series-combi-oven-va06/). Use the strongest steam on either. A closed cavity full of steam suits huat kueh, because every cup on the tray gets the same start and there is no lid to lift.

| | VA05 | VA06 |
| --- | --- | --- |
| Steam mode for huat kueh | The hottest of three, 101 to 120°C | The hottest of three, 101 to 120°C, with steam volume on high |
| Set it to 110°C | Its default in that mode | Turn it down from the default, 120°C |
| Preheating | Automatic. It beeps, then starts after 1 minute | Automatic. It asks for the food, then starts after 1 minute |
| Steamed bun programme (H01) | 12 buns, level 2 | 12 buns, level 2 |
| How the steam arrives | Two steam outlets; steam fills the cavity quickly and reaches the food from every direction | Two direct-injection evaporators and a nozzle layout |
| Capacity | 70 L | 70 L |
| Inside, W x H x D | 480 x 370 x 430 mm | Not published |
| Water tank | Capacity not published | 1.3 L |
| Dripping | Not stated | "No water dripping" on its spec sheet |
| Fermentation function, for a yeast batter | Yes | Yes |

The temperatures, preheating and bun programme are from the two instruction manuals, listed at the foot of this page. The manuals give no setting or time for huat kueh, so 110°C and the times here are this recipe''s: go by the split and the skewer. The [O7559](/vatti-built-in-air-fryer-oven-07559/) built-in air fryer oven bakes and air-fries, but its spec sheet lists no steam function, so it is not the oven for this cake. Our guide explains [what a steam oven is](/buying-guide/what-is-a-steam-oven/) and what else it cooks.

We have not tested these times in a VATTI oven yet. Check that a skewer comes out clean before you take the cakes out.

[![VATTI VA05 combi oven](https://cdn.vattimalaysia.com/2026/08/built-in-combi-oven-va05-front.webp)](/built-in-combi-oven-va05/)
[![VATTI VA06 combi oven](https://cdn.vattimalaysia.com/2026/08/vatti-magic-series-combi-oven-va06-front.webp)](/vatti-magic-series-combi-oven-va06/)

## How to set up the tray and cups for huat kueh

1. **Pick firm cups.** Metal tart or muffin cups heat fastest, which helps the split. Ceramic cups and small teacups work too: stand them in hot water for 5 minutes, then dry them. Silicone heats slowly, so the top may stay closed.
2. **Line them.** A paper case inside each cup lets the cake lift out clean. A paper case alone sags and lets the batter spread.
3. **Space them 3 cm apart** on the steam pan at level 2, the level both manuals use for twelve steamed buns, so steam reaches the side of every cup. The VA05 is 480 mm wide and 430 mm deep inside, so twelve 7 cm cups in rows of four by three take up about 37 x 27 cm. VATTI does not publish the pan''s size, so lay the empty cups out on it first.
4. **Leave room above.** The cakes rise well over the rim, so keep the shelf above empty.
5. **Fill the water tank** to its MAX line before you start, so the steam does not stop halfway.
6. **Mix a second batch fresh.** Baking powder starts working once it is wet, so batter that waits 20 minutes for its turn rises less.

## Huat kueh steaming time by cup size

The size of the cup decides the time, not the number of cakes on the tray. The 100 ml time follows the usual 15 to 20 minutes for huat kueh. The others are starting points scaled from it, not VATTI figures.

| Cup | Batter in each | Time, once preheated |
| --- | --- | --- |
| Mini, 50 ml | 45 ml | 12 to 14 minutes |
| Standard, 100 ml | 90 ml | 18 to 20 minutes |
| Ramekin, 175 ml | 155 ml | 22 to 25 minutes |
| One large bowl, 600 ml | The whole recipe | 40 to 45 minutes |

Check at the low end with a skewer in the middle of the largest cake. If the oven is still running, pause it first. Stand back from the steam as you open the door. If the skewer comes out sticky, close the door, set 3 more minutes and start the oven again.

For the large bowl, choose a wide one, so the batter is no more than about 5 cm deep: both manuals advise steaming food 3 to 5 cm high.

## Flour, raising agent and flavour for huat kueh

### Plain flour or rice flour?

Plain flour makes a soft, bready huat kueh. Rice flour makes the traditional one: whiter, closer and a little chewy, and quicker to harden as it cools. This recipe uses four parts plain flour to one part rice flour, for a soft crumb with some of the old flavour. For an all-plain version, use 250 g plain flour.

### Baking powder, yeast or fruit salt?

| Raising agent | How to use it | What you get |
| --- | --- | --- |
| Baking powder (this recipe) | 1 tbsp (12 g) to 250 g flour. Mix, fill and steam at once | Clean taste, soft crumb, ready in 40 minutes |
| Yeast | 1 tsp instant yeast and lukewarm liquid. Prove for 45 to 60 minutes until bubbly, stir in 1 tsp baking powder, then fill the cups 80% full | A bread-like smell, finer holes and a gentler split |
| Fruit salt | Stirred in last, with the cups steaming within a minute or two, since the bubbles fade fast. Follow a recipe written for it | A wide split and a faintly salty taste |

Both the VA05 and the VA06 have a fermentation function, which is a steady place to prove the yeast batter.

### Gula melaka, pandan and two-tone

- **Gula melaka:** the second recipe card below. The cakes are brown, with a smoky caramel smell.
- **Pandan:** blend 10 pandan leaves with the 120 ml of water, strain, top up to 120 ml again, and use it in place of the plain water. Leave out the pink colouring.
- **Two-tone:** keep a third of the batter white, colour the rest, and spoon the white on top so the split shows both.

## How to keep and reheat huat kueh

Cool the cakes on a rack, out of their cups, so the bases do not turn wet. They are at their best on the day. They are moist and made with coconut milk, so do not leave them out for long: the World Health Organization''s limit for cooked food at room temperature is 2 hours. Within that time, eat them or move them to the fridge, where they keep for up to 3 days, or to the freezer for 1 month, wrapped one by one. Cold makes them firm. Steam brings them back, unwrapped, uncovered and at the same setting, until hot all the way through: about 5 minutes from the fridge, or 10 minutes from frozen.

## Huat kueh FAQs

**Why does my huat kueh never huat?**
Usually the steam was weak when the cups went in, the baking powder was old, or the cups were too soft or too empty. Let the oven finish preheating, or the wok reach a rolling boil, before you load. Test the powder in hot water, and fill firm cups 90% full.

**How long do you steam huat kueh?**
18 to 20 minutes on strong steam for 100 ml cups, 12 to 14 minutes for 50 ml minis and 40 to 45 minutes for one large bowl. Keep the door or lid shut until the shorter time for your cup size.

**Can I make huat kueh with self-raising flour?**
Yes. Use 250 g self-raising flour in place of both flours, and cut the baking powder to 1 tsp, since the flour already contains some.

**Can huat kueh be eaten, or is it only for praying?**
It can be eaten, and this one is made to be. Huat kueh made for the altar can be plain and dry, since it is there for its looks. These have no egg, lard or alcohol in them. Put them out just before prayers and eat or refrigerate them within 2 hours. Steaming them for 5 minutes makes them soft again.

**Is huat kueh the same as fa gao, fatt koh and huat kuih?**
Yes. Huat kueh and huat kuih are two spellings of the Hokkien name, fatt koh is Cantonese and fa gao is Mandarin, all for 发糕.

**How do I steam huat kueh without a steam oven?**
Bring a wok or steamer to a rolling boil, wrap the lid in a cloth, tie the ends up on top, away from the flame, and steam on high heat for the same time. Start with enough water for 25 minutes, or 50 minutes for a large bowl, so you do not have to lift the lid to top it up.

**Can I bake huat kueh instead?**
Not with the same result. Dry heat browns the top and sets a crust, so you get a plain muffin. In a combi oven, use steam only, not a baking or steam-bake mode.

## More recipes for a VATTI oven

- [Steamed fish for the reunion dinner](/recipe/steamed-fish-recipe/)
- [Pineapple tarts, open-faced and rolled](/recipe/pineapple-tart-recipe/)
- [Moist chocolate steamed cake (kek kukus coklat)](/recipe/moist-chocolate-steamed-cake/)
- [Smooth Chinese steamed egg](/recipe/chinese-steamed-egg-recipe/)

## Final thoughts

Preheat fully, use firm cups, fill them 90% full and leave the door shut: that is most of a good huat kueh. A steam oven helps with a part that often goes wrong on the hob, a strong and even start for every cup. See the [VATTI combi and steam ovens](/combi-and-steam-oven-in-malaysia/) that steam, bake and air-fry in one cavity.

[Compare VATTI combi ovens](/combi-and-steam-oven-in-malaysia/)

## References

- VATTI, [VA05 instruction manual](https://cdn.vattimalaysia.com/2023/08/VA05-instruction-manual.pdf): steps for use, page 10; pausing before you open the door, page 18; steam modes, page 19; programmes, page 20; height of food, page 25.
- VATTI, [VA06 instruction manual](https://cdn.vattimalaysia.com/2024/03/Megic-Series-Combi-Oven-VA06-Instruction-Manual.pdf): steps for use, pages 11 and 12; steam modes, page 21; programmes, page 22; height of food, page 27.
- World Health Organization, [Five keys to safer food](https://www.who.int/docs/librariesprovider2/default-document-library/5keys_en.pdf): cooked food at room temperature.', 2034, 9, 'Vatti Malaysia', NULL, '2027-01-01T18:20:00+08:00', '2027-01-01T18:20:00+08:00', 0, 1, 'en-MY', 'huat-kueh-recipe');
INSERT INTO article_category (article_id, category_id, is_primary) VALUES (165, (SELECT id FROM blog_category WHERE slug = 'recipe'), 1);

INSERT INTO recipe (id, article_id, position, name, description, prep_minutes, cook_minutes, total_minutes, yield_qty, yield_label, cuisine, meal_category, calories, notes, hero_image_id, appliance_md, keywords) VALUES
  (55, 165, 1, 'Pink Huat Kueh (Fa Gao)',
   'Soft, eggless steamed cakes with coconut milk, tinted pink and steamed on high until the tops split open.',
   20, 20, 40, '6', '6 cakes', 'Chinese, Malaysian', 'Dessert', NULL,
   'We have not tested these times in a VATTI oven yet. Check that a skewer comes out clean before you take the cakes out. No steam oven? Bring a wok or steamer to a rolling boil, wrap the lid in a cloth, tie the ends up on top, away from the flame, and steam on high heat for the same time. For 12 cakes, double everything and steam them on one tray. For self-raising flour, use 250 g in place of both flours and 1 tsp baking powder.',
   NULL,
   '[VA05](/built-in-combi-oven-va05/) combi oven, hottest steam mode at 110°C, or [VA06](/vatti-magic-series-combi-oven-va06/) combi oven, the same with steam volume on high',
   'huat kueh, huat kueh recipe, huat kuih, fa gao, fatt koh, 发糕, steamed prosperity cake, Chinese New Year cake, huat kueh with baking powder'),
  (56, 165, 2, 'Gula Melaka Huat Kueh',
   'Brown, fragrant huat kueh sweetened with gula melaka and pandan, steamed on high until the tops split.',
   50, 20, 70, '6', '6 cakes', 'Chinese, Malaysian', 'Dessert', NULL,
   'We have not tested these times in a VATTI oven yet. Check that a skewer comes out clean before you take the cakes out. Cool the syrup completely: hot syrup sets the baking powder off in the bowl instead of in the oven. The darker the gula melaka, the darker the cakes.',
   NULL,
   '[VA05](/built-in-combi-oven-va05/) combi oven, hottest steam mode at 110°C, or [VA06](/vatti-magic-series-combi-oven-va06/) combi oven, the same with steam volume on high',
   'gula melaka huat kueh, gula melaka huat kueh recipe, palm sugar huat kueh, 椰糖发糕, huat kuih gula melaka');

INSERT INTO recipe_ingredient (recipe_id, position, text) VALUES
  (55, 1, '200 g plain flour'),
  (55, 2, '50 g rice flour'),
  (55, 3, '1 tbsp (12 g) baking powder, fresh'),
  (55, 4, '¼ tsp salt'),
  (55, 5, '100 g caster sugar'),
  (55, 6, '120 ml water, at room temperature'),
  (55, 7, '120 ml coconut milk'),
  (55, 8, '2 tbsp (30 ml) cooking oil, plus a little for the tops'),
  (55, 9, 'A few drops of pink or red food colouring'),
  (56, 1, '130 g gula melaka, chopped'),
  (56, 2, '150 ml water'),
  (56, 3, '2 pandan leaves, knotted'),
  (56, 4, '200 g plain flour'),
  (56, 5, '50 g rice flour'),
  (56, 6, '1 tbsp (12 g) baking powder, fresh'),
  (56, 7, '¼ tsp salt'),
  (56, 8, '100 ml coconut milk'),
  (56, 9, '2 tbsp (30 ml) cooking oil, plus a little for the tops');

INSERT INTO recipe_step (recipe_id, position, text) VALUES
  (55, 1, 'Line six firm 100 ml cups with paper cases. Fill the oven''s water tank to the MAX line, set the hottest steam mode to 110°C for 20 minutes (steam volume on high in the VA06) and start it. It preheats while you mix.'),
  (55, 2, 'Stir the sugar and salt into the water until dissolved, then stir in the coconut milk, oil and colouring.'),
  (55, 3, 'Sift the plain flour, rice flour and baking powder into a large bowl.'),
  (55, 4, 'When the oven is almost preheated, pour in the liquid and whisk just until no dry flour is left. The batter should fall from the spoon in a slow ribbon.'),
  (55, 5, 'Fill the cups 90% full straight away and set them 3 cm apart on the steam pan. If you like, dip a skewer in oil and draw a cross on each top to guide the split.'),
  (55, 6, 'When the oven has preheated, put on oven gloves and stand back as you open the door, because hot steam comes out. Slide the steam pan in at level 2, close the door, press start and steam for 18 to 20 minutes. If the oven has already started by itself, pause it before you open the door, then set the time again and restart it. Do not open the door before 18 minutes.'),
  (55, 7, 'If the oven is still running, pause it. With oven gloves on, stand back as you open the door, because hot steam comes out. Push a skewer into the middle of a cake; it should come out clean. If not, close the door, set 3 more minutes and start the oven again.'),
  (55, 8, 'In oven gloves, take the pan out. Rest the cakes for 5 minutes, lift them out of the cups and cool them on a rack. Pour away the water left in the tank.'),
  (56, 1, 'Simmer the gula melaka, water and pandan leaves until the sugar melts, about 5 minutes. Strain, top up with water to 220 ml if needed, and cool completely, about 30 minutes.'),
  (56, 2, 'Line six firm 100 ml cups with paper cases. Fill the oven''s water tank to the MAX line, set the hottest steam mode to 110°C for 20 minutes (steam volume on high in the VA06) and start it. It preheats while you mix.'),
  (56, 3, 'Sift the plain flour, rice flour, baking powder and salt into a large bowl.'),
  (56, 4, 'Stir the coconut milk and oil into the cold syrup. When the oven is almost preheated, pour it into the flour and whisk just until no dry flour is left.'),
  (56, 5, 'Fill the cups 90% full straight away and set them 3 cm apart on the steam pan. If you like, draw a cross on each top with an oiled skewer.'),
  (56, 6, 'When the oven has preheated, put on oven gloves and stand back as you open the door, because hot steam comes out. Slide the steam pan in at level 2, close the door, press start and steam for 18 to 20 minutes. If the oven has already started by itself, pause it before you open the door, then set the time again and restart it. Do not open the door before 18 minutes. Then, if the oven is still running, pause it. With oven gloves on, stand back from the steam as you open the door. The tops should be split and a skewer should come out clean. If not, close the door, set 3 more minutes and start the oven again.'),
  (56, 7, 'In oven gloves, take the pan out. Rest the cakes for 5 minutes, lift them out of the cups and cool them on a rack. Pour away the water left in the tank.');

-- Images: four, on R2. 9150 is the cover and the pink card, 9151 the gula melaka
-- card and its section, 9152 the tray section, 9153 the troubleshooting section.

INSERT INTO image (id, url, legacy_url, alt, width, height) VALUES
  (9150, 'https://cdn.vattimalaysia.com/2027/01/huat-kueh-pink-split-tops.webp', NULL,
   'Five pink huat kueh on a plate, each top split open into petals, with mandarin oranges beside them.', 1344, 752),
  (9151, 'https://cdn.vattimalaysia.com/2027/01/huat-kueh-gula-melaka.webp', NULL,
   'Brown gula melaka huat kueh with split tops on a cooling rack, beside a block of gula melaka and pandan leaves.', 1344, 752),
  (9152, 'https://cdn.vattimalaysia.com/2027/01/huat-kueh-cups-on-steam-tray.webp', NULL,
   'Twelve metal cups lined with paper cases and filled almost to the top with pink batter, in rows of four by three on a perforated steam tray.', 1344, 752),
  (9153, 'https://cdn.vattimalaysia.com/2027/01/huat-kueh-split-and-smooth.webp', NULL,
   'Two pink huat kueh side by side: one split wide open into petals, the other a smooth closed dome.', 1344, 752);
UPDATE article SET featured_image_id = 9150 WHERE id = 165 AND lang = 'en-MY';
UPDATE recipe SET hero_image_id = 9150 WHERE id = 55;
UPDATE recipe SET hero_image_id = 9151 WHERE id = 56;
UPDATE article SET body_md = replace(replace(replace(body_md,
  '## Why huat kueh does not split, and how to fix it' || char(10) || char(10),
  '## Why huat kueh does not split, and how to fix it' || char(10) || char(10) || '![Two pink huat kueh side by side: one split wide open into petals, the other a smooth closed dome.](https://cdn.vattimalaysia.com/2027/01/huat-kueh-split-and-smooth.webp)' || char(10) || char(10)),
  '## How to set up the tray and cups for huat kueh' || char(10) || char(10),
  '## How to set up the tray and cups for huat kueh' || char(10) || char(10) || '![Twelve metal cups lined with paper cases and filled almost to the top with pink batter, in rows of four by three on a perforated steam tray.](https://cdn.vattimalaysia.com/2027/01/huat-kueh-cups-on-steam-tray.webp)' || char(10) || char(10)),
  '### Gula melaka, pandan and two-tone' || char(10) || char(10),
  '### Gula melaka, pandan and two-tone' || char(10) || char(10) || '![Brown gula melaka huat kueh with split tops on a cooling rack, beside a block of gula melaka and pandan leaves.](https://cdn.vattimalaysia.com/2027/01/huat-kueh-gula-melaka.webp)' || char(10) || char(10))
  WHERE id = 165 AND lang = 'en-MY';
INSERT INTO article_image (article_id, image_id, position) VALUES (165, 9153, 1), (165, 9152, 2), (165, 9151, 3);
