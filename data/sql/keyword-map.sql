-- The keyword map: which term each translated page targets, and why.
-- See the table comment in schema.sql and CLAUDE.md § Languages.
--
-- Volumes: Ubersuggest, Malaysia (locId 2458), language ms or zh, pulled
-- 2026-10-03. Competitor terms: Firecrawl searches from Kuala Lumpur the same
-- day, reading what ranking Malaysian sellers, dealers and brands write.
--
-- Two findings shape every row:
-- * Malay searchers often type the English loanword. `cooker hood` measures
--   2,900/month in the Malay data against 720 for `hood dapur`, and
--   `dishwasher` 5,400 against 140 for `mesin basuh pinggan`. The Malay page
--   leads with the Malay term (it is the Malay edition, and the Malay term's
--   SERP is the thin one) and carries the loanword in its title.
-- * Ubersuggest measures almost nothing in Chinese for Malaysia: 抽油烟机 390
--   and 净水器 320 are the only figures; 油烟机, 燃气灶, 煤气炉, 炉头, 洗碗机,
--   蒸烤箱, 蒸烤一体机, 嵌入式烤箱 and 厨房电器 all return nothing. So most
--   Chinese rows are competitor-based, which is what the brief says to do.
INSERT INTO keyword_map (page, lang, keyword, secondary, volume, basis, source, pulled_on, note) VALUES
  ('home', 'ms-MY', 'peralatan dapur', 'peralatan dapur terbina dalam', 880, 'volume',
   'Ubersuggest MY ms', '2026-10-03',
   '"kedai peralatan dapur near me" also 880: the dealer directory is the answer to that one.'),
  ('home', 'zh-MY', '厨房电器', '华帝', NULL, 'competitor',
   'Firecrawl KL', '2026-10-03',
   'No Chinese volume measured. Malaysian Chinese sellers (ltlglobal.com.my/cn, chenghuatgroup.com.my/cn) file the range under 厨房电器 / 厨房炊具.'),

  ('category:kitchen-hood-in-malaysia', 'ms-MY', 'hood dapur', 'cooker hood', 720, 'volume',
   'Ubersuggest MY ms', '2026-10-03',
   'cooker hood 2,900/mo and penyedut asap dapur 170/mo in the same data. Title carries both hood dapur and cooker hood. The Malay pillar article targets "jenis hood dapur" instead, so the two do not compete.'),
  ('category:kitchen-hood-in-malaysia', 'zh-MY', '抽油烟机', '油烟机', 390, 'volume',
   'Ubersuggest MY zh', '2026-10-03',
   '油烟机 returns no figure. Page one for 抽油烟机 马来西亚 is Lazada, Shopee, a SENZ video and Chinese supplier directories; no brand page.'),

  ('category:cooker-hob-in-malaysia', 'ms-MY', 'dapur gas', 'dapur gas tanam', 5400, 'volume',
   'Ubersuggest MY ms', '2026-10-03',
   'dapur gas covers portable stoves too (dapur gas portable 880). The built-in term, dapur gas tanam, measures 140 and hob dapur 110; the page leads with dapur gas and says built-in.'),
  ('category:cooker-hob-in-malaysia', 'zh-MY', '煤气炉', '燃气灶', NULL, 'competitor',
   'Firecrawl KL', '2026-10-03',
   'Malaysian sources write 煤气炉 / 煤气灶 / 燃气灶 with 嵌入式 (Fujioh MY on Facebook, ltlglobal.com.my, liveinmalaysia88). 炉头 appears mainly on Taobao. Not 炉头.'),

  -- Re-chosen 2026-12-02. Search Console (4 Oct to 30 Nov): ketuhar kombi never
  -- produced an impression; the page showed only for `ketuhar` (418, position
  -- 9.4, 0 clicks), mostly restaurant intent, which Google moved to the Malay
  -- steam-oven guide on 6 Nov. Ubersuggest MY ms (2 Dec) measures the loanwords:
  -- combi oven 1,600, oven steam 880, built in oven 720. Page one for
  -- `ketuhar terbina dalam` (Firecrawl, 2 Dec) is this page at 1, then sellers
  -- titling "Ketuhar Terbina Dalam 💬 Built in Oven" and "Ketuhar Stim Serba Guna
  -- (Combi Oven)". So the page leads with the Malay built-in term, as the
  -- English edition now does, and carries both loanwords in its title.
  ('category:combi-and-steam-oven-in-malaysia', 'ms-MY', 'ketuhar terbina dalam', 'built in oven; combi oven', NULL, 'competitor',
   'Ubersuggest MY ms; Search Console; Firecrawl MY', '2026-12-02',
   'Was ketuhar kombi (2026-10-03): no impressions in two months. ketuhar terbina dalam still measures nothing on Ubersuggest, but it is what Malay sellers title the category beside "Built in Oven", and the loanwords carry the volume (combi oven 1,600, built in oven 720 in the ms data, which largely mirrors the English). ketuhar alone (1,300) is restaurant names and is not chased.'),
  -- Kept 2026-12-02, secondaries widened. Search Console (4 Oct to 30 Nov):
  -- 蒸烤箱 3.0 (109 impressions), 蒸烤一体机 3.0, 蒸烤炸一体机 4.3 (51),
  -- 嵌入式烤箱 4.7, 烤箱 7.4 (107). Malaysian sellers write 蒸炸烤箱 / 蒸烤炸, so
  -- 空气炸 joins the title; 嵌入式 leads the H1 to match the English head.
  ('category:combi-and-steam-oven-in-malaysia', 'zh-MY', '蒸烤箱', '嵌入式烤箱; 蒸烤一体机; 蒸烤炸一体机', NULL, 'competitor',
   'Firecrawl KL; Search Console', '2026-12-02',
   'ROBAM Malaysia (robamliving.com) and Taobao Malaysia sell 嵌入式蒸烤箱; 蒸烤一体机 is the mainland manufacturer term. The page ranks 3.0 for 蒸烤箱, so the title keeps it first.'),

  -- Re-chosen 2026-12-02. Search Console (1 Oct to 30 Nov): mesin pencuci
  -- pinggan 3,371 impressions at 8.9 for 1 click, against 115 for mesin basuh
  -- pinggan at 7.0. Ubersuggest MY ms: pencuci 720, basuh 140. Page one for the
  -- pencuci term (Ubersuggest MY, 16 Nov) titles the product that way (IKEA,
  -- Wikipedia, Shopee, Lazada); this page was at 14 under "Mesin Basuh Pinggan".
  ('category:dishwasher-in-malaysia', 'ms-MY', 'mesin pencuci pinggan', 'mesin basuh pinggan; dishwasher', 720, 'volume',
   'Ubersuggest MY ms; Search Console', '2026-12-02',
   'Was mesin basuh pinggan (140) on 2026-10-03; it stays in the meta and the body, where the page holds 7.0 for it. dishwasher 5,400/mo in the Malay data is the generic English term, a retailer SERP (see docs/competitor-gap-dishwasher.md). Title carries pencuci and the loanword.'),
  ('category:dishwasher-in-malaysia', 'zh-MY', '洗碗机', NULL, NULL, 'competitor',
   'Firecrawl KL', '2026-10-03',
   'Malaysian Chinese posts (liveinmalaysia88, leesharing.com) and Facebook groups all write 洗碗机.'),

  -- Re-chosen 2026-12-02 with the English head (water purifier malaysia). Search
  -- Console (1 Oct to 30 Nov): penapis air paip 8.1 (44 impressions), penapis
  -- paip 9.2. Page one for penapis air RO bawah sinki (Firecrawl MY, 2 Dec) is
  -- sellers titling "Penapis Air Bawah Sinki / Under Sink Water Filter"; the ms
  -- data measures the loanword (water filter malaysia 2,900, under sink water
  -- filter malaysia 260). dispenser air panas leaves the head: N13 owns it.
  ('category:one-tap-purifier-in-malaysia', 'ms-MY', 'penapis air bawah sinki', 'penapis air; water filter', NULL, 'competitor',
   'Ubersuggest MY ms; Search Console; Firecrawl MY', '2026-12-02',
   'Was penapis air (2026-10-03). penapis air still returns 0 with every brand variant also 0, which reads as a data gap rather than no demand; it stays in the title. bawah sinki names the format the page sells, and the loanword water filter carries the measured volume.'),
  -- Kept 2026-12-02; 厨下式 and RO added, and 冷热 dropped from the title (the
  -- unit has no chilled setting). Search Console: the page shows at 48 for 净水器.
  -- Page one (Firecrawl MY) is this page, then sellers writing RO 净水器 and
  -- 即热饮水机.
  ('category:one-tap-purifier-in-malaysia', 'zh-MY', '净水器', '厨下式净水器; RO 净水器', 320, 'volume',
   'Ubersuggest MY zh; Search Console; Firecrawl MY', '2026-12-02',
   'coway 净水器 140/mo: the category is searched by brand.'),

  ('article:types-of-range-hoods', 'ms-MY', 'jenis hood dapur', 'cara memilih hood dapur', NULL, 'competitor',
   'Ubersuggest MY ms', '2026-10-03',
   'The Malay pillar (/ms/panduan-membeli/hood-dapur/). Leads on types and how to choose so it does not compete with the Malay category page for hood dapur.'),
  ('article:types-of-range-hoods', 'zh-MY', '抽油烟机怎么选', '抽油烟机种类', NULL, 'competitor',
   'Firecrawl KL', '2026-10-03',
   'SENZ Malaysia''s ranking video is titled 买油烟机必知贴士 / 要如何选择适合自己的油烟机: how-to-choose is the Chinese framing.'),

  ('article:which-is-better-ducted-or-ductless-range-hood', 'ms-MY', 'hood dapur tanpa tebuk dinding', 'cooker hood ductless', 110, 'volume',
   'Ubersuggest MY ms', '2026-10-03',
   'cooker hood ductless 210/mo in the Malay data.'),
  ('article:which-is-better-ducted-or-ductless-range-hood', 'zh-MY', '免打孔抽油烟机', '无烟管抽油烟机', NULL, 'competitor',
   'Firecrawl KL', '2026-10-03',
   'The Chinese name for a hood fitted without drilling the wall; ductless is 无烟管 / 内循环.');

