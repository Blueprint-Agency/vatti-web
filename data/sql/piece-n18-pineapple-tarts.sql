-- N18, pineapple tarts (tart nenas) in a built-in oven, English edition
-- (content schedule, December). The Malay and Chinese editions are
-- translation-n18-pineapple-tarts-{ms,zh}.sql, sharing translation_key
-- 'pineapple-tart-recipe'. Malay is the lead edition by volume. Links to the
-- O7559, VA05 and VA06, to the two baking guides (oven symbol for baking, how
-- long to preheat) and up to N11, the built-in oven pillar, which is the oven
-- category page /combi-and-steam-oven-in-malaysia/. Live in December for
-- Chinese New Year (6 Feb 2027) and Hari Raya (about 10 Mar 2027).
--
-- Target (Ubersuggest MY en, 2026-12-02 and 2026-12-05): `pineapple tart
-- recipe` 590 (SD 22), 1,900 in January and February. `pineapple tarts` 2,900
-- (SD 22) rides in the title, but its autocomplete is shopping (near me,
-- price, where to buy), so it is not the lead. `pineapple jam recipe` 90 is
-- the second card.
--
-- Results page (Ubersuggest SERP MY en, collected 2026-11-28; pages read
-- 2026-12-05): AI Overview first, then Singapore and Malaysian recipe blogs
-- (golf-ball tarts, open-faced tarts, an easy recipe), a recipe carousel,
-- short videos and four YouTube recipes. Every result splits jam from pastry,
-- uses grams, and bakes at 150 to 180°C for 15 to 30 minutes, one tray at a
-- time; each covers one shape. Autocomplete asks: why my pineapple tart is
-- hard, how long can pineapple tarts last, can they be frozen, oven
-- temperature, egg wash, roll, open face, golf ball, air fryer, halal.
--
-- Two recipe cards (the tarts, then the jam), so two Recipe JSON-LD nodes.
-- VATTI claims come from product_spec, product_feature and the transcribed
-- panels in product_image.caption_md only: O7559, 9 baking functions (spec
-- 273), 75 L (272), "75L big capacity with 5 layer" and "you can prepare
-- multiple meals and pans of baked goods simultaneously" (captions 1 and 4);
-- VA05, 9 baking + 3 steam functions (312), dual temperature control (315),
-- two top elements, a back and a bottom element with a 4D fan, so "a tray of
-- biscuits at the back of the oven match the ones at the front" (feature 4),
-- upper and lower elements set to different temperatures (feature 5); VA06,
-- 8 baking modes (324) and dual temperature control (330). VATTI's sheets
-- count baking functions without naming them, so the page names the heat
-- ("top and bottom heat, no fan", the two-line bake symbol) and points to the
-- symbol guide, and says so. The VA05's top-bottom difference is not quoted
-- (the panel says 20°C, the feature row 30°C). Setting the lower element
-- hotter for pale bases is worded as our suggestion. 170°C, the fan
-- alternative and every time are the recipe's, not VATTI figures. The O7559's
-- air-fry function is not suggested for pastry.
--
-- Halal as written: vanilla essence, no alcohol. Calories NULL rather than
-- estimated. No brands (no butter, flour or margarine brand), prices, running
-- costs, installation copy or em dashes.
--
-- Images: 9145 to 9148, food only, generated 2026-12-05 and on R2 under
-- 2026/12/; the rows are at the foot of this file.

