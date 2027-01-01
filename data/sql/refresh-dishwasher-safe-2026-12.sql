-- Content schedule improvement 20 (2026-12-08): rework "What is not dishwasher
-- safe" for the symbol queries it already shows for, and route it to the two
-- VATTI dishwashers.
--
-- Search Console (sc-domain, 8 Sep to 7 Dec 2026), the baseline to re-check
-- from mid January: every "dishwasher safe" query on the site lands here,
-- 3,159 impressions at 7.4 for 3 clicks (0.09% CTR). dishwasher safe symbol
-- 473 at 4.0 (2 clicks), dishwasher safe symbols 258 at 3.3 (0), dishwasher
-- safe 181 at 16.7, dishwasher safe icon 58 at 7.5, dishwasher safe no means
-- 41 at 5.5, dishwasher proof symbol 36 at 22.8, dishwasher not safe symbol 29
-- at 3.2, dishwasher safe symbols on plastic 19 at 17.4. The page ranks on
-- page one for the symbol and the title never says it: it led on "What is not
-- dishwasher safe" (10 a month). Ubersuggest MY en, 2026-12-08: dishwasher
-- safe symbol 90 (SD 13), dishwasher safe icon 90, dishwasher safe logo 30.
--
-- Page one (Ubersuggest MY and web search, 2026-12-08): image-led. Appliance
-- makers' symbol guides and consumer magazines, each with an icon chart: the
-- square with plates or glasses, top rack only, the crossed-out symbol, a
-- temperature figure, and the warning that the glass-and-fork mark means food
-- safe, not dishwasher safe. Every one says there is no single official
-- symbol. None ties a temperature mark to a machine's own programmes, which
-- is what this page adds from the VATTI spec sheets.
--
-- Changes: title, H1 and meta lead on the symbol; the answer first; a drawn
-- chart of eight marks (image 9149, 2026/12/dishwasher-safe-symbols-chart.webp,
-- SVG rendered to WebP so each icon matches its row, already on R2) and a
-- table beside it for answer engines; plastic marks; a temperature-mark
-- table against VATTI programmes; the not-safe list kept (the URL and every
-- inbound link promise it) with Malaysian kitchen items added; seven FAQs from
-- the page's own queries. Removed: two named brands (a glassware brand and a
-- coffee machine brand), a "how do you know" list that gave the safe symbol as
-- a sign of not safe, and a stock photo of another maker's dishwasher.
--
-- Every VATTI figure is product_spec, product_feature or product_faq: the
-- DWID3's app programmes (Glass Care 60°C, Intensive 70°C, Toy Care 50°C), its
-- 105°C drying and its toy and baby bottle answers; the DWBB7's 75°C wash,
-- 110°C drying and eight auto menus, whose temperatures VATTI does not
-- publish; the V919's oil screen. No price, running cost or installation copy.
-- English only: the article has no translations.
--
-- Corrected 2027-01-01, on the owner's decision to use the panel names in the
-- DWID3 manual: AI, Intensive, Standard, Fruit, Eco and Disinfection on the panel
-- (quick start guide p.2 and p.4), Glass Care, Toy Care and Self Clean in the app.
-- The manual prints no temperature for the panel programmes, so the 70°C row for
-- Intensive is out. It lists no bottle programme, and both manuals warn that
-- narrow openings may not wash clean (full p.16). modified_at is unchanged:
-- corrected sentences are not a refresh.
-- Same day, approved by the owner: it told readers to "check the manual for how to
-- end the cycle before drying". The drying in the wash cycle cannot be turned off
-- on either model (DWID3 quick p.3, DWBB7 quick start guide p.7).
-- It also sent readers to the DWBB7 manual for its auto menus' temperatures, which
-- the manual does not print (quick start guide p.5).

INSERT INTO image (id, url, legacy_url, alt, width, height) VALUES
  (9149, 'https://cdn.vattimalaysia.com/2026/12/dishwasher-safe-symbols-chart.webp', NULL,
   'Dishwasher safe symbols chart: plates under water drops in a square is dishwasher safe; plates above a rack line is top rack only; the same square crossed out in red is not dishwasher safe; a hand in a basin is hand wash only; plates under 60°C is the maximum wash temperature; a microwave with wavy lines is microwave safe; a wine glass and fork is food safe; a triangle of arrows around 5 is a recycling code.', 1600, 790);

UPDATE article SET
  title = 'Dishwasher Safe Symbols and What They Mean',
  h1 = 'Dishwasher Safe Symbols, and What Is Not Dishwasher Safe',
  meta_description = 'The dishwasher safe symbol is plates or glasses in a square, often with water drops. What crossed-out, top rack and °C marks mean, and what to wash by hand.',
  featured_image_id = 9149,
  word_count = 1450,
  reading_minutes = 7,
  modified_at = '2026-12-08T12:00:00+08:00',
  body_md = 'The dishwasher safe symbol is usually a square with plates or glasses inside it, often with water drops falling on them. There is no single official version. A line through the symbol means wash by hand, "top rack" means the upper basket only, and a number in °C is the hottest wash the item takes.

