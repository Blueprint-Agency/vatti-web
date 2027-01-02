-- The air fryer oven's model is O7559, with the letter O. The scrape spelled it
-- 07559, with a zero, in the product name, the SEO fields and the picture alt
-- text. The owner asked for one spelling on 2 January 2027. products.sql is
-- generated, so its rows are corrected here; hand-authored files are corrected
-- in place.
--
-- Unchanged on purpose: the slug vatti-built-in-air-fryer-oven-07559 (the live
-- URL, see CLAUDE.md), image URLs and bucket keys, and the FAQ that explains the
-- zero in the address.

UPDATE product SET
  name = replace(name, '07559', 'O7559'),
  seo_title = replace(seo_title, '07559', 'O7559'),
  meta_description = replace(meta_description, '07559', 'O7559')
  WHERE slug = 'vatti-built-in-air-fryer-oven-07559';

UPDATE image SET alt = replace(alt, '07559', 'O7559') WHERE alt LIKE '%07559%';