INSERT INTO article (id, slug, path, section, title, h1, meta_description, body_md, word_count, reading_minutes, author, featured_image_id, published_at, modified_at, schema_disabled, is_published, lang, translation_key)
VALUES (162, 'pineapple-tart-recipe', 'recipe/pineapple-tart-recipe', 'recipe',
'Pineapple Tart Recipe: Open-Faced and Rolled Pineapple Tarts',
'Pineapple Tart Recipe, Melt-in-the-Mouth, a Festive Batch at a Time',
'Homemade pineapple jam and a buttery pastry, baked at 170°C for 15 to 22 minutes. Open-faced and rolled pineapple tarts, how to stop cracks, and how long they keep.',
'Pineapple tarts need two things made separately: a thick jam of grated fresh pineapple cooked down with sugar, cinnamon, cloves and star anise for 70 to 90 minutes, until it is amber and holds a line in the pan, and a short pastry of butter, icing sugar, egg yolks, plain flour, cornflour and milk powder. Bake them at 170°C with top and bottom heat, 15 to 18 minutes for open-faced tarts and 18 to 22 minutes for rolled ones, until the edges are golden. This recipe makes about 70 tarts, in both shapes, and shows how to bake a festive batch tray after tray in a built-in oven.

### At a glance

- **Jam:** 1.2 kg of pineapple flesh and 200 g sugar cook down to about 550 g. Make it a day ahead.
- **Pastry:** 250 g butter to 375 g plain flour, with icing sugar, 2 egg yolks, cornflour and milk powder. Mix it as little as you can.
- **Shapes:** open-faced (10 g pastry, 7 g jam) or rolled, tart nenas gulung (10 g pastry around a 7 g log of jam).
- **Oven:** 170°C, top and bottom heat with no fan, middle shelf, preheated for 15 minutes.
- **Done when:** the pastry edges are golden and the bases lightly coloured.
- **Keeps:** 2 to 3 weeks in an airtight container, once completely cold.

## The pineapple jam

The jam decides whether the tarts crack, go mouldy or keep for weeks, so give it time. Use ripe local pineapples, such as Morris or Josapine, that smell sweet at the base. Grate the flesh coarsely, or pulse it in a blender to a rough pulp rather than a purée: the fibres give the jam its bite.

Press out about half the juice before cooking (drink it), then cook the pulp with a cinnamon stick, cloves and star anise until most of the liquid has gone, about 30 minutes. Only then add the sugar. Sugar added early catches and darkens before the fruit has dried. Keep stirring on a low heat for another 40 to 60 minutes. The jam is ready when it turns golden amber, comes away from the pan in one mass and a spatula drawn across the base leaves a clean path that does not fill back in.

Let it cool completely, then chill it overnight. Cold jam rolls into neat balls without sticking.

## The pastry: melt-in-the-mouth, not hard

Malaysian pineapple tart pastry is short and crumbly, and it should melt rather than snap. Three things get it there:

- **Cornflour and milk powder.** They replace some of the flour, so less gluten forms and the pastry stays tender.
- **Butter softened, but still cool.** About 20 minutes out of the fridge in a Malaysian kitchen. Butter that has gone oily makes a greasy dough that spreads.
- **Mix the flour in by hand, and stop.** Fold it in with a spatula until the dough just holds together. Kneading develops gluten, and that is what makes a hard tart.

If the dough is too soft to handle, chill it for 15 minutes. If it crumbles when you press it, it is a little dry: work in a teaspoon of beaten egg yolk or milk.

## Open-faced or rolled: two shapes

Malaysian bakers make both, and the dough above suits either. Shape a whole tray before the next goes in.

| Shape | Pastry | Jam | At 170°C, top and bottom heat |
| --- | --- | --- | --- |
| Open-faced | 10 g, a 4 cm round | 7 g ball | 15 to 18 minutes |
| Rolled (gulung) | 10 g, a 6 x 4 cm strip | 7 g log | 18 to 22 minutes |
| Closed ball | 12 g, wrapped round | 8 g ball | 20 to 25 minutes |

### Open-faced tarts

Roll the dough 7 mm thick between two sheets of baking paper and cut 4 cm rounds with a fluted cutter, or press it with a tart mould. Press a dip in the centre with your thumb or the back of a measuring spoon and set a ball of jam in it. Pinching the edge into petals with pastry tweezers makes the flower tart, tart nenas bunga. Brush only the pastry with egg wash, never the jam.

### Rolled tarts (tart nenas gulung)

Flatten 10 g of dough into a strip about 6 x 4 cm, lay a log of jam along one long side and roll the pastry round it, seam underneath. Trim the ends square. A tart press makes ridged strips quickly; by hand, run the tines of a fork along the top. Brush the whole roll with egg wash.

## Baking a festive batch in a built-in oven

Seventy tarts is two trays, about 35 tarts each. Bake them one tray at a time with still heat for the best colour, and shape the next tray while one is in: at about 20 minutes a tray, the batch moves steadily.

- **One tray:** a baking function with top and bottom heat and no fan, the two-line icon (see [which oven symbol is bake](/tips-tricks/oven-symbol-for-baking/)), at 170°C on the middle shelf.
- **Two trays at once:** a fan baking function at 150 to 160°C, the trays on two shelves, swapped and turned front to back halfway.
- **Preheat fully.** Allow 15 minutes. See [how long to preheat an oven](/tips-tricks/how-long-to-preheat-oven/).

The [VATTI O7559 built-in air fryer oven](/vatti-built-in-air-fryer-oven-07559/) has nine baking functions in a 75 litre cavity on five levels, built, in VATTI''s words, to bake several pans of baked goods at once. The [VA05](/built-in-combi-oven-va05/) combi oven has nine baking functions, with two top elements, a back element and a bottom one, plus a 4D fan for the fan setting when you bake two trays at once, and its upper and lower elements can be set to different temperatures. The [VA06](/vatti-magic-series-combi-oven-va06/) has eight baking modes and dual temperature control. VATTI''s sheets count the baking functions rather than naming each one, so match the icon in your manual. If the bases stay pale while the tops are golden, setting the lower element a little hotter than the upper on the VA05 is our suggestion rather than a VATTI setting.

[![VATTI O7559 built-in air fryer oven](https://cdn.vattimalaysia.com/2024/08/Built-in-air-fryer-oven-07559-product-photo.webp)](/vatti-built-in-air-fryer-oven-07559/)
[![VATTI VA05 combi oven](https://cdn.vattimalaysia.com/2026/08/built-in-combi-oven-va05-front.webp)](/built-in-combi-oven-va05/)
[![VATTI VA06 combi oven](https://cdn.vattimalaysia.com/2026/08/vatti-magic-series-combi-oven-va06-front.webp)](/vatti-magic-series-combi-oven-va06/)

## Storing pineapple tarts

Cool the tarts on the tray for 10 minutes, since warm pastry breaks, then on a rack until completely cold. Pack them in an airtight container with baking paper between the layers and keep them somewhere cool and dry. They keep 2 to 3 weeks, longer when the jam was cooked properly dry, and taste better on the second day, when the pastry has mellowed. Baked tarts freeze for a month; thaw them in their closed container so no condensation forms on the pastry. To crisp tarts that have softened, warm them at 120°C for 10 minutes and let them cool again.

## Pineapple tart FAQs

**Why do my pineapple tarts crack?**
Usually the jam is still wet: its water turns to steam and splits the pastry, so cook it until a spatula leaves a clean path across the pan. Dough that is too dry, or handled until warm and stiff, also cracks, and so does an oven above 170°C. Fine cracks on closed balls are normal and close a little as they cool.

**Why is my pineapple tart pastry hard?**
The flour was overworked or there is too much of it. Fold the flour in only until the dough holds, weigh it rather than scooping, and keep the cornflour and milk powder in. Overbaking hardens it too: take the tarts out when the edges are golden, not brown.

**Why is my pastry too soft or too crumbly to shape?**
Too soft means the butter was too warm: chill the dough for 15 minutes and work on a cool surface. Too crumbly means it is a little dry: work in a teaspoon of beaten egg yolk or milk, then stop as soon as it holds together.

**Can I use ghee or margarine instead of butter?**
Yes. Swapping 50 g of the butter for ghee gives a more fragrant, more crumbly pastry. Margarine makes a firmer pastry that holds its shape better in hot weather but tastes less rich. All butter gives the fullest flavour.

**How thick should pineapple jam for tarts be?**
Thick enough to roll into a ball that holds its shape when cold. In the pan, it should come away in one mass and leave a clean line when you draw a spatula through it. A runny jam spreads off open tarts, bursts rolled ones and goes mouldy within days.

**How long do pineapple tarts last?**
Two to three weeks in an airtight container in a cool, dry place, and about a month in the freezer. A dry jam keeps longest. Throw away any tart that shows mould, and check the rest.

**Can I use canned pineapple for the jam?**
You can, but it makes a softer, sweeter jam with less of the sour edge. Drain it well, press out the syrup, cut the sugar by half and cook it longer. Fresh pineapple gives the texture most Malaysian bakers want.

**Can I bake pineapple tarts in an air fryer?**
A few at a time, at about 150°C for 12 to 15 minutes, watching closely, since a basket browns the tops quickly. For a festive batch, a tray in a full-size oven on a baking function is quicker and more even.

## More recipes for a VATTI oven

For a steamed cake at Chinese New Year, try our [huat kueh recipe](/recipe/huat-kueh-recipe/).

- [Cream puffs with custard filling](/recipe/cream-puff-with-custard-filing-recipe/)
- [Crunchy homemade granola](/recipe/how-to-prepare-granola/)
- [Kek kukus coklat moist, moist chocolate steamed cake](/recipe/moist-chocolate-steamed-cake/)
- [Easy chicken lasagna](/recipe/simple-chicken-lasagna-recipe/)

## Final thoughts

Good pineapple tarts come down to a jam cooked properly dry, a pastry mixed as little as possible and a steady 170°C, one tray at a time. In a built-in oven the whole festive batch is done in an afternoon. See the [VATTI built-in ovens](/combi-and-steam-oven-in-malaysia/) that bake, steam and air-fry in one cavity.

[Explore VATTI built-in ovens](/combi-and-steam-oven-in-malaysia/)', 1637, 8, 'Vatti Malaysia', NULL, '2026-12-05T20:00:00+08:00', '2026-12-05T20:00:00+08:00', 0, 1, 'en-MY', 'pineapple-tart-recipe');
INSERT INTO article_category (article_id, category_id, is_primary) VALUES (162, (SELECT id FROM blog_category WHERE slug = 'recipe'), 1);

INSERT INTO recipe (id, article_id, position, name, description, prep_minutes, cook_minutes, total_minutes, yield_qty, yield_label, cuisine, meal_category, calories, notes, hero_image_id, appliance_md, keywords) VALUES
  (49, 162, 1, 'Pineapple Tarts (Tart Nenas), Open-Faced or Rolled',
   'Melt-in-the-mouth butter pastry around homemade pineapple jam, shaped open-faced or rolled and baked at 170°C until golden at the edges.',
   60, 45, 105, '70', 'about 70 tarts', 'Malaysian, Nyonya', 'Snack', NULL,
   'Make the jam (the second card) a day ahead. Bake one tray at a time with top and bottom heat; for two trays at once, use a fan baking function at 150 to 160°C and swap the trays halfway. Weigh the flour rather than scooping it.',
   NULL,
   '[O7559](/vatti-built-in-air-fryer-oven-07559/) built-in oven, or the [VA05](/built-in-combi-oven-va05/) or [VA06](/vatti-magic-series-combi-oven-va06/) combi oven, a baking function with top and bottom heat',
   'pineapple tart recipe, pineapple tarts, tart nenas, open-faced pineapple tarts, pineapple tart roll, tart nenas gulung, melt in the mouth pineapple tarts, Chinese New Year cookies, Hari Raya cookies'),
  (50, 162, 2, 'Pineapple Jam for Tarts',
   'Grated fresh pineapple cooked down with sugar, cinnamon, cloves and star anise until thick, amber and firm enough to roll into balls.',
   20, 80, 100, '550 g', 'about 550 g, enough for 70 tarts', 'Malaysian, Nyonya', 'Snack', NULL,
   'Cook the jam the day before and chill it overnight. For very sweet pineapples, use 150 g sugar. It keeps for 2 weeks in a closed jar in the fridge.',
   NULL,
   NULL,
   'pineapple jam recipe, pineapple jam for tarts, pineapple tart filling, jem nenas, homemade pineapple jam');

INSERT INTO recipe_ingredient (recipe_id, position, text) VALUES
  (49, 1, '250 g butter, softened but still cool'),
  (49, 2, '60 g icing sugar'),
  (49, 3, '2 egg yolks'),
  (49, 4, '1 tsp vanilla essence'),
  (49, 5, '375 g plain flour'),
  (49, 6, '30 g cornflour'),
  (49, 7, '30 g full-cream milk powder'),
  (49, 8, '¼ tsp salt (leave it out if the butter is salted)'),
  (49, 9, '550 g pineapple jam (the second card), chilled'),
  (49, 10, '1 egg yolk beaten with 1 tsp milk, for the egg wash'),
  (50, 1, '2 ripe pineapples, about 1.2 kg of flesh once peeled, the eyes and core removed'),
  (50, 2, '200 g sugar'),
  (50, 3, '1 cinnamon stick, about 5 cm'),
  (50, 4, '4 cloves'),
  (50, 5, '2 star anise'),
  (50, 6, 'A pinch of salt');

INSERT INTO recipe_step (recipe_id, position, text) VALUES
  (49, 1, 'Roll the cold jam into 7 g balls for open-faced tarts or 7 g logs for rolled ones, and keep them chilled.'),
  (49, 2, 'Beat the butter and icing sugar until creamy and pale, about 2 minutes, then beat in the egg yolks and vanilla.'),
  (49, 3, 'Sift in the flour, cornflour, milk powder and salt and fold them in with a spatula until the dough just holds together. Do not knead. Chill it for 15 minutes if it is soft.'),
  (49, 4, 'Preheat the oven for 15 minutes to 170°C on a baking function with top and bottom heat and no fan, with a shelf in the middle, and line the trays with baking paper.'),
  (49, 5, 'For open-faced tarts, roll the dough 7 mm thick, cut 4 cm rounds, press a dip in each and set a ball of jam in it. For rolled tarts, flatten 10 g of dough into a 6 x 4 cm strip, roll it round a log of jam with the seam underneath and trim the ends.'),
  (49, 6, 'Set the tarts 2 cm apart on the tray and brush the pastry, not the jam, with the egg wash.'),
  (49, 7, 'Bake one tray at a time on the middle shelf, 15 to 18 minutes for open-faced tarts and 18 to 22 minutes for rolled ones, until the edges are golden and the bases lightly coloured. Shape the next tray meanwhile.'),
  (49, 8, 'Cool on the tray for 10 minutes, then on a rack until completely cold, and store in an airtight container.'),
  (50, 1, 'Grate the pineapple flesh coarsely, or pulse it in a blender to a rough pulp.'),
  (50, 2, 'Tip the pulp into a sieve and press out about half the juice.'),
  (50, 3, 'Cook the pulp with the cinnamon, cloves and star anise in a wide pan over a medium heat, stirring, until most of the liquid has gone, about 30 minutes.'),
  (50, 4, 'Add the sugar and salt and cook on a low heat for 40 to 60 minutes more, stirring often, until the jam is golden amber and a spatula drawn across the pan leaves a clean path.'),
  (50, 5, 'Take out the whole spices, cool the jam completely, then cover and chill it overnight.');

-- Images: switched on 2026-12-05 (generated in Higgsfield, gpt_image_2, low;
-- food only; on R2 under 2026/12/). Original note: Generate these food-only pictures (no oven, no
-- brand, no text, 1344 x 752), stage them under old-media/2026/12/, run
-- `pnpm media:upload`, correct width and height to the files, then uncomment
-- this block. Never before the upload (CLAUDE.md § Images). 9145 is the
-- featured picture and the tarts card; 9146 and 9147 go into the body under
-- the two shape headings; 9148 is the jam card and the body picture under the
-- jam heading. The Malay and Chinese files carry their own alt text.
--
INSERT INTO image (id, url, legacy_url, alt, width, height) VALUES
  (9145, 'https://cdn.vattimalaysia.com/2026/12/pineapple-tarts-open-and-rolled.webp', NULL,
   'Homemade pineapple tarts on a plate: golden open-faced tarts topped with amber pineapple jam beside rolled tarts with the jam showing at the ends.', 1344, 752),
  (9146, 'https://cdn.vattimalaysia.com/2026/12/pineapple-tarts-open-faced.webp', NULL,
   'Open-faced pineapple tarts with fluted edges, each topped with a ball of amber pineapple jam, on baking paper.', 1344, 752),
  (9147, 'https://cdn.vattimalaysia.com/2026/12/pineapple-tarts-rolled-gulung.webp', NULL,
   'Rolled pineapple tarts, tart nenas gulung: glazed golden pastry rolls with ridged tops and pineapple jam visible at the ends, in paper cases.', 1344, 752),
  (9148, 'https://cdn.vattimalaysia.com/2026/12/pineapple-jam-thick.webp', NULL,
   'Thick homemade pineapple jam, golden amber and fibrous, in a bowl with a cinnamon stick, cloves and star anise beside it.', 1344, 752);
UPDATE article SET featured_image_id = 9145 WHERE id = 162 AND lang = 'en-MY';
UPDATE recipe SET hero_image_id = 9145 WHERE id = 49;
UPDATE recipe SET hero_image_id = 9148 WHERE id = 50;
UPDATE article SET body_md = replace(replace(replace(body_md,
  '## The pineapple jam' || char(10) || char(10),
  '## The pineapple jam' || char(10) || char(10) || '![Thick homemade pineapple jam, golden amber and fibrous, in a bowl with a cinnamon stick, cloves and star anise beside it.](https://cdn.vattimalaysia.com/2026/12/pineapple-jam-thick.webp)' || char(10) || char(10)),
  '### Open-faced tarts' || char(10) || char(10),
  '### Open-faced tarts' || char(10) || char(10) || '![Open-faced pineapple tarts with fluted edges, each topped with a ball of amber pineapple jam, on baking paper.](https://cdn.vattimalaysia.com/2026/12/pineapple-tarts-open-faced.webp)' || char(10) || char(10)),
  '### Rolled tarts (tart nenas gulung)' || char(10) || char(10),
  '### Rolled tarts (tart nenas gulung)' || char(10) || char(10) || '![Rolled pineapple tarts, tart nenas gulung: glazed golden pastry rolls with ridged tops and pineapple jam visible at the ends, in paper cases.](https://cdn.vattimalaysia.com/2026/12/pineapple-tarts-rolled-gulung.webp)' || char(10) || char(10))
  WHERE id = 162 AND lang = 'en-MY';
INSERT INTO article_image (article_id, image_id, position) VALUES (162, 9148, 1), (162, 9146, 2), (162, 9147, 3);
