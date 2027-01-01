-- Electric hob category page, English (owner, 1 January 2027). A second view of
-- three hobs that stay filed under cooker-hob-in-malaysia, which keeps
-- `gas hob malaysia`. Malay and Chinese: translation-electric-hob-category-*.sql.
--
-- Approved by the owner and published on 1 January 2027, all three editions. To take
-- them down, set is_published to 0 below.
--
-- No lifetime glass cover here (owner, 1 January 2027): VATTI's term says tempered
-- glass and these hobs list ceramic or AG glass, so it waits for VATTI to confirm.
--
-- Target (Ubersuggest MY en, 1 Jan 2027): electric hob 320 (SD 10). Supporting:
-- ceramic hob 170 (SD 10), electric hob vs induction hob 50, electric hob built in
-- 40, electric hob malaysia 30 (SD 44), built in electric hob 10 (SD 5).
-- Search Console (1 Oct to 31 Dec 2026): the hob page shows for built in electric
-- hob 77 at 31.6 and ceramic hob 64 at 44.9, with no clicks.
--
-- Results page for electric hob (Ubersuggest MY, collected 20 Nov 2026): an AI
-- Overview, product packs and People Also Ask, then brand category pages, most of
-- them for electric hobs only. They are product grids with filters, and the three
-- opened say little more. None gives a cut-out per model on the category page, says
-- which pans each type takes, or says when gas is the better choice.
--
-- Facts: product_spec and product_dimension for the three models (catalogue p.22),
-- product_feature for the VH-IC9-LA, and section 7 of the ER3601T and ER5902T
-- manuals for pans and cleaning. VATTI has published no cookware list for the
-- VH-IC9-LA. No prices, no running costs.
--
-- Loads after rename-vh-ic9-la-2026-09.sql, which gives that product its slug.

INSERT INTO product_category
  (id, slug, name, h1, seo_title, meta_description, intro_md, overview_md, sort_order, is_published,
   signature_product_id, hero_image_url, finder_image_url, signature_image_url, signature_image_alt,
   signature_image_focus) VALUES
  (6, 'electric-hob-in-malaysia', 'Electric Hob',
   'Built-in Electric Hob in Malaysia: Ceramic, or Induction and Ceramic',
   'Electric Hob Malaysia | VATTI Built-in Ceramic & Induction',
   'Compare VATTI''s three built-in electric hobs: ceramic, or induction and ceramic, with two, three or five zones. See the power, width and cut-out of each.',
   'Three built-in electric hobs with a flat glass top and no open flame. Two are ceramic, with three or five zones. The third has one induction zone and one ceramic zone. Your pans and your worktop cut-out decide which one fits.',
   '## VATTI''s three built-in electric hobs

An electric hob heats the pan with electricity instead of a flame. All three models here are built into the worktop. VATTI does not sell portable cookers.

| Model | Type | Zones | Width | Cut-out (W x D) | Power per zone |
| --- | --- | --- | --- | --- | --- |
| [VH-IC9-LA](/vatti-cooker-hob-vh-ic9-la/) | Hybrid: induction and ceramic | 2 | 750 mm | 720 x 390 mm | Induction 2,000 W, Booster 2,300 W. Ceramic 1,000 to 2,200 W |
| [ER3601T](/ceramic-cooker-hob-er3601t/) | Ceramic | 3 | 580 mm | 560 x 490 mm | 1,200 W; 1,800 W; 1,000 or 2,200 W |
| [ER5902T](/ceramic-cooker-hob-er5902t/) | Ceramic | 5 | 900 mm | 880 x 495 mm | 1,200 W twice; 1,800 W; 700 or 1,700 W; 1,000 or 2,200 W |

On the VH-IC9-LA, the left zone is induction and the right zone is ceramic. On the ER3601T and ER5902T, a zone with two figures has a small ring and a large ring, and you switch between them. The widths and cut-outs are from VATTI''s 2026 catalogue. Ask your [dealer](/store-locations/) to check the opening in your worktop before you order.

## Electric or gas?

Choose an electric hob if you want no open flame, and you mostly boil, steam, simmer or fry in flat pans. Choose gas if you toss a round wok over high heat most nights, or want to keep cooking in a power cut. Our [built-in gas hobs](/cooker-hob-in-malaysia/) are made for that. If you have two kitchens, you can have both: gas in the wet kitchen and an electric hob in the dry one.',
   5, 1,
   (SELECT id FROM product WHERE slug = 'vatti-cooker-hob-vh-ic9-la'),
   'https://cdn.vattimalaysia.com/2026/11/vh-ic9-la-hob.webp',
   'https://cdn.vattimalaysia.com/2026/08/kitchen-hood-finder-backdrop.jpg',
   'https://cdn.vattimalaysia.com/2026/11/vh-ic9-la-safety.webp',
   'The VATTI VH-IC9-LA on a stone counter, with its induction zone on the left and its ceramic zone on the right.',
   '50% 60%');

-- Their main category is unchanged. See product_extra_category in schema.sql.
INSERT INTO product_extra_category (product_id, category_id)
SELECT id, 6 FROM product
 WHERE slug IN ('vatti-cooker-hob-vh-ic9-la', 'ceramic-cooker-hob-er3601t', 'ceramic-cooker-hob-er5902t');

