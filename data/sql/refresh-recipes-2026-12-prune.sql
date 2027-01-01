-- Content schedule improvement 23 (2026-12-08): prune the recipe archive.
--
-- The English archive held 31 published recipes. Search Console (sc-domain,
-- 8 Sep to 7 Dec 2026, page filter) splits them cleanly:
--   * the 13 appliance recipes (N8, N10, N14, N15, N18 and the eight old ones
--     rewritten on 26 Nov) carry nearly all recipe traffic;
--   * three old generic posts still earn impressions and stay as they are:
--     5-quick-and-easy-south-indian-one-pot-rice-recipes 475 / 6 clicks at
--     17.4, 5-quick-and-easy-rice-cooking-wine-recipes 627 / 3 at 12.0,
--     5-best-asian-soup-recipes 616 / 1 at 43.9;
--   * the 15 below earned 0 to 19 impressions each (about 80 between them)
--     and 2 clicks in 90 days, and none is cooked in an appliance VATTI makes:
--     smoothies, acai and smoothie bowls, vegan breakfasts, rice cooker dishes,
--     keto and detox posts. They are unpublished and 301 to the nearest page
--     that stays (playbook section 3: consolidate, then 301), or to the
--     archive where nothing near stays.
--
-- Impressions per page, 8 Sep to 7 Dec: vegan-breakfast-ideas 12, rice-cooker
-- 19, pasta-sauce 2, one-pot-rice-meals 15 (1 click), smoothie-bowl 0,
-- acai-bowl 0, avocado-tacos 4 (1 click), blueberry-smoothie-bowl 8,
-- chickpea-burrito 0, detox-smoothie 1, vegan-burritos 4, keto-chicken 2,
-- overnight-oats 3, sweet-potato-hash 4, tofu-scramble 4.
--
-- The site has no noindex for articles, and adding one for pages nobody finds
-- is a flag where a 301 does the job. Their recipe rows stay, hanging off
-- unpublished articles, so a later rewrite can republish one with its card.
--
-- The archive shows 8 a page (PER_PAGE in src/lib/queries/article.ts), so 16
-- recipes filled exactly pages 1 and 2. The legacy URL inventory also has pages 3
-- and 4. Page 3 became real on 2027-01-01 with the 17th and 18th recipes (N23,
-- N24), so its redirect is gone. Page 4 would still 404, so it 301s to the archive.
-- WHEN THE ARCHIVE PASSES 24 ENGLISH RECIPES, DELETE THE PAGE 4 REDIRECT: a
-- redirect runs before routing and would hide the real page.
--
-- Body links from pages that stay are taken off the pruned ones: the granola
-- serving line, and the Asian soup page's RELATED line, which was labelled
-- rice cooking wine and pointed at the rice cooker post; it now points at the
-- rice cooking wine post it names. English only; no pruned post had a
-- translation.

UPDATE article SET is_published = 0
WHERE lang = 'en-MY' AND path IN (
  'recipe/5-creative-vegan-breakfast-ideas-to-kickstart-your-day',
  'recipe/5-delicous-and-easy-rice-cooker-recipes-for-every-meal',
  'recipe/5-easy-homemade-pasta-sauce-recipes',
  'recipe/5-quick-and-easy-one-pot-rice-meals-for-family-gatherings',
  'recipe/5-quick-smoothie-bowl-recipes',
  'recipe/acai-bowl-recipes-quick-and-easy',
  'recipe/avocado-and-tomato-breakfast-tacos-recipes',
  'recipe/blueberry-smoothie-bowl-with-almond-butter-recipes',
  'recipe/chickpea-and-spinach-breakfast-burrito-recipes',
  'recipe/detox-smoothie-recipe-for-weight-loss',
  'recipe/homemade-breakfast-burritos-recipes-vegan',
  'recipe/keto-chicken-recipes-for-weight-loss',
  'recipe/peanut-butter-and-banana-overnight-oats-recipes',
  'recipe/sweet-potato-breakfast-hash-with-black-bean-recipes',
  'recipe/tofu-scramble-best-vegan-recipes');

INSERT INTO redirect (from_path, to_path, code) VALUES
  -- one-pot rice: the kept South Indian one-pot rice post
  ('/recipe/5-delicous-and-easy-rice-cooker-recipes-for-every-meal/', '/recipe/5-quick-and-easy-south-indian-one-pot-rice-recipes/', 301),
  ('/recipe/5-quick-and-easy-one-pot-rice-meals-for-family-gatherings/', '/recipe/5-quick-and-easy-south-indian-one-pot-rice-recipes/', 301),
  -- pasta sauces: the lasagna, made with a red and a white sauce
  ('/recipe/5-easy-homemade-pasta-sauce-recipes/', '/recipe/simple-chicken-lasagna-recipe/', 301),
  -- oats: the oven-baked granola
  ('/recipe/peanut-butter-and-banana-overnight-oats-recipes/', '/recipe/how-to-prepare-granola/', 301),
  -- nothing near stays: the archive
  ('/recipe/5-creative-vegan-breakfast-ideas-to-kickstart-your-day/', '/category/recipe/', 301),
  ('/recipe/5-quick-smoothie-bowl-recipes/', '/category/recipe/', 301),
  ('/recipe/acai-bowl-recipes-quick-and-easy/', '/category/recipe/', 301),
  ('/recipe/avocado-and-tomato-breakfast-tacos-recipes/', '/category/recipe/', 301),
  ('/recipe/blueberry-smoothie-bowl-with-almond-butter-recipes/', '/category/recipe/', 301),
  ('/recipe/chickpea-and-spinach-breakfast-burrito-recipes/', '/category/recipe/', 301),
  ('/recipe/detox-smoothie-recipe-for-weight-loss/', '/category/recipe/', 301),
  ('/recipe/homemade-breakfast-burritos-recipes-vegan/', '/category/recipe/', 301),
  ('/recipe/keto-chicken-recipes-for-weight-loss/', '/category/recipe/', 301),
  ('/recipe/sweet-potato-breakfast-hash-with-black-bean-recipes/', '/category/recipe/', 301),
  ('/recipe/tofu-scramble-best-vegan-recipes/', '/category/recipe/', 301),
  -- an archive page that no longer exists (see the note above)
  ('/category/recipe/page/4/', '/category/recipe/', 301);

UPDATE article SET body_md = replace(body_md,
  '- On top of a [smoothie bowl](/recipe/blueberry-smoothie-bowl-with-almond-butter-recipes/) or an [acai bowl](/recipe/acai-bowl-recipes-quick-and-easy/).',
  '- On top of a smoothie bowl or an acai bowl.')
WHERE path = 'recipe/how-to-prepare-granola' AND lang = 'en-MY';

UPDATE article SET body_md = replace(body_md,
  '(/recipe/5-delicous-and-easy-rice-cooker-recipes-for-every-meal/)',
  '(/recipe/5-quick-and-easy-rice-cooking-wine-recipes/)')
WHERE path = 'recipe/5-best-asian-soup-recipes' AND lang = 'en-MY';
