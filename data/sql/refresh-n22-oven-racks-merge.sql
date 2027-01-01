-- N22: the oven racks article retired into the oven cleaning guide
-- (piece-n22-how-to-clean-an-oven.sql), published 2027-01-01, owner's decision.
--
-- It is its own file because redirects.sql empties the redirect table and loads
-- after every piece-*.sql, so a row or update placed in the piece file is lost.
-- `refresh-` sorts after `redirects`.
--
-- Search Console for the racks article, 1 Sep 2025 to 31 Dec 2026: 0 clicks, 1
-- impression. There is no Malay or Chinese edition of it.
--
-- 1. Unpublish it. 2. 301 its URL. 3. Point the older root-level URL straight at
-- the new page, so it is one hop and not two. 4. Move the one article link, in
-- the electric stove safety guide.

UPDATE article SET is_published = 0 WHERE path = 'tips-tricks/how-to-clean-oven-racks-tips-and-tricks' AND lang = 'en-MY';
INSERT INTO redirect (from_path, to_path, code) VALUES ('/tips-tricks/how-to-clean-oven-racks-tips-and-tricks/', '/tips-tricks/how-to-clean-an-oven/', 301);
UPDATE redirect SET to_path = '/tips-tricks/how-to-clean-an-oven/' WHERE from_path = '/how-to-clean-oven-racks-tips-and-tricks/';
UPDATE article SET body_md = replace(body_md, '[How to Clean Oven Racks: Tips and Tricks](/tips-tricks/how-to-clean-oven-racks-tips-and-tricks/)', '[how to clean an oven](/tips-tricks/how-to-clean-an-oven/)')
  WHERE path = 'tips-tricks/electric-stove-safety-tips' AND lang = 'en-MY';
UPDATE article_link SET href = 'https://vattimalaysia.com/tips-tricks/how-to-clean-an-oven/', target_slug = 'tips-tricks/how-to-clean-an-oven', anchor = 'how to clean an oven'
  WHERE target_slug = 'tips-tricks/how-to-clean-oven-racks-tips-and-tricks';
