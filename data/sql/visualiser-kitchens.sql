-- Kitchen visualiser: the kitchen concepts and camera angles the renders come
-- in. See visualiser_* in schema.sql. Renders themselves are generated into
-- visualiser-shots.sql by scripts/visualiser-import.mjs; this file is the
-- hand-authored half.
--
-- Names are the owner's choice (2026-12-10) for the first two. The second
-- delivery (2026-12-11) came as "Front Full Brown" and "Front Full Walnut"; the
-- brown one is a pale oak veneer, so the two are named in the same
-- adjective-and-colour pattern, Light Oak and Dark Walnut.
--
-- Swatches are sampled from the V929 front render of each kitchen (lower door
-- right of the dishwasher, upper door above the hood), the white lifted to how
-- it reads rather than its shadowed pixel value.

INSERT INTO visualiser_kitchen (slug, position, swatch_lower, swatch_upper) VALUES
  ('modern-grey', 1, '#3b3c3a', '#e6e2dd'),
  ('warm-beige',  2, '#9a8c82', '#9a8c82'),
  ('light-oak',   3, '#c09c7a', '#ebe3db'),
  ('dark-walnut', 4, '#654f41', '#b5a69a'),
  ('sage-l-shape',  5, '#7c7f63', '#ece4dc'),
  ('cream-l-shape', 6, '#ede2d3', '#ebe0d2');

-- The two L-shaped kitchens (owner, 2026-12-24): a 2,400 x 1,800 mm condo L, the
-- size most Malaysian condominiums are handed over with. Left L in sage (matte
-- sage lowers and oven column, brass handles, warm white uppers, white stacked
-- tiles, light oak floor); right L in warm cream (ivory throughout, black
-- handles, white marble slab, grey stone floor). Japandi was turned down: the
-- four existing kitchens are brown enough. Both use the same camera, mirrored
-- room for room, so the right L's oven column sits on the left of the frame.
--
-- Their rooms differ from the shared layout of the first four, so the hoods are
-- not rendered again but carried, pixel for pixel, from the Modern Grey renders
-- by scripts/visualiser-transplant.mjs; every hood keeps the shape it has
-- elsewhere. The hob and oven views are L-shaped too (2026-12-25): their rooms
-- are edits of the master's that keep its counter and oven column where they
-- were and turn the run into the L's return, so each hob and oven is laid in as
-- in the other kitchens. The sage oven rooms are that layout flipped, the oven
-- column at the run's far end; the oven is carried in unmirrored, so its display
-- and lettering read the right way (mirrorOven in scripts/visualiser-oven.mjs).
--
-- Swatches are sampled from the V929 front render as for the others and lifted
-- to how they read: the sage's raw pixel (#7e7761) shows as khaki in a chip,
-- though the door reads green beside the warm white.

-- The hob view (owner, 2026-12-23): a raised three-quarter view looking down
-- at the counter, no hood or wall units in frame, the drawer fronts below the
-- counter edge carrying the kitchen's colour. See scripts/visualiser-hob.mjs.
--
-- The oven views (owner, 2026-12-23): the tall oven column straight on, from a
-- step to the right, and straight on with the door down and a roast inside.
-- The column is the one the front views show: a plinth, one tall door below
-- the oven, the oven's bottom edge level with the worktop, one tall door above.
-- The M626 microwave is left out (a 39 cm unit needs another column). See
-- scripts/visualiser-oven.mjs.
INSERT INTO visualiser_angle (slug, position, category) VALUES
  ('front',     1, 'kitchen-hood-in-malaysia'),
  ('side',      2, 'kitchen-hood-in-malaysia'),
  ('hob',       3, 'cooker-hob-in-malaysia'),
  ('oven',      4, 'combi-and-steam-oven-in-malaysia'),
  ('oven-side', 5, 'combi-and-steam-oven-in-malaysia'),
  ('oven-open', 6, 'combi-and-steam-oven-in-malaysia');

INSERT INTO visualiser_label (kind, slug, lang, name) VALUES
  ('kitchen', 'modern-grey', 'en-MY', 'Modern Grey'),
  ('kitchen', 'modern-grey', 'ms-MY', 'Kelabu Moden'),
  ('kitchen', 'modern-grey', 'zh-MY', '现代灰'),
  ('kitchen', 'warm-beige',  'en-MY', 'Warm Beige'),
  ('kitchen', 'warm-beige',  'ms-MY', 'Beige Hangat'),
  ('kitchen', 'warm-beige',  'zh-MY', '暖米色'),
  ('kitchen', 'light-oak',   'en-MY', 'Light Oak'),
  ('kitchen', 'light-oak',   'ms-MY', 'Oak Cerah'),
  ('kitchen', 'light-oak',   'zh-MY', '浅橡木'),
  ('kitchen', 'dark-walnut', 'en-MY', 'Dark Walnut'),
  ('kitchen', 'dark-walnut', 'ms-MY', 'Walnut Gelap'),
  ('kitchen', 'dark-walnut', 'zh-MY', '深胡桃木'),
  ('kitchen', 'sage-l-shape',  'en-MY', 'Sage L-Shape'),
  ('kitchen', 'sage-l-shape',  'ms-MY', 'Hijau Sage Bentuk L'),
  ('kitchen', 'sage-l-shape',  'zh-MY', '鼠尾草绿L型'),
  ('kitchen', 'cream-l-shape', 'en-MY', 'Cream L-Shape'),
  ('kitchen', 'cream-l-shape', 'ms-MY', 'Krim Bentuk L'),
  ('kitchen', 'cream-l-shape', 'zh-MY', '奶油白L型'),
  ('angle',   'front',       'en-MY', 'Front'),
  ('angle',   'front',       'ms-MY', 'Hadapan'),
  ('angle',   'front',       'zh-MY', '正面'),
  ('angle',   'side',        'en-MY', 'Side'),
  ('angle',   'side',        'ms-MY', 'Sisi'),
  ('angle',   'side',        'zh-MY', '侧面'),
  ('angle',   'hob',         'en-MY', 'Hob'),
  ('angle',   'hob',         'ms-MY', 'Dapur Gas'),
  ('angle',   'hob',         'zh-MY', '灶具'),
  ('angle',   'oven',        'en-MY', 'Front'),
  ('angle',   'oven',        'ms-MY', 'Hadapan'),
  ('angle',   'oven',        'zh-MY', '正面'),
  ('angle',   'oven-side',   'en-MY', 'Side'),
  ('angle',   'oven-side',   'ms-MY', 'Sisi'),
  ('angle',   'oven-side',   'zh-MY', '侧面'),
  ('angle',   'oven-open',   'en-MY', 'Door open'),
  ('angle',   'oven-open',   'ms-MY', 'Pintu terbuka'),
  ('angle',   'oven-open',   'zh-MY', '开门');