-- N3, best kitchen hood guide (content schedule, October). Pulled 2026-10-07.
-- The English edition is new, so it has a row here too: keyword_map was
-- Malay and Chinese only, and an English row is what the schedule's new-piece
-- rule asks for. (lang allows ms-MY and zh-MY; English is recorded in the
-- article header comment instead, see piece-n3-best-kitchen-hood.sql.)
INSERT INTO keyword_map (page, lang, keyword, secondary, volume, basis, source, pulled_on, note) VALUES
  ('article:best-kitchen-hood-malaysia', 'ms-MY', 'cooker hood terbaik', 'hood dapur terbaik', 110, 'volume',
   'Ubersuggest MY ms', '2026-10-07',
   'hood dapur terbaik returned no figure on 2026-10-07 (the schedule''s 90 was an earlier pull). Malay searchers use the loanword here; the title carries both.'),
  ('article:best-kitchen-hood-malaysia', 'zh-MY', '抽油烟机推荐', '油烟机哪个牌子好', NULL, 'competitor',
   'Firecrawl KL', '2026-10-07',
   'Nothing measures. Malaysian brand pages rank with recommendation framing (ROBAM Living MY blog 最佳抽油烟机品牌, SENZ MY 如何选择适合自己的油烟机); mainland results use 推荐 and 哪个牌子好.');

