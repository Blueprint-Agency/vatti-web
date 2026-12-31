-- Corrections to buying-guide/induction-cooker-problems (2027-01-01). They live
-- here because articles.sql is generated and must not be hand-edited.
--
-- What was wrong:
--   * It linked the ER3601T twice as an induction hob. The ER3601T is ceramic on
--     all three zones. VATTI's hob with an induction zone is the VH-IC9-LA (left
--     zone induction, right zone ceramic: product_spec 458 to 460).
--   * It introduced a checklist for gas igniters as induction advice, under a
--     picture of a glass electric hob. An induction cooker has no igniter,
--     burner or gas supply. The checklist is now labelled gas only and the
--     picture sits above it.
--   * An FAQ blamed a worn heating element. An induction hob has a coil that
--     heats the pan, not a heating element; the pan is the first thing to check.
--   * The meta description promised overheating and beeping, which the page does
--     not cover.
--
-- Every UPDATE matches the original text exactly, so a changed import would leave
-- it undone; check the built page if articles.sql is ever regenerated.
-- modified_at is unchanged: corrected sentences are not a refresh. English only;
-- this article has no Malay or Chinese edition.

UPDATE article SET
  meta_description = 'Common induction cooker problems answered: pans that will not heat, slow heating and how to reset it. Plus a checklist for gas hobs that will not light.',
  body_md = replace(replace(replace(replace(replace(body_md,
    '[Induction cookers](/ceramic-cooker-hob-er3601t/)',
    '[Induction cookers](/vatti-cooker-hob-vh-ic9-la/)'),
    'Here’s a breakdown of the most common induction cooker issues and how to fix them.' || char(10) || char(10),
    'The FAQs below answer the common induction cooker questions. The igniter checklist before them is for gas hobs only.' || char(10) || char(10) ||
    '![induction cooker problems](https://cdn.vattimalaysia.com/2025/02/induction-cooker-problems.webp)' || char(10) || char(10)),
    'Problems and Solutions' || char(10) || char(10) || '![induction cooker problems](https://cdn.vattimalaysia.com/2025/02/induction-cooker-problems.webp)',
    'Problems and Solutions' || char(10) || char(10) || 'These eight checks are for gas hobs only. An induction cooker has no igniter, burner or gas supply.'),
    'If your induction cooker takes forever to heat up or doesn’t get hot enough even on high settings, the heating element might be wearing out. In that case, it’s best to get a professional opinion.',
    'An induction cooker doesn’t have one: a coil under the glass heats the pan itself. If yours takes forever to heat up, check the pan first. A magnet should grip its base firmly, and the base should be flat and match the size of the zone. If a suitable pan still doesn’t get hot enough on high settings, it’s best to get a professional opinion.'),
    '[VATTI Induction Hob](/ceramic-cooker-hob-er3601t/)',
    '[VATTI hob with an induction zone](/vatti-cooker-hob-vh-ic9-la/)')
WHERE path = 'buying-guide/induction-cooker-problems' AND lang = 'en-MY';

UPDATE article_link SET href = 'https://vattimalaysia.com/vatti-cooker-hob-vh-ic9-la/', target_slug = 'vatti-cooker-hob-vh-ic9-la'
WHERE article_id = 57 AND target_slug = 'ceramic-cooker-hob-er3601t';
