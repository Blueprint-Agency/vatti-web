-- Improvement 35, second part (content schedule, January 2027): the M626's size,
-- cabinet opening and power, from its instruction manual.
--
-- Two VATTI documents disagree, and the site followed the catalogue until
-- 2027-01-01. The owner decided that day: "The manuals are right, correct the
-- website". Do not put the catalogue's figures back.
--                        catalogue 2026 (p.14, p.22)     manual (p.7, p.15)
--   microwave / grill    800 W / 1,100 W                 900 W / 1,200 W
--   depth                350 mm plus a 20 mm trim        400 mm
--   opening, width       570 to 600 mm                   565 mm
--   opening, height      380 to 395 mm                   365 to 380 mm
--   opening, depth       370 mm or more                  550 mm or more
--
-- The catalogue's 370 mm is the appliance's own depth: its drawing shows a body
-- of 350 mm and a trim of 20 mm. It leaves no room behind the microwave. The
-- manual's drawing has a 100 mm vent space at the back, inside the 550 mm.
--
-- The manual calls the 565 mm "the minimum distance from the left batten to right
-- batten. Do not alter", so it is stated as 565 mm, not as "565 mm or more".
--
-- The same figures are in piece-n16-microwave-vs-oven.sql and its ms and zh
-- editions, refresh-oven-size-2026-12.sql, category-content.sql,
-- translation-ms-categories.sql and translation-zh-categories.sql. The
-- power rows are in product-content.sql.
--
-- Left out: the weight, which the manual gives as both 14.5 kg and 18.5 kg.

UPDATE product_spec SET raw_text = 'Microwave 900W'
 WHERE product_id = (SELECT id FROM product WHERE slug = 'built-in-microwave-m626') AND raw_text = 'Microwave 800W';
UPDATE product_spec SET raw_text = 'Grill 1200W'
 WHERE product_id = (SELECT id FROM product WHERE slug = 'built-in-microwave-m626') AND raw_text = 'Grill 1100W';

UPDATE product SET space_note_md =
  '[Please confirm the cabinet size with us before you build.](https://wa.me/60123366082)'
 WHERE slug = 'built-in-microwave-m626';

INSERT INTO product_dimension (product_id, position, section, label, value, note)
SELECT p.id, v.position, v.section, v.label, v.value, v.note
  FROM product p
  JOIN (SELECT 8 AS position, 'product' AS section, 'Depth' AS label, '400 mm' AS value, 'overall; the front frame is 20 mm deep' AS note
        UNION ALL SELECT 9, 'product', 'Cavity size', '348 x 335 x 215 mm', 'width, depth and height inside'
        UNION ALL SELECT 10, 'installation', 'Cabinet opening, width', '565 mm', 'between the left and right battens'
        UNION ALL SELECT 11, 'installation', 'Cabinet opening, height', '365 to 380 mm', NULL
        UNION ALL SELECT 12, 'installation', 'Cabinet opening, depth', '550 mm minimum', 'with a 100 mm vent space at the back'
        UNION ALL SELECT 13, 'installation', 'Cabinet, outside width', '596 mm minimum', 'the front frame is 595 mm') v
 WHERE p.slug = 'built-in-microwave-m626';

INSERT INTO product_feature (product_id, position, layout, title, body_md)
SELECT id, 1, 'banner', 'Built-in microwave oven size and cabinet opening',
'The M626 is 595 mm wide, 390 mm high and 400 mm deep, so its front lines up with a standard 60 cm oven column.

The cabinet opening behind that front is smaller. The manual asks for **565 mm wide, 365 to 380 mm high and at least 550 mm deep**. The cabinet is deeper than the microwave on purpose: the drawing keeps a 100 mm vent space at the back so hot air can escape. Show your cabinet maker the manual. [Please confirm the cabinet size with us before you build.](https://wa.me/60123366082)'
  FROM product WHERE slug = 'built-in-microwave-m626';

UPDATE product_faq SET
  question = 'What cabinet size does the M626 built-in microwave oven need?',
  answer_md = 'An opening 565 mm wide, 365 to 380 mm high and at least 550 mm deep, in a cabinet at least 596 mm wide on the outside. The depth includes a 100 mm vent space behind the microwave. [Please confirm the cabinet size with us before you build.](https://wa.me/60123366082)'
 WHERE product_id = (SELECT id FROM product WHERE slug = 'built-in-microwave-m626') AND position = 1;
INSERT INTO product_faq (product_id, position, question, answer_md)
SELECT id, 10, 'How big is the M626 inside and outside?',
'Outside, it is 595 mm wide, 390 mm high and 400 mm deep. Inside, the cavity is 348 mm wide, 335 mm deep and 215 mm high, and holds 25 litres. Measure your largest plate or casserole against the 335 mm depth, because it has to turn.'
  FROM product WHERE slug = 'built-in-microwave-m626';
