-- Built-in oven size guide, rewritten 2026-12-02 (content schedule Q4,
-- improvement 28, Open). Same URL, en-MY only: the article has no Malay or
-- Chinese edition.
--
-- Why: Search Console (sc-domain, 1 Sep to 30 Nov) shows no impressions at all.
-- The old copy was a 2023 WordPress post written for the US and UK: widths in
-- inches, double and built-under ovens, a "Compact Ovens/Combi Ovens" section
-- that captioned the VA03 and VA05 as 45 cm, 20 to 40 litre ovens (the VA05 is
-- 60 cm and 70 litres), the O7559 given as 56 to 58 cm wide (it is 598 mm),
-- photos of two rival brands' ovens with links to their pages, and a fuel and
-- connections checklist (installation copy). Its featured photo was a rival
-- brand's oven too.
--
-- Target (Ubersuggest MY, en, 2 Dec): built in oven size 170 (SD 14),
-- dimensions of built in oven 210 (SD 18), size of built in oven 170 (SD 13);
-- oven size 390 (SD 14) as the broad secondary. Page one for dimensions of
-- built in oven (Ubersuggest MY, 2 Dec): AI Overview, People Also Ask, a
-- popular-products pack, a Pinterest image and two manufacturer spec-sheet
-- PDFs; no editorial guide. So the page leads with the numbers, as a table and
-- a quick answer, and keeps each FAQ answer self-contained.
--
-- Not the pillar: /combi-and-steam-oven-in-malaysia/ carries the commercial
-- built in oven malaysia term and a short size block; this page is the
-- informational answer, and the pillar's size FAQ links here.
--
-- Every VATTI figure is product_dimension (catalogue 2026 drawings). The 60 cm
-- standard and the 45 cm compact height are general category facts and are
-- stated as such; VATTI makes no compact oven. No clearances, power or
-- connection copy (none published, and installation copy is ruled out), no
-- prices, no rival brands.

-- Cover: VATTI's own combi oven scene, already on R2 as the oven category's
-- signature picture. Replaces image 417, a rival brand's oven.
INSERT INTO image (id, url, legacy_url, alt, width, height) VALUES
  (9133, 'https://cdn.vattimalaysia.com/2026/08/combi-oven-signature-scene.jpg', NULL,
   'A VATTI built-in combi oven fitted at eye level into a dark walnut cabinet run, its display lit beside a marble backsplash.', 1376, 768);

DELETE FROM article_image WHERE article_id = (SELECT id FROM article WHERE path = 'buying-guide/wall-oven-sizes-how-to-choose-perfect-built-in-oven-size' AND lang = 'en-MY');
INSERT INTO article_image (article_id, image_id, position)
SELECT id, 9133, 0 FROM article WHERE path = 'buying-guide/wall-oven-sizes-how-to-choose-perfect-built-in-oven-size' AND lang = 'en-MY';

UPDATE article SET
  title = 'Built-in Oven Size: Dimensions and Cut-Out of a 60 cm Oven',
  h1 = 'Built-in Oven Size: Dimensions, Cut-Out and Capacity Explained',
  meta_description = 'A standard built-in oven is 60 cm wide. VATTI''s are 595 to 598 mm across, for a cabinet opening 570 to 600 mm wide. Depth, litres and each model, measured.',
  featured_image_id = 9133,
  word_count = 1050,
  reading_minutes = 5,
  modified_at = '2026-12-02T18:00:00+08:00',
  body_md = 'A standard built-in oven is 60 cm wide and about 60 cm tall. VATTI''s are 595 to 598 mm across the front, for a cabinet opening 570 to 600 mm wide and 595 to 600 mm high, at least 560 to 563 mm deep. Measure the opening, not the oven you are replacing, and compare it with the range on the new model''s drawing.

### Quick answer

- **Width:** 60 cm, which is 595 to 598 mm across the front on VATTI''s ovens.
- **Height:** 592 to 595 mm on VATTI''s full-size ovens. A compact oven is the same width but about 45 cm tall.
- **Cabinet opening:** 570 to 600 mm wide and 595 to 600 mm high on VATTI''s ovens.
- **Depth of the opening:** at least 560 mm for the O7559 and 563 mm for the VA05 and VA06.
- **Capacity:** 70 litres on the VA05 and VA06, 75 litres on the O7559.

