-- N15, air fryer salmon, in a built-in air fryer oven, English edition
-- (content schedule, December). The Malay and Chinese editions are
-- translation-n15-air-fryer-salmon-{ms,zh}.sql, sharing translation_key
-- 'air-fryer-salmon'. Links to the O7559 (and the VA05 and VA06, the other two
-- ovens that air-fry) and up to N11, the built-in oven pillar, which is the
-- oven category page /combi-and-steam-oven-in-malaysia/.
--
-- Target (Ubersuggest MY en, 2026-12-02): `salmon air fryer recipes` 480
-- (SD 7), the schedule's term; `air fryer salmon recipe` 720 (SD 37) and
-- `air fryer salmon` 590 (SD 42) ride on the same page. The title leads with
-- the target and the h1 carries the 720 term. `air fryer recipes` (49,500,
-- SD 52) is recipe-site territory and is not the target.
--
-- Results page (Ubersuggest SERP, MY, collected 2026-11-13; Firecrawl MY,
-- 2026-12-02): AI Overview, recipe carousel and People Also Ask above the
-- organic results, then a video pack and images. Organic results are US and UK
-- recipe blogs (salmon bites at 400°F for 8 minutes, fillets at 180 to 200°C
-- for 8 to 10), all written for a countertop basket, most in Fahrenheit, two
-- fillets at a time. Malaysian autocomplete asks for the time, the temperature
-- in Celsius, skin up or down, from frozen, and air fryer against oven.
--
-- Two recipe cards, so two Recipe JSON-LD nodes. VATTI claims are from
-- product_spec, product_feature and product_faq only: the O7559 has an air fry
-- function complete with an air fry rack, a 75 L cavity, two M-shaped elements
-- across the top and one at the back, and air-fries "a tray rather than a
-- basket", "a family portion in one go"; the VA06 has two air-fryer modes, root
-- crops and meat; the VA05 has an air-fryer function. No air-fry temperature
-- or preheat time is claimed for any VATTI oven: 200°C and the times are the
-- recipe's, kitchen practice for a 2.5 to 3 cm fillet. Suggesting the VA06's
-- meat mode for fish is advice, not a VATTI statement, and is worded as such.
-- Calories left NULL rather than estimated. Halal as written (no mirin or
-- cooking wine). No prices, running costs, installation copy, other brands or
-- em dashes.
--
-- Images: generated 2026-12-02 (food only, no oven) and switched on in the
-- rows at the foot of this file. Do not push before both files are on R2
-- (CLAUDE.md § Images).