INSERT INTO category_guide (category_id, lang, position, heading, body_md, figure, figure_unit) VALUES
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'en-MY', 1, 'Start with the cut-out',
   'The opening in your worktop rules out models faster than anything else. It is 560 mm wide for the ER3601T, 720 mm for the VH-IC9-LA and 880 mm for the ER5902T. A new worktop can be cut for any of them. An opening you already have must match.', '560-880', 'mm'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'en-MY', 2, 'Match the pan to the zone',
   'On the ER3601T and ER5902T, the manuals ask for a pan base 25 mm wider than the circle on the glass. So a 200 mm zone takes a pan with a 225 mm base. The base should be thick, smooth and completely flat.', '25', 'mm'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'en-MY', 3, 'Ceramic: no magnet needed',
   'An element heats the glass, and the glass heats the pan. Flat aluminium and copper pans work. Do not use cast iron or a pan with a rough base on the ER3601T or ER5902T, because their manuals say it scratches the hob. Use a glass or clay pot only if its maker marks it for ceramic hobs.', NULL, NULL),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'en-MY', 4, 'Induction: faster, with the right pan',
   'A magnetic field heats the pan itself, so it boils sooner than ceramic and reacts at once when you turn it down. The pan needs a flat base that a magnet sticks to. Our [induction cookware guide](/buying-guide/induction-cookware/) shows how to test yours.', NULL, NULL),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'en-MY', 5, 'Hybrid: one zone of each',
   'The VH-IC9-LA suits a home with both kinds of pan. Use the induction zone for speed and the ceramic zone for flat pans that are not magnetic. VATTI has not published a cookware list for it, so ask us before you put cast iron on it.', NULL, NULL),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'en-MY', 6, 'Two, three or five zones',
   'Two zones suit a small household or a dry kitchen. Three cover most family meals. Five, on the 900 mm ER5902T, let you keep several dishes going at once. For speed, energy use and control, read our [induction vs electric cooker guide](/buying-guide/difference-between-induction-and-electric-cooker/).', NULL, NULL);

INSERT INTO category_reason (category_id, lang, position, title, body_md, icon) VALUES
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'en-MY', 1, 'Three protections on every model',
   'Each hob has a child lock, overheat cut-off and a residual heat warning. Hot glass can still burn you after the warning light goes out, so keep your hands off until it has cooled.', 'safety'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'en-MY', 2, 'Touch controls and a timer',
   'All three have a full touch panel and a cooking timer. There are no knobs to clean around.', 'controls'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'en-MY', 3, 'Zones that change size',
   'The dual zone on the ER3601T runs at 1,000 W for a small pot and 2,200 W for a wide pan. The ER5902T has two dual zones.', 'power'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'en-MY', 4, 'Booster for a faster boil',
   'The induction zone on the VH-IC9-LA runs at 2,000 W. Booster takes it to 2,300 W.', 'heat'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'en-MY', 5, 'Flat glass to wipe',
   'Let the glass cool, then wipe it. The VH-IC9-LA also has a cleaning mode that locks its touch controls for 20 seconds.', 'clean'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'en-MY', 6, 'Check the hob from your phone',
   'The VH-IC9-LA shows the status of each zone in an app, once it is paired over Wi-Fi. It also links to selected VATTI cooker hoods.', 'smart');

INSERT INTO category_faq (category_id, lang, position, question, answer_md) VALUES
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'en-MY', 1, 'Is an electric hob the same as an induction hob?',
   'Not always. Induction is one type of electric hob. In shops, "electric hob" usually means the ceramic kind, with a heating element under the glass. Our [induction vs electric cooker guide](/buying-guide/difference-between-induction-and-electric-cooker/) shows how to tell them apart.'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'en-MY', 2, 'Can I use my existing pans on an electric hob?',
   'Check the base first. It must be flat and smooth. A ceramic zone does not need a magnetic pan, but never use cast iron on the ER3601T or ER5902T. An induction zone needs a pan that a magnet sticks to. Our [induction vs electric cooker guide](/buying-guide/difference-between-induction-and-electric-cooker/) lists which pans work on each type.'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'en-MY', 3, 'Can I use a wok on an electric hob?',
   'Only a wok with a flat, smooth base. A round wok touches the glass at one small point, so most of it stays cool. On an induction zone, a magnet must stick to it too. Do not use a cast-iron wok on the ER3601T or ER5902T. If you cook with a round wok most nights, choose a [gas hob](/cooker-hob-in-malaysia/).'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'en-MY', 4, 'What size cut-out does a built-in electric hob need?',
   'It depends on the model. The ER3601T needs 560 x 490 mm, the VH-IC9-LA 720 x 390 mm and the ER5902T 880 x 495 mm, width by depth. The glass on top is wider: 580, 750 and 900 mm.'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'en-MY', 5, 'Is an electric hob safe?',
   'It has no open flame and no gas, but the glass can burn you. A ceramic zone stays hot well after you switch it off. An induction zone is heated by the pan, so it usually cools sooner, but it can burn too. Take care even after the warning light is out.'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'en-MY', 6, 'How do I clean an electric hob?',
   'Wait until the glass is cool, then wipe it. On the ER3601T and ER5902T, do not use scouring powder, wire sponges, oven spray or a steam cleaner. Sugar is the exception on these two: switch off and remove it with the scraper supplied while the zone is still warm, because it may not come off once it is cold. Keep your fingers off the glass.'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'en-MY', 7, 'Does VATTI sell portable electric cookers?',
   'No. All three electric hobs are built into the worktop. If you want a cooker you can move or put away, these are not the right models.'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'en-MY', 8, 'What warranty do they carry, and where can I buy one?',
   'Two years on the hob, for the original buyer from an authorised dealer. Register it at [VATTI eWarranty](/vatti-ewarranty/) when you buy. VATTI Malaysia does not sell online, so find your nearest dealer in the [dealer directory](/store-locations/).');
