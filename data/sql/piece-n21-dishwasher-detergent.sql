-- N21, dishwasher detergent: which type to use and how much, English edition
-- (content schedule, January 2027). The Malay and Chinese editions are
-- translation-n21-dishwasher-detergent-{ms,zh}.sql, sharing translation_key
-- 'dishwasher-detergent'. Supports the dishwasher pillar,
-- /dishwasher-in-malaysia/, and both dishwashers, the DWBB7 and the DWID3.
--
-- Published 2027-01-01 on the owner's approval of the text and the three body
-- pictures.
--
-- Target (Ubersuggest MY en, 2027-01-01): `dishwasher detergent` 480 (SD 16).
-- Supporting: dishwasher tablet 170 (SD 49), dishwasher detergent liquid 50,
-- dishwasher detergent malaysia 40, and the question searches at about 10 each.
-- Not targeted: dishwasher salt 110 (SD 45) and its substitutes, which belong to
-- /tips-tricks/dishwasher-salt-alternative/ (271 impressions at position 7 for
-- its own term, Search Console, Oct to Dec 2026). This page says what the salt
-- does and links there. No query with detergent in it shows for the site.
--
-- Results page (owner's collection 2026-12-07; pages read 2027-01-01): AI
-- Overview, product packs, People Also Ask, a shop page, two appliance makers'
-- guides, then suppliers and videos. Both guides compare the types and say where
-- the tablet goes. Neither gives grams for each programme, covers a half load in
-- figures or method, matches ingredients to Malaysian food, or says how to clear
-- foam once washing-up liquid is in.
--
-- VATTI facts, all read in the PDFs the product pages link to. Doses: quick
-- start guides, DWBB7 pages 4 and 5, DWID3 page 4. Loading, salt, rinse aid and
-- faults: the two 32-page instruction manuals, pages 3, 4, 13 to 15 and 21 to 26.
-- Those manuals say 25 g for very oily dishes where the quick guides say 35 g;
-- the page gives both. No claim is made about Malaysian water hardness: no source
-- read supports one.
--
-- DWID3 programme names are the ones on its panel, by the owner's decision of
-- 2027-01-01. Its programme table calls the AI key Auto (quick p.4).
--
-- No other brand, price, running cost or installation copy. Outside sources are
-- in References at the foot of the page.
--
-- Cover: the DWID3 open and loaded, and the dispenser picture, both already on R2
-- as product images. They get their own image rows here (9158, 9159) because this
-- file runs before the product file that holds the originals.

INSERT INTO image (id, url, legacy_url, alt, width, height) VALUES
  (9158, 'https://cdn.vattimalaysia.com/2026/09/vatti-dishwasher-dwid3-ag-grey-quarter-open-loaded.webp', NULL,
   'A VATTI DWID3 dishwasher with its door open, both racks loaded with pots and plates and the detergent dispenser visible on the door.', 1100, 847),
  (9159, 'https://cdn.vattimalaysia.com/2026/09/dwid3-smart-dosing.webp', NULL,
   'The DWID3 dispenser: the reservoir for liquid detergent with its red cap on the left, the compartment for powder or a tablet in the middle, and the rinse aid on the right', 970, 489);

INSERT INTO article (id, slug, path, section, title, h1, meta_description, body_md, word_count, reading_minutes, author, featured_image_id, published_at, modified_at, schema_disabled, is_published, lang, translation_key, featured_image_alt)
VALUES (171, 'dishwasher-detergent', 'buying-guide/dishwasher-detergent', 'buying-guide',
'Dishwasher Detergent: Tablet, Powder or Liquid, How Much',
'Dishwasher Detergent: Tablet, Powder or Liquid, and How Much to Use',
'Dishwasher detergent comes as tablets, powder or liquid. See which suits oily Malaysian dishes, how many grams to use, where it goes and what residue means.',
'Dishwasher detergent is a low-foam cleaner made for machines, sold as tablets, powder or liquid. Powder suits most Malaysian homes, because you can measure it for the load: VATTI''s manuals give 20 to 35 g for most programmes. Tablets are easier for full loads on a long programme. Either way it goes in the dispenser on the door, and washing-up liquid must never take its place.

### Quick answer

- **Everyday mixed loads:** Powder, measured for the programme you run.
- **Full loads and greasy pots:** One tablet, on a programme of an hour or more.
- **Quick wash:** A small dose of powder. A tablet may not dissolve in time.
- **Liquid:** Use one made for dishwashers. The [VATTI DWID3](/vatti-dishwasher-dwid3-ag-grey/) has a built-in reservoir that doses it for you.
- **How much:** 20 to 35 g of powder on most wash programmes in VATTI''s manuals.
- **Also needed:** Rinse aid for drying and dishwasher salt for the softener, each in its own compartment.
- **Never use:** Washing-up liquid, hand soap or catering detergent.

[Ask us about VATTI dishwashers on WhatsApp](https://wa.me/60123366082)

## Tablet, powder or liquid: which dishwasher detergent is best?

No single type is best for every load. Choose by how full the machine is, how oily the plates are and which programme you run.

| | Tablet | Powder | Liquid or gel |
| --- | --- | --- | --- |
| Dose | Fixed, one per wash | You measure it | You measure it, or the machine does |
| Works well for | Full loads and greasy pots, on a long programme | Everyday loads, part loads, quick washes | Everyday loads, and machines with a liquid reservoir |
| Watch out for | May not dissolve on a short programme | Clumps when it gets damp | Must be dishwasher liquid, not washing-up liquid |
| In the VATTI DWBB7 | Yes | Yes | The loading steps in its manual show powder or a tablet only |
| In the VATTI DWID3 | Yes, for a single wash | Yes, for a single wash | Yes, in the AI Dispense reservoir |

On cleaning power, Consumer Reports found that the best single-dose tablets it tested cleaned better than the best gels, and says the extra ingredients may be why. In its past tests powder got the job done but struggled with pots, and it no longer tests powder. So choose powder for control over the dose, not for extra cleaning power, and read the ingredients on the pack as well as the shape.

If you buy one pack to start with, buy powder. You can measure it for a full load, a half load or a quick wash, and you learn how much your own dishes need. If pots still come out greasy, try a tablet on a long programme.

## What to look for when you cook Malaysian food

Curry, fried rice and porridge each leave a different mess, and different ingredients deal with them. The ingredient list on the pack is the part to read.

| What is on the plate | What helps | On a VATTI dishwasher |
| --- | --- | --- |
| Rice and porridge starch | Amylase, an enzyme that breaks down starch | Standard. Scrape first, and do not let it dry hard |
| Oil from rendang, curry and fried noodles | Hot water, alkaline detergent and lipase, an enzyme that works on fat | Intensive, or Oil Intensive on the DWBB7 |
| Colour from curry, tea and coffee | A bleaching ingredient already in the detergent, meant for tea and coffee stains and worth trying on curry. Never add household bleach | Intensive or Auto (AI on the DWID3) |
| Egg | Protease, an enzyme that breaks down protein | Standard. For baked-on steamed egg, VATTI says wash by hand first |
| Lightly used glasses | A smaller dose | Glass Care, on the DWBB7 menu or in the DWID3 app |

You do not need to rinse plates under the tap. Scrape bones, rice and thick gravy into the bin, then load. For what should stay out altogether, such as cast iron woks and wooden chopsticks, see [what is not dishwasher safe](/tips-tricks/what-is-not-dishwasher-safe/).

## What goes where in a VATTI dishwasher

Both VATTI dishwashers use three products, and each has its own place. Putting one in the wrong compartment can damage the machine.

![The DWID3 dispenser: the reservoir for liquid detergent with its red cap on the left, the compartment for powder or a tablet in the middle, and the rinse aid on the right](https://cdn.vattimalaysia.com/2026/09/dwid3-smart-dosing.webp)

In the DWID3 above, the red cap on the left closes the liquid detergent reservoir, the middle compartment takes powder or a tablet, and the rinse aid goes in on the right.

### Detergent: the dispenser on the door

1. Slide the catch and the lid pops open. The compartment must be dry, or the powder clumps.
2. Add powder, or one tablet.
3. Press the lid until it clicks. If it is left open, the detergent washes away in the pre-wash and nothing is left for the main wash.
4. For a full or very oily load, put about 5 g more powder in the small pre-wash hollow on the lid, unless the dose table below already gives a pre-wash amount.

The DWID3 has a second option. Fill its reservoir with dishwasher liquid, switch on AI Dispense, and the machine doses each wash by itself. Do not add powder or a tablet in the same wash.

### Rinse aid: beside the detergent

Rinse aid helps water slide off, so dishes dry with fewer spots. Fill it to the MAX line and wipe up any spill, because spilled rinse aid foams. VATTI''s manuals say to use it even with all-in-one tablets. Never put detergent in this compartment.

### Dishwasher salt: the container in the floor of the tub

The salt is for the built-in water softener, not for the dishes. Both models have one, and a light tells you when it runs low. Add about 600 g of coarse dishwasher salt at a time, pour in 300 ml of water first if the machine is new, tighten the cap, then run a programme to wash away any spill. VATTI says to ask your water company how hard your water is and set the softener to match. For table salt and other substitutes, read our guide to [dishwasher salt alternatives](/tips-tricks/dishwasher-salt-alternative/).

[![VATTI DWID3 dishwasher](https://cdn.vattimalaysia.com/2026/08/vatti-dishwasher-dwid3-ag-grey-front.webp)](/vatti-dishwasher-dwid3-ag-grey/)
[![VATTI DWBB7 dishwasher](https://cdn.vattimalaysia.com/2024/08/Vatti-DWBB7-Dishwasher-photo-2.webp)](/vatti-dishwasher-dwbb7/)

## How much dishwasher detergent to use

These are the powder amounts in the quick start guides for VATTI''s two dishwashers.

| Programme | [DWBB7](/vatti-dishwasher-dwbb7/) | [DWID3](/vatti-dishwasher-dwid3-ag-grey/) |
| --- | --- | --- |
| Auto (AI on the DWID3) | 35 g | 35 g |
| Intensive | 35 g | 35 g |
| Standard | 30 g | 30 g |
| Eco | 31 g, plus 5 g pre-wash | 25 g, plus 3 g pre-wash |
| Oil Intensive | 35 g, plus 15 g pre-wash | Not on this model |
| Normal, 40 minutes | 30 g | Not on this model |
| Glass Care | 25 g | App programme, no amount published |
| Feeding Bottle | 20 g | Not on this model |
| Rapid, 19 minutes | 20 g | Not on this model |
| Fruit, or Disinfect (Disinfection on the DWID3) | No detergent | No detergent |

Start with the amount for your programme. The full instruction manuals for both models also give a general figure of 25 g for very oily dishes, less than the 35 g in this table, and refer you to the programme table as well. Both figures are VATTI''s, so if you see white powder after a 35 g wash, go down towards 25 g. The DWBB7 manual shows the compartment marked at 15 and 25. For other amounts, weigh the powder once on a kitchen scale and note how high it sits.

### Detergent for a half load

VATTI does not publish a separate amount for a half load. Its manuals say to go by how dirty the dishes are and how many there are, so this is where powder has the advantage:

- **Powder:** Start below the full amount for the programme and adjust next time by the result.
- **Tablet:** It is one fixed dose, so save it for a full load.
- **DWID3 liquid:** AI Dispense sets the dose. If results are poor, raise the level; if residue is left, lower it. There are three levels, and it comes set to the middle one.

Choose Upper Half or Lower Half and load only that basket. Dishes in the other one will not be washed.

## Why washing-up liquid must not go in a dishwasher

Washing-up liquid is made to foam in a sink. In a dishwasher, foam cushions the spray, so plates stay dirty, and it can overflow onto the floor. VATTI''s manuals forbid high-foaming detergents because they can damage the machine.

If someone has already used it, stop the machine and let it cool before you open the door, because the water and steam inside can burn. Put on gloves, then follow the steps in VATTI''s manual: scoop out the foam, run any programme for three minutes, end it, let it drain, and repeat until the foam is gone.

Two other products to avoid:

- **Catering detergent:** The large drums sold to restaurants are for commercial machines. VATTI''s manuals warn that commercial and industrial detergents may damage a home dishwasher and can react dangerously.
- **Homemade mixes:** Baking soda, borax and vinegar cannot replace dishwasher detergent, says the American Cleaning Institute. They wash poorly and may harm the dishes or the machine.

## Dishwasher detergent problems and how to fix them

| What you see | Likely cause | What to do |
| --- | --- | --- |
| Tablet not fully dissolved | The programme was too short, or something blocked the lid | Use a programme of an hour or more, or a little powder on quick washes. Keep tall items away from the dispenser |
| White powder on dishes or in the tub | Too much detergent, or blocked spray arm holes | Use less, clean the spray arms and run a programme longer than an hour |
| Hard white film that detergent does not shift | Limescale: no salt, or the softener set too low | Refill the salt, adjust the softener and descale the machine |
| Cloudy or streaky glasses, white or blue film | Too much rinse aid. If the film is chalky, it is more likely limescale, as in the row above | On the DWID3, lower the rinse aid level, which runs from 0 to 4. The DWBB7 guides give no level setting, so [ask us](https://wa.me/60123366082) |
| Water drops on dishes | Rinse aid empty or set too low | Refill it. On the DWID3 you can also raise the level |
| Greasy plates | Too little detergent, lid not clicked shut, dishes stacked or a dirty filter | Add detergent, close the lid, space the dishes and rinse the filter |
| Foam left in the tub | Washing-up liquid, too much detergent or spilled rinse aid | Clear the foam as above, then use less |

VATTI recommends cleaning the filter every three days, and at least once a week. It sits in the floor of the tub, under the lower basket. Our guide to [cleaning a dishwasher](/tips-tricks/how-to-clean-dishwashers/) explains how to rinse it.

## How to store dishwasher detergent in a humid kitchen

Powder takes in moisture from the air and turns lumpy. The American Cleaning Institute says lumpy powder can still be used if it dissolves, but it may clean less well. To keep it fresh:

- **Keep it cool and dry.** The cupboard under the sink is usually too warm and damp.
- **Close the pack after every use.** Buy one or two packs at a time, not a year''s supply.
- **Handle tablets with dry hands.** The film on some of them is made to dissolve in water.
- **Store it high up.** Detergent is strongly alkaline and dangerous if swallowed, so keep it away from children, and add it just before you start the machine.

## Dishwasher detergent FAQs

**Can I use dish soap in a dishwasher?**
No, not even a few drops. It foams far more than dishwasher detergent, which stops the spray from cleaning and can damage the machine.

**Is liquid or powder dishwasher detergent better?**
Powder is easier to adjust for oily plates and half loads. Liquid is handier if your machine has a reservoir for it, as the DWID3 does. For both, check that the pack says it is for dishwashers.

**Does dishwasher detergent expire?**
It gets weaker with age and damp, so follow the date on the pack. If powder has set hard or a tablet crumbles and no longer dissolves, replace it.

**Do I take the wrapper off a dishwasher tablet?**
It depends on the wrapper. A film that dissolves stays on; a plastic or foil wrapper comes off. The pack will say which one you have.

**Do all-in-one tablets replace rinse aid and salt?**
Not completely. VATTI''s manuals say to use rinse aid with all-in-one products for good drying, and to add salt as well if you see scale in the machine or on the dishes.

**Is detergent left on dishes harmful?**
Dishes should come out with none on them. If you see powder or feel a film, rinse them before use, use less next time and check the spray arms. Both VATTI models have an Extra Rinse option that adds a cold rinse.

**Why does the detergent lid not open during the wash?**
Usually a tall plate, tray or pan handle is in the way, or old powder has set around the lid. Move the item, wipe the compartment clean and dry, and try again. If it still stays shut, [ask us](https://wa.me/60123366082).

**Can I put a tablet in the bottom of the dishwasher?**
Use the dispenser. A tablet in the tub starts dissolving in the first rinse, so much of it drains away before the main wash.

**Can I use the DWID3''s liquid reservoir and a tablet together?**
No. With AI Dispense on, VATTI says not to add powder, tablets or any other detergent. Turn it off first if you want to use a tablet for one wash.

## Final thoughts

Start with powder, measure it for the programme and change the amount by what you see on the plates. Keep the rinse aid and salt topped up, save tablets for full loads and greasy pots on a long programme, and leave the washing-up liquid by the sink. If you are still choosing a machine, compare the [VATTI dishwashers](/dishwasher-in-malaysia/): the DWBB7 has an Oil Intensive programme, and the DWID3 doses its own liquid detergent.

[Compare VATTI dishwashers](/dishwasher-in-malaysia/)

## References

- VATTI DWBB7, [quick start guide](https://cdn.vattimalaysia.com/2024/10/DWBB7-Dishwasher-instruction-manual.pdf), pages 4 to 8 and 12, and [instruction manual](https://cdn.vattimalaysia.com/2024/10/DWBB7-Installation-Guidelines-1.pdf), pages 3, 4, 13 to 15 and 21 to 26.
- VATTI DWID3, [quick start guide](https://cdn.vattimalaysia.com/2026/09/dwid3-user-manual.pdf), pages 4 to 7 and 11 to 13, and [instruction manual](https://cdn.vattimalaysia.com/2026/09/dwid3-installation-manual.pdf), pages 3, 4, 13 to 15 and 21 to 26.
- American Cleaning Institute, [Understanding Dishwashers](https://www.cleaninginstitute.org/cleaning-tips/dishes/understanding-dishwashers): low foam, substitutes, stain ingredients, damp powder and storage.
- American Cleaning Institute, [The Role of Enzymes in Detergent Products](https://www.cleaninginstitute.org/sites/default/files/documents/Enzymes-factsheet.pdf): amylase, protease and lipase.
- Consumer Reports, [Dishwasher Detergent Buying Guide](https://www.consumerreports.org/appliances/dishwasher-detergents/buying-guide/): tablets, gels and powders, past powder tests, and why detergent belongs in the dispenser.
', 2415, 11, 'Vatti Malaysia', 9158, '2027-01-01T12:44:00+08:00', '2027-01-01T12:44:00+08:00', 0, 1, 'en-MY', 'dishwasher-detergent',
'A VATTI DWID3 dishwasher with its door open, both racks loaded with pots and plates and the detergent dispenser visible on the door.');
INSERT INTO article_category (article_id, category_id, is_primary) VALUES (171, (SELECT id FROM blog_category WHERE slug = 'buying-guide'), 1);
INSERT INTO article_image (article_id, image_id, position) VALUES (171, 9159, 1);

-- The three body pictures, on R2 since 2027-01-01.

INSERT INTO image (id, url, legacy_url, alt, width, height) VALUES
  (9160, 'https://cdn.vattimalaysia.com/2027/01/dishwasher-tablet-powder-liquid.webp', NULL,
   'A dishwasher tablet, a small heap of powder and a cup of liquid detergent side by side on a kitchen counter.', 1344, 752),
  (9161, 'https://cdn.vattimalaysia.com/2027/01/weighing-dishwasher-powder.webp', NULL,
   'Dishwasher powder in a small bowl on a kitchen scale.', 1344, 752),
  (9162, 'https://cdn.vattimalaysia.com/2027/01/cloudy-and-clear-glass.webp', NULL,
   'Two drinking glasses side by side: one cloudy with a white film, one clear.', 1344, 752);
UPDATE article SET body_md = replace(replace(replace(body_md,
  '## Tablet, powder or liquid: which dishwasher detergent is best?' || char(10) || char(10),
  '## Tablet, powder or liquid: which dishwasher detergent is best?' || char(10) || char(10) || '![A dishwasher tablet, a small heap of powder and a cup of liquid detergent side by side on a kitchen counter.](https://cdn.vattimalaysia.com/2027/01/dishwasher-tablet-powder-liquid.webp)' || char(10) || char(10)),
  '## How much dishwasher detergent to use' || char(10) || char(10),
  '## How much dishwasher detergent to use' || char(10) || char(10) || '![Dishwasher powder in a small bowl on a kitchen scale.](https://cdn.vattimalaysia.com/2027/01/weighing-dishwasher-powder.webp)' || char(10) || char(10)),
  '## Dishwasher detergent problems and how to fix them' || char(10) || char(10),
  '## Dishwasher detergent problems and how to fix them' || char(10) || char(10) || '![Two drinking glasses side by side: one cloudy with a white film, one clear.](https://cdn.vattimalaysia.com/2027/01/cloudy-and-clear-glass.webp)' || char(10) || char(10))
  WHERE id = 171 AND lang = 'en-MY';
INSERT INTO article_image (article_id, image_id, position) VALUES (171, 9160, 2), (171, 9161, 3), (171, 9162, 4);