INSERT INTO article (id, slug, path, section, title, h1, meta_description, body_md, word_count, reading_minutes, author, featured_image_id, published_at, modified_at, schema_disabled, is_published, lang, translation_key)
VALUES (153, 'air-fryer-salmon', 'recipe/air-fryer-salmon', 'recipe',
'Salmon Air Fryer Recipes: Honey Soy Fillets and Black Pepper Bites',
'Air Fryer Salmon Recipe, Two Ways, a Full Tray at a Time',
'Air-fry salmon at 200°C for 8 to 10 minutes, skin side down, without turning. Two recipes, honey soy fillets and black pepper bites, and how to cook a full tray at once.',
'To air-fry salmon, pat the fillets dry, season or marinate them, and air-fry them at 200°C for 8 to 10 minutes, skin side down and without turning, until the thickest part flakes. Bite-sized cubes take 6 to 8 minutes. This page gives two salmon air fryer recipes, honey soy garlic fillets and black pepper salmon bites, and shows how to cook them a whole tray at a time in a built-in air fryer oven rather than two pieces per basket.

### At a glance

- **Temperature:** 200°C, where the air-fry mode takes a temperature; on the VA06, its meat air-fryer mode, checked from 8 minutes.
- **Fillets:** 2.5 to 3 cm thick, 150 to 180 g each, take 8 to 10 minutes. Do not turn them.
- **Bites:** 2.5 cm cubes take 6 to 8 minutes, turned once.
- **Done when:** the flesh is opaque and flakes at the thickest part, or reads 60°C on a thermometer.
- **Frozen salmon:** thaw it in the fridge first. See the FAQs for cooking it from frozen.

## Choosing the salmon

Malaysian supermarkets sell salmon as skin-on fillet portions, steaks and trimmings, most of it Atlantic salmon from Norway. For fillets, buy centre-cut portions of an even thickness: thickness decides the cooking time, not weight, and a thin tail piece is done minutes before a thick one. Leave the skin on. It protects the flesh from the heat underneath and comes out crisp.

For bites, skinless fillet, belly or trimmings all work. Cut them into even 2.5 cm cubes so they finish together.

Whatever you buy, dry it well with kitchen paper. A wet surface steams instead of browning, so this one step decides whether the outside colours at all.

## Air-frying salmon in a built-in oven

A countertop air fryer basket holds two fillets, so a family meal goes in two or three batches and the first batch goes cold. An oven with an air-fry function cooks the whole tray at once: lay the fillets on the rack with a couple of centimetres between them and slide a lined tray onto the shelf below to catch the drips.

Three VATTI ovens air-fry in the oven cavity itself. The [VATTI O7559 built-in air fryer oven](/vatti-built-in-air-fryer-oven-07559/) comes with its own air fry rack and has a 75 litre cavity, with two M-shaped elements across the top and a third at the back, so it air-fries a tray rather than a basket. The [VA06](/vatti-magic-series-combi-oven-va06/) combi oven has two air-fryer modes, one for root crops and one for meat; salmon is closer to meat, so start with the meat mode and check from 8 minutes. The [VA05](/built-in-combi-oven-va05/) combi oven lists an air-fryer function alongside its baking and steam functions.

[![VATTI O7559 built-in air fryer oven](https://cdn.vattimalaysia.com/2024/08/Built-in-air-fryer-oven-07559-product-photo.webp)](/vatti-built-in-air-fryer-oven-07559/)
[![VATTI VA06 combi oven](https://cdn.vattimalaysia.com/2026/08/vatti-magic-series-combi-oven-va06-front.webp)](/vatti-magic-series-combi-oven-va06/)
[![VATTI VA05 combi oven](https://cdn.vattimalaysia.com/2026/08/built-in-combi-oven-va05-front.webp)](/built-in-combi-oven-va05/)

## Honey soy salmon fillets

The first recipe card below is a sweet and salty glaze of honey, light soy sauce, garlic and ginger, finished with lime. It suits a Malaysian table and goes on rice.

Three things make the difference:

- **Marinate briefly.** 15 to 30 minutes is enough. Longer, and the soy draws water out of the fish and firms the surface.
- **Skin side down, no turning.** The skin crisps against the hot rack and the top stays moist. Turning a fillet halfway tears it.
- **Glaze twice.** Keep a spoon of the marinade back and brush it on halfway. Honey browns fast at 200°C, so it goes on in two thin coats rather than one thick one.

## Black pepper salmon bites

![Black pepper salmon bites: browned cubes of air-fried salmon coated in cracked black pepper, in a bowl over rice with cucumber and spring onion.](https://cdn.vattimalaysia.com/2026/12/air-fryer-salmon-black-pepper-bites.webp)

The second card is the air fryer version of salmon lada hitam: cubes tossed in coarsely cracked black pepper, oyster sauce, garlic and a little cornflour, which gives them a browned crust. They cook in 6 to 8 minutes, turned once, and go into a rice bowl, a lunchbox or onto a plate of noodles.

Crack the pepper yourself, coarsely. Fine ground pepper turns bitter in the heat, and the coarse pieces are what you taste.

## What to serve with air fryer salmon

- **Rice:** plain white rice, or a rice bowl with cucumber, spring onion and a fried egg.
- **Potatoes:** [crispy roasted potatoes](/recipe/oven-roasted-potatoes/) or [baked sweet potatoes](/recipe/baked-sweet-potato-recipes/) take longer than the fish, so start them first and add the salmon for the last 10 minutes.
- **Greens:** blanched broccoli or kailan with garlic oil, or a cucumber and onion salad with lime.

## Air fryer salmon FAQs

**How long do you air fry salmon?**
Air-fry salmon fillets 2.5 to 3 cm thick for 8 to 10 minutes at 200°C, skin side down, and 2.5 cm cubes for 6 to 8 minutes. Thin tail pieces need about 6 minutes. Check the thickest part: it should be opaque and flake with a fork.

**What temperature do you air fry salmon at?**
200°C. It browns the outside before the inside dries out. At 180°C, add 2 to 3 minutes and expect a paler surface.

**Should salmon go skin side up or down in an air fryer?**
Skin side down, and do not turn it. The skin crisps against the rack and shields the flesh from the heat underneath, and a fillet turned halfway usually breaks.

**Can you air fry frozen salmon?**
Yes, but it cooks less evenly. Thawing it overnight in the fridge gives a better result. From frozen, rinse off the ice glaze, pat it dry, air-fry it plain at 200°C for about 5 minutes, then season it and cook it 8 to 10 minutes more.

**Why is my air fryer salmon dry?**
It cooked too long, or the fillet was thinner than the time allowed for. Go by thickness, check 2 minutes early, and take it out as soon as it flakes; it keeps cooking for a minute as it rests.

**Can a built-in oven air-fry salmon?**
Yes, if it has an air-fry function. The VATTI [O7559](/vatti-built-in-air-fryer-oven-07559/) comes with an air fry rack, the [VA06](/vatti-magic-series-combi-oven-va06/) has two air-fryer modes and the [VA05](/built-in-combi-oven-va05/) has an air-fryer function. An oven cavity takes a whole tray of fillets at once instead of two per basket.

## More recipes for a VATTI oven

- [Crispy roasted potatoes, in the oven or air fryer](/recipe/oven-roasted-potatoes/)
- [Baked sweet potatoes (keledek)](/recipe/baked-sweet-potato-recipes/)
- [Cheesy baked potatoes](/recipe/cheesy-baked-potato/)
- [Steamed fish, Cantonese and Malay lime styles](/recipe/steamed-fish-recipe/)

## Final thoughts

Good air fryer salmon is a dry fillet, a hot 200°C, skin side down and a short cook judged by thickness. In a built-in air fryer oven the whole family''s salmon comes out together. See the [VATTI built-in ovens](/combi-and-steam-oven-in-malaysia/) that air-fry, steam and bake in one cavity.

[Explore VATTI built-in ovens](/combi-and-steam-oven-in-malaysia/)', 1091, 6, 'Vatti Malaysia', NULL, '2026-12-02T20:00:00+08:00', '2026-12-02T20:00:00+08:00', 0, 1, 'en-MY', 'air-fryer-salmon');
INSERT INTO article_category (article_id, category_id, is_primary) VALUES (153, (SELECT id FROM blog_category WHERE slug = 'recipe'), 1);

INSERT INTO recipe (id, article_id, position, name, description, prep_minutes, cook_minutes, total_minutes, yield_qty, yield_label, cuisine, meal_category, calories, notes, hero_image_id, appliance_md, keywords) VALUES
  (43, 153, 1, 'Air Fryer Honey Soy Salmon',
   'Skin-on salmon fillets marinated in honey, soy sauce, garlic and ginger, air-fried at 200°C until the skin is crisp and the glaze is sticky.',
   25, 10, 35, '4', '4 servings', 'Asian, Malaysian', 'Main Course', NULL,
   'In a countertop air fryer, cook two fillets at a time for the same time. For fillets thinner than 2.5 cm, check from 6 minutes. Lime juice can replace the rice vinegar.',
   NULL,
   '[O7559](/vatti-built-in-air-fryer-oven-07559/) built-in air fryer oven with its air fry rack, or the [VA06](/vatti-magic-series-combi-oven-va06/) or [VA05](/built-in-combi-oven-va05/) combi oven, air-fry',
   'air fryer salmon, salmon air fryer recipes, honey soy salmon, honey garlic salmon, air fryer salmon fillet'),
  (44, 153, 2, 'Air Fryer Black Pepper Salmon Bites',
   'Cubes of salmon tossed in cracked black pepper, oyster sauce, garlic and cornflour, air-fried at 200°C until browned outside and just cooked inside.',
   15, 8, 23, '4', '4 servings', 'Malaysian', 'Main Course', NULL,
   'Salmon lada hitam. In a countertop air fryer, cook in one layer, in two batches if needed. Belly and trimmings work as well as fillet; they cook a minute faster.',
   NULL,
   '[O7559](/vatti-built-in-air-fryer-oven-07559/) built-in air fryer oven with its air fry rack, or the [VA06](/vatti-magic-series-combi-oven-va06/) or [VA05](/built-in-combi-oven-va05/) combi oven, air-fry',
   'air fryer salmon bites, black pepper salmon, salmon lada hitam, salmon air fryer recipes, salmon cubes');

INSERT INTO recipe_ingredient (recipe_id, position, text) VALUES
  (43, 1, '4 skin-on salmon fillets, 150 to 180 g each, 2.5 to 3 cm thick'),
  (43, 2, '2 tbsp light soy sauce'),
  (43, 3, '1 1/2 tbsp honey'),
  (43, 4, '3 cloves garlic, grated'),
  (43, 5, '1 tsp grated ginger'),
  (43, 6, '1 tsp rice vinegar or lime juice'),
  (43, 7, '1 tsp sesame oil'),
  (43, 8, '1 tbsp cooking oil, for the skin'),
  (43, 9, 'Black pepper, to taste'),
  (43, 10, '1 tsp toasted sesame seeds and 1 stalk spring onion, sliced, to serve'),
  (43, 11, '1 lime, cut in wedges, to serve'),
  (44, 1, '500 g skinless salmon fillet, belly or trimmings, cut in 2.5 cm cubes'),
  (44, 2, '1 tbsp black peppercorns, coarsely cracked'),
  (44, 3, '1 1/2 tbsp oyster sauce'),
  (44, 4, '1 tsp light soy sauce'),
  (44, 5, '1 tsp honey or sugar'),
  (44, 6, '3 cloves garlic, finely chopped'),
  (44, 7, '1 tbsp cornflour'),
  (44, 8, '1 tbsp cooking oil'),
  (44, 9, '1 stalk spring onion, sliced, to serve');

INSERT INTO recipe_step (recipe_id, position, text) VALUES
  (43, 1, 'Pat the salmon dry on both sides with kitchen paper.'),
  (43, 2, 'Mix the soy sauce, honey, garlic, ginger, vinegar and sesame oil, and keep 1 tbsp of it aside.'),
  (43, 3, 'Turn the fillets in the rest of the marinade, flesh side down in the dish, and leave for 15 to 30 minutes.'),
  (43, 4, 'Preheat the oven in its air-fry mode, at 200°C if it takes a temperature (on the VA06, its meat air-fryer mode), with a lined tray on the shelf below the rack.'),
  (43, 5, 'Rub the skin with the oil and lay the fillets skin side down on the air fry rack, 2 to 3 cm apart. Season the tops with pepper.'),
  (43, 6, 'Air-fry for 4 minutes, brush the tops with the marinade you kept aside, then air-fry 4 to 6 minutes more, until the thickest part flakes.'),
  (43, 7, 'Rest for 1 minute, scatter with sesame seeds and spring onion, and serve with lime wedges and rice.'),
  (44, 1, 'Pat the salmon cubes dry with kitchen paper.'),
  (44, 2, 'Toss them with the oyster sauce, soy sauce, honey, garlic and cracked pepper, then with the cornflour and oil until coated.'),
  (44, 3, 'Preheat the oven in its air-fry mode, at 200°C if it takes a temperature (on the VA06, its meat air-fryer mode), with a lined tray on the shelf below the rack.'),
  (44, 4, 'Spread the cubes in one layer on the air fry rack, not touching.'),
  (44, 5, 'Air-fry for 3 to 4 minutes, turn them, then air-fry 3 to 4 minutes more, until browned outside and just opaque in the centre.'),
  (44, 6, 'Scatter with spring onion and serve at once, over rice or noodles.');

-- Images: generated in Higgsfield (gpt_image_2, low, 2026-12-02), food only,
-- staged at old-media/2026/12/. 9131 is the honey soy plate (featured, and the
-- fillet cards), 9132 the black pepper bites (the bites cards, and the body
-- picture under that section). Ids follow N14's 9130.
INSERT INTO image (id, url, legacy_url, alt, width, height) VALUES
  (9131, 'https://cdn.vattimalaysia.com/2026/12/air-fryer-salmon-honey-soy.webp', NULL,
   'Two air-fried salmon fillets with a glossy honey soy glaze, sesame seeds and sliced spring onion, on a white plate with rice and lime wedges.', 1344, 752),
  (9132, 'https://cdn.vattimalaysia.com/2026/12/air-fryer-salmon-black-pepper-bites.webp', NULL,
   'Black pepper salmon bites: browned cubes of air-fried salmon coated in cracked black pepper, in a bowl over rice with cucumber and spring onion.', 1344, 752);
UPDATE article SET featured_image_id = 9131 WHERE id = 153 AND lang = 'en-MY';
UPDATE recipe SET hero_image_id = 9131 WHERE id = 43;
UPDATE recipe SET hero_image_id = 9132 WHERE id = 44;
INSERT INTO article_image (article_id, image_id, position) VALUES (153, 9132, 1);
