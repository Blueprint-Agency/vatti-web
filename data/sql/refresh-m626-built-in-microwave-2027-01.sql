-- Improvement 35 (content schedule, January 2027): aim the M626 product page at
-- `built in microwave oven`. Title, description, opening text, functions and FAQ.
-- The size, cabinet and power figures are NOT touched here: a separate change
-- corrects them from the manual.
--
-- Approved by the owner and published on 1 January 2027.
--
-- Search Console (sc-domain, 15 Sep 2025 to 31 Dec 2026), indexed: m626 204 at
-- 2.8 with 9 clicks, microwave tanam 39 at 34.8, and single impressions for
-- microwave size terms. So M626 stays in the title.
--
-- Target (Ubersuggest MY en, 1 Jan 2027): built in microwave oven 480 (SD 12),
-- built in microwave 480 (SD 20), oven built in microwave 170 (SD 10), built in
-- microwave oven malaysia 90, built in microwave oven size 90, built in
-- microwave oven cabinet 40. Page one (collected 17 Nov 2026) is an AI Overview,
-- product packs, and brand and shop category pages, with two editorial pages.
--
-- The H1 is unchanged. It is product.name, which the template keeps as the legacy
-- wording and every card, menu and the Product schema also print. It already
-- says "Built-In Microwave".
--
-- Corrected against the manual:
--   * "The door opens on a push": it opens with a button on the control panel
--     (feature diagram, item 4, and the catalogue photo).
--   * The warranty answer said the agreement does not name microwaves. The 2026
--     catalogue (p.23) gives them two years, and this page's own warranty line,
--     from src/lib/warranty-terms.ts, already says so.
--   * The clean function is explained: light, fan and turntable for 15 minutes,
--     with no heat or steam (p.14).
--   * Added: five power levels, two grill and two combi levels, weight defrost to
--     2 kg, the eight auto menus by name, and the child lock (p.12 to 14).
-- The new text states no wattage, because the two documents disagree on it.
--
-- FAQ row 1, the cabinet size, is left as it is for the other file to replace.
-- Sorts before spec-corrections-2026-09.sql, which adds spec positions 8 and 9.

UPDATE product SET
  seo_title = 'Built-in Microwave Oven Malaysia | VATTI M626 with Grill',
  meta_description = 'VATTI M626 is a 25 litre built-in microwave oven with a grill and combi mode, for a 60 cm cabinet. See its functions, eight auto menus, size and dealers.',
  intro_md = 'The VATTI M626 is a built-in microwave oven with a grill, for a standard 60 cm kitchen cabinet. It holds 25 litres and heats in three ways: a microwave for reheating and defrosting, a grill for browning, and a combi mode that runs both. Eight auto menus, a child lock and a 60 minute timer are on the touch panel. There is no handle: a button opens the door.'
WHERE slug = 'built-in-microwave-m626';

INSERT INTO product_spec (product_id, position, spec_key, spec_value, raw_text)
SELECT p.id, v.position, NULL, NULL, v.raw_text
  FROM product p
  JOIN (SELECT 10 AS position, '5 microwave power levels' AS raw_text
        UNION ALL SELECT 11, '2 grill levels and 2 combi levels'
        UNION ALL SELECT 12, 'Weight defrost, up to 2 kg'
        UNION ALL SELECT 13, 'Child lock') v
 WHERE p.slug = 'built-in-microwave-m626';

-- The story, text only: the one picture of the M626 is already the hero.
-- Position 1 is left for the size block in the other file.
INSERT INTO product_feature (product_id, position, layout, title, body_md)
SELECT p.id, v.position, v.layout, v.title, v.body_md
  FROM product p
  JOIN (SELECT 2 AS position, 'card' AS layout, 'Microwave: reheat and defrost' AS title,
'Five power levels and up to 60 minutes. One press of Start runs full power for a minute, for a drink or a plate of rice. Set the weight, and defrost picks the power and time for up to 2 kg.' AS body_md
        UNION ALL SELECT 3, 'card', 'Grill: brown the top',
'A heater at the top of the cavity browns cheese, chicken skin and toast, on two levels. It beeps halfway so you can turn the food.'
        UNION ALL SELECT 4, 'card', 'Combi: both at once',
'The microwave cooks the inside while the grill colours the outside. It suits food that comes out pale from a microwave alone.'
        UNION ALL SELECT 5, 'card', 'Eight auto menus',
'Milk, soup, noodles, vegetables, bread, fish, meat and chicken. Pick the food and the amount, and the M626 sets the power and time.') v
 WHERE p.slug = 'built-in-microwave-m626';

DELETE FROM product_faq
 WHERE product_id = (SELECT id FROM product WHERE slug = 'built-in-microwave-m626') AND position > 1;
INSERT INTO product_faq (product_id, position, question, answer_md)
SELECT p.id, v.position, v.question, v.answer_md
  FROM product p
  JOIN (SELECT 3 AS position, 'Can I put the M626 above a hob or an oven?' AS question,
'Not above a hob. The manual says not to install it over a cooktop or any other appliance that gives off heat. A built-in oven gives off heat too, so ask your dealer before you plan both in one column.' AS answer_md
        UNION ALL SELECT 4, 'Can the M626 bake a cake or roast a chicken?',
'It is not made for baking. It has a microwave, a grill and a combi mode, but no convection or baking function. The auto menus include chicken, but that is cooking, not oven roasting. For cakes, bread and roasts, choose a [built-in oven](/combi-and-steam-oven-in-malaysia/), and see [microwave or oven](/buying-guide/microwave-vs-oven/) for what each one does.'
        UNION ALL SELECT 5, 'What does the combi mode do?',
'It runs the microwave and the grill together, on two levels. Food heats through from the microwave while the grill browns the surface, so leftovers do not come out pale and soft.'
        UNION ALL SELECT 6, 'How do you open the door without a handle?',
'Press the button below the touch panel and the door opens. Leaving out the handle keeps the front plain beside the cabinet doors.'
        UNION ALL SELECT 7, 'What does the auto clean function do?',
'It runs the light, the fan and the turntable for 15 minutes to air the cavity. It does not use heat or steam, so wipe the inside with a damp cloth first. The glass tray can go in the dishwasher.'
        UNION ALL SELECT 8, 'What warranty does the M626 have, and where can I buy it?',
'Two years, for the original buyer from an authorised dealer. Register it at [VATTI eWarranty](/vatti-ewarranty/) and keep the invoice. VATTI Malaysia does not sell online, so find the nearest dealer in the [dealer directory](/store-locations/).') v
 WHERE p.slug = 'built-in-microwave-m626';
