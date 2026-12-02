-- N14, Chinese steamed egg, smooth every time, in a steam oven, English
-- edition (content schedule, December). Links to N9 (what is a steam oven) and
-- up to the combi oven pillar. The Malay and Chinese editions are
-- translation-n14-steamed-egg-{ms,zh}.sql, sharing translation_key
-- 'chinese-steamed-egg-recipe'.
--
-- Target (Ubersuggest MY en, 2026-12-02): `chinese steamed egg recipe` 1,000
-- (SD 24). Also answered: `steamed egg recipe` 1,000 (SD 45), `chinese
-- steamed egg` 320, `steamed egg custard` 210, `steamed egg water ratio` 140.
-- The FAQ is drawn from the Google autocomplete questions for `steamed egg`
-- (MY): why is my steamed egg not smooth, why is it watery, how much water,
-- how long, without a steamer, can it be reheated. The results page carries a
-- recipe carousel, People Also Ask, short videos and an AI Overview.
--
-- The schedule's premise, "a precise-temperature steam setting", is not
-- supportable: no VATTI spec sheet states a steam temperature (see N9). What
-- VATTI does publish is the argument instead: the VA05 has low, mid and high
-- steam modes (product_spec 518); the VA06 has three humidity levels, low,
-- medium and high (product_spec 522, product_feature 5), and "no water
-- dripping" (328). Its "3 Steaming modes" (325) are not named as levels, so the
-- page sets the VA06 by humidity, not by "lowest mode". A low steam level and
-- no drip are exactly what a smooth egg needs, and the page says outright that
-- VATTI publishes no steam temperature. Steam rice is a separate function, so
-- the page does not claim rice and egg cook at once. The 40°C for the water belongs to the recipe, not the oven.
-- Times are kitchen practice for 3 eggs in a shallow dish, not VATTI figures.
-- Calories NULL rather than estimated. No other brand, price, running cost or
-- installation copy; no em dashes.
--
-- Ids 150 to 152 (articles) and 40 to 42 (recipes) sit clear of N15, written
-- in parallel.
--
-- Image: none yet. The client has no photo of the dish; one food-only picture
-- is to be generated and uploaded, then the commented block at the foot of
-- this file switched on. Until then the article and its card render without a
-- cover, and the Recipe node has no `image`.

