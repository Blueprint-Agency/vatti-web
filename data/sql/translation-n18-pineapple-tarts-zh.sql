-- N18, pineapple tarts, Chinese edition (content schedule, December). Paired
-- with piece-n18-pineapple-tarts.sql (id 162) by translation_key
-- 'pineapple-tart-recipe'; the Malay edition is the -ms file. Keeps the
-- English slug, as every Chinese page does.
--
-- Keyword (keyword-map.sql, Ubersuggest MY zh, 2026-12-05): `黄梨饼` 880
-- (SD 60), 3,600 in January 2026; `黄梨饼做法` 110 (590 in January) is the
-- secondary. The brief's `黄梨挞` measures 20 (50 in January) and `黄梨塔` 40;
-- Google's own results page for 黄梨挞 opens on a knowledge panel titled
-- 黄梨饼, so 黄梨饼 is the name Malaysian Chinese search uses. `凤梨酥` (880) is
-- the Taiwanese square pineapple cake, a different bake, and is not targeted.
-- 黄梨挞 is carried in the recipe keywords.
--
-- Results page (Ubersuggest SERP MY zh for 黄梨挞, collected 2026-12-04; 黄梨饼
-- has no collected SERP and was not refreshed): knowledge panel (黄梨饼), AI
-- Overview, a YouTube recipe titled 凤梨酥/黄梨饼/Tart Nenas, short videos and
-- People Also Ask. Malaysian Chinese recipe blogs title it 黄梨饼 or 黄梨酥
-- (黄梨酥卷 for rolls), cook the jam down before adding sugar, with a cinnamon
-- stick, and bake at 170 to 180°C for 20 to 25 minutes. Autocomplete: 黄梨饼馅,
-- 黄梨饼皮做法, 烤多久, 为什么会发霉, 用什么面粉, 口感, 简单做法.
--
-- Same recipes, figures, method and VATTI claims as the English; nothing
-- added. Oven heat named as the existing Chinese recipes name it (上下火,
-- 不开风扇). VATTI ovens named as the Chinese oven category names them
-- (嵌入式空气炸烤箱, 蒸烤一体机). Product pages keep their English URLs; the oven
-- category and the other translated recipes link to their Chinese editions;
-- the two baking guides have no Chinese edition and link to English. Halal as
-- written. Calories NULL. No images yet: see the foot of this file and of the
-- English file.