### Quick answer

- **Dishwasher safe:** a square, or a dishwasher outline, with plates or glasses inside, often with water drops.

- **Not dishwasher safe:** the same symbol crossed out, or a hand in a basin of water, which means hand wash only.

- **Top rack only:** the item goes in the upper basket, away from the strongest spray and the heat at the bottom of the tub.

- **A figure in °C:** the hottest wash the item can take. Choose a programme at or below it.

- **Not dishwasher marks:** the wine glass and fork means food safe, wavy lines mean microwave safe, and a numbered triangle is the type of plastic.

- **Usually not dishwasher safe:** cast iron, wood, crystal, sharp knives, aluminium, insulated flasks and unmarked non-stick.

- **No mark at all:** wash it by hand until the maker says otherwise.

[Ask us which VATTI dishwasher suits your kitchen](https://wa.me/60123366082)

## Dishwasher safe symbols chart

![Dishwasher safe symbols chart: plates under water drops in a square is dishwasher safe; plates above a rack line is top rack only; the same square crossed out in red is not dishwasher safe; a hand in a basin is hand wash only; plates under 60°C is the maximum wash temperature; a microwave with wavy lines is microwave safe; a wine glass and fork is food safe; a triangle of arrows around 5 is a recycling code.](https://cdn.vattimalaysia.com/2026/12/dishwasher-safe-symbols-chart.webp)

The eight marks you are most likely to find on the base of a plate, a container or its box:

| Symbol | What it looks like | What it means |
| --- | --- | --- |
| Dishwasher safe | Plates or glasses in a square or dishwasher outline, often with water drops | Safe in the dishwasher, either rack |
| Top rack only | The dishwasher safe symbol with a rack line, or the words "top rack" | Upper basket only |
| Not dishwasher safe | The dishwasher safe symbol crossed out | Wash by hand |
| Hand wash only | A hand in a basin of water | Wash by hand |
| Maximum temperature | The dishwasher safe symbol with a figure such as 60°C | The hottest wash it can take |
| Microwave safe | A microwave or box with wavy lines | Safe to heat in a microwave; says nothing about washing |
| Food safe | A wine glass and a fork | Safe in contact with food; says nothing about washing |
| Recycling code | A triangle of arrows around a number from 1 to 7 | The type of plastic; says nothing about washing |

## What the dishwasher safe symbol looks like on plastic

Plastic carries the same symbols as glass and china, but more often with a condition attached:

- **A temperature figure:** common on containers and lids. It is the hottest wash the plastic takes before it warps.
- **Top rack only:** a common mark on plastic. The upper basket gets a gentler spray and sits furthest from the heat.
- **The recycling triangle is not a washing mark.** The number inside it names the plastic, not how to wash it. A container with only a recycling code and no dishwasher symbol should be washed by hand.

Thin takeaway containers rarely carry a dishwasher mark at all. Wash them, and any plastic without a mark, by hand.

## Matching a °C mark to a VATTI dishwasher programme

A temperature mark is only useful if you know how hot each programme runs. VATTI publishes these figures for its two dishwashers:

| The item''s mark | VATTI programme that washes within it |
| --- | --- |
| 50°C | Toy Care on the [DWID3](/vatti-dishwasher-dwid3-ag-grey/), 50°C, for plastic and silicone toys |
| 60°C to 70°C | Glass Care on the DWID3, 60°C |
| 75°C or above | Any programme: both the DWID3 and the [DWBB7](/vatti-dishwasher-dwbb7/) wash at up to 75°C |

Two things to know before you load a low-rated item:

- **Drying runs hotter than washing.** The DWID3 dries with hot air at 105°C and the DWBB7 at 110°C. On both, the drying in the wash cycle cannot be turned off, so check with the item''s maker that it takes that heat as well. If it does not, or you cannot find out, wash it by hand.
- **The DWBB7''s auto menus** include glass care, feeding bottle and toy among its eight. The manual gives no temperatures for these menus, so do not rely on them for anything heat-sensitive.

The DWID3''s Glass Care and Toy Care programmes run from the VATTI app. The six on its panel are AI, Intensive, Standard, Fruit, Eco and Disinfection. The manual gives no temperature for these, so keep anything marked below 75°C out of them.

[![VATTI DWID3 dishwasher](https://cdn.vattimalaysia.com/2026/08/vatti-dishwasher-dwid3-ag-grey-front.webp)](/vatti-dishwasher-dwid3-ag-grey/)
[![VATTI DWBB7 dishwasher](https://cdn.vattimalaysia.com/2024/08/Vatti-DWBB7-Dishwasher-photo-2.webp)](/vatti-dishwasher-dwbb7/)

## What is not dishwasher safe?

Some things should stay out of the dishwasher whatever the symbol on a similar item says. These are the usual ones, including the ones found in most Malaysian kitchens:

| Item | Why it stays out |
| --- | --- |
| Cast iron woks and pans | The wash strips the seasoning and the pan rusts |
| Wooden chopsticks, spoons and chopping boards | Long soaking in hot water makes wood swell, crack and split |
| Non-stick pans and pots, unless marked dishwasher safe | Repeated washing wears the coating |
| Crystal and hand-painted glass or china | Heat and detergent cloud crystal and fade paint |
| Sharp kitchen knives | The wash dulls the edge, and loose blades knock against other items |
| Aluminium pans and trays | Dishwasher detergent turns aluminium dull and dark |
| Vacuum flasks, insulated mugs and food jars | Water can get between the walls and spoil the insulation |
| Copper and brass | Detergent tarnishes and discolours the metal |
| Unglazed clay pots | Bare clay soaks up water and detergent |
| Toys that are wooden, plush, paper or run on batteries | VATTI keeps these out of the DWID3''s Toy Care programme |

For the other side of the list, see [what you can wash in a dishwasher](/tips-tricks/what-can-you-wash-in-dishwasher/).

## How do you know if something is not dishwasher safe?

Check in this order:

1. **The base of the item.** Look for one of the symbols in the chart above.
2. **The box or the label.** "Hand wash only" or "not dishwasher safe" in words means the same as the crossed-out symbol.
3. **The maker''s care instructions.** Many brands state it on their product page or in the leaflet.
4. **The material.** Wood, cast iron, unglazed clay, copper, brass and crystal stay out, marked or not.
5. **Nothing to go on.** Wash it by hand.

## Why some items say top rack only

"Top rack only" means the upper basket. The lower basket takes the strongest spray and sits nearer the heat at the bottom of the tub, which is what warps thin plastic and chips delicate glass. The upper basket is gentler on both.

On a VATTI dishwasher the racks adjust as well. The DWID3''s middle rack lifts to take tall or odd-shaped items, and its lower rack drops on one pull to take a pot up to 30 cm tall. The DWBB7 and the DWID3 both run a half load on the top or bottom basket alone.

## Dishwasher safe symbol FAQs

**What does the dishwasher safe symbol look like?**
Usually a square, or a dishwasher outline, with plates or glasses inside and water drops falling on them. There is no single official design, so the drawing varies by maker, but plates or glasses in a box is the common thread.

**What does not dishwasher safe mean?**
That the maker expects the item to be damaged by a dishwasher: warped, dulled, faded, rusted or cracked. Wash it by hand. The crossed-out dishwasher symbol and a hand in a basin both mean this.

**What is the dishwasher safe symbol on plastic?**
The same plates-or-glasses symbol, often with "top rack" or a temperature figure beside it. The triangle of arrows with a number is a recycling code, not a washing mark.

**Is the glass and fork symbol dishwasher safe?**
No. The wine glass and fork means the material is safe in contact with food. It says nothing about the dishwasher, so look for a separate dishwasher symbol.

**Can baby bottles go in the dishwasher?**
If the bottle is marked dishwasher safe, yes. The VATTI DWBB7 has a feeding bottle programme on its auto menu. The DWID3 has none: its Disinfection programme is a high-temperature rinse for tableware that is already clean or washed by hand. Follow the temperature on the bottle itself. VATTI''s manuals also warn that the spray may not reach inside a bottle with a narrow opening, so it may not come out clean.

**Can a kitchen hood filter go in the dishwasher?**
Often, but check the hood''s manual. Stainless steel baffle filters usually can; aluminium mesh can turn dull. On the VATTI [V919](/vatti-magic-series-cooker-hood-v919/) the oil screen splits into two sections small enough for the dishwasher. Our guide to [cleaning a kitchen hood filter](/tips-tricks/how-to-clean-kitchen-hood-filter/) covers the rest.

**Is it safe to put glass baking dishes in the dishwasher?**
Toughened glass bakeware is often marked dishwasher safe on the base, and that mark is what to follow. If the dish has no mark, wash it by hand.

## Reading the dishwasher safe symbol, then choosing the wash

Find the mark, and if it carries a temperature, choose a programme at or below it and check that the item takes the drying heat too. The drying in the wash cycle cannot be turned off on either VATTI model, so wash anything that cannot take that heat by hand. If there is no mark, wash by hand. To see which VATTI dishwasher suits your kitchen and the way you cook, compare the [VATTI dishwashers](/dishwasher-in-malaysia/), or send us what you need to wash and we will point you at one.

[Ask us which dishwasher suits your kitchen](https://wa.me/60123366082)

[Explore VATTI Dishwasher](/dishwasher-in-malaysia/)'
WHERE path = 'tips-tricks/what-is-not-dishwasher-safe' AND lang = 'en-MY';

INSERT INTO article_image (article_id, image_id, position) VALUES (66, 9149, 3);