-- N4, kitchen exhaust fan or cooker hood (content schedule, October; replaced
-- Vatti vs Fotile on 2026-10-19). English target recorded in the article
-- header, see piece-n4-kitchen-exhaust-fan.sql.
INSERT INTO keyword_map (page, lang, keyword, secondary, volume, basis, source, pulled_on, note) VALUES
  ('article:kitchen-exhaust-fan-vs-cooker-hood', 'ms-MY', 'exhaust fan dapur', 'hood dapur', 110, 'volume',
   'Ubersuggest MY ms', '2026-10-19',
   'SD 20. The formal kipas ekzos dapur returns nothing: Malay searchers type the English loanword, as with cooker hood. The body says kipas ekzos once.'),
  ('article:kitchen-exhaust-fan-vs-cooker-hood', 'zh-MY', '厨房抽风机', '排风扇', NULL, 'competitor',
   'Firecrawl KL', '2026-10-19',
   'Nothing measures. Malaysian marketplace listings for wall and window fans are titled 抽风机 (Shopee MY); 排风扇 is the mainland term.');

-- N5, best gas hob (content schedule, October). English target recorded in the
-- article header, see piece-n5-best-gas-hob.sql.
INSERT INTO keyword_map (page, lang, keyword, secondary, volume, basis, source, pulled_on, note) VALUES
  ('article:best-gas-hob-malaysia', 'ms-MY', 'dapur gas terbaik', 'jenama dapur gas terbaik', 590, 'volume',
   'Ubersuggest MY ms', '2026-10-19',
   'SD 18; the secondary measures 110, SD 10. The Malay category page holds dapur gas, so this page leads on the choice. dapur gas tanam (140) marks it as built-in.'),
  ('article:best-gas-hob-malaysia', 'zh-MY', '煤气炉推荐', '煤气炉哪个牌子好', NULL, 'competitor',
   'Search Console sc-domain; Firecrawl KL', '2026-10-19',
   'The Chinese category page ranks 4.7 for 煤气炉 (377 impressions, 21 Jul to 19 Oct), so this page takes the 推荐 framing N3 used beside 抽油烟机. 嵌入式煤气炉 in the title marks it as built-in.');

-- N6, wet kitchen and dry kitchen (content schedule, November; replaced Vatti
-- vs Rubine on 2026-10-19). English target recorded in the article header, see
-- piece-n6-wet-dry-kitchen.sql.
INSERT INTO keyword_map (page, lang, keyword, secondary, volume, basis, source, pulled_on, note) VALUES
  ('article:wet-kitchen-vs-dry-kitchen', 'ms-MY', 'dapur basah', 'dapur kering', 390, 'volume',
   'Ubersuggest MY ms', '2026-11-05',
   'SD 20; dapur kering 110, SD 18. Left out: barang dapur basah (590) means wet groceries, and the ubahsuai/contoh dapur basah belakang rumah terms (320 to 390) are renovation intent, which the client ruled out. SERP is cabinet makers, PropertyGuru BM and Pinterest; none says which appliance goes where.'),
  ('article:wet-kitchen-vs-dry-kitchen', 'zh-MY', '干湿厨房', '湿厨房 干厨房', NULL, 'competitor',
   'Firecrawl KL', '2026-11-05',
   'Nothing measures. Malaysian pages rank with 湿厨房 vs 干厨房 (iproperty.com.my/zh, clickbina.com/zh, sivenzo.com/zh) and 干湿厨房 (fattinterior.com/zh, flashcast.com.my/zh); the title carries both.');

-- N9, what a steam oven is (content schedule, November). English target
-- recorded in the article header, see piece-n9-steam-oven.sql.
INSERT INTO keyword_map (page, lang, keyword, secondary, volume, basis, source, pulled_on, note) VALUES
  ('article:what-is-a-steam-oven', 'ms-MY', 'ketuhar stim', 'periuk kukus', NULL, 'competitor',
   'Ubersuggest MY ms; Search Console sc-domain', '2026-11-05',
   'Nothing measures: ketuhar stim and oven stim return no data. The Malay oven category page already carries Ketuhar Stim in its h1, so this page leads with the question Apa itu ketuhar stim. periuk kukus (590, SD 20) is the steamer pot buyers already own; it is a section, not the target, since VATTI does not sell one.'),
  ('article:what-is-a-steam-oven', 'zh-MY', '蒸烤箱有必要买吗', '蒸烤箱能做什么', NULL, 'competitor',
   'Firecrawl KL', '2026-11-05',
   'Nothing measures on Ubersuggest MY zh. The Chinese category page ranks 3 for 蒸烤箱 queries, so this page takes the buyer''s question, as the ranking Chinese guides title it (Zhihu, 蒸烤箱有必要买吗). Malaysian pages say 蒸烤箱 for a combi and 蒸箱 for steam only.');

-- N13, hot water dispenser (content schedule; moved into November on
-- 2026-11-05). English target recorded in the article header, see
-- piece-n13-hot-water-dispenser.sql.
INSERT INTO keyword_map (page, lang, keyword, secondary, volume, basis, source, pulled_on, note) VALUES
  ('article:hot-water-dispenser', 'ms-MY', 'water dispenser air panas', 'water dispenser with ro', 1000, 'volume',
   'Ubersuggest MY ms; Search Console sc-domain', '2026-11-05',
   'Measured as water dispenser hot, 1,000, SD 11; water dispenser with ro 210, SD 8. Malay searchers type the English term; dispenser air panas returns no data. The Search Console query berapa suhu air panas dispenser, on the Malay category page, is what the temperature section answers.'),
  ('article:hot-water-dispenser', 'zh-MY', '热水机', '饮水机', 210, 'volume',
   'Ubersuggest MY zh', '2026-11-05',
   'SD 61; 饮水机 1,000, SD 62. The Chinese category page targets 净水器 and carries 即热饮水机 (20) in its h1, so this page takes 热水机, which nothing of ours targets.');

