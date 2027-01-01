-- N24, Japanese cheesecake, Chinese edition (content schedule, January 2027).
-- Paired with piece-n24-japanese-cheesecake.sql (id 194) by translation_key
-- 'japanese-cheesecake-recipe'; the Malay edition is the -ms file. Published
-- 2027-01-01. VATTI sources are in the English header.
--
-- Keyword (keyword-map.sql, 2027-01-01): 日式芝士蛋糕食谱, unmeasured. Google
-- autocomplete for Malaysia opens on it, then 6吋, 8吋, 裂, 零失败 and 做法.
-- 轻乳酪蛋糕 is the Taiwanese name and is carried in the recipe card's keywords.
--
-- Results page (Firecrawl KL, 2027-01-01): five videos and Hong Kong recipe blogs,
-- no Malaysian guide. Two pages read. Neither gives a collar height, an oven mode
-- or a water depth in cm.
--
-- Same recipe, figures, tables, FAQs and images as the English. Malaysian Chinese.

INSERT INTO article (id, slug, path, section, title, h1, meta_description, body_md, word_count, reading_minutes, author, featured_image_id, published_at, modified_at, schema_disabled, is_published, lang, translation_key)
VALUES (196, 'japanese-cheesecake-recipe', 'recipe/japanese-cheesecake-recipe', 'recipe',
'日式芝士蛋糕食谱：松软不裂的水浴法做法（6寸、8寸）',
'日式芝士蛋糕食谱：松软会摇、不开裂的做法',
'日式芝士蛋糕食谱：150°C 水浴法烤65至75分钟，松软会摇晃。附6寸和8寸份量、蛋白霜打发程度、VATTI 各款烤箱的设定，以及开裂、塌陷和底部湿的原因。',
'日式芝士蛋糕轻盈、会摇晃，靠的是把打发的蛋白拌进奶油芝士糊，再用水浴法慢慢烤。这份日式芝士蛋糕食谱用 20 厘米的模具，上下火 150°C 烤 65 至 75 分钟，然后关掉烤箱，炉门留一条缝让它慢慢降温。做法写给 VATTI 的 VA05 和 VA06 蒸烤箱，也写给没有蒸汽的 O7559。

### 重点一览

- **模具：**20 厘米圆形固定底模，至少 7.5 厘米深，围上高出模边的烘焙纸。
- **面糊：**250 克奶油芝士、5 个鸡蛋、50 克低筋面粉和 20 克玉米粉。
- **蛋白霜：**打到湿性发泡，尖端会弯下来，不要打到硬挺。
- **烤箱：**150°C，上下火，不开风扇，模具四周的热水约 2.5 厘米深。
- **时间：**65 至 75 分钟，然后关掉烤箱，炉门留缝 15 分钟。
- **熟的标准：**轻压表面会弹回来，竹签拔出来没有湿面糊。
- **保存：**冰箱 3 天。

## 各款 VATTI 烤箱的日式芝士蛋糕设定

下面的设定从各说明书印出来的数字出发。三本说明书都没有日式芝士蛋糕的设定。

| | VA05 | VA06 | O7559 |
| --- | --- | --- | --- |
| 烘烤模式 | 戚风蛋糕模式：图标上方是一条直线，直线下面有一条波浪线；下方是一条直线 | 戚风蛋糕模式：图标上方是一条直线，直线下面有一条波浪线；下方是一条直线 | 传统上下火：图标上下各一条直线 |
| 说明书印的数字 | 预设 160°C，范围 100 至 230°C | 预设 160°C，范围 100 至 230°C | 海绵蛋糕 150°C |
| 这份食谱设定 | 150°C | 150°C | 150°C |
| 层架 | 第 1 层，和戚风蛋糕一样 | 第 1 层，和戚风蛋糕一样 | 从下面数第 2 层 |
| 预热 | 自动。响起提示音，1 分钟后开始 | 自动。提示放入食物，1 分钟后开始 | 10 分钟，和海绵蛋糕一样 |
| 水浴 | 深烤盘放在烤架上 | 深烤盘放在烤架上 | 深烤盘放在烤架上 |

VA05 和 VA06 的 150°C 和 65 至 75 分钟，是这份食谱自己定的。O7559 的层架和时间也是：它的说明书把海绵蛋糕放在第 3 层，这款蛋糕比较高，所以放低一层。每台烤箱都不一样，请用下面的方法判断熟了没有。

这些时间我们还没有在 VATTI 烤箱里测试过。上桌前请确认中间已经熟透：食物温度计要显示 71°C。

### 做日式芝士蛋糕需要蒸汽吗？

需要的是湿润、温和的热力，水浴法就能做到。两本蒸烤箱说明书本来就用这个方法：同样以鸡蛋为主的焦糖布丁，就列明用水浴。两款烤箱还有组合模式，但说明书列给鸡翅、排骨和烤鸭用，不是蛋糕，所以这份食谱用水浴法。不要用纯蒸汽模式，它最高只有 120°C，表面会又白又湿。

### 用没有蒸汽的 O7559 做日式芝士蛋糕

[O7559](/vatti-built-in-air-fryer-oven-07559/) 做这款蛋糕不需要蒸汽。用传统上下火，不要用风扇或空气炸功能，因为热风会把表面吹干、吹裂。不要把烤箱自带的接油盘放在最底层：说明书把这一层留给上火烧烤和旋转烤叉用。也绝对不要把模具放在烤箱底部。

[![VATTI 华帝 VA05 蒸烤箱](https://cdn.vattimalaysia.com/2026/08/built-in-combi-oven-va05-front.webp)](/built-in-combi-oven-va05/)
[![VATTI 华帝 VA06 蒸烤箱](https://cdn.vattimalaysia.com/2026/08/vatti-magic-series-combi-oven-va06-front.webp)](/vatti-magic-series-combi-oven-va06/)
[![VATTI 华帝 O7559 嵌入式空气炸烤箱](https://cdn.vattimalaysia.com/2024/08/Built-in-air-fryer-oven-07559-product-photo.webp)](/vatti-built-in-air-fryer-oven-07559/)

## 怎么选模具、铺烘焙纸

1. **用固定底的模具。**活底模就算包了锡纸，水也会渗进去。如果只有活底模，就先放进大一点的蛋糕模里，再一起放进水里。
2. **底部和四边都要铺纸。**纸条剪 10 厘米高，比模边高出约 2.5 厘米。蛋糕膨胀时会沿着纸爬上去。铺之前，先把两条长烘焙纸折好，交叉放在底纸下面，两端伸出模边约 3 厘米，不要碰到水，用来提起蛋糕。
3. **油抹在模具上，不要抹在纸上。**油让纸贴住模具，烤好后纸也容易撕下来。

| 模具 | 份量 | 鸡蛋 | 150°C 的时间 |
| --- | --- | --- | --- |
| 15 厘米（6 寸）圆形 | 食谱的 60% | 3 个 | 50 至 60 分钟 |
| 20 厘米（8 寸）圆形 | 这份食谱 | 5 个 | 65 至 75 分钟 |

15 厘米的模具用奶油芝士 150 克、牛油 25 克、牛奶 70 毫升、低筋面粉 30 克、玉米粉 12 克、糖 60 克和柠檬汁 2 茶匙：1½ 茶匙放面糊，½ 茶匙放蛋白。再加一小撮盐和 ½ 茶匙香草精。设 60 分钟，从 50 分钟开始测试。

## 蛋白霜要湿性发泡，不要太硬

这款蛋糕只靠蛋白膨胀，表面会不会裂也看它。

- **碗要干净。**碗要干，不能有一点蛋黄或油。
- **用中速打。**蛋白起泡后，糖分三次加入。中速打出来的泡沫细，也比较稳定。
- **打到湿性发泡就停。**提起打蛋器，尖端立起来后会弯下去。打得太硬，蛋糕会膨胀太快、裂开，然后回缩。
- **分三次拌入。**先用三分之一把芝士糊拌松，其余的用刮刀翻拌，直到看不见白色条纹。
- **芝士糊要微温。**太热会让蛋白霜消泡，太冷会变稠，很难拌匀。

## 水浴法怎么准备

1. 选宽约 28 至 30 厘米、至少 4 厘米深的烤盘。太大的装水多，很难端。
2. 在台面上做，烤之前才加水。把装好面糊的蛋糕模放进烤盘，倒入热水（不要滚水），约 2.5 厘米深。
3. 戴隔热手套，双手平端，放到烤架上，轻轻关上炉门。
4. 不要打开炉门往里面倒水。蒸烤箱说明书提醒，水碰到热的炉门，玻璃可能会破裂。
5. 烤好后，开炉门时人站远一点，因为会有热蒸汽冲出来。戴干的隔热手套，握住蛋糕模高过水面的部分，垂直提起，让水滴回烤盘，再移过炉门。水留在烤箱里，等凉到可以端的时候再拿出来。

## 日式芝士蛋糕为什么会裂开、塌陷或底部湿

| 看到的情况 | 可能的原因 | 怎么改 |
| --- | --- | --- |
| 表面裂开 | 烤箱太热、蛋白霜太硬，或水浴的水烤干了 | 温度调低 10°C，打到湿性发泡就停，一开始加 2.5 厘米深的水。温度调低后要烤久一点，以竹签测试为准 |
| 膨胀很高，然后塌很多 | 一开始火太大，或没烤够 | 保持 150°C，烤到竹签没有湿面糊 |
| 腰部缩进去 | 降温太快，或在模里放太久 | 炉门留缝 15 分钟，取出放架上 10 分钟就脱模 |
| 底部湿 | 水渗进模具，或水汽闷在模里 | 用固定底模，趁还温热时脱模 |
| 底层密实有嚼劲 | 蛋白霜没拌匀，或面糊放太久 | 拌到没有白色条纹，马上烤 |
| 表面发白、粘手 | 蒸汽太多，或没烤够 | 用烘烤模式，不要用蒸汽模式，再烤 5 分钟 |
| 还没熟表面就太深色 | 离上面的发热管太近 | 松松盖一张锡纸，不要密封 |

稍微回缩、有细细的皱纹是正常的，蛋糕冷却后都会矮一点。

## 怎么判断熟了，怎么冷却

中间应该像凝固的果冻一样晃，不会像液体。轻压表面，会弹回来。竹签插进中间，拔出来没有湿面糊，有一点湿润的蛋糕屑没关系。蛋糕里有五个鸡蛋，一定要熟透。有食物温度计的话，中间至少要 71°C，这是蛋类菜肴的安全温度。

1. 关掉烤箱，炉门留一条缝，放 15 分钟。
2. 戴干的隔热手套，按上面的方法从水里取出蛋糕模，擦干，放在架上 10 分钟。
3. 模具还很热，不要脱手套。拉住纸条把蛋糕提出来，再撕掉四边的纸。
4. 趁温热吃最松软、最会摇晃。也可以放凉后冷藏 3 小时，口感会更细密、奶味更浓。

2 小时内放进冰箱，盖好可以放 3 天。切的时候用薄刀，先浸热水再擦干。

## 日式芝士蛋糕常见问题

**为什么我的日式芝士蛋糕会裂开？**
表面先凝固，中间却还在膨胀。通常是烤箱太热、蛋白霜太硬，或水浴的水烤干了。用 150°C、较低的层架和水浴法，蛋白打到湿性发泡就好。

**为什么日式芝士蛋糕会塌？**
多数是没烤够，或烤箱太热、膨胀太快。烤到竹签没有湿面糊，再把炉门留缝慢慢降温。稍微回缩是正常的。

**不用水浴法可以吗？**
表面会更容易上色和裂开。水让模具四周的热力温和、空气湿润，所以这份食谱不建议省掉。

**可以用气炸锅烤吗？**
不能直接用这里的时间。篮式气炸锅的热风直吹表面，也没有位置做水浴。用 O7559 的话，请选传统上下火，不要用空气炸功能。

**日式芝士蛋糕和纽约芝士蛋糕有什么不同？**
日式的比较像舒芙蕾：芝士较少，有打发的蛋白和少许面粉，没有饼干底。纽约芝士蛋糕扎实浓郁，几乎都是芝士。

**日式芝士蛋糕可以放多久？可以冷冻吗？**
冰箱 3 天，室温不超过 2 小时。可以冷冻，但解冻后没那么松软。

**这款蛋糕有鱼胶粉或酒精吗？**
这份食谱不用鱼胶粉，也不加酒。不过香草精通常用酒精制成。要做清真蛋糕，请选有清真标志、不含酒精的香草香精，也要看奶油芝士包装上的标志。

## 更多 VATTI 烤箱烘焙食谱

- [奶油泡芙，卡仕达馅](/zh/recipe/cream-puff-with-custard-filing-recipe/)
- [蒸巧克力蛋糕](/zh/recipe/moist-chocolate-steamed-cake/)
- [黄梨饼，开口和卷形](/zh/recipe/pineapple-tart-recipe/)
- [烤蛋糕的烤箱设定](/tips-tricks/baking-cake-oven-setting/)（英文；里面的芝士蛋糕设定适用于扎实的芝士蛋糕，不是这一款）

## 总结

湿性发泡、温和的 150°C、水浴法和慢慢降温，做好这四件事，成功机会就大很多。第一次完全照食谱做，记下烤箱把表面烤到什么颜色，下次再调 10°C。温度低就要烤久一点，以竹签测试为准。想比较能蒸又能烤的烤箱，可以看 [VATTI 嵌入式烤箱](/zh/combi-and-steam-oven-in-malaysia/)。

[比较 VATTI 嵌入式烤箱](/zh/combi-and-steam-oven-in-malaysia/)

## 参考资料

- VATTI，[VA05 使用说明书](https://cdn.vattimalaysia.com/2023/08/VA05-instruction-manual.pdf)（英文）：水碰到热炉门，第 3 页；使用步骤，第 10 页；开门前先暂停，第 18 页；烘烤和蒸汽模式，第 19 至 20 页；戚风蛋糕和焦糖布丁，第 22 页。
- VATTI，[VA06 使用说明书](https://cdn.vattimalaysia.com/2024/03/Megic-Series-Combi-Oven-VA06-Instruction-Manual.pdf)（英文）：水碰到热炉门，第 3 页；使用步骤，第 11 至 12 页；烘烤和蒸汽模式，第 21 页；戚风蛋糕和焦糖布丁，第 24 页。
- VATTI，[O7559 使用说明书](https://cdn.vattimalaysia.com/2024/09/O7559-instruction-manual.pdf)（英文）：最底层和传统上下火，第 4 页；海绵蛋糕，第 11 页。
- 世界卫生组织，[Five keys to safer food](https://www.who.int/docs/librariesprovider2/default-document-library/5keys_en.pdf)（英文）：煮熟食物在室温下的时间。
- FoodSafety.gov，[Safe minimum internal temperatures](https://www.foodsafety.gov/food-safety-charts/safe-minimum-internal-temperatures)（英文）：蛋类菜肴的安全温度。', 2654, 8, 'Vatti Malaysia', NULL, '2027-01-01T18:10:00+08:00', '2027-01-01T18:10:00+08:00', 0, 1, 'zh-MY', 'japanese-cheesecake-recipe');
INSERT INTO article_category (article_id, category_id, is_primary) VALUES (196, (SELECT id FROM blog_category WHERE slug = 'recipe'), 1);

INSERT INTO recipe (id, article_id, position, name, description, prep_minutes, cook_minutes, total_minutes, yield_qty, yield_label, cuisine, meal_category, calories, notes, hero_image_id, appliance_md, keywords) VALUES
  (66, 196, 1, '日式芝士蛋糕',
   '轻盈会摇晃的舒芙蕾芝士蛋糕，用水浴法慢慢烤到表面金黄。',
   45, 90, 135, '8', '8 块', '日本', '甜点', NULL,
   '这些时间我们还没有在 VATTI 烤箱里测试过。上桌前请确认中间已经熟透：食物温度计要显示 71°C。烘烤时间包括关掉烤箱后留在里面的 15 分钟。如果要冷藏，再预留 3 小时。15 厘米的模具用食谱的 60% 和 3 个鸡蛋，设 60 分钟，从 50 分钟开始测试。',
   NULL,
   '[VA05](/built-in-combi-oven-va05/) 或 [VA06](/vatti-magic-series-combi-oven-va06/) 蒸烤箱，或 [O7559](/vatti-built-in-air-fryer-oven-07559/) 嵌入式烤箱：上下火 150°C，水浴法',
   '日式芝士蛋糕, 日式芝士蛋糕食谱, 日式芝士蛋糕做法, 轻乳酪蛋糕, 轻芝士蛋糕, 舒芙蕾芝士蛋糕, 水浴法');

INSERT INTO recipe_ingredient (recipe_id, position, text) VALUES
  (66, 1, '全脂奶油芝士 250 克，放到室温'),
  (66, 2, '鲜奶 120 毫升'),
  (66, 3, '无盐牛油 40 克'),
  (66, 4, '大鸡蛋 5 个，冷的时候分开蛋白和蛋黄'),
  (66, 5, '低筋面粉 50 克'),
  (66, 6, '玉米粉 20 克'),
  (66, 7, '盐 ¼ 茶匙'),
  (66, 8, '柠檬汁 1 汤匙：面糊用 2 茶匙，蛋白用 1 茶匙'),
  (66, 9, '香草精 1 茶匙'),
  (66, 10, '细砂糖 100 克'),
  (66, 11, '软牛油少许，抹模具用');

INSERT INTO recipe_step (recipe_id, position, text) VALUES
  (66, 1, '20 厘米圆形固定底模（至少 7.5 厘米深）抹牛油。先把两条长烘焙纸折好，交叉放进模具，两端伸出模边约 3 厘米，不要碰到水，用来提起蛋糕。上面铺底纸，四边围上 10 厘米高的纸条。'),
  (66, 2, '奶油芝士、鲜奶和牛油放进碗里，隔热水搅拌到顺滑，离火放到微温。'),
  (66, 3, '加入蛋黄、2 茶匙柠檬汁和香草精拌匀。筛入低筋面粉、玉米粉和盐，搅到顺滑，再过滤。'),
  (66, 4, '烤箱用上下火预热到 150°C，不开风扇。VA05 或 VA06 选戚风蛋糕模式（图标上方是一条直线，直线下面有一条波浪线；下方是一条直线），设 75 分钟。O7559 用传统上下火，预热 10 分钟。'),
  (66, 5, '蛋白加 1 茶匙柠檬汁，用中速打到起泡。糖分三次加入，打到湿性发泡：尖端会弯下来。'),
  (66, 6, '先把三分之一的蛋白霜拌进芝士糊，其余的分两次翻拌，直到看不见白色条纹。'),
  (66, 7, '面糊倒进模具，在台面上轻敲一下。把模具放进深烤盘，四周倒入约 2.5 厘米深的热水。'),
  (66, 8, '烤箱预热好后，戴隔热手套，把烤盘平端进去。VA05 或 VA06 放第 1 层，O7559 放从下面数第 2 层。关上炉门，烤 65 至 75 分钟。如果蒸烤箱已经自己开始，先按暂停再开炉门，放好后重新设定时间，再按开始。'),
  (66, 9, '从 65 分钟开始测试。蒸烤箱要先按暂停，再开炉门，站远一点避开蒸汽。轻压表面会弹回来，中间像果冻一样晃，竹签拔出来没有湿面糊。如果还没熟，关上炉门，按过暂停的要重新按开始，再烤 5 分钟后重新测试。'),
  (66, 10, '关掉烤箱，炉门留一条缝，放 15 分钟。'),
  (66, 11, '戴干的隔热手套，把蛋糕模垂直提起，让水滴回烤盘，擦干，放在架上 10 分钟。不要脱手套，拉住纸条把蛋糕提出来，撕掉四边的纸。趁温热吃，或放凉后冷藏 3 小时。');

-- Images: rows in the lead file.

UPDATE article SET featured_image_id = 9185, featured_image_alt = '盘子上一个高高的金黄色日式芝士蛋糕，切出一块，露出细密的浅色内部。' WHERE id = 196 AND lang = 'zh-MY';
UPDATE recipe SET hero_image_id = 9185 WHERE id = 66;
UPDATE article SET body_md = replace(replace(replace(body_md,
  '## 蛋白霜要湿性发泡，不要太硬' || char(10) || char(10),
  '## 蛋白霜要湿性发泡，不要太硬' || char(10) || char(10) || '![提起的打蛋器上是湿性发泡的蛋白霜，尖端弯下来。](https://cdn.vattimalaysia.com/2027/01/japanese-cheesecake-soft-peaks.webp)' || char(10) || char(10)),
  '## 水浴法怎么准备' || char(10) || char(10),
  '## 水浴法怎么准备' || char(10) || char(10) || '![台面上，装着面糊、围着高纸边的圆形蛋糕模放在加了浅水的烤盘里。](https://cdn.vattimalaysia.com/2027/01/japanese-cheesecake-water-bath.webp)' || char(10) || char(10)),
  '## 日式芝士蛋糕为什么会裂开、塌陷或底部湿' || char(10) || char(10),
  '## 日式芝士蛋糕为什么会裂开、塌陷或底部湿' || char(10) || char(10) || '![并排的两个日式芝士蛋糕：一个表面金黄平滑，另一个表面裂开。](https://cdn.vattimalaysia.com/2027/01/japanese-cheesecake-smooth-and-cracked.webp)' || char(10) || char(10))
  WHERE id = 196 AND lang = 'zh-MY';
INSERT INTO article_image (article_id, image_id, position) VALUES (196, 9186, 1), (196, 9187, 2), (196, 9188, 3);