INSERT INTO article (id, slug, path, section, title, h1, meta_description, body_md, word_count, reading_minutes, author, featured_image_id, published_at, modified_at, schema_disabled, is_published, lang, translation_key)
VALUES (150, 'chinese-steamed-egg-recipe', 'recipe/chinese-steamed-egg-recipe', 'recipe',
'Chinese Steamed Egg Recipe: Smooth and Silky Every Time',
'Chinese Steamed Egg Recipe (蒸水蛋), Smooth Every Time, in a Steam Oven',
'Smooth Chinese steamed egg: beat 3 eggs with 1.5 to 2 times their volume of warm water, strain, cover and steam gently for 12 to 15 minutes. Oven and wok methods.',
'A smooth Chinese steamed egg (蒸水蛋) needs three things: beaten egg thinned with 1.5 to 2 times its own volume of warm water, strained so no bubbles are left, and a gentle steam with the dish covered, about 12 to 15 minutes for 3 eggs in a shallow dish. Fierce steam and water dripping onto the surface are what turn it into a honeycomb. This recipe shows how to get a surface like glass in a steam oven, with the wok method alongside.

### Quick answer

- **Eggs:** 3 large eggs, about 150 ml once beaten.
- **Water:** 1.5 times the egg''s volume for a softly set egg (225 ml), 2 times for a silky one that only just holds (300 ml). Warm, around 40°C.
- **Steam:** the lowest steam setting, with the dish covered by a plate or cling film.
- **Time:** 12 to 15 minutes in a shallow dish, 8 to 10 minutes in small individual bowls.
- **Done when:** the centre wobbles as one piece when you nudge the dish, and nothing liquid runs when you tilt it.

## The egg to water ratio

Measure the egg rather than counting it. Eggs vary in size, so "one egg to so many spoons of water" gives a different result every time. Beat the eggs, pour them into a measuring jug and read the volume, then add 1.5 to 2 times that much water. At 1.5 times the egg holds its shape when you spoon it; at 2 times it is barely set and almost melts. More than that and it will not set at all.

Use warm water, around 40°C, warm to the touch but not hot: boiled water left to cool for a while is ideal. Cold water from the fridge makes the egg set unevenly, and hot water starts cooking it before it reaches the dish. Unsalted chicken stock in place of the water gives a richer egg; if the stock is salted, halve the salt.

## Why steamed egg goes honeycombed

The pits and holes in a steamed egg come from two places.

- **Heat that is too fierce.** Egg sets well below the boiling point of water. Under a full, rolling steam, the water in the mixture starts to bubble before the egg has set, and the bubbles are trapped as holes.
- **Water dripping onto it.** On the hob, steam gathers under the lid and drips back down, leaving pockmarks and a watery layer on top.

So the fixes are: beat the eggs gently instead of whipping air into them, strain the mixture through a fine sieve, pop or skim off the foam, cover the dish, and keep the steam low.

## Why a steam oven makes it easier

In a wok, keeping the steam gentle means turning the flame down, propping the lid open with a chopstick and guessing. In a steam oven you choose the steam level, the steam stays steady in a closed cavity, and there is no lid over the bowl collecting water.

Both VATTI combi ovens steam. The [VA05](/built-in-combi-oven-va05/) has low, mid and high steam modes: use low steam for egg. The [VA06](/vatti-magic-series-combi-oven-va06/) has three humidity levels, low, medium and high, and its spec sheet lists "no water dripping": use low humidity. VATTI does not publish a steam temperature for either oven, so go by the time and the wobble test rather than a number. Both also have a steam rice function for the rice to go with it. Our guide to [what a steam oven is](/buying-guide/what-is-a-steam-oven/) explains how it works and what else it cooks.

[![VATTI VA05 combi oven](https://cdn.vattimalaysia.com/2026/08/built-in-combi-oven-va05-front.webp)](/built-in-combi-oven-va05/)
[![VATTI VA06 combi oven](https://cdn.vattimalaysia.com/2026/08/vatti-magic-series-combi-oven-va06-front.webp)](/vatti-magic-series-combi-oven-va06/)

Covering the dish with a heatproof plate or cling film is still worth doing in a steam oven. It keeps the surface flat and costs nothing.

## Toppings and variations

The classic topping is a spoon of light soy sauce with a few drops of sesame oil and a scatter of spring onion. Fried shallots or a spoon of shallot oil make it more Malaysian. Three variations use the same egg mixture:

- **With minced chicken or pork (肉碎蒸蛋).** Season 100 g of mince with 1 tsp light soy sauce, ½ tsp cornflour and a pinch of white pepper, spread it thinly over the dish and pour the egg over it. Steam for 18 to 20 minutes, until the meat is cooked through.
- **Three-egg steamed egg (三色蛋).** Dice one century egg and one cooked salted egg, scatter them in the dish and pour over 2 fresh eggs beaten with their water. Leave out the salt: the salted egg seasons it. Steam for 12 to 15 minutes, until the centre wobbles as one piece.
- **With prawns.** Steam the plain egg for 8 minutes, lay 6 peeled prawns on top and steam for another 5 minutes, until they turn pink.

## Steamed egg FAQs

**What is the egg to water ratio for steamed egg?**
1 part beaten egg to 1.5 to 2 parts warm water, by volume. Measure the beaten egg in a jug and multiply: 3 large eggs make about 150 ml, so add 225 ml of water for a softly set egg or 300 ml for a silky one.

**Why is my steamed egg not smooth?**
Usually the steam was too strong, or there were bubbles in the mixture. Strain the beaten egg, pop the foam, cover the dish and steam on a low setting or over a low flame. Strong steam makes the water in the egg bubble before the egg sets, which leaves holes.

**Why is my steamed egg watery?**
Either water dripped onto it from the lid, or there was too much water in the mixture. Cover the dish with a plate or cling film, and keep the water to no more than twice the egg''s volume. A watery centre can also mean it needs two or three more minutes.

**How long do you steam egg?**
About 12 to 15 minutes for 3 eggs in a shallow dish on gentle steam, and 8 to 10 minutes in small individual bowls. A deep bowl takes longer. It is done when the centre wobbles as one piece and nothing liquid runs when you tilt it.

**Can I make steamed egg without a steamer?**
Yes. Stand the dish on a rack in a wok or deep pot over boiling water, cover, then turn the heat down to low so the water only simmers. Prop the lid open a crack with a chopstick to keep the steam gentle.

**Can steamed egg be kept or reheated?**
It is best eaten straight away. Leftovers keep, covered, in the fridge until the next day; reheat them gently with steam for a few minutes, as strong heat makes the egg weep and go rubbery.

## More recipes for a VATTI oven

- [Steamed fish, Cantonese and Malay lime styles](/recipe/steamed-fish-recipe/)
- [Moist chocolate steamed cake (kek kukus coklat)](/recipe/moist-chocolate-steamed-cake/)
- [Spicy steamed enoki mushrooms](/recipe/spicy-enoki-mushrooms-recipe-step-by-step-guide/)

## Final thoughts

A smooth steamed egg is a matter of measuring the water, straining the egg and keeping the steam gentle. A steam oven on its lowest setting keeps the steam steady, and the VA06 is built not to drip, which is most of the work done. See the [VATTI combi and steam ovens](/combi-and-steam-oven-in-malaysia/), or read [what a steam oven is](/buying-guide/what-is-a-steam-oven/) to see what else it cooks.

[Compare VATTI combi ovens](/combi-and-steam-oven-in-malaysia/)
', 1190, 6, 'Vatti Malaysia', NULL, '2026-12-02T20:00:00+08:00', '2026-12-02T20:00:00+08:00', 0, 1, 'en-MY', 'chinese-steamed-egg-recipe');
INSERT INTO article_category (article_id, category_id, is_primary) VALUES (150, (SELECT id FROM blog_category WHERE slug = 'recipe'), 1);

INSERT INTO recipe (id, article_id, position, name, description, prep_minutes, cook_minutes, total_minutes, yield_qty, yield_label, cuisine, meal_category, calories, notes, hero_image_id, appliance_md, keywords) VALUES
  (40, 150, 1, 'Smooth Chinese Steamed Egg (蒸水蛋)',
   'Eggs beaten with warm water, strained and steamed gently under a cover until silky and smooth, then dressed with light soy sauce, sesame oil and spring onion.',
   5, 15, 20, '2-3', '2 to 3 servings as a side dish', 'Chinese, Malaysian', 'Side Dish', NULL,
   'No steam oven? Stand the covered dish on a rack in a wok over boiling water, then turn the heat to low so the water only simmers, and prop the lid open a crack with a chopstick. Steam for 12 to 15 minutes and rest for 2 minutes with the heat off. In small individual bowls, steam for 8 to 10 minutes.',
   NULL,
   '[VA05](/built-in-combi-oven-va05/) combi oven on low steam, or the [VA06](/vatti-magic-series-combi-oven-va06/) on low humidity',
   'chinese steamed egg, chinese steamed egg recipe, steamed egg recipe, 蒸水蛋, 蒸蛋, steamed egg custard, steamed egg water ratio, steam oven recipe');

INSERT INTO recipe_ingredient (recipe_id, position, text) VALUES
  (40, 1, '3 large eggs (about 150 ml beaten)'),
  (40, 2, '225 to 300 ml warm water or unsalted chicken stock, 1.5 to 2 times the volume of the beaten egg'),
  (40, 3, '¼ tsp salt (halve it if the stock is salted)'),
  (40, 4, '2 tsp light soy sauce'),
  (40, 5, '½ tsp sesame oil'),
  (40, 6, '1 tsp warm water, for the dressing'),
  (40, 7, '1 stalk spring onion, finely sliced'),
  (40, 8, '1 tsp fried shallots (optional)');

INSERT INTO recipe_step (recipe_id, position, text) VALUES
  (40, 1, 'Fill the steam oven''s water tank and preheat it on its lowest steam setting.'),
  (40, 2, 'Beat the eggs with the salt until the whites and yolks are fully combined, stirring rather than whisking so no air goes in.'),
  (40, 3, 'Pour the egg into a measuring jug, note the volume and stir in 1.5 to 2 times that volume of warm water, around 40°C.'),
  (40, 4, 'Strain the mixture through a fine sieve into a shallow heatproof dish, then pop or skim off any bubbles on the surface.'),
  (40, 5, 'Cover the dish with a heatproof plate or cling film.'),
  (40, 6, 'Steam for 12 to 15 minutes, until the centre wobbles as one piece and nothing liquid runs when you tilt the dish.'),
  (40, 7, 'Leave the dish covered for 2 minutes to finish setting.'),
  (40, 8, 'Mix the soy sauce, sesame oil and warm water, spoon it over the egg, scatter the spring onion and fried shallots, and serve hot with rice.');

-- Image: generated in Higgsfield (gpt_image_2, low, 2026-12-02), food only.
-- Switched on 2026-12-02; the file is staged at old-media/2026/12/.
-- One food-only picture, shared by all three editions; the Malay and Chinese
-- files carry their own alt in featured_image_alt. Switch on after
-- `pnpm media:upload` has put 2026/12/chinese-steamed-egg.webp on R2, never
-- before (CLAUDE.md § Images), and correct width and height to the file.
--
INSERT INTO image (id, url, legacy_url, alt, width, height) VALUES
  (9130, 'https://cdn.vattimalaysia.com/2026/12/chinese-steamed-egg.webp', NULL,
   'A smooth Chinese steamed egg in a shallow white dish, its glossy surface dressed with light soy sauce, sesame oil and sliced spring onion.', 1344, 752);
UPDATE article SET featured_image_id = 9130 WHERE id = 150 AND lang = 'en-MY';
UPDATE recipe SET hero_image_id = 9130 WHERE id = 40;