-- N10, steamed fish (content schedule, November). English target recorded in
-- the article header, see piece-n10-steamed-fish.sql.
INSERT INTO keyword_map (page, lang, keyword, secondary, volume, basis, source, pulled_on, note) VALUES
  ('article:steamed-fish-recipe', 'ms-MY', 'siakap stim limau', 'ikan siakap stim limau', 4400, 'volume',
   'Ubersuggest MY ms; Search Console sc-domain', '2026-12-09',
   'SD 26, 8,100 in February; ikan siakap stim limau 1,600 (SD 25), siakap stim halia 590 (SD 25), resepi ikan stim limau 720 (the target until 2026-12-09, at 8.5 in Search Console). Page one titles the dish Ikan Siakap Stim Limau, so the title and both card names say siakap. The lime style carries the volume, so it is the first card and the featured image. Slug unchanged (resepi-ikan-stim-limau); the section folder is resipi.'),
  ('article:steamed-fish-recipe', 'zh-MY', '清蒸鱼', '蒸鱼时间', 480, 'volume',
   'Ubersuggest MY zh; Search Console sc-domain', '2026-12-09',
   'SD 46; 蒸鱼 1,600 (SD 40), 蒸鱼时间 390 (SD 31), 蒸鱼要多久 140, 港蒸鱼 140, 清蒸鱼酱汁 110. Nothing measured on 2026-11-05; by 2026-12-09 all of these do, and the page shows at about 5 for each. 清蒸鱼 stays the title term; the time and the sauce lead the title after it, since a third of the impressions ask how long or which sauce.');

-- N8, moist chocolate steamed cake (content schedule, November; swapped in
-- 2026-11-05). English target recorded in the article header, see
-- piece-n8-kek-kukus-coklat.sql.
INSERT INTO keyword_map (page, lang, keyword, secondary, volume, basis, source, pulled_on, note) VALUES
  ('article:moist-chocolate-steamed-cake', 'ms-MY', 'kek kukus coklat moist', 'resepi kek kukus', 8100, 'volume',
   'Ubersuggest MY ms', '2026-11-05',
   'SD 25. The schedule planned on resepi kek kukus (320, SD 22); the chocolate moist term is 25 times bigger. Also answered: kek kukus coklat 390, kek kukus milo 210, resepi kek kukus sukatan cawan 110. Slug and title spell it resepi, as searched.'),
  ('article:moist-chocolate-steamed-cake', 'zh-MY', '蒸巧克力蛋糕', '湿润巧克力蛋糕', NULL, 'competitor',
   'Firecrawl KL', '2026-11-05',
   'Nothing measures on Ubersuggest MY zh (蒸蛋糕, 马来糕). Malaysian bakers title it 蒸巧克力蛋糕 and 蒸润湿巧克力蛋糕 (Kathrine Kwa, TSL, Oriental Cuisine).');

-- N15, air fryer salmon (content schedule, December). English target
-- (`salmon air fryer recipes`, 480, SD 7) recorded in the article header, see
-- piece-n15-air-fryer-salmon.sql.
INSERT INTO keyword_map (page, lang, keyword, secondary, volume, basis, source, pulled_on, note) VALUES
  ('article:air-fryer-salmon', 'ms-MY', 'resepi ikan salmon', 'air fryer salmon', 720, 'volume',
   'Ubersuggest MY ms; Firecrawl MY', '2026-12-02',
   'SD 25; resepi salmon 720 (SD 24). The loanword air fryer salmon measures 590 (SD 20) in the Malay data, but its page one is English videos and blogs. Nothing Malay and air-fryer-specific measures (resepi salmon air fryer, salmon air fryer, ikan salmon air fryer, suhu air fryer salmon are autocomplete only), so the honest target is the measured Malay recipe term, with the loanword in the title and slug. Malay salmon recipes rank as salmon grill sos madu and salmon lada hitam, the two cards.'),
  ('article:air-fryer-salmon', 'zh-MY', '空气炸锅三文鱼', '气炸三文鱼', NULL, 'competitor',
   'Firecrawl MY', '2026-12-02',
   'Nothing measures on Ubersuggest MY zh (空气炸锅三文鱼, 气炸锅三文鱼, 气炸三文鱼, 三文鱼, 三文鱼做法, 空气炸锅). Malaysian Chinese recipe pages write 空气炸锅 and 三文鱼 (orientalcuisine.my, sunnyfish.my, nanyangkitchen.co); 气炸 and 鲑鱼 are Taiwan and mainland usage.');

-- N14, Chinese steamed egg (content schedule, December). English target
-- recorded in the article header, see piece-n14-steamed-egg.sql.
INSERT INTO keyword_map (page, lang, keyword, secondary, volume, basis, source, pulled_on, note) VALUES
  ('article:chinese-steamed-egg-recipe', 'ms-MY', 'telur kukus', 'resepi telur kukus', 390, 'volume',
   'Ubersuggest MY ms; Firecrawl KL', '2026-12-02',
   'SD 24; resepi telur kukus 170, SD 14. The loanword steam egg measures 2,900 in the Malay data, so the title carries it. telur stim and telur kukus cina 50 each; telur kukus chinese style 20, but page one titles the dish that way (Rasa, Ajinomoto, TikTok), so the title says it too. Slug spells resepi, as searched.'),
  ('article:chinese-steamed-egg-recipe', 'zh-MY', '蒸蛋', '蒸水蛋', 1300, 'volume',
   'Ubersuggest MY zh; Firecrawl KL', '2026-12-02',
   'SD 42; 蒸水蛋 720 (SD 47), 蒸蛋做法 260, 鸡蛋羹 260, 水蒸蛋 320. The first Chinese recipe term on the schedule that measures. Title leads with 蒸蛋做法, h1 with 蒸水蛋, the name Malaysian Chinese cooks use (SanTaste, Daigasikfaan).');

