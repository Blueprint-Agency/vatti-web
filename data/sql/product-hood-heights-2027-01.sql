-- Hood heights, 1 January 2027. The owner decided: "The manuals are right, change
-- the heights."
--
-- Every one of the 13 hood manuals says the same thing on p.2: the minimum
-- distance between the surface the pans stand on and the lowest part of the hood
-- is 65 cm, and a larger figure in the hob's own instructions wins. The site had
-- 300 to 600 mm for ten of them, taken from VATTI's separate dimension sheets.
--
-- The manuals also contradict themselves. Their own installation drawing (p.11)
-- works out lower than 65 cm for most models, and except on the V931 and V937 it
-- carries a caution: it is for electric cookers only, and over gas the gas hob's
-- own installation height applies. The higher figure is used for both. No manual
-- gives a maximum; only the V931 drawing gives a range, 650 to 700 mm.
--
-- The ducting hole goes with the height. The old figures off the floor belonged
-- to the lower mounting, so every model now carries the manual's own rule (p.10):
-- so many mm above the hood's air outlet. The hole is at least 190 or 200 mm
-- across (p.11); the sheets say 7 inches, which is narrower than the hose.
--
-- The heights themselves are in product-content.sql and
-- product-outline-dimensions-2026-09.sql. This file adds what goes beside them,
-- and the V959, which had no height. Sorts after both files it builds on, except
-- spec-corrections-catalogue, which owns V959 rows 0 to 4.
--
-- The drawing PDFs still print the old heights and are not edited, so their link
-- says which figure to use.

UPDATE product SET space_note_md =
  'The manual gives a 650 mm minimum (page 2) and says to follow the hob''s own height requirement if it is larger. Confirm the height with your dealer before you drill.'
  || CASE model_code WHEN 'V931' THEN '' ELSE ' The installation drawing on page 11 works out lower, so do not use it for the height.' END
WHERE kind = 'range hood' AND model_code IN
  ('V917','V919','V929','V931','V937','V938','V959','V960','V993','V995','V997','V998','V999');

-- Retired, kept correct so the old heights cannot come back with them.
UPDATE product SET space_note_md =
  'The manual gives a 650 mm minimum (page 3) and says to follow the hob''s own height requirement if it is larger. Confirm the height with your dealer before you drill. The installation drawing on page 12 works out lower, so do not use it for the height.'
WHERE model_code = 'V991';
UPDATE product SET space_note_md =
  'The manual gives a 650 mm minimum (page 2) and says to follow the hob''s own height requirement if it is larger. Confirm the height with your dealer before you drill. The installation drawing on page 11 shows a lower height, so do not use it.'
WHERE model_code = 'V996';

UPDATE product_download SET label = 'Dimensions (mount at 650 mm or more and cut the hole to the size on this page, whatever the drawing shows)'
WHERE kind = 'dimensions' AND product_id IN (SELECT id FROM product WHERE model_code IN
  ('V917','V919','V929','V937','V938','V991','V996','V960','V993','V995','V997','V998','V999'));

INSERT INTO product_dimension (product_id, position, section, label, value, note, metric, min_mm, max_mm)
SELECT id, 5, 'installation', 'Clearance above the hob', '650 mm minimum', 'from the surface the pans stand on to the lowest part of the hood', 'clearance', 650, NULL FROM product WHERE slug = 'vatti-cooker-hood-v959';
INSERT INTO product_dimension (product_id, position, section, label, value, note)
SELECT id, 6, 'installation', 'Bottom of hood from the floor', '1,500 mm minimum', 'over an 850 mm counter, plus however far the pans stand above it' FROM product WHERE slug = 'vatti-cooker-hood-v959';
INSERT INTO product_dimension (product_id, position, section, label, value, note)
SELECT id, 7, 'installation', 'Ducting hole', '200 to 300 mm above the hood''s air outlet', 'at least 190 mm across; mark it once the hood height is settled' FROM product WHERE slug = 'vatti-cooker-hood-v959';

-- The V931 sheet does say 650 to 700 mm, but from the counter ("table top"), which
-- is short of the manual's minimum by the height of the pan supports.
UPDATE product_download SET label = 'Dimensions (measure the 650 mm from where the pans stand, not from the counter, and cut the hole to the size on this page)'
WHERE kind = 'dimensions' AND product_id = (SELECT id FROM product WHERE model_code = 'V931');

-- Two old composites print a height below the minimum: V993-Kitchen-Hood-7 (350 mm
-- above a pot) and the V919's Slide6 (513 mm to the hob). Neither page shows them
-- now; without these rows nothing can bring them back. The files stay on R2.
DELETE FROM product_image WHERE image_id IN (SELECT id FROM image WHERE url IN (
  'https://cdn.vattimalaysia.com/2023/11/V993-Kitchen-Hood-7.webp',
  'https://cdn.vattimalaysia.com/2024/04/Slide6.jpg'));
DELETE FROM image WHERE url IN (
  'https://cdn.vattimalaysia.com/2023/11/V993-Kitchen-Hood-7.webp',
  'https://cdn.vattimalaysia.com/2024/04/Slide6.jpg');

-- The V919's Slide4 prints "270mm - 330mm" for the cabinet, and the chimney alone is
-- 315 mm deep (manual p.7). Its crop, v919-ultra-thin, left product-features.sql.
DELETE FROM product_image WHERE image_id IN (SELECT id FROM image WHERE url = 'https://cdn.vattimalaysia.com/2024/04/Slide4.jpg');
DELETE FROM image WHERE url = 'https://cdn.vattimalaysia.com/2024/04/Slide4.jpg';