INSERT INTO article (id, slug, path, section, title, h1, meta_description, body_md, word_count, reading_minutes, author, featured_image_id, published_at, modified_at, schema_disabled, is_published, lang, translation_key, featured_image_alt)
VALUES (164, 'pineapple-tart-recipe', 'recipe/pineapple-tart-recipe', 'recipe',
'黄梨饼做法：开口黄梨饼与黄梨卷，附自制黄梨酱',
'黄梨饼食谱：入口即化，嵌入式烤箱一盘接一盘烤足过年分量',
'自制黄梨酱配牛油酥皮，上下火170°C烤15至22分钟。开口黄梨饼和黄梨卷两种做法、防裂秘诀，以及黄梨饼可以放多久。',
'做黄梨饼要分开准备两样东西：一是黄梨酱，把新鲜黄梨刨丝，加糖、肉桂、丁香和八角煮70至90分钟，煮到呈琥珀金黄、锅铲划过能留下一道痕；二是酥皮，用牛油、糖粉、蛋黄、普通面粉、玉米粉和奶粉做成。用上下火170°C烘烤，开口黄梨饼15至18分钟，黄梨卷18至22分钟，烤到边缘金黄即可。这份食谱可做约70个，两种造型都有，并教你在嵌入式烤箱里一盘接一盘烤足过年的分量。

### 一览

- **黄梨酱：**1.2公斤黄梨肉加200克糖，约可煮成550克。提前一天做好。
- **酥皮：**250克牛油配375克普通面粉，加糖粉、2个蛋黄、玉米粉和奶粉。拌得越少越好。
- **造型：**开口黄梨饼（10克酥皮、7克黄梨酱），或黄梨卷（10克酥皮包住7克条状黄梨酱）。
- **烤箱：**170°C，上下火、不开风扇，放中层，预热15分钟。
- **熟度：**酥皮边缘金黄，底部微微上色。
- **保存：**完全放凉后装入密封罐，可放2至3周。

## 黄梨酱

黄梨酱决定了黄梨饼会不会裂、会不会发霉、能不能放上几个星期，所以别赶时间。选用熟透、底部闻起来香甜的本地黄梨，例如 Morris 或 Josapine。黄梨肉粗粗刨丝，或用搅拌机稍微打成粗粒，不要打成泥：纤维正是黄梨酱的口感所在。

下锅前先挤掉约一半的汁（可以直接喝），再把黄梨肉和肉桂、丁香、八角一起煮，煮到大部分水分蒸发，约30分钟，然后才加糖。太早下糖，糖会在果肉收干之前就焦黑。转小火继续翻炒40至60分钟。当黄梨酱变成琥珀金黄、整团离锅，锅铲在锅底划过留下一道不会合拢的痕，就是煮好了。

完全放凉后，放进冰箱冷藏一夜。冷的黄梨酱搓圆不粘手。

## 酥皮：入口即化，不硬

马来西亚的黄梨饼皮应该酥松，入口即化，而不是咬起来脆硬。三个要点：

- **玉米粉和奶粉。**它们取代部分面粉，形成的面筋较少，酥皮更松软。
- **牛油要软，但仍是凉的。**在马来西亚的厨房，从冰箱取出约20分钟即可。已经出油的牛油会让面团油腻、烤时摊开。
- **面粉用手拌，拌匀就停。**用刮刀翻拌到面团刚好成团。揉面会产生面筋，黄梨饼就会变硬。

面团太软不好操作，就冷藏15分钟。一按就散，说明面团稍干：加一小匙打散的蛋黄或牛奶拌匀。

## 开口还是卷：两种造型

马来西亚的烘焙人两种都做，上面的面团两种都适用。整盘做好再放进烤箱，下一盘趁烤的时候准备。

| 造型 | 酥皮 | 黄梨酱 | 170°C，上下火 |
| --- | --- | --- | --- |
| 开口黄梨饼 | 10克，直径4厘米圆片 | 7克，圆球 | 15至18分钟 |
| 黄梨卷 | 10克，6 x 4厘米长条 | 7克，长条 | 18至22分钟 |
| 包馅圆球 | 12克，包住馅料 | 8克，圆球 | 20至25分钟 |

### 开口黄梨饼

把面团夹在两张烘焙纸之间擀成7毫米厚，用花边模压出直径4厘米的圆片，或用黄梨饼模压出造型。用拇指或量匙背在中间压出凹位，放上一颗黄梨酱。用饼夹把边缘夹出花瓣，就是花形黄梨饼。蛋液只刷在酥皮上，不要刷到黄梨酱。

### 黄梨卷

把10克面团压成约6 x 4厘米的长条，沿一条长边放上条状黄梨酱，把酥皮卷起包住，接口朝下，两端切齐。用黄梨卷压模能快速压出有纹路的长条；手工做的话，用叉子在表面划出纹路。整条刷上蛋液。

## 用嵌入式烤箱烤过年的分量

七十个黄梨饼要分两盘，每盘约35个。想要颜色最漂亮，就用不开风扇的上下火一次烤一盘，烤的时候准备下一盘：每盘约20分钟，节奏很顺。

- **一次一盘：**选上下火、不开风扇的烘烤功能，也就是上下两条横线的图标（见[烘烤用哪个烤箱符号](/tips-tricks/oven-symbol-for-baking/)），170°C，放中层。
- **两盘同烤：**用带风扇的烘烤功能，150至160°C，两盘分放两层，中途上下对调并前后转向。什么时候该开风扇，可以看[风炉和平炉的区别](/zh/buying-guide/convection-oven-or-regular-oven/)。
- **预热要足。**预热15分钟。见[烤箱要预热多久](/tips-tricks/how-long-to-preheat-oven/)。

[VATTI O7559 嵌入式空气炸烤箱](/vatti-built-in-air-fryer-oven-07559/)有9种烘烤功能，75公升内腔分五层，VATTI 说它能同时烤好几盘糕点。[VA05](/built-in-combi-oven-va05/) 蒸烤一体机有9种烘烤功能，顶部两根发热管、背部一根、底部一根，另有4D风扇，供同时烤两盘、开风扇时使用，而且上下发热管可以设定不同温度。[VA06](/vatti-magic-series-combi-oven-va06/) 有8种烘烤模式和双温控。VATTI 的规格表只列出烘烤功能的数量，没有逐一命名，请对照说明书上的图标。如果顶部已经金黄、底部还是偏白，在 VA05 上把下管设得比上管稍高，这是我们的建议，并非 VATTI 的设定。

[![VATTI O7559 嵌入式空气炸烤箱](https://cdn.vattimalaysia.com/2024/08/Built-in-air-fryer-oven-07559-product-photo.webp)](/vatti-built-in-air-fryer-oven-07559/)
[![VATTI VA05 蒸烤一体机](https://cdn.vattimalaysia.com/2026/08/built-in-combi-oven-va05-front.webp)](/built-in-combi-oven-va05/)
[![VATTI VA06 蒸烤一体机](https://cdn.vattimalaysia.com/2026/08/vatti-magic-series-combi-oven-va06-front.webp)](/vatti-magic-series-combi-oven-va06/)

## 黄梨饼怎么保存

黄梨饼出炉后先在烤盘上放10分钟，热的酥皮容易碎，再移到架子上放到完全冷却。装进密封罐，每层之间垫烘焙纸，放在阴凉干燥处。可以放2至3周，黄梨酱煮得越干放得越久，而且第二天吃更好，酥皮会变得更松软。烤好的黄梨饼可冷冻一个月；解冻时不要开盖，酥皮才不会凝结水汽。放软了的黄梨饼，用120°C烤10分钟，放凉后又会变酥。

## 黄梨饼常见问题

**黄梨饼为什么会裂开？**
多半是黄梨酱还太湿：水分变成蒸汽把酥皮撑裂，所以黄梨酱要煮到锅铲划过留下一道清楚的痕。面团太干，或揉到发热变硬也会裂，烤箱超过170°C同样会裂。包馅圆球表面有细小裂纹是正常的，放凉后会稍微合拢。

**黄梨饼皮为什么很硬？**
面粉拌得太久，或面粉放太多。面粉拌到刚好成团就停，面粉要称重而不是直接用杯子舀，玉米粉和奶粉也别省。烤过头同样会变硬：边缘金黄就出炉，不要等到变褐色。

**面团太软或太散，不好造型怎么办？**
太软是牛油太暖：把面团冷藏15分钟，在凉的台面上操作。太散是面团稍干：加一小匙打散的蛋黄或牛奶，一成团就停手。

**可以用酥油或植物牛油代替牛油吗？**
可以。把其中50克牛油换成酥油，酥皮更香、更酥松。植物牛油做出的酥皮较结实，天气热时更能保持形状，但奶香较淡。全用牛油，味道最香浓。

**黄梨酱要煮到多稠？**
稠到放凉后能搓成圆球而不变形。在锅里时应该整团离锅，锅铲划过留下一道清楚的痕。太稀的黄梨酱会从开口黄梨饼流出来，把黄梨卷撑破，几天内就会发霉。

**黄梨饼可以放多久？**
装在密封罐里放在阴凉干燥处可以放2至3周，冷冻约一个月。黄梨酱越干越耐放，发霉多半是黄梨酱没有煮干。发现发霉的就丢掉，其余的也要检查。

**可以用罐头黄梨做黄梨酱吗？**
可以，但做出来较软、较甜，少了酸味。要彻底沥干、挤掉糖浆，糖减半，煮久一点。新鲜黄梨做出的口感才是大多数马来西亚烘焙人想要的。

**可以用空气炸锅烤黄梨饼吗？**
可以，一次烤几个，约150°C烤12至15分钟，要盯着，因为炸篮很快就把表面烤上色。要烤过年的分量，用全尺寸烤箱的烘烤功能放整盘烤，更快也更均匀。

## 更多适合 VATTI 烤箱的食谱

过年想做蒸的糕点，可以试试我们的[发糕食谱](/zh/recipe/huat-kueh-recipe/)。

- [卡仕达奶油泡芙](/zh/recipe/cream-puff-with-custard-filing-recipe/)
- [湿润巧克力蒸蛋糕](/zh/recipe/moist-chocolate-steamed-cake/)
- [鸡肉千层面](/zh/recipe/simple-chicken-lasagna-recipe/)
- [滑嫩蒸水蛋](/zh/recipe/chinese-steamed-egg-recipe/)

## 总结

好吃的黄梨饼靠三样：黄梨酱煮得够干、酥皮尽量少拌，再加上稳定的170°C，一次烤一盘。用嵌入式烤箱，一个下午就能烤好过年的分量。看看能烘烤、蒸和空气炸的 [VATTI 嵌入式烤箱](/zh/combi-and-steam-oven-in-malaysia/)。

[了解 VATTI 嵌入式烤箱](/zh/combi-and-steam-oven-in-malaysia/)', 2137, 8, 'Vatti Malaysia', NULL, '2026-12-05T20:00:00+08:00', '2026-12-05T20:00:00+08:00', 0, 1, 'zh-MY', 'pineapple-tart-recipe', NULL);
INSERT INTO article_category (article_id, category_id, is_primary) VALUES (164, (SELECT id FROM blog_category WHERE slug = 'recipe'), 1);

INSERT INTO recipe (id, article_id, position, name, description, prep_minutes, cook_minutes, total_minutes, yield_qty, yield_label, cuisine, meal_category, calories, notes, hero_image_id, appliance_md, keywords) VALUES
  (53, 164, 1, '入口即化黄梨饼（开口或黄梨卷）',
   '入口即化的牛油酥皮包着自制黄梨酱，做成开口黄梨饼或黄梨卷，170°C烤到边缘金黄。',
   60, 45, 105, '70', '约70个', '马来西亚, 娘惹', '饼干', NULL,
   '黄梨酱（第二张食谱卡）提前一天做好。用上下火一次烤一盘；两盘同烤时，用带风扇的烘烤功能150至160°C，中途对调烤盘。面粉要称重，不要用杯子直接舀。',
   NULL,
   '[O7559](/vatti-built-in-air-fryer-oven-07559/) 嵌入式烤箱，或 [VA05](/built-in-combi-oven-va05/)、[VA06](/vatti-magic-series-combi-oven-va06/) 蒸烤一体机，上下火烘烤功能',
   '黄梨饼, 黄梨饼做法, 黄梨饼食谱, 黄梨挞, 黄梨卷, 开口黄梨饼, 黄梨酥, 新年饼, pineapple tarts'),
  (54, 164, 2, '黄梨饼用黄梨酱',
   '新鲜黄梨刨丝，加糖、肉桂、丁香和八角煮到浓稠、金黄，硬到可以搓成圆球。',
   20, 80, 100, '550 g', '约550克，够做70个黄梨饼', '马来西亚, 娘惹', '饼干', NULL,
   '提前一天煮好，冷藏一夜。黄梨很甜的话，糖用150克。装在有盖的罐子里冷藏可放2周。',
   NULL,
   NULL,
   '黄梨酱, 黄梨饼馅, 黄梨酱做法, 自制黄梨酱, 黄梨馅');

INSERT INTO recipe_ingredient (recipe_id, position, text) VALUES
  (53, 1, '250克牛油，软化但仍是凉的'),
  (53, 2, '60克糖粉'),
  (53, 3, '2个蛋黄'),
  (53, 4, '1小匙香草精'),
  (53, 5, '375克普通面粉'),
  (53, 6, '30克玉米粉'),
  (53, 7, '30克全脂奶粉'),
  (53, 8, '¼小匙盐（用含盐牛油则不加）'),
  (53, 9, '550克黄梨酱（第二张食谱卡），冷藏备用'),
  (53, 10, '1个蛋黄加1小匙牛奶打散，作蛋液'),
  (54, 1, '2个熟黄梨，去皮、去黄梨眼和芯后约1.2公斤果肉'),
  (54, 2, '200克糖'),
  (54, 3, '1根肉桂，约5厘米'),
  (54, 4, '4粒丁香'),
  (54, 5, '2粒八角'),
  (54, 6, '少许盐');

INSERT INTO recipe_step (recipe_id, position, text) VALUES
  (53, 1, '把冷的黄梨酱搓成7克的圆球（开口黄梨饼）或7克的长条（黄梨卷），冷藏备用。'),
  (53, 2, '牛油和糖粉打到乳白蓬松，约2分钟，再加入蛋黄和香草精打匀。'),
  (53, 3, '筛入面粉、玉米粉、奶粉和盐，用刮刀翻拌到面团刚好成团。不要揉。面团太软就冷藏15分钟。'),
  (53, 4, '烤箱选上下火、不开风扇的烘烤功能，预热至170°C，预热15分钟，烤架放中层，烤盘铺上烘焙纸。'),
  (53, 5, '开口黄梨饼：面团擀成7毫米厚，压出直径4厘米的圆片，中间压出凹位，放上一颗黄梨酱。黄梨卷：把10克面团压成6 x 4厘米的长条，卷住一条黄梨酱，接口朝下，两端切齐。'),
  (53, 6, '黄梨饼间隔2厘米排在烤盘上，蛋液只刷酥皮，不刷黄梨酱。'),
  (53, 7, '一次烤一盘，放中层，开口黄梨饼烤15至18分钟，黄梨卷烤18至22分钟，烤到边缘金黄、底部微微上色。烤的时候准备下一盘。'),
  (53, 8, '在烤盘上放凉10分钟，再移到架子上放到完全冷却，装进密封罐。'),
  (54, 1, '黄梨肉粗粗刨丝，或用搅拌机稍微打成粗粒。'),
  (54, 2, '倒进筛子，挤掉约一半的汁。'),
  (54, 3, '黄梨肉和肉桂、丁香、八角放进宽口锅，中火边煮边翻，煮到大部分水分蒸发，约30分钟。'),
  (54, 4, '加入糖和盐，转小火再煮40至60分钟，经常翻炒，煮到黄梨酱呈琥珀金黄，锅铲划过锅底留下一道清楚的痕。'),
  (54, 5, '取出香料，让黄梨酱完全放凉，加盖冷藏一夜。');

-- Images: switched on 2026-12-05 (generated in Higgsfield, gpt_image_2, low;
-- food only; on R2 under 2026/12/). Original note: Uncomment after the English file's block, once
-- 2026/12/pineapple-tarts-*.webp and pineapple-jam-thick.webp are on R2 (the jam shot was replaced the same
-- day: the first looked runny, against the recipe's set jam).
--
UPDATE article SET featured_image_id = 9145, featured_image_alt = '一盘自制黄梨饼：金黄的开口黄梨饼顶着琥珀色黄梨酱，旁边是两端露出黄梨酱的黄梨卷。' WHERE id = 164 AND lang = 'zh-MY';
UPDATE recipe SET hero_image_id = 9145 WHERE id = 53;
UPDATE recipe SET hero_image_id = 9148 WHERE id = 54;
UPDATE article SET body_md = replace(replace(replace(body_md,
  '## 黄梨酱' || char(10) || char(10),
  '## 黄梨酱' || char(10) || char(10) || '![浓稠的自制黄梨酱，琥珀金黄、带纤维，盛在碗里，旁边放着肉桂、丁香和八角。](https://cdn.vattimalaysia.com/2026/12/pineapple-jam-thick.webp)' || char(10) || char(10)),
  '### 开口黄梨饼' || char(10) || char(10),
  '### 开口黄梨饼' || char(10) || char(10) || '![花边开口黄梨饼，每个顶着一颗琥珀色黄梨酱，排在烘焙纸上。](https://cdn.vattimalaysia.com/2026/12/pineapple-tarts-open-faced.webp)' || char(10) || char(10)),
  '### 黄梨卷' || char(10) || char(10),
  '### 黄梨卷' || char(10) || char(10) || '![黄梨卷：表面有纹路、刷了蛋液的金黄酥皮卷，两端露出黄梨酱，放在纸杯里。](https://cdn.vattimalaysia.com/2026/12/pineapple-tarts-rolled-gulung.webp)' || char(10) || char(10))
  WHERE id = 164 AND lang = 'zh-MY';
INSERT INTO article_image (article_id, image_id, position) VALUES (164, 9148, 1), (164, 9146, 2), (164, 9147, 3);