-- N16, microwave vs oven (content schedule, December). English target
-- (`microwave vs oven`, 720, SD 25) recorded in the article header, see
-- piece-n16-microwave-vs-oven.sql.
INSERT INTO keyword_map (page, lang, keyword, secondary, volume, basis, source, pulled_on, note) VALUES
  ('article:microwave-vs-oven', 'ms-MY', 'perbezaan microwave dan oven', 'beza oven dan microwave', 260, 'volume',
   'Ubersuggest MY ms', '2026-12-05',
   'SD 14; beza oven dan microwave 260 (SD 16), beza microwave dan oven 210. Pulled 2 Dec, confirmed 5 Dec. Malaysians type the loanwords, so title and slug say microwave and oven, with ketuhar gelombang mikro once in the body. Page one is an AI Overview, a Facebook post, TikTok videos and Indonesian brand blogs that say perbedaan: no Malaysian Malay guide.'),
  ('article:microwave-vs-oven', 'zh-MY', '微波炉和烤箱的区别', '微波炉可以烤蛋糕吗', 90, 'volume',
   'Ubersuggest MY zh', '2026-12-05',
   'SD 54. Pulled 2 Dec, confirmed 5 Dec. Page one is an AI Overview, a Taiwanese guide in Traditional characters and two Baidu Zhidao answers: no Malaysian page. The secondary is a FAQ question, not a measured term.');

-- Improvement 36, air fryer, convection oven and air fryer oven (January 2027).
-- English target, recorded in refresh-air-fryer-oven-2027-01.sql too: `air fryer
-- vs convection oven` 20, kept because the page ranks for it, with `air fryer
-- oven` 590 (SD 12) as the added section. Ubersuggest MY en, 2027-01-01.
INSERT INTO keyword_map (page, lang, keyword, secondary, volume, basis, source, pulled_on, note) VALUES
  ('article:air-fryer-vs-convection-oven', 'ms-MY', 'beza air fryer dan oven', 'air fryer oven; perbezaan air fryer dan oven', 30, 'volume',
   'Ubersuggest MY ms', '2027-01-01',
   'SD 32, 50 in February; perbezaan air fryer dan oven 10. The first Malay autocomplete term. air fryer oven is 590 (SD 12) in the Malay data, a shopping term, and has its own section. Page one is Facebook groups, TikTok and a retailer blog in English.'),
  ('article:air-fryer-vs-convection-oven', 'zh-MY', '空气炸锅和烤箱的区别', '空气炸烤箱; 空气炸锅和空气炸烤箱的区别', NULL, 'competitor',
   'Ubersuggest MY zh (autocomplete); Firecrawl KL', '2027-01-01',
   'Unmeasured. The first Malaysian autocomplete term for the comparison, and how every ranking Chinese page puts it. 空气炸锅 alone returns no figure either.');

-- Improvement 33, convection or conventional oven (January 2027). English target,
-- recorded in refresh-convection-oven-2027-01.sql too: `convection oven and
-- conventional oven` 1,900 (SD 22), Ubersuggest MY en, 2027-01-01.
INSERT INTO keyword_map (page, lang, keyword, secondary, volume, basis, source, pulled_on, note) VALUES
  ('article:convection-oven-or-regular-oven', 'ms-MY', 'beza convection oven dan oven biasa', 'convection oven vs regular oven; oven convection vs conventional', NULL, 'competitor',
   'Ubersuggest MY ms (autocomplete); Firecrawl KL', '2027-01-01',
   'Unmeasured, but beza convection oven is in autocomplete and every ranking Malay video says beza, convection oven and oven biasa. The Malay data measures the English: convection oven vs regular oven 170 (SD 31), oven convection vs conventional 170 (SD 34). ketuhar is not used: the ranking pages say oven.'),
  ('article:convection-oven-or-regular-oven', 'zh-MY', '风炉和平炉的区别', '风炉烤箱; 热风烤箱', 20, 'volume',
   'Ubersuggest MY zh', '2027-01-01',
   'SD 39, 50 in November and January. 风炉烤箱 and 热风烤箱 return no figure. Autocomplete for 风炉 offers the same question, and every ranking Chinese page uses 风炉 and 平炉.');

-- Improvement 34, induction or electric cooker (January 2027). English target,
-- recorded in refresh-induction-vs-electric-2027-01.sql too: `induction vs
-- electric cooker` 260 (SD 25), Ubersuggest MY en, 2027-01-01.
INSERT INTO keyword_map (page, lang, keyword, secondary, volume, basis, source, pulled_on, note) VALUES
  ('article:difference-between-induction-and-electric-cooker', 'ms-MY', 'beza dapur elektrik dan induction', 'beza induction cooker dan electric cooker', 10, 'volume',
   'Ubersuggest MY ms', '2027-01-01',
   'SD 8, 30 in December 2025; the only Malay phrasing that measures. induction vs electric cooker is 260 (SD 35) in the Malay data, and beza induction cooker dan electric cooker is in autocomplete. dapur elektrik alone (1,300, SD 19) is a shopping term and is not targeted here.'),
  ('article:difference-between-induction-and-electric-cooker', 'zh-MY', '电炉和电磁炉的区别', '电炉种类; 电炉用什么锅', 70, 'volume',
   'Ubersuggest MY zh', '2027-01-01',
   'SD 62, 110 in July and November. 电磁炉和电陶炉的区别 is a ceramic question and belongs to the induction or ceramic guide if it gets a Chinese edition; Ubersuggest returned an error for it on three tries.');

