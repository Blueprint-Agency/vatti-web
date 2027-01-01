-- Safety correction, 1 January 2027: how-to-install-chimney-hood told readers to
-- mount a hood 65 to 75 cm above a gas hob, "slightly lower for induction", and
-- never above 75 cm. All 13 VATTI hood manuals (p.2) give 65 cm as the minimum for
-- any hob, and a larger figure in the hob's own instructions wins.
--
-- The client asked on 2026-11-18 to keep this article as it is. Only these three
-- height lines change, on the owner's decision of 1 January 2027 to correct every
-- hood height on the site. articles.sql is generated, so the change is made here.
-- modified_at is unchanged: corrected sentences are not a refresh.
UPDATE article SET body_md = replace(replace(replace(body_md,
  'mark the mounting height **65 to 75cm above your hob** ,',
  'mark the mounting height **at least 65cm above your hob** ,'),
  '- **Mounting height.** Most chimney hoods are mounted **65 to 75cm above the cooktop for gas hobs** , and slightly lower for induction. Check the manual for your specific model.',
  '- **Mounting height.** Leave **at least 65cm** between the surface the pans stand on and the lowest part of the hood, on gas, ceramic and induction alike. Every VATTI hood manual gives that minimum and says to follow the hob''s own height requirement if it is larger. Confirm the height with your dealer before you drill.'),
  '- **Mounting the hood too high.** If the distance from the cooktop is more than 75cm, suction efficiency drops sharply and smoke escapes the perimeter.',
  '- **Mounting the hood at the wrong height.** Lower than the manual''s minimum is unsafe. Much higher than it needs to be, and smoke escapes before the hood can catch it.')
WHERE path = 'tips-tricks/how-to-install-chimney-hood' AND lang = 'en-MY';
