-- N14, Chinese steamed egg, Chinese edition (content schedule, December).
-- Paired with piece-n14-steamed-egg.sql (id 150) by translation_key
-- 'chinese-steamed-egg-recipe'; keeps the English path, as every zh-MY
-- article does.
--
-- Keyword (keyword-map.sql, Ubersuggest MY zh, 2026-12-02): `蒸蛋` 1,300
-- (SD 42), the first Chinese recipe term on the schedule that measures. Also
-- carried: `蒸水蛋` 720 (SD 47), `蒸蛋做法` 260, `鸡蛋羹` 260. The title
-- leads with 蒸蛋做法 and the h1 with 蒸水蛋, the name Malaysian Chinese
-- cooks use (SanTaste, Daigasikfaan).
--
-- Same recipe, figures, method and VATTI claims as the English; nothing added.
-- Oven method corrected 2027-01-01 to the built-in programme H03: the sources
-- and the reasons are in the English file.
-- Product pages are English; N9, the oven category and the other recipes link
-- to their Chinese editions. Simplified Chinese as written in Malaysia. No em
-- dashes.

INSERT INTO article (id, slug, path, section, title, h1, meta_description, body_md, word_count, reading_minutes, author, featured_image_id, published_at, modified_at, schema_disabled, is_published, lang, translation_key, featured_image_alt)
VALUES (152, 'chinese-steamed-egg-recipe', 'recipe/chinese-steamed-egg-recipe', 'recipe',
'蒸蛋做法：每次都滑嫩如镜的蒸水蛋',
'蒸蛋做法：滑嫩无蜂窝的蒸水蛋，用蒸烤箱来蒸',
'滑嫩蒸蛋的做法：3 个鸡蛋加 1.5 至 2 倍蛋液量的温水，过筛、加盖。蒸烤箱用内置蒸蛋程序 H03，炒锅用小火蒸 12 至 15 分钟。',
'要蒸出滑嫩的蒸水蛋，靠三件事：蛋液加入 1.5 至 2 倍体积的温水，过筛去掉气泡，再加盖用温和的蒸汽蒸。用 VATTI 华帝蒸烤箱，就选内置的蒸蛋程序 H03；用炒锅，3 个鸡蛋放在浅碟里，小火大约蒸 12 至 15 分钟。蒸汽太猛、锅盖的水滴到蛋面上，就是蒸蛋变成蜂窝的原因。这个食谱教你用蒸烤箱蒸出像镜面一样平滑的蒸蛋，也附上炒锅的蒸法。

### 一览

- **鸡蛋：**3 个大鸡蛋，打散后大约 150 毫升。
- **水：**蛋液体积的 1.5 倍，蒸出来软嫩成形（225 毫升）；2 倍则滑到刚好凝固（300 毫升）。用温水，大约 40°C。
- **用蒸烤箱：**选内置的蒸蛋程序，VA05 和 VA06 都是 H03，按鸡蛋的数量选分量，温度和时间由程序自动设定。用另一只耐热碟子松松地盖上，或用耐热保鲜膜盖好，戳几个小孔。
- **用炒锅：**水保持微滚，浅碟蒸 12 至 15 分钟，单人小碗蒸 8 至 10 分钟。
- **熟了的样子：**轻推碟子，中间整块一起晃动；把碟子倾斜，没有蛋液流出来。

## 蛋水比例

量蛋液，不要数鸡蛋。鸡蛋大小不一，“一个蛋加几汤匙水”每次蒸出来都不一样。把鸡蛋打散，倒进量杯看看有多少毫升，再加入 1.5 至 2 倍的水。1.5 倍的蒸蛋用汤匙舀起来还能成形；2 倍的刚好凝固，入口即化。水再多，就蒸不凝固了。

用温水，大约 40°C，摸起来温温的、不烫手：煮开后放凉一会儿的水最合适。冰箱里的冷水会让蛋凝固得不均匀，热水则会让蛋液还没进碟就先熟了。用无盐鸡汤代替水，味道更香浓；如果鸡汤有咸味，盐就减半。

## 蒸蛋为什么会起蜂窝

蒸蛋表面的坑洞和气孔，有两个来源。

- **火太大。**鸡蛋凝固的温度远低于水的沸点。蒸汽滚得太猛，蛋液里的水还没等蛋凝固就先冒泡，气泡被困在里面，就成了孔。
- **水滴到蛋面上。**在炉头上蒸，蒸汽聚在锅盖下又滴回来，在表面留下凹痕和一层水。

所以对策是：轻轻搅散鸡蛋，不要把空气打进去；用细筛把蛋液过筛；戳破或撇掉表面的泡沫；碟子加盖；蒸汽保持温和。

## 为什么用蒸烤箱更容易

用炒锅蒸，要让蒸汽温和，就得调小火、用筷子把锅盖撑开一条缝，然后靠猜。用蒸烤箱的蒸蛋程序，火候由机器控制，密闭的箱体里蒸汽稳定，碗上方也没有积水的锅盖。

两款 VATTI 华帝蒸烤箱 [VA05](/built-in-combi-oven-va05/) 和 [VA06](/vatti-magic-series-combi-oven-va06/) 都有内置的蒸蛋程序 H03（说明书上写作“Steamed eggs”），可选 1 个、3 个或 5 个鸡蛋。按鸡蛋的数量选分量，这个食谱选 3 个，碟子放在第三层。温度和时间由程序自动设定，不用另外调；VA05 的说明书没有写明具体数字。程序结束后轻推碟子，看看熟了没有。VA06 的规格表上还写明“no water dripping”（不滴水）。两款也都有蒸饭功能，配蛋吃的白饭也可以用它来蒸。我们的[《蒸烤箱有必要买吗》](/zh/buying-guide/what-is-a-steam-oven/)指南说明它怎么运作、还能做什么。

[![VATTI 华帝 VA05 蒸烤箱](https://cdn.vattimalaysia.com/2026/08/built-in-combi-oven-va05-front.webp)](/built-in-combi-oven-va05/)
[![VATTI 华帝 VA06 蒸烤箱](https://cdn.vattimalaysia.com/2026/08/vatti-magic-series-combi-oven-va06-front.webp)](/vatti-magic-series-combi-oven-va06/)

用蒸烤箱蒸，碟子还是值得盖上，这样蛋面更平整，而且不费什么功夫。用耐热碟子松松地盖上，或用耐热保鲜膜盖好，戳几个小孔，千万不要封死。

## 配料和变化

经典的吃法是淋一匙生抽，滴几滴麻油，再撒上葱花。加点炸葱头或一匙葱油，就更有马来西亚的味道。下面三种变化用的都是同样的蛋液。这几种我们还没有用蒸烤箱测试过时间，请看熟度来判断：

- **肉碎蒸蛋。**100 克猪肉碎或鸡肉碎，用 1 茶匙生抽、½ 茶匙玉米粉和少许白胡椒粉腌一下，薄薄铺在碟底，再倒入蛋液。蒸到蛋凝固、肉碎全熟，不带一点粉红色。
- **三色蛋。**1 个皮蛋和 1 个煮熟的咸蛋切丁，撒在碟里，再倒入 2 个新鲜鸡蛋加水打成的蛋液。不用放盐：咸蛋已经够咸。蒸到中间整块一起晃动就好，用炒锅大约 12 至 15 分钟。
- **鲜虾蒸蛋。**先把原味蒸蛋蒸到表面刚凝固，铺上 6 只去壳的虾，再蒸到虾肉变红、完全不透明。

## 蒸蛋常见问题

**蒸蛋的蛋水比例是多少？**
按体积计算，1 份蛋液配 1.5 至 2 份温水。把打散的蛋液倒进量杯再乘上去：3 个大鸡蛋大约 150 毫升，加 225 毫升水是软嫩成形，加 300 毫升水是滑嫩到刚好凝固。

**为什么我的蒸蛋不滑？**
通常是蒸汽太猛，或蛋液里有气泡。蛋液要过筛、戳破泡沫、碟子加盖，蒸烤箱用蒸蛋程序，炒锅用小火。蒸汽太猛，蛋液里的水会在蛋凝固之前冒泡，就留下了孔。

**为什么我的蒸蛋会出水？**
要么是锅盖上的水滴了下来，要么是蛋液里的水太多。用耐热碟子松松地盖上，或用耐热保鲜膜盖好，戳几个小孔；水不要超过蛋液体积的两倍。中间出水，也可能是还要再蒸一会儿。

**蒸蛋要蒸多久？**
用炒锅，3 个鸡蛋放在浅碟里，小火蒸大约 12 至 15 分钟；单人小碗蒸 8 至 10 分钟。深碗要蒸更久。用 VATTI 华帝蒸烤箱，选蒸蛋程序 H03，再按鸡蛋的数量选分量，时间由程序自动设定。不管用哪种方法，轻推时中间整块一起晃动、倾斜时没有蛋液流出，就是熟了。

**没有蒸笼可以做蒸蛋吗？**
可以。把碟子放在炒锅或深锅里的蒸架上，下面是滚水，盖上锅盖，再把火调小，让水保持微滚。用一根筷子把锅盖撑开一条缝，蒸汽就不会太猛。

**蒸蛋可以留着或翻热吗？**
最好蒸好马上吃。吃不完的盖好放冰箱，可以留到第二天；用温和的蒸汽翻热几分钟就好，火太大会让蛋出水、变老。

## 更多 VATTI 烤箱食谱

- [清蒸鱼做法：港式清蒸鱼与马来酸柑蒸鱼](/zh/recipe/steamed-fish-recipe/)
- [湿润巧克力蒸蛋糕](/zh/recipe/moist-chocolate-steamed-cake/)
- [蒜蓉辣椒蒸金针菇](/zh/recipe/spicy-enoki-mushrooms-recipe-step-by-step-guide/)

## 总结

蒸蛋要滑，就是量好水、蛋液过筛、蒸汽保持温和。VATTI 华帝蒸烤箱的蒸蛋程序帮你控制火候，VA06 又设计成不滴水，工作已经完成了一大半。看看 [VATTI 华帝蒸烤箱](/zh/combi-and-steam-oven-in-malaysia/)，或读读[《蒸烤箱有必要买吗》](/zh/buying-guide/what-is-a-steam-oven/)，看看它还能做什么。

[比较 VATTI 华帝蒸烤箱](/zh/combi-and-steam-oven-in-malaysia/)
', 1680, 5, 'Vatti Malaysia', NULL, '2026-12-02T20:00:00+08:00', '2027-01-01T00:15:00+08:00', 0, 1, 'zh-MY', 'chinese-steamed-egg-recipe', NULL);
INSERT INTO article_category (article_id, category_id, is_primary) VALUES (152, (SELECT id FROM blog_category WHERE slug = 'recipe'), 1);

INSERT INTO recipe (id, article_id, position, name, description, prep_minutes, cook_minutes, total_minutes, yield_qty, yield_label, cuisine, meal_category, calories, notes, hero_image_id, appliance_md, keywords) VALUES
  (42, 152, 1, '滑嫩蒸水蛋',
   '鸡蛋加温水打散、过筛，加盖用温和的蒸汽蒸到滑嫩，再淋上生抽、麻油，撒上葱花。',
   5, NULL, NULL, '2-3', '2 至 3 人份配菜', '中式, 马来西亚', '配菜', NULL,
   '没有蒸烤箱？把加盖的碟子放在炒锅的蒸架上，下面是滚水，然后把火调小，让水保持微滚，再用一根筷子把锅盖撑开一条缝。蒸 12 至 15 分钟，熄火后再焖 2 分钟。单人小碗蒸 8 至 10 分钟。',
   NULL,
   '[VA05](/built-in-combi-oven-va05/) 或 [VA06](/vatti-magic-series-combi-oven-va06/) 蒸烤一体机，蒸蛋程序 H03',
   '蒸蛋, 蒸水蛋, 蒸蛋做法, 鸡蛋羹, 蛋水比例, 蒸烤箱食谱');

INSERT INTO recipe_ingredient (recipe_id, position, text) VALUES
  (42, 1, '3 个大鸡蛋（打散后约 150 毫升）'),
  (42, 2, '225 至 300 毫升温水或无盐鸡汤，即蛋液体积的 1.5 至 2 倍'),
  (42, 3, '¼ 茶匙盐（鸡汤有咸味就减半）'),
  (42, 4, '2 茶匙生抽'),
  (42, 5, '½ 茶匙麻油'),
  (42, 6, '1 茶匙温水，调酱汁用'),
  (42, 7, '1 根青葱，切细'),
  (42, 8, '1 茶匙炸葱头（可选）');

INSERT INTO recipe_step (recipe_id, position, text) VALUES
  (42, 1, '给蒸烤箱的水箱加好水。'),
  (42, 2, '鸡蛋加盐搅散，直到蛋白和蛋黄完全混合；用搅的，不要快速打发，免得把空气打进去。'),
  (42, 3, '把蛋液倒进量杯，记下体积，再拌入 1.5 至 2 倍体积、大约 40°C 的温水。'),
  (42, 4, '用细筛把蛋液过筛到耐热浅碟里，再戳破或撇掉表面的气泡。'),
  (42, 5, '用耐热碟子松松地盖上，或用耐热保鲜膜盖好，戳几个小孔，不要封死。'),
  (42, 6, '在蒸烤箱上选蒸蛋程序 H03，再选 3 个鸡蛋的分量，然后启动。预热好后，把碟子放在第三层的烤架上，关门，让程序走完。温度和时间由程序自动设定。'),
  (42, 7, '程序结束后检查：轻推时中间整块一起晃动，倾斜碟子也没有蛋液流出来，就是熟了。还太稀的话，就再启动一次程序，每隔几分钟检查一次，中间一凝固就取出。'),
  (42, 8, '保持盖着，再放 2 分钟让蛋完全凝固。'),
  (42, 9, '把生抽、麻油和温水拌匀，淋在蒸蛋上，撒上葱花和炸葱头，趁热配饭吃。');

-- Image, once the English file's image row (9130) is switched on:
UPDATE article SET featured_image_id = 9130, featured_image_alt = '一碟平滑的蒸水蛋盛在白色浅碟里，表面光亮，淋了生抽和麻油，撒上葱花。' WHERE id = 152 AND lang = 'zh-MY';
UPDATE recipe SET hero_image_id = 9130 WHERE id = 42;
