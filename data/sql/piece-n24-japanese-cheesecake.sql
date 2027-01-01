-- N24, Japanese cheesecake in a combi oven, English edition and the lead
-- (content schedule, January 2027). The Malay and Chinese editions are
-- translation-n24-japanese-cheesecake-{ms,zh}.sql, sharing translation_key
-- 'japanese-cheesecake-recipe'. Links to the VA05, VA06 and O7559, the cake
-- setting guide, three recipes, and up to the oven pillar.
--
-- Published 2027-01-01, the day it was approved. The owner chose not to wait for a
-- test cook. Each edition says so beside the oven settings and on the recipe card.
-- Take that line out once it has been tested in a VATTI oven.
--
-- Target (Ubersuggest MY, 2027-01-01): `japanese cheesecake` 1,600 (SD 35 in the
-- English data, 41 in the Malay). `japanese cheesecake recipe` 390 (SD 38),
-- `cotton japanese cheesecake` 390 (SD 29). Much of the head term is people
-- looking for a shop, so the title says recipe. The viral yogurt and biscuit
-- "Japanese cheesecake" is a different dish and is not targeted.
--
-- Results page (Ubersuggest SERP MY en, collected 2026-11-26; pages read
-- 2027-01-01): AI Overview, a recipe blog, a local pack, recipe carousel, People
-- Also Ask, videos. Seven recipe pages read, four of them ranking for the English
-- term. They bake at 120 to 200°C and disagree on soft or stiff peaks. None gives
-- a collar height, a safe centre temperature, water depth in cm or what to do in
-- a named oven, and only one each gives a tin depth and an oven mode.
--
-- VATTI facts, from the instruction manuals (read 2027-01-01): the mode listed for
-- butter cookies, chiffon cake and milk toast, default 160°C, 100 to 230°C (VA05
-- p.19, VA06 p.21); chiffon cake P02, 5 to 8 inch, level 1, wire rack, and caramel
-- pudding P13 in a water bath (VA05 p.22, VA06 p.24); combination modes listed for
-- wings, ribs, chicken and duck (VA05 pp.19 and 20, VA06 p.21); steam to 120°C;
-- water on a hot door may break the glass (p.3 in both). O7559: conventional mode,
-- bottom shelf only for grill or rotisserie, nothing on the floor (p.4); sponge
-- cake 0.68 kg, 3rd rack, 10 minutes' preheat, 150°C, 42 to 47 minutes (p.11). NOT
-- from a manual, so they are untested: 150°C in the combi ovens, all
-- times, the O7559's 2nd rack, the water bath, both tin sizes. The combi manuals do
-- not say which end level 1 is; the chiffon listing suggests the lowest.
--
-- The water bath is filled on the worktop, never through the open door, because of
-- the glass warning. 71°C for egg dishes: FoodSafety.gov. 2 hours at room
-- temperature: WHO. No other brand, price, running cost or installation copy.
-- Calories NULL. Images: see the foot.