-- N17, hood and hob: how to match a cooker hood to your hob (content schedule,
-- December). English target, recorded in the article header too (see
-- piece-n17-hood-and-hob.sql): `hood and hob` 1,900 (SD 11) and `kitchen hood
-- and hob` 1,300 (SD 10), Ubersuggest MY en, 2 Dec. The page owns the pairing
-- intent; `kitchen hood`, `cooker hood`, `hood dapur`, `dapur gas`, 抽油烟机 and
-- 煤气炉 alone stay with the category pages, N3 and N5.
INSERT INTO keyword_map (page, lang, keyword, secondary, volume, basis, source, pulled_on, note) VALUES
  ('article:hood-and-hob', 'ms-MY', 'hood dan hob', 'hood and hob; set hood dan hob', NULL, 'competitor',
   'Ubersuggest MY ms', '2026-12-05',
   'hood dan hob and set hood dan hob return no figure; the loanword hood and hob measures 2,900 in the Malay data (SD 10), so the title carries it in brackets. Page one for hood dan hob (cached 2026-12-04) is a Facebook video on choosing a hood, a dealer tag page titled Cooker Hood and Hob Set and an Instagram post (Masih keliru nak pilih hood dapur?): Malay sellers say hood and hob, not a Malay compound.'),
  ('article:hood-and-hob', 'zh-MY', '烟灶搭配', '烟灶套装; 烟灶联动', NULL, 'competitor',
   'Web search (Firecrawl out of credits); Ubersuggest MY zh', '2026-12-05',
   'Ubersuggest MY zh holds no SERP or figure for 烟灶搭配, 烟机灶具搭配 or 烟灶套装. Ranking Chinese pages are buying guides (烟机灶具选购攻略) and marketplace listings titled 烟灶套装 / 烟灶套餐 that list 烟灶联动 as a feature; the Malaysian result is a brand bundle page. 搭配 names the matching question, 套装 the product, and the site already uses 烟灶联动 for Smart Auto Link.');

-- N18, pineapple tarts (content schedule, December; Malay is the lead
-- edition). English target (`pineapple tart recipe`, 590, SD 22) recorded in
-- the article header, see piece-n18-pineapple-tarts.sql.
INSERT INTO keyword_map (page, lang, keyword, secondary, volume, basis, source, pulled_on, note) VALUES
  ('article:pineapple-tart-recipe', 'ms-MY', 'resepi tart nenas', 'resepi tart nenas sukatan cawan', 2900, 'volume',
   'Ubersuggest MY ms', '2026-12-05',
   'SD 20; 18,100 in March 2026, the month before Raya. resepi tart nenas sukatan cawan 480 (SD 26, 2,900 in March), so every gram figure carries its cup measure. tart nenas gulung 390 (SD 26, 1,300 in March) and resepi tart nenas gulung 110, so the rolled shape gets its own section and card step; resepi jem nenas 110 is the second card. Page one is one 2011 blog recipe and videos. Slug and title spell it resepi, as searched; the section folder is resipi.'),
  ('article:pineapple-tart-recipe', 'zh-MY', '黄梨饼', '黄梨饼做法', 880, 'volume',
   'Ubersuggest MY zh', '2026-12-05',
   'SD 60; 3,600 in January 2026. 黄梨饼做法 110 (590 in January). The schedule''s 黄梨挞 measures 20 and 黄梨塔 40, and Google''s results page for 黄梨挞 opens on a knowledge panel titled 黄梨饼, so the page leads with 黄梨饼 and carries 黄梨挞 in the recipe keywords. 凤梨酥 (880) is the Taiwanese pineapple cake, a different bake, and is not targeted.');

-- N19, huat kueh in a steam oven (content schedule, January 2027). English
-- target, recorded in the article header too (see piece-n19-huat-kueh.sql):
-- `huat kueh` 390 (SD 21), Ubersuggest MY en, 2026-12-31. The spelling `huat
-- kuih` and `huat kueh recipe` return no figure in the English data, but the
-- same pages rank for both, so the page carries both. `gula melaka huat kueh
-- recipe` and `pandan huat kueh recipe` 10 each. Search Console (sc-domain, 1
-- Oct 2025 to 30 Dec 2026) has no query containing huat, 发糕 or apam: nothing
-- on the site competes for the dish.
INSERT INTO keyword_map (page, lang, keyword, secondary, volume, basis, source, pulled_on, note) VALUES
  ('article:huat-kueh-recipe', 'ms-MY', 'huat kuih', 'apam cina', 390, 'volume',
   'Ubersuggest MY ms', '2026-12-31',
   'SD 20. The Malay data measures the Hokkien name spelt the Malay way; page one (collected 2026-12-07) is recipe blogs, videos and a rice flour maker, almost all in English. Malay video titles write Huat Kuih (Apam Nasi) and Apam Cina; apam cina is in autocomplete (resepi apam cina, apam cina sembahyang) with no figure, so the title carries it in brackets. Not targeted: apam beras (2,900, SD 23) and kuih apam (2,400, SD 26), a different yeast-raised kuih that is not meant to split, and kuih mangkuk (90, SD 25). resepi apam kukus sukatan cawan measures 110, so every gram figure carries its cup measure. Slug and title spell it resepi, as searched.'),
  ('article:huat-kueh-recipe', 'zh-MY', '发糕', '发糕食谱; 发糕做法', NULL, 'competitor',
   'Ubersuggest MY zh (autocomplete); Firecrawl KL', '2026-12-31',
   'Unmeasured: Ubersuggest MY zh returns no figure for 发糕, 发糕食谱, 发糕做法 or 發糕. Google autocomplete for Malaysia opens on 发糕食谱 and 发糕做法, then 发糕蒸多久, 发糕不发的原因, 发糕保存 and 发糕食谱 自发粉, and every Malaysian Chinese result titles the dish 发糕. The title leads with 发糕食谱. 发粿 and 發粄 are the Taiwanese names and are not targeted.');

