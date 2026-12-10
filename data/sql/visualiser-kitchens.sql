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
  ('dark-walnut', 4, '#654f41', '#b5a69a');

INSERT INTO visualiser_angle (slug, position) VALUES
  ('front', 1),
  ('side',  2);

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
  ('angle',   'front',       'en-MY', 'Front'),
  ('angle',   'front',       'ms-MY', 'Hadapan'),
  ('angle',   'front',       'zh-MY', '正面'),
  ('angle',   'side',        'en-MY', 'Side'),
  ('angle',   'side',        'ms-MY', 'Sisi'),
  ('angle',   'side',        'zh-MY', '侧面');