INSERT INTO article (id, slug, path, section, title, h1, meta_description, body_md, word_count, reading_minutes, author, featured_image_id, published_at, modified_at, schema_disabled, is_published, lang, translation_key)
VALUES (194, 'japanese-cheesecake-recipe', 'recipe/japanese-cheesecake-recipe', 'recipe',
'Japanese Cheesecake Recipe: Fluffy, Jiggly, No Cracks',
'Japanese Cheesecake Recipe, in a Combi or Built-in Oven',
'Japanese cheesecake that stays fluffy: bake at 150°C in a water bath for 65 to 75 minutes. Tin size, soft-peak meringue, and how to fix cracks and wet bases.',
'Japanese cheesecake is light and jiggly because whipped egg white is folded into a cream cheese batter, then baked gently in a water bath. Bake a 20 cm cake at 150°C with top and bottom heat for 65 to 75 minutes, then switch the oven off and let the cake settle inside with the door ajar. The method is written for the VATTI VA05 and VA06 combi ovens, and for the O7559, which has no steam.

### At a glance

- **Tin:** 20 cm round with a fixed base, at least 7.5 cm deep, lined with a tall paper collar.
- **Batter:** 250 g cream cheese, 5 eggs, 50 g cake flour and 20 g cornflour.
- **Meringue:** soft peaks that bend over at the tip, not stiff ones.
- **Oven:** 150°C, top and bottom heat, no fan, with hot water about 2.5 cm deep around the tin.
- **Time:** 65 to 75 minutes, then 15 minutes with the oven off and the door ajar.
- **Done when:** the top springs back and a skewer comes out with no wet batter.
- **Keeps:** 3 days in the fridge.

## Japanese cheesecake settings for each VATTI oven

The settings below start from what each manual prints. None of the three manuals has a setting for Japanese cheesecake.

| | VA05 | VA06 | O7559 |
| --- | --- | --- | --- |
| Baking mode | The chiffon cake mode: a straight line with a wavy line under it at the top, and a straight line at the bottom | The chiffon cake mode: a straight line with a wavy line under it at the top, and a straight line at the bottom | Conventional: a straight line at the top and one at the bottom |
| What the manual prints | Default 160°C, range 100 to 230°C | Default 160°C, range 100 to 230°C | Sponge cake at 150°C |
| Set it to | 150°C | 150°C | 150°C |
| Shelf | Level 1, as for chiffon cake | Level 1, as for chiffon cake | 2nd from the bottom |
| Preheating | Automatic. It beeps, then starts after 1 minute | Automatic. It asks for the food, then starts after 1 minute | 10 minutes, as for sponge cake |
| Water bath | A roasting tin on the wire rack | A roasting tin on the wire rack | A roasting tin on the grid |

For the VA05 and VA06, 150°C and the 65 to 75 minutes are this recipe''s own. So are the shelf and the time for the O7559, whose manual bakes its sponge cake on the 3rd shelf. This cake is taller, so it sits one lower. Go by the tests below, because ovens differ.

We have not tested these times in a VATTI oven yet. Check that the middle is cooked before you serve it: 71°C on a food thermometer.

### Do you need steam for Japanese cheesecake?

You need moist, gentle heat, and a water bath gives you that. Both combi manuals already use one: they list caramel pudding, another egg dish, in a water bath. The two ovens also have combination modes, but the manuals list those for chicken wings, ribs and roast duck, not cakes. So this recipe uses the water bath. Do not use the plain steam modes. They stop at 120°C and give a pale, wet top.

### Japanese cheesecake in the O7559, without steam

The [O7559](/vatti-built-in-air-fryer-oven-07559/) does not need steam for this cake. Use conventional mode, not the fan or air fry function, because moving air dries and cracks the top. Do not use the oven''s own dripping pan on the bottom shelf: the manual keeps that shelf for grilling and the rotisserie. Never put a tin on the oven floor.

[![VATTI VA05 combi oven](https://cdn.vattimalaysia.com/2026/08/built-in-combi-oven-va05-front.webp)](/built-in-combi-oven-va05/)
[![VATTI VA06 combi oven](https://cdn.vattimalaysia.com/2026/08/vatti-magic-series-combi-oven-va06-front.webp)](/vatti-magic-series-combi-oven-va06/)
[![VATTI O7559 built-in air fryer oven](https://cdn.vattimalaysia.com/2024/08/Built-in-air-fryer-oven-07559-product-photo.webp)](/vatti-built-in-air-fryer-oven-07559/)

## Choosing and lining the tin

1. **Use a fixed base.** Water gets into a loose-base tin, even through foil. If that is all you have, stand it inside a slightly larger cake tin, and stand both in the water.
2. **Line the base and the side.** Cut a paper strip 10 cm tall, so it stands about 2.5 cm above the rim. The cake climbs the paper as it rises. Before that, fold two long strips of baking paper and lay them in a cross under the base paper, with the ends about 3 cm over the rim and clear of the water, to lift the cake out.
3. **Grease the tin, not the paper.** The grease holds the paper in place, and the paper peels off after baking.

| Tin | Quantity | Eggs | Time at 150°C |
| --- | --- | --- | --- |
| 15 cm (6 inch) round | 60% of the recipe | 3 | 50 to 60 minutes |
| 20 cm (8 inch) round | This recipe | 5 | 65 to 75 minutes |

For the 15 cm tin, use 150 g cream cheese, 25 g butter, 70 ml milk, 30 g cake flour, 12 g cornflour, 60 g sugar and 2 tsp lemon juice: 1½ tsp for the batter and ½ tsp for the whites. Add a pinch of salt and ½ tsp vanilla. Set 60 minutes and start testing at 50.

## The meringue: soft peaks, not stiff

The egg white is the only thing that lifts this cake, and it decides whether the top cracks.

- **Start clean.** Use a dry bowl with no trace of yolk or oil.
- **Whisk on medium.** Add the sugar in three parts once the whites are foamy. Medium speed makes small, strong bubbles.
- **Stop at soft peaks.** Lift the whisk: the peak should stand, then bend over at the tip. Stiff meringue rises fast, cracks, then sinks.
- **Fold in three parts.** Loosen the cheese batter with the first third, then fold in the rest with a spatula until no white streaks are left.
- **Check the batter is lukewarm.** A hot batter melts the meringue. A cold one turns thick and is hard to fold.

## How to set up the water bath

1. Choose a roasting tin about 28 to 30 cm wide and at least 4 cm deep. A wider one holds more water and is hard to carry.
2. Do this on the worktop, just before baking. Stand the filled cake tin in the roasting tin and pour in hot water, not boiling, to about 2.5 cm.
3. Carry it level with both hands, in oven gloves, and set it on the rack. Close the door gently.
4. Do not pour water in through the open door. The combi manuals warn that water on a hot door can break the glass.
5. After baking, stand back as you open the door, because hot steam comes out. In dry oven gloves, hold the cake tin above the waterline, lift it straight up and let it drip over the roasting tin before you move it across the door. Leave the water in the oven until it is cool enough to carry.

## Why Japanese cheesecake cracks, collapses or turns wet

| What you see | Likely cause | What to change |
| --- | --- | --- |
| Cracked top | Oven too hot, stiff meringue, or the water bath ran dry | Lower the temperature by 10°C, stop at soft peaks and start with 2.5 cm of water. At a lower temperature it needs longer, so go by the skewer |
| Rose high, then sank a lot | Heat too strong at the start, or not baked long enough | Keep to 150°C, and bake until the skewer has no wet batter |
| Shrank with a waist | Cooled too fast, or left too long in the tin | Leave the door ajar for 15 minutes, then take it out of the tin after 10 minutes on a rack |
| Wet or soggy base | Water leaked in, or steam was trapped in the tin | Use a fixed base, and take the cake out while it is still warm |
| Dense, rubbery layer at the bottom | Meringue not folded in, or batter left standing | Fold until no streaks are left, and bake at once |
| Pale and sticky top | Too much steam, or underbaked | Use the baking mode, not a steam mode, and give it 5 more minutes |
| Top too dark before it is cooked | Too close to the top element | Lay foil loosely over the top. Do not seal it |

A little sinking and some fine wrinkles are normal. The cake loses some height as it cools.

## How to tell when it is done, and how to cool it

The centre should wobble like set jelly, not ripple like liquid. Press the top lightly: it should spring back. A skewer in the middle should come out with no wet batter, though a few moist crumbs are fine. With five eggs in the cake, it must be cooked through. If you have a food thermometer, the centre should be at least 71°C, the safe temperature for egg dishes.

1. Switch the oven off and leave the door ajar for 15 minutes.
2. Lift the cake tin out of the water in dry oven gloves, as above. Dry it and stand it on a rack for 10 minutes.
3. The tin is still hot, so keep the gloves on. Lift the cake out by the paper strips and peel off the side paper.
4. Eat it warm for the softest, most jiggly texture. Or cool it, then chill it for 3 hours for a closer, creamier slice.

Put it in the fridge within 2 hours. It keeps for 3 days, covered. Cut it with a thin knife dipped in hot water and wiped dry.

## Japanese cheesecake FAQs

**Why did my Japanese cheesecake crack?**
The top set before the middle finished rising. Usually the oven was too hot, the meringue was stiff or the water bath ran dry. Bake at 150°C on a low shelf, in a water bath, with soft peaks.

**Why does Japanese cheesecake collapse?**
Most often it is underbaked, or it rose too fast in a hot oven. Bake until a skewer has no wet batter, then cool it slowly with the door ajar. A small drop is normal.

**Can I make Japanese cheesecake without a water bath?**
It is likely to brown and crack more. The water keeps the heat around the tin gentle and the air moist, so we do not suggest leaving it out of this recipe.

**Can I bake it in an air fryer?**
Not with these times. A basket air fryer blows hot air on the top and has no room for a water bath. In the O7559, use conventional mode instead of the air fry function.

**What is the difference between Japanese and New York cheesecake?**
A Japanese cheesecake is closer to a soufflé: less cheese, whipped egg white and a little flour, with no biscuit base. A New York cheesecake is dense, rich and mostly cheese.

**How long does Japanese cheesecake last, and can it be frozen?**
It keeps for 3 days in the fridge and no more than 2 hours at room temperature. You can freeze it, but it loses its bounce as it thaws.

**Does this Japanese cheesecake contain gelatine or alcohol?**
This recipe uses no gelatine, wine or liqueur. Vanilla extract, though, is usually made with alcohol. For a halal cake, choose a halal-certified, alcohol-free vanilla, and check the logo on the cream cheese too.

## More baking for a VATTI oven

- [Cream puffs with custard filling](/recipe/cream-puff-with-custard-filing-recipe/)
- [Moist chocolate steamed cake](/recipe/moist-chocolate-steamed-cake/)
- [Pineapple tarts, open-faced and rolled](/recipe/pineapple-tart-recipe/)
- [Oven settings for cake](/tips-tricks/baking-cake-oven-setting/) (its cheesecake row is for a dense cheesecake, not this one)

## Final thoughts

Soft peaks, a gentle 150°C, a water bath and slow cooling: those four things make most of the difference. Make it once exactly as written, note how your oven browns the top, then adjust by 10°C. A cooler oven needs longer, so go by the skewer test. To compare ovens that steam and bake in one cavity, see the [VATTI combi and steam ovens](/combi-and-steam-oven-in-malaysia/).

[Compare VATTI built-in ovens](/combi-and-steam-oven-in-malaysia/)

## References

- VATTI, [VA05 instruction manual](https://cdn.vattimalaysia.com/2023/08/VA05-instruction-manual.pdf): water on a hot door, page 3; steps for use, page 10; pausing before you open the door, page 18; baking and steam modes, pages 19 and 20; chiffon cake and caramel pudding, page 22.
- VATTI, [VA06 instruction manual](https://cdn.vattimalaysia.com/2024/03/Megic-Series-Combi-Oven-VA06-Instruction-Manual.pdf): water on a hot door, page 3; steps for use, pages 11 and 12; baking and steam modes, page 21; chiffon cake and caramel pudding, page 24.
- VATTI, [O7559 instruction manual](https://cdn.vattimalaysia.com/2024/09/O7559-instruction-manual.pdf): bottom shelf and conventional mode, page 4; sponge cake, page 11.
- World Health Organization, [Five keys to safer food](https://www.who.int/docs/librariesprovider2/default-document-library/5keys_en.pdf): cooked food at room temperature.
- FoodSafety.gov, [Safe minimum internal temperatures](https://www.foodsafety.gov/food-safety-charts/safe-minimum-internal-temperatures): safe temperature for egg dishes.', 2030, 9, 'Vatti Malaysia', NULL, '2027-01-01T18:10:00+08:00', '2027-01-01T18:10:00+08:00', 0, 1, 'en-MY', 'japanese-cheesecake-recipe');
INSERT INTO article_category (article_id, category_id, is_primary) VALUES (194, (SELECT id FROM blog_category WHERE slug = 'recipe'), 1);

INSERT INTO recipe (id, article_id, position, name, description, prep_minutes, cook_minutes, total_minutes, yield_qty, yield_label, cuisine, meal_category, calories, notes, hero_image_id, appliance_md, keywords) VALUES
  (64, 194, 1, 'Japanese Cheesecake (Cotton Cheesecake)',
   'A light, jiggly soufflé cheesecake baked gently in a water bath until the top is golden.',
   45, 90, 135, '8', '8 slices', 'Japanese', 'Dessert', NULL,
   'We have not tested these times in a VATTI oven yet. Check that the middle is cooked before you serve it: 71°C on a food thermometer. Cooking time includes 15 minutes in the switched-off oven. Allow 3 more hours if you want to chill it. For a 15 cm tin, make 60% of the recipe with 3 eggs, set 60 minutes and start testing at 50.',
   NULL,
   '[VA05](/built-in-combi-oven-va05/) or [VA06](/vatti-magic-series-combi-oven-va06/) combi oven, or [O7559](/vatti-built-in-air-fryer-oven-07559/) built-in oven: 150°C, top and bottom heat, in a water bath',
   'japanese cheesecake, japanese cheesecake recipe, cotton cheesecake, japanese cotton cheesecake, souffle cheesecake, jiggly cheesecake, water bath cheesecake');

INSERT INTO recipe_ingredient (recipe_id, position, text) VALUES
  (64, 1, '250 g full-fat cream cheese, at room temperature'),
  (64, 2, '120 ml fresh milk'),
  (64, 3, '40 g unsalted butter'),
  (64, 4, '5 large eggs, separated while cold'),
  (64, 5, '50 g cake flour'),
  (64, 6, '20 g cornflour'),
  (64, 7, '¼ tsp salt'),
  (64, 8, '1 tbsp lemon juice: 2 tsp for the batter, 1 tsp for the whites'),
  (64, 9, '1 tsp vanilla extract'),
  (64, 10, '100 g caster sugar'),
  (64, 11, 'A little soft butter for the tin');

INSERT INTO recipe_step (recipe_id, position, text) VALUES
  (64, 1, 'Grease a 20 cm round fixed-base tin, at least 7.5 cm deep. Fold two long strips of baking paper and lay them in a cross in the tin, with the ends about 3 cm over the rim and clear of the water, to lift the cake out. Put the base paper on top, then line the side with a strip 10 cm tall.'),
  (64, 2, 'Put the cream cheese, milk and butter in a bowl over a pan of hot water. Whisk until smooth, then take it off and let it cool until lukewarm.'),
  (64, 3, 'Whisk in the egg yolks, 2 tsp lemon juice and the vanilla. Sift in the cake flour, cornflour and salt, whisk until smooth, and strain.'),
  (64, 4, 'Preheat the oven to 150°C with top and bottom heat, no fan. In the VA05 or VA06, choose the chiffon cake mode (a straight line with a wavy line under it at the top, and a straight line at the bottom) and set 75 minutes. In the O7559, use conventional mode and preheat for 10 minutes.'),
  (64, 5, 'Whisk the egg whites with 1 tsp lemon juice on medium speed until foamy. Add the sugar in three parts and whisk to soft peaks: the tip should bend over.'),
  (64, 6, 'Fold a third of the meringue into the cheese batter, then fold in the rest in two parts until no white streaks are left.'),
  (64, 7, 'Pour the batter into the tin and tap it once on the worktop. Stand it in a roasting tin and pour hot water around it to about 2.5 cm.'),
  (64, 8, 'When the oven has preheated, carry the roasting tin in level, with oven gloves. Use level 1 in the VA05 or VA06, or the 2nd shelf from the bottom in the O7559. Close the door and bake for 65 to 75 minutes. If a combi oven has already started by itself, pause it before you open the door, then set the time again and restart it.'),
  (64, 9, 'Test from 65 minutes. Pause a combi oven before you open the door, and stand back from the steam. The top should spring back, the middle should wobble like jelly, and a skewer should come out with no wet batter. If not, close the door, restart the oven if you paused it, bake for 5 minutes more and test again.'),
  (64, 10, 'Switch the oven off and leave the door ajar for 15 minutes.'),
  (64, 11, 'In dry oven gloves, lift the cake tin straight up, let it drip over the roasting tin, then dry it and rest it on a rack for 10 minutes. Keep the gloves on, lift the cake out by the paper strips and peel off the side paper. Serve it warm, or cool it and chill it for 3 hours.');

-- Images: four, on R2. The first is the cover and the recipe card.

INSERT INTO image (id, url, legacy_url, alt, width, height) VALUES
  (9185, 'https://cdn.vattimalaysia.com/2027/01/japanese-cheesecake-slice.webp', NULL,
   'A tall golden Japanese cheesecake on a plate with one slice cut out, showing its fine, pale crumb.', 1344, 752),
  (9186, 'https://cdn.vattimalaysia.com/2027/01/japanese-cheesecake-soft-peaks.webp', NULL,
   'A whisk held up with soft-peak meringue on it, the tip bending over.', 1344, 752),
  (9187, 'https://cdn.vattimalaysia.com/2027/01/japanese-cheesecake-water-bath.webp', NULL,
   'A round cake tin of batter with a tall paper collar, standing in shallow water in a roasting tin on a worktop.', 1344, 752),
  (9188, 'https://cdn.vattimalaysia.com/2027/01/japanese-cheesecake-smooth-and-cracked.webp', NULL,
   'Two Japanese cheesecakes side by side: one with a smooth golden top, the other cracked across the top.', 1344, 752);
UPDATE article SET featured_image_id = 9185, featured_image_alt = 'A tall golden Japanese cheesecake on a plate with one slice cut out, showing its fine, pale crumb.' WHERE id = 194 AND lang = 'en-MY';
UPDATE recipe SET hero_image_id = 9185 WHERE id = 64;
UPDATE article SET body_md = replace(replace(replace(body_md,
  '## The meringue: soft peaks, not stiff' || char(10) || char(10),
  '## The meringue: soft peaks, not stiff' || char(10) || char(10) || '![A whisk held up with soft-peak meringue on it, the tip bending over.](https://cdn.vattimalaysia.com/2027/01/japanese-cheesecake-soft-peaks.webp)' || char(10) || char(10)),
  '## How to set up the water bath' || char(10) || char(10),
  '## How to set up the water bath' || char(10) || char(10) || '![A round cake tin of batter with a tall paper collar, standing in shallow water in a roasting tin on a worktop.](https://cdn.vattimalaysia.com/2027/01/japanese-cheesecake-water-bath.webp)' || char(10) || char(10)),
  '## Why Japanese cheesecake cracks, collapses or turns wet' || char(10) || char(10),
  '## Why Japanese cheesecake cracks, collapses or turns wet' || char(10) || char(10) || '![Two Japanese cheesecakes side by side: one with a smooth golden top, the other cracked across the top.](https://cdn.vattimalaysia.com/2027/01/japanese-cheesecake-smooth-and-cracked.webp)' || char(10) || char(10))
  WHERE id = 194 AND lang = 'en-MY';
INSERT INTO article_image (article_id, image_id, position) VALUES (194, 9186, 1), (194, 9187, 2), (194, 9188, 3);