-- N20, induction cookware (content schedule, January 2027). English target,
-- recorded in the article header too (see piece-n20-induction-cookware.sql):
-- `induction cookware` 720 (SD 22), Ubersuggest MY en, 2026-12-31; induction pot
-- 260 (SD 16), induction cookware compatible 260 (SD 18), induction cookware
-- wok 260 (SD 20). Ceramic vs induction, induction vs gas and induction cooker
-- problems belong to the three existing guides, which this one links to.
INSERT INTO keyword_map (page, lang, keyword, secondary, volume, basis, source, pulled_on, note) VALUES
  ('article:induction-cookware', 'ms-MY', 'periuk untuk induction cooker', 'kuali untuk induction cooker; periuk induction', NULL, 'competitor',
   'Ubersuggest MY ms (autocomplete); Firecrawl KL', '2026-12-31',
   'Unmeasured: periuk untuk induction cooker, periuk induction, kuali induction and kuali induction cooker return no figure. The Malay data measures the English loanwords instead: induction cookware 720 (SD 20), pan for induction cooker 720 (SD 17), pots for induction cooker 320 (SD 23). Autocomplete and every ranking Malay video put periuk or kuali before the English induction cooker, so the page does too. dapur induction (260, SD 17) wants the hob and stays with the hob category page. Page one is TikTok, Facebook, YouTube Shorts and marketplaces, with no full Malay guide.'),
  ('article:induction-cookware', 'zh-MY', '电磁炉可以用什么锅', '电磁炉适用锅具; 电磁炉锅具', NULL, 'competitor',
   'Ubersuggest MY zh (autocomplete); Firecrawl KL', '2026-12-31',
   'Unmeasured: Ubersuggest MY zh returns no figure for 电磁炉, 电磁炉锅具, 电磁炉适用锅 or the question itself. It is the first autocomplete question for Malaysia, followed by 电磁炉适用锅具, 电磁炉锅标志, 电磁炉锅子大小 and 电磁炉可以用瓦煲吗, and Malaysian and mainland results answer it in those words. The title leads with the question.');

-- Electric hob category page (owner, 1 January 2027; draft). English target, in
-- second-category-electric-hob.sql: `electric hob` 320 (SD 10), Ubersuggest MY en,
-- 2027-01-01. The gas hob page keeps `gas hob malaysia` and `dapur gas`.
INSERT INTO keyword_map (page, lang, keyword, secondary, volume, basis, source, pulled_on, note) VALUES
  ('category:electric-hob-in-malaysia', 'ms-MY', 'dapur elektrik', 'dapur elektrik terbina dalam; gas atau elektrik', 1300, 'volume',
   'Ubersuggest MY ms', '2027-01-01',
   'SD 19. Covers portable cookers too: marketplaces, a fuel company''s gas or electric article and weak best-of lists rank. VATTI sells built-in hobs only, so the page says so first and answers gas or electric. beza dapur elektrik dan induction (10) stays with the guide.'),
  ('category:electric-hob-in-malaysia', 'zh-MY', '电炉', '嵌入式电炉; 电陶炉', 480, 'volume',
   'Ubersuggest MY zh; Firecrawl KL', '2027-01-01',
   'SD 62; 电陶炉 210 (SD 60), 嵌入式电陶炉 10. Hard, and the results are shop posts and marketplaces. Malaysian sellers title built-in models 嵌入式电炉. 电炉和电磁炉的区别 (70) stays with the guide.');

-- N22, how to clean an oven (content schedule, January 2027). English target,
-- recorded in the article header too (see piece-n22-how-to-clean-an-oven.sql):
-- `clean oven` 260 (SD 28), Ubersuggest MY en, 2027-01-01; clean oven with
-- baking soda 260 (SD 33), oven cleaner 260 (SD 12, a section only). Rust
-- queries stay with the electric stove rust article.
INSERT INTO keyword_map (page, lang, keyword, secondary, volume, basis, source, pulled_on, note) VALUES
  ('article:how-to-clean-an-oven', 'ms-MY', 'cara bersihkan oven', 'cara cuci oven; cara bersihkan oven dengan baking soda; kerak oven', NULL, 'competitor',
   'Ubersuggest MY ms (autocomplete); Firecrawl KL', '2027-01-01',
   'Unmeasured: cara bersihkan oven, cara cuci oven and cuci oven return no figure. Autocomplete for cara bersihkan oven is the richer of the two (yang kotor, dengan baking soda, kaca oven, kerak oven), and the ranking Malay posts and videos use both, so cara cuci oven is carried in the headings. Oven rather than ketuhar: that is what the results write. The category page keeps ketuhar terbina dalam.'),
  ('article:how-to-clean-an-oven', 'zh-MY', '清洗烤箱的方法', '烤箱清洁; 烤箱怎么清洗; 烤箱清洁 小苏打', NULL, 'competitor',
   'Ubersuggest MY zh (autocomplete); Firecrawl KL', '2027-01-01',
   'Unmeasured: 烤箱清洁, 烤箱怎么清洗 and 清洗烤箱 return no figure. 清洗烤箱的方法 is an autocomplete phrase for the how-to intent; 烤箱清洁 also completes to cleaning products (烤箱清洁剂推荐), so it is carried in the body and not led with.');
-- N21, dishwasher detergent (content schedule, January 2027). English target,
-- recorded in the article header too (see piece-n21-dishwasher-detergent.sql):
-- `dishwasher detergent` 480 (SD 16), Ubersuggest MY en, 2027-01-01; dishwasher
-- tablet 170 (SD 49), dishwasher detergent liquid 50. dishwasher salt (110, SD
-- 45) and its substitutes stay with the salt alternatives article.
INSERT INTO keyword_map (page, lang, keyword, secondary, volume, basis, source, pulled_on, note) VALUES
  ('article:dishwasher-detergent', 'ms-MY', 'sabun dishwasher', 'detergen mesin pencuci pinggan; sabun mesin basuh pinggan', NULL, 'competitor',
   'Ubersuggest MY ms (autocomplete); Firecrawl KL', '2027-01-01',
   'Unmeasured: sabun dishwasher, sabun mesin basuh pinggan, detergen mesin basuh pinggan and sabun mesin pencuci pinggan return no figure. The Malay data measures the English loanword instead: dishwasher detergent 480 (SD 20). Autocomplete offers sabun dishwasher tablet, terbaik, cair and serbuk, and Malaysian posts, group questions and marketplace tags write sabun dishwasher. No full Malay guide ranks. The category page keeps mesin basuh pinggan.'),
  ('article:dishwasher-detergent', 'zh-MY', '洗碗机清洁剂', '洗碗机用什么洗碗液; 洗碗粉; 洗碗块', NULL, 'competitor',
   'Ubersuggest MY zh (autocomplete); Firecrawl KL', '2027-01-01',
   'Unmeasured: Ubersuggest MY zh returns no figure for 洗碗机清洁剂, 洗碗机洗涤剂, 洗碗块 or 洗碗粉. 洗碗机清洁剂 has the richest autocomplete (推荐, 使用方法, 怎么用, 残留, 有毒吗, 成分). It can also mean a cleaner for the machine itself, so the opening sentence defines it as the detergent for dishes.');