![A VATTI built-in combi oven fitted at eye level into a dark walnut cabinet run, its display lit beside a marble backsplash.](https://cdn.vattimalaysia.com/2026/08/combi-oven-signature-scene.jpg)

## Built-in oven dimensions, model by model

Every figure below is from the model''s own drawing in VATTI''s 2026 catalogue. The oven size is width by height by depth; the opening is what the cabinet needs.

| Model | Type | Oven size (W x H x D) | Cabinet opening (W x H) | Opening depth | Capacity |
| --- | --- | --- | --- | --- | --- |
| [O7559](/vatti-built-in-air-fryer-oven-07559/) | Air fryer oven | 598 x 592 x 577 mm | 570 to 600 x 595 to 600 mm | 560 mm or more | 75 L |
| [VA05](/built-in-combi-oven-va05/) | Combi steam oven | 595 x 595 x 563 mm | 570 to 600 x 595 to 600 mm | 563 mm or more | 70 L |
| [VA06](/vatti-magic-series-combi-oven-va06/) | Combi steam oven | 595 x 595 x 563 mm | 570 to 600 x 595 to 600 mm | 563 mm or more | 70 L |
| [M626](/built-in-microwave-m626/) | Built-in microwave | 595 x 390 x 350 mm | 570 to 600 x 380 to 395 mm | 370 mm or more | 25 L |

The O7559''s 577 mm depth includes its 22 mm door. The M626''s 350 mm is the body, with a 20 mm front trim on top of it.

## Read the opening as a range

Each drawing gives the opening as a range, not one number: 570 to 600 mm wide and 595 to 600 mm high for VATTI''s ovens, and 380 to 395 mm high for the microwave. Your opening has to fall inside the range in every direction. The oven''s own size is not the figure to match: the M626, for example, is 595 mm across its trim but 512 mm at the body behind it.

## Standard sizes: 60 cm and 45 cm compact

- **60 cm full-size.** The standard built-in oven in a Malaysian kitchen, roughly 60 cm wide and 60 cm tall. Every VATTI built-in oven is this size.
- **45 cm compact.** The same 60 cm width, about 45 cm tall, with a smaller cavity. It suits a column where a full-size oven will not fit under a microwave or above a drawer. VATTI makes no compact oven: if your opening is 45 cm tall, none of VATTI''s three ovens will fit it.

Width is rarely the problem, because nearly every built-in oven is 60 cm wide. Height and depth are where a cabinet built for one oven turns away another.

## What 70 and 75 litres mean

Capacity is the inside of the oven. The VA05''s cavity is 480 mm wide, 370 mm high and 430 mm deep, and VATTI rates it at 70 litres; the VA06 is also 70 litres and the O7559 is 75. A bigger number does not change the opening you need: all three take the same 570 to 600 by 595 to 600 mm opening, and only the depth differs, 560 mm for the O7559 and 563 mm for the VA05 and VA06.

## How to measure your cabinet for a built-in oven

1. **Width:** measure the opening at its narrowest point, between the cabinet sides.
2. **Height:** measure from the shelf the oven will stand on to the underside of the panel above.
3. **Depth:** measure from the front edge of the opening to the back wall or panel.
4. **Compare with the drawing:** each figure must fall inside the model''s range, the width between 570 and 600 mm for VATTI''s ovens.

Measure the opening rather than the old oven. Two ovens of the same width can need different openings, and an old cabinet may have been cut for a different model.

## VATTI built-in ovens

All three are 60 cm ovens for the same 570 to 600 mm wide opening, so the choice is about what they cook. The [VA05](/built-in-combi-oven-va05/) and [VA06](/vatti-magic-series-combi-oven-va06/) steam as well as bake, and the [O7559](/vatti-built-in-air-fryer-oven-07559/) is a 75 litre air fryer oven. The [M626](/built-in-microwave-m626/) is the matching 60 cm built-in microwave.

[![VATTI VA05 combi oven](https://cdn.vattimalaysia.com/2026/08/built-in-combi-oven-va05-front.webp)](/built-in-combi-oven-va05/)
[![VATTI VA06 combi oven](https://cdn.vattimalaysia.com/2026/08/vatti-magic-series-combi-oven-va06-front.webp)](/vatti-magic-series-combi-oven-va06/)
[![VATTI O7559 built-in air fryer oven](https://cdn.vattimalaysia.com/2024/08/Built-in-air-fryer-oven-07559-product-photo.webp)](/vatti-built-in-air-fryer-oven-07559/)
[![VATTI M626 built-in microwave](https://cdn.vattimalaysia.com/2026/08/built-in-microwave-m626-front.webp)](/built-in-microwave-m626/)

## Built-in oven size FAQs

**What is the standard size of a built-in oven?**
60 cm wide and about 60 cm tall. VATTI''s built-in ovens are 595 to 598 mm wide and 592 to 595 mm tall, for a cabinet opening 570 to 600 mm wide and 595 to 600 mm high.

**How deep is a built-in oven?**
VATTI''s VA05 and VA06 are 563 mm deep and the O7559 is 577 mm including its door. The cabinet opening needs at least 563 mm for the VA05 and VA06 and at least 560 mm for the O7559.

**Will a 60 cm built-in oven fit my cabinet?**
It will if the opening inside the cabinet falls within the model''s range. For VATTI''s ovens that is 570 to 600 mm wide, 595 to 600 mm high and at least 560 to 563 mm deep. Measure the opening, not the cabinet''s outside width.

**How many litres is a built-in oven?**
VATTI''s full-size built-in ovens are 70 litres (the VA05 and VA06) and 75 litres (the O7559). A compact 45 cm oven holds less.

**What size is a built-in microwave?**
VATTI''s M626 is 595 mm wide, 390 mm high and 350 mm deep plus a 20 mm trim, for an opening 570 to 600 mm wide, 380 to 395 mm high and at least 370 mm deep. It holds 25 litres.

## Final thoughts

Size a built-in oven by the opening: 570 to 600 mm wide, 595 to 600 mm high and deep enough for the model. Every VATTI oven takes the same width and height of opening, so measure once, check the depth, and choose by what you cook. [Compare VATTI built-in ovens](/combi-and-steam-oven-in-malaysia/).

[Ask us about built-in oven sizes](https://wa.me/60123366082)'
WHERE path = 'buying-guide/wall-oven-sizes-how-to-choose-perfect-built-in-oven-size' AND lang = 'en-MY';

-- The five images the old copy used (the rival-brand cover and photos, a
-- mislabelled combi composite, an older O7559 shot) belong to nothing now.
-- The rows go; the R2 objects stay, since legacy upload URLs 301 to them.
DELETE FROM image WHERE id IN (417, 418, 419, 420, 421)
  AND id NOT IN (SELECT image_id FROM article_image)
  AND id NOT IN (SELECT featured_image_id FROM article WHERE featured_image_id IS NOT NULL);
