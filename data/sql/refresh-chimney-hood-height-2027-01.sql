-- Safety correction, 1 January 2027: how-to-install-chimney-hood told readers to
-- mount a hood 65 to 75 cm above a gas hob, "slightly lower for induction", and
-- never above 75 cm. All 13 VATTI hood manuals (p.2) give 65 cm as the minimum for
-- any hob, and a larger figure in the hob's own instructions wins.
--
-- The client asked on 2026-11-18 to keep this article as it is. Its three
-- height lines change on the owner's decision of 1 January 2027 to correct every
-- hood height on the site. articles.sql is generated, so the change is made here.
--
-- Later the same day the owner also approved correcting the vent hole. The guide
-- said 150 mm for the hole and the pipe in four places. Every VATTI hood manual
-- (p.11) asks for a hole at least 190 mm across, or 200 mm on the V931, V993 and
-- V999, and the hose is 180 mm inside and 185 mm outside. Nothing else changed.
-- modified_at is unchanged: corrected sentences are not a refresh.
UPDATE article SET body_md = replace(replace(replace(replace(replace(replace(replace(body_md,
  'mark the mounting height **65 to 75cm above your hob** ,',
  'mark the mounting height **at least 65cm above your hob** ,'),
  '- **Mounting height.** Most chimney hoods are mounted **65 to 75cm above the cooktop for gas hobs** , and slightly lower for induction. Check the manual for your specific model.',
  '- **Mounting height.** Leave **at least 65cm** between the surface the pans stand on and the lowest part of the hood, on gas, ceramic and induction alike. Every VATTI hood manual gives that minimum and says to follow the hob''s own height requirement if it is larger. Confirm the height with your dealer before you drill.'),
  '- **Mounting the hood too high.** If the distance from the cooktop is more than 75cm, suction efficiency drops sharply and smoke escapes the perimeter.',
  '- **Mounting the hood at the wrong height.** Lower than the manual''s minimum is unsafe. Much higher than it needs to be, and smoke escapes before the hood can catch it.'),
  'cut a **150mm exterior vent hole** ,',
  'cut an **exterior vent hole at least 190mm across (200mm for some models)** ,'),
  '- Aluminium or PVC ducting pipe, typically **150mm in diameter**',
  '- Aluminium or PVC ducting pipe **in the size your hood''s manual gives** (180mm inside, 185mm outside for VATTI hoods)'),
  'Aim for a **clean 150mm opening** that matches your duct diameter.',
  'Aim for a **clean opening at least 190mm across** , or 200mm for the VATTI V931, V993 and V999.'),
  'Always use the duct diameter recommended in your hood’s manual, usually **150mm** .',
  'Always use the duct diameter recommended in your hood’s manual.')
WHERE path = 'tips-tricks/how-to-install-chimney-hood' AND lang = 'en-MY';

-- what-is-a-chimney-hood gave the same 150 mm pipe.
UPDATE article SET body_md = replace(body_md,
  '- **The ducting.** A pipe (usually **150mm in diameter** ) carries',
  '- **The ducting.** A pipe (**180mm inside, 185mm outside** on VATTI hoods) carries')
WHERE path = 'tips-tricks/what-is-a-chimney-hood' AND lang = 'en-MY';
