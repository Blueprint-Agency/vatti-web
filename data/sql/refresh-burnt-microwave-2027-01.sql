-- How to clean a burnt microwave (id 31): methods 2 and 3, corrected to VATTI's own
-- manual (owner's decision, 2027-01-01). The page told readers to scrub with
-- baking soda for its "natural abrasiveness" and to use a commercial cleaner. The
-- M626 manual allows only mild, non-abrasive soap or detergent on a sponge or soft
-- cloth (p.9), does not recommend harsh detergent or abrasives, and says to switch
-- off and unplug first (p.14). Method 1, the steam bowl, is unchanged.
--
-- articles.sql is generated, so the change is an UPDATE here. It swaps everything
-- from the Method 2 heading up to the closing sentence of the section.

UPDATE article SET
  body_md = substr(body_md, 1, instr(body_md, '### Method 2: Baking Soda Paste Scrub') - 1) ||
'### Method 2: Mild Soap and a Soft Sponge

Burnt-on spots that are left after steaming usually come off with mild soap and gentle wiping.

- **Safety Precautions:** Let the microwave cool, switch it off and unplug it before you clean it.

- **Ingredients:** Mild dish soap, water.

- **Steps:**
- Put a few drops of mild dish soap on a damp, soft sponge or cloth.

- Wipe the burnt spot gently, without scouring, and repeat if you need to.

- Wipe again with a clean damp cloth and dry thoroughly before using the microwave.

### What Not to Use

Skip baking soda scrubs, scouring pads and harsh cleaners. The manual for the [VATTI M626 built-in microwave](/built-in-microwave-m626/) allows only mild, non-abrasive soap or detergent on a sponge or soft cloth, and advises against harsh detergent and abrasives. For another microwave, check its manual before you use a commercial cleaner.

' || substr(body_md, instr(body_md, 'With these methods, you can effectively clean')),
  modified_at = '2027-01-01T12:30:00+08:00'
WHERE path = 'tips-tricks/how-to-clean-a-burnt-microwave-oven' AND lang = 'en-MY';