-- N23, kuih seri muka (content schedule, January 2027). The Malay edition leads.
-- English target, recorded in the article header too: `kuih seri muka recipe` 590
-- (SD 25), seri muka recipe 880 (SD 26), kuih salat 320 (SD 19), Ubersuggest MY
-- en, 2027-01-01. Search Console has no seri muka query: nothing competes.
INSERT INTO keyword_map (page, lang, keyword, secondary, volume, basis, source, pulled_on, note) VALUES
  ('article:kuih-seri-muka-recipe', 'ms-MY', 'resepi kuih seri muka', 'resepi kuih seri muka sukatan cawan; seri muka pandan; kuih seri muka gula merah', 720, 'volume',
   'Ubersuggest MY ms', '2027-01-01',
   'SD 26. resepi kuih seri muka sukatan cawan 590 (SD 21), so every gram figure has its cup measure. kuih seri muka 9,900 (SD 19) mixes buying and picture searches; the page leads with resepi. seri muka pandan 880, kuih seri muka gula merah 140. Searches that name a cook are not targeted.'),
  ('article:kuih-seri-muka-recipe', 'zh-MY', '班兰糯米糕食谱', '班兰糯米糕做法; 香兰糯米糕; Kuih Seri Muka', NULL, 'competitor',
   'Ubersuggest MY zh (autocomplete); Firecrawl KL', '2027-01-01',
   'Unmeasured: 香兰糯米糕, 糯米班兰糕 and 香兰糯米糕食谱 return no figure. Autocomplete offers 班兰糯米糕食谱 and 班兰糯米糕做法, and Malaysian Chinese pages and videos title the dish 班兰糯米糕 beside Kuih Seri Muka, so the title carries both.');

-- N24, Japanese cheesecake (content schedule, January 2027). English target,
-- recorded in the article header too: `japanese cheesecake` 1,600 (SD 35 in the
-- English data, 41 in the Malay), japanese cheesecake recipe 390 (SD 38), cotton
-- japanese cheesecake 390 (SD 29), Ubersuggest MY, 2027-01-01. cheesecake oven
-- setting stays with /tips-tricks/baking-cake-oven-setting/, which this links to.
INSERT INTO keyword_map (page, lang, keyword, secondary, volume, basis, source, pulled_on, note) VALUES
  ('article:japanese-cheesecake-recipe', 'ms-MY', 'resepi japanese cotton cheesecake', 'resepi japanese cheesecake; japanese cotton cheesecake sukatan cawan', 260, 'volume',
   'Ubersuggest MY ms', '2027-01-01',
   'SD 25. resepi japanese cheesecake 140 (SD 26). Malay searches keep the English name: resepi kek keju jepun returns no figure. Autocomplete adds sukatan cawan, so the recipe card gives cups beside grams.'),
  ('article:japanese-cheesecake-recipe', 'zh-MY', '日式芝士蛋糕食谱', '日式芝士蛋糕做法; 轻乳酪蛋糕', NULL, 'competitor',
   'Ubersuggest MY zh (autocomplete); Firecrawl KL', '2027-01-01',
   'Unmeasured: 日式芝士蛋糕, 日本芝士蛋糕 and 日式轻乳酪蛋糕 return no figure. Autocomplete opens on 日式芝士蛋糕食谱, then 6吋, 8吋, 裂 and 做法. Malaysian Chinese writes 芝士, not 乳酪 or 起司, so 轻乳酪蛋糕 is a secondary only.');

-- The kitchen visualiser (/kitchen-visualiser/, 2026-12-10). A tool, not a
-- guide: nobody in Malaysia searches for "kitchen visualiser" in any language
-- (Ubersuggest MY returns no figure in en or ms), so each edition targets the
-- term a renovator types when they want to SEE a kitchen, which is what the
-- page shows. English carries no row (the table is ms/zh by design); its title
-- leads with the tool's name and carries "modern kitchen" (en: kitchen design
-- 1,600/mo, modern kitchen design 480/mo, MY, same day).
INSERT INTO keyword_map (page, lang, keyword, secondary, volume, basis, source, pulled_on, note) VALUES
  ('page:kitchen-visualiser', 'ms-MY', 'design dapur moden', 'hood dapur', 390, 'volume',
   'Ubersuggest MY ms', '2026-12-10',
   'design dapur 320, design dapur moden simple 170, design dapur kecil 170. Searchers want pictures of a finished kitchen; the page is two of them with every hood swapped in. hood dapur (720) is the category pillar''s term and is carried, not led with, so the two pages do not compete.'),
  ('page:kitchen-visualiser', 'zh-MY', '抽油烟机效果图', '厨房效果图', NULL, 'competitor',
   'Firecrawl KL', '2026-12-10',
   'Ubersuggest MY zh returns nothing for 厨房效果图 or 厨房设计. The results page for 厨房效果图 马来西亚 抽油烟机 is renovation galleries titled 厨房抽油烟机装修效果图 (3d66, jia.com, shejiben): 效果图 is the word Chinese renovators use for exactly these renders.');
