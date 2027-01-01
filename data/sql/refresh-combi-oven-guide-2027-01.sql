-- Corrected 2027-01-01: the combi oven guide allowed mild detergent on the door
-- seal. The VA05 manual (p.24) and the VA06 manual (p.26) say a sponge and warm
-- water, then a dry cloth, and no cleaning agents, because they can corrode it.
-- articles.sql is generated, so the line is corrected here, after it.
-- modified_at is unchanged: a corrected sentence is not a refresh.
UPDATE article SET body_md = replace(body_md,
  'Inspect and clean the door gaskets for any signs of wear, damage, or buildup. Use a damp cloth and mild detergent if needed.',
  'Inspect and clean the door gaskets for any signs of wear, damage, or buildup. After each use, wipe them with a sponge and warm water only, then a dry cloth. The VATTI VA05 and VA06 manuals rule out cleaning agents here, because some can corrode the seal.')
WHERE path = 'buying-guide/what-is-a-combi-oven' AND lang = 'en-MY';
