-- Corrections from VATTI's own dishwasher manuals (2027-01-01) to rows that come
-- from generated files: articles.sql and products.sql must not be hand-edited.
-- The other corrections of that date are in the hand-authored files themselves.
--
-- tips-tricks/how-to-clean-dishwashers
--   * It said to clean the seals, door edges and panel with warm soapy water.
--     Both instruction manuals say soap can damage the machine (p.21: a clean
--     damp cloth, then a dry lint-free one; p.23: the door seal, once a week).
--   * It stood the vinegar on the top rack for a hot cycle. The manuals pour a
--     cup into the tub 5 minutes into an Eco programme and let it finish (DWBB7
--     quick start guide p.12, DWID3 p.13; DWID3 p.11 says 15 minutes). They use
--     it for white scale, not grease.
--   * It never said to unplug the machine and turn off the water before cleaning
--     by hand (full p.4 and p.21), or that the filter is hot just after a
--     programme (full p.4).
-- modified_at is unchanged: corrected sentences are not a refresh. English only;
-- the article has no Malay or Chinese edition.
--
-- Every replace() matches the original text exactly, so a changed import would
-- leave it undone; check the built page if articles.sql is ever regenerated.

UPDATE article SET body_md = replace(replace(replace(replace(body_md,
  '- Remove racks if needed and inspect corners',
  '- Unplug the dishwasher and turn off its water tap before you clean it by hand. If it has just run, let it cool first, because the filter gets hot.' || char(10) || char(10) ||
  '- Remove racks if needed and inspect corners'),
  '### Step 6: Wipe Door Seals & Exterior' || char(10) || char(10),
  '### Step 6: Wipe Door Seals & Exterior' || char(10) || char(10) ||
  'Let the machine cool, then unplug it and turn off the water tap again.' || char(10) || char(10)),
  '- Place a cup of white vinegar on the top rack.' || char(10) || char(10) ||
  '- Run a **hot cycle** with an empty machine.' || char(10) || char(10) ||
  '- This dissolves grease and mineral deposits.',
  '- Put the filter, spray arms and racks back, then turn the water and the power on. With the machine empty, start the **Eco program**.' || char(10) || char(10) ||
  '- After 5 minutes, pause it, open the door slowly and pour a cup of white vinegar into the tub.' || char(10) || char(10) ||
  '- Close the door and let the program run to the end.' || char(10) || char(10) ||
  '- This dissolves mineral deposits. Repeat if white scale remains.'),
  '- Use warm soapy water to clean:' || char(10) || char(10) ||
  '- Rubber seals' || char(10) || char(10) ||
  '- Door edges' || char(10) || char(10) ||
  '- Control panel' || char(10) || char(10),
  'Wipe these with a clean, damp cloth, then dry them with a lint-free cloth:' || char(10) || char(10) ||
  '- Rubber seals' || char(10) || char(10) ||
  '- Door edges' || char(10) || char(10) ||
  '- Control panel' || char(10) || char(10) ||
  'Do not use soap. VATTI’s manuals say it can damage the dishwasher.' || char(10) || char(10))
WHERE path = 'tips-tricks/how-to-clean-dishwashers' AND lang = 'en-MY';

-- The DWBB7's two PDFs. The one labelled "Dimensions" is the 32-page
-- instruction manual (the cabinet drawing is inside it, so its kind stays
-- 'dimensions'), and the one labelled "Manual" is the quick start guide. Both
-- labels change: "Instruction manual" beside "Manual" would tell nobody apart.
UPDATE product_download SET label = 'Instruction manual'
WHERE product_id = (SELECT id FROM product WHERE slug = 'vatti-dishwasher-dwbb7')
  AND url LIKE '%/DWBB7-Installation-Guidelines-1.pdf';
UPDATE product_download SET label = 'Quick start guide'
WHERE product_id = (SELECT id FROM product WHERE slug = 'vatti-dishwasher-dwbb7')
  AND url LIKE '%/DWBB7-Dishwasher-instruction-manual.pdf';

-- The DWBB7's programme count, approved by the owner on 2027-01-01. The page said
-- "8 functions" in the description and on the card, and "seven core programmes,
-- and twelve more" in the story. Its quick start guide lists seven programmes with
-- their own key (p.4) and eight under MENU (p.5): 15. The card's figure is in
-- category-content.sql and the story is in product-features.sql. The article
-- below carried the same "8 functions".
UPDATE product_spec SET raw_text = '15 wash programs: 7 on the panel, 8 in the menu'
WHERE product_id = (SELECT id FROM product WHERE slug = 'vatti-dishwasher-dwbb7')
  AND raw_text = '8 Functions';
UPDATE product SET meta_description = replace(meta_description, '8 functions', '15 wash programmes')
WHERE slug = 'vatti-dishwasher-dwbb7';
UPDATE article SET body_md = replace(body_md, '**8 different functions** ,', '**15 wash programmes**,')
WHERE path = 'buying-guide/is-a-dishwasher-necessary' AND lang = 'en-MY';
