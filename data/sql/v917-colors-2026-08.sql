-- V917's dark finish is Carbon Grey. The owner confirmed it on 2026-12-16, and
-- it is the name the 2026 catalogue, the eWarranty form and the URL already use.
-- From 2026-08-28 until then this file renamed it to Carbon Black, after the
-- name of the photo folder the shots came from. Do not rename it back: render
-- and photo files called "carbon black" show this same Carbon Grey hood.
UPDATE product SET
  colour_variant = 'Carbon Grey',
  name = 'VATTI Cooker Hood V917 (Carbon Grey)',
  seo_title = 'VATTI Cooker Hood V917 (Carbon Grey)'
  WHERE slug = 'vatti-cooker-hood-v917-carbon-grey';
