-- N23, kuih seri muka, Chinese edition (content schedule, January 2027). The
-- Malay edition leads: piece-n23-kuih-seri-muka.sql (id 191), paired by
-- translation_key 'kuih-seri-muka-recipe'. Published
-- 2027-01-01. Every VATTI source is in that file's header.
--
-- Keyword (keyword-map.sql, 2027-01-01): 班兰糯米糕食谱, unmeasured. Autocomplete
-- offers 班兰糯米糕食谱 and 班兰糯米糕做法, and Malaysian Chinese pages and videos
-- title the dish 班兰糯米糕 beside the Malay name. 香兰糯米糕 is the other spelling.
--
-- Results page (Firecrawl KL, 2027-01-01): four videos, a Malaysian recipe blog, a
-- coconut milk maker's recipe and Facebook. Two pages read. Only one gives a tin
-- size, neither gives a temperature or a storage time.
--
-- Same recipe, figures, tables, FAQs and images as the Malay, in grams.
-- Malaysian Chinese.

INSERT INTO article (id, slug, path, section, title, h1, meta_description, body_md, word_count, reading_minutes, author, featured_image_id, published_at, modified_at, schema_disabled, is_published, lang, translation_key)
VALUES (193, 'kuih-seri-muka-recipe', 'recipe/kuih-seri-muka-recipe', 'recipe',
'班兰糯米糕食谱（Kuih Seri Muka）：平滑无孔的做法',
'班兰糯米糕食谱（Kuih Seri Muka）：蒸烤箱与蒸锅做法',
'班兰糯米糕食谱（Kuih Seri Muka）：糯米层紧实，班兰层平滑没有孔。分两次蒸，先100°C再95°C，附模具大小、失败原因、切法和炉头蒸锅的做法。',
'这份班兰糯米糕食谱（Kuih Seri Muka，又叫 Kuih Salat）的关键，是把两层分开蒸：糯米先蒸 30 分钟，压得紧实；再趁热倒上稍微煮稠的班兰蛋浆，用较温和的蒸汽再蒸 30 分钟。用 VATTI 蒸烤箱的话，糯米用 100°C，班兰层用 95°C。份量适合 18 厘米的方形模，也附上炉头蒸锅的做法。

### 重点一览

- **模具：**18 厘米（7 寸）方形模，至少 5 厘米深。
- **糯米层：**300 克糯米，浸泡 3 小时，只加 200 毫升液体，才压得紧实。
- **班兰层：**2 个鸡蛋、280 毫升浓椰浆和 120 毫升班兰汁，倒入前先用小火煮到稍稠。
- **蒸：**100°C 蒸 30 分钟，再用 95°C 蒸 30 分钟。
- **熟的标准：**中间不会像液体那样晃动，竹签插进去拔出来是干净的。
- **切：**放凉 1½ 至 2 小时，用抹了油的刀切。
- **份量：**16 块。

## 用 VATTI 蒸烤箱蒸班兰糯米糕

[VA05](/built-in-combi-oven-va05/) 和 [VA06](/vatti-magic-series-combi-oven-va06/) 都有三个蒸汽模式。这款糕两层都用中间的模式，只改温度。

| | VA05 | VA06 |
| --- | --- | --- |
| 蒸汽模式 | 中间的模式，91 至 100°C | 中间的模式，91 至 100°C |
| 糯米层 | 100°C，该模式的预设温度 | 100°C，该模式的预设温度 |
| 班兰层 | 调低到 95°C | 调低到 95°C |
| 蒸汽量 | 说明书没有另外的设定 | 中 |
| 层架 | 第 3 层，放在烤架上 | 第 3 层，放在烤架上 |
| 预热 | 自动。响起提示音，1 分钟后开始 | 自动。提示放入食物，1 分钟后开始 |
| 水箱 | 容量没有公布 | 1.3 升 |

**班兰层不要用最低温的蒸汽模式。**两本说明书里，这个模式的范围是 50 至 90°C，预设只有 60°C，鸡蛋可能不熟。这里说的“温和蒸汽”是 95°C，不是最低温的模式。

各模式的温度、预热方式和第 3 层都来自说明书，说明书把这一层列给 6 寸蒸蛋糕用。说明书没有班兰糯米糕的设定，所以 95°C、中等蒸汽量和这里的所有时间，都是这份食谱自己定的：要看竹签，不要只看时间。[O7559](/vatti-built-in-air-fryer-oven-07559/) 的规格表没有蒸汽功能，请用炉头蒸锅。还在选购的话，可以看[蒸烤箱能做什么](/zh/buying-guide/what-is-a-steam-oven/)。

这些时间我们还没有在 VATTI 烤箱里测试过。上桌前请确认中间已经熟透：食物温度计要显示 71°C。

[![VATTI 华帝 VA05 蒸烤箱](https://cdn.vattimalaysia.com/2026/08/built-in-combi-oven-va05-front.webp)](/built-in-combi-oven-va05/)
[![VATTI 华帝 VA06 蒸烤箱](https://cdn.vattimalaysia.com/2026/08/vatti-magic-series-combi-oven-va06-front.webp)](/vatti-magic-series-combi-oven-va06/)

## 糯米层怎么做才紧实、不湿软

1. **浸泡 3 小时，再彻底沥干。**把糯米放在筛网里沥 10 分钟。没沥干的水，是糯米层太软的常见原因。
2. **液体只加 200 毫升。**泡过的糯米已经吸了水，椰浆太多会软得像粥。
3. **蒸到透明。**咬一粒试试，中间不应该有白色的硬心。
4. **趁热压紧。**用抹了油的刮刀或汤匙背压平，厚度约 1.5 厘米。边缘和角落也要压。
5. **用叉子轻轻刮花表面。**表面粗糙一点，班兰层比较粘得住。

## 班兰层怎么蒸才平滑没有孔

孔洞来自气泡和太热的蒸汽。做好四件事就能避免：

- **搅拌，不要打发。**慢慢搅拌鸡蛋和糖，直到糖溶化，不要打出泡沫。
- **过滤两次。**加热前一次，倒入时再一次。
- **小火煮到稍稠。**不停搅拌，煮到能裹住汤匙背，但还很容易倒出来，马上关火。煮得太稠或结块，表面会不平。
- **用 95°C 蒸。**低于沸点，蛋浆里的水不会沸腾冒泡，就不会留下孔洞。

让热的蛋浆顺着汤匙背流到还热的糯米上，这样不会冲散糯米。表面的气泡用竹签尖戳破。

## 模具大小和厚度

模具越深，中间越慢熟。两本说明书都建议蒸的食物高 3 至 5 厘米，所以整块糕保持在 3 至 3.5 厘米左右。

| 模具 | 份量 | 糕的厚度 | 班兰层的时间（95°C） |
| --- | --- | --- | --- |
| 18 厘米方形 | 这份食谱 | 约 3.5 厘米 | 30 分钟 |
| 20 厘米圆形 | 这份食谱 | 约 3.5 厘米 | 30 分钟 |
| 20 厘米方形 | 这份食谱 | 约 3 厘米 | 25 至 30 分钟 |
| 23 厘米方形 | 食谱的 1½ 倍 | 约 3.3 厘米 | 30 至 35 分钟 |

糯米层不管模具大小，都用 100°C 蒸 30 分钟。金属模比玻璃或陶瓷模热得快。底部铺香蕉叶或烘焙纸，比较容易取出。不要把模具密封包起来：说明书禁止用密封容器加热食物。

## 班兰糯米糕常见的失败原因和解决方法

| 看到的情况 | 可能的原因 | 怎么改 |
| --- | --- | --- |
| 糯米湿软 | 糯米没沥干，或椰浆太多 | 沥 10 分钟，液体不超过 200 毫升。倒蛋浆之前，糯米用 100°C 多蒸 5 分钟 |
| 蛋浆渗进糯米里 | 糯米压得不够紧，或蛋浆太稀 | 压紧一点，蛋浆煮到能裹住汤匙 |
| 两层分开 | 倒蛋浆时糯米已经冷了或太油，或糕还热就切 | 两层都热的时候倒，刮花糯米表面，等糕冷了再切 |
| 表面有孔 | 蒸汽太热，或蛋浆里有气泡 | 调低到 95°C，轻轻搅拌，过滤并戳破气泡 |
| 表面起伏或有疙瘩 | 倒入前蛋浆太稠或结块 | 早一点关火，倒入时过滤 |
| 表面积水 | 水汽滴下来 | 上面一层留空。用蒸锅时，锅盖包一块布。用厨房纸吸干 |
| 中间还是液体 | 模具太深，或时间不够 | 用 95°C 再蒸 5 分钟，然后再试 |

## 用炉头蒸锅怎么蒸

1. 蒸锅里加够蒸 35 分钟的水，煮滚。锅盖包一块干净的布，把布角绑在锅盖上面，远离火。
2. 用中大火蒸糯米 30 分钟。戴隔热手套取出模具，拿掉班兰叶，把糯米压紧、刮花。蛋浆按食谱卡煮到稍稠。
3. 补热水，再煮滚，然后转中小火。水应该微滚，不是大滚。
4. 把模具放回去，倒入热的蛋浆，蒸 25 至 30 分钟。每 10 分钟掀一下锅盖放掉蒸汽。往外掀，避免蒸汽烫到脸。
5. 和用烤箱一样，用竹签测试。

## 班兰糯米糕怎么切得整齐

1. 连模放在架上冷却 1½ 至 2 小时，直到模底不再温热。
2. 如果班兰层还软，放冰箱冷藏 30 分钟。
3. 用刀沿着边缘划一圈，再取出来。
4. 薄刀抹油，直直往下压，不要来回锯。
5. 每切一刀就擦干净、再抹油。18 厘米的模可以切成 16 块，4 乘 4。

## 开斋时间表和保存方法

这款糕有椰浆和鸡蛋。世界卫生组织建议煮熟的食物不要在室温下放超过 2 小时，所以要在接近开斋的时候做好。以晚上 7 点半左右开斋为例：

| 时间 | 做什么 |
| --- | --- |
| 下午 1:00 | 浸泡糯米 |
| 下午 4:00 | 沥干糯米，预热烤箱，蒸糯米 |
| 下午 4:50 | 压紧糯米，再预热，把蛋浆煮稠倒入，蒸第二层 |
| 下午 5:40 | 取出放凉 |
| 傍晚 7:15 | 切块上桌 |

这 2 小时从出炉算起，包括冷却时间。按这个时间表，剩下的要在晚上 7:40 前放进冰箱。

剩下的盖好放冰箱，2 天内吃完。糯米冷了会变硬。要加热时，把糕移到不加盖的金属盘上，用 100°C 再蒸 5 至 8 分钟，直到里面也热透。不建议冷冻，因为班兰层解冻后容易出水。

## 班兰糯米糕的变化

- **椰糖：**110 克椰糖加 100 毫升水和 2 片班兰叶煮溶，过滤，加水到 180 毫升，放凉。用来代替糖和班兰汁。
- **蝶豆花：**15 朵花用 40 毫升热水浸泡，过滤，再加水补足 40 毫升。糯米、椰浆和盐分成两份，一份加蓝色的水，另一份加 40 毫升清水，再交错放进模具。
- **黑糯米：**要泡得更久、蒸得更久。蒸到米粒中间也软，不要只看时间。

## 班兰糯米糕常见问题

**为什么班兰糯米糕会有孔？**
蒸汽太热，或蛋浆里有空气。轻轻搅拌、过滤、戳破气泡，上层用 95°C 蒸；用蒸锅的话，水微滚就好。

**为什么两层会分开？**
通常是因为糯米冷了才倒蛋浆。两层都热的时候倒，用叉子刮花糯米表面，等冷了再切。

**班兰糯米糕要蒸多久？**
18 厘米的模一共约 60 分钟：糯米用 100°C 蒸 30 分钟，班兰层用 95°C 蒸 30 分钟，不包括预热。

**怎么知道班兰层熟了？**
轻轻摇模具，中间应该整块一起动，不会像水一样晃。竹签插进中间，拔出来没有湿的蛋浆。有食物温度计的话，中间至少要 71°C，这是蛋类菜肴的安全温度。

**班兰糯米糕可以放多久？**
室温不超过 2 小时（包括冷却时间），冰箱 2 天。吃之前再蒸一下，糯米才会软。

**可以不加鸡蛋吗？**
不能直接从这份食谱里拿掉，因为鸡蛋帮助班兰层凝固。请用专门的无蛋食谱，通常粉会多一些。

**可以用盒装椰浆吗？**
可以。这份食谱用两盒 200 毫升的椰浆：120 毫升给糯米，280 毫升给班兰层。先摇一摇，让椰浆均匀。

## 更多 VATTI 烤箱食谱

- [蒸巧克力蛋糕](/zh/recipe/moist-chocolate-steamed-cake/)
- [清蒸鱼](/zh/recipe/steamed-fish-recipe/)
- [蒜蓉辣椒蒸金针菇](/zh/recipe/spicy-enoki-mushrooms-recipe-step-by-step-guide/)
- [黄梨饼，开口和卷形](/zh/recipe/pineapple-tart-recipe/)

## 总结

糯米沥干、压紧，蛋浆稍微煮稠，上层用较温和的蒸汽蒸：平滑和有孔的分别就在这里。蒸烤箱让这一步更容易，因为可以直接设定 95°C，不用猜火候。看看能蒸、能烤、也能空气炸的 [VATTI 嵌入式烤箱](/zh/combi-and-steam-oven-in-malaysia/)。

[比较 VATTI 蒸烤箱](/zh/combi-and-steam-oven-in-malaysia/)

## 参考资料

- VATTI，[VA05 使用说明书](https://cdn.vattimalaysia.com/2023/08/VA05-instruction-manual.pdf)（英文）：密封容器，第 3 页；使用步骤，第 10 页；开门前先暂停，第 18 页；蒸汽模式，第 19 页；蒸蛋糕，第 21 页；水箱和食物高度，第 24 至 25 页。
- VATTI，[VA06 使用说明书](https://cdn.vattimalaysia.com/2024/03/Megic-Series-Combi-Oven-VA06-Instruction-Manual.pdf)（英文）：密封容器，第 3 页；蒸汽量档位，第 9 页；使用步骤，第 11 至 12 页；蒸汽模式，第 21 页；蒸蛋糕，第 23 页；水箱和食物高度，第 26 至 27 页。
- 世界卫生组织，[Five keys to safer food](https://www.who.int/docs/librariesprovider2/default-document-library/5keys_en.pdf)（英文）：煮熟食物在室温下的时间。
- FoodSafety.gov，[Safe minimum internal temperatures](https://www.foodsafety.gov/food-safety-charts/safe-minimum-internal-temperatures)（英文）：蛋类菜肴的安全温度。', 2469, 7, 'Vatti Malaysia', NULL, '2027-01-01T18:10:00+08:00', '2027-01-01T18:10:00+08:00', 0, 1, 'zh-MY', 'kuih-seri-muka-recipe');
INSERT INTO article_category (article_id, category_id, is_primary) VALUES (193, (SELECT id FROM blog_category WHERE slug = 'recipe'), 1);

INSERT INTO recipe (id, article_id, position, name, description, prep_minutes, cook_minutes, total_minutes, yield_qty, yield_label, cuisine, meal_category, calories, notes, hero_image_id, appliance_md, keywords) VALUES
  (63, 193, 1, '班兰糯米糕（Kuih Seri Muka）',
   '椰香糯米蒸熟后压紧，上面是平滑的班兰蛋浆层。',
   210, 60, 270, '16', '16 块', '马来西亚', '甜点', NULL,
   '这些时间我们还没有在 VATTI 烤箱里测试过。上桌前请确认中间已经熟透：食物温度计要显示 71°C。准备时间包括浸泡 3 小时。切之前还要预留 1½ 至 2 小时冷却。没有蒸烤箱？用蒸锅中大火蒸糯米 30 分钟，班兰层转中小火蒸 25 至 30 分钟，锅盖包布，布角绑在上面，远离火。',
   NULL,
   '[VA05](/built-in-combi-oven-va05/) 或 [VA06](/vatti-magic-series-combi-oven-va06/) 蒸烤箱，中间的蒸汽模式：糯米 100°C，班兰层 95°C',
   '班兰糯米糕, 班兰糯米糕食谱, 班兰糯米糕做法, 香兰糯米糕, Kuih Seri Muka, Kuih Salat, 娘惹糕, 蒸糕');

INSERT INTO recipe_ingredient (recipe_id, position, text) VALUES
  (63, 1, '糯米层：糯米 300 克'),
  (63, 2, '糯米层：浓椰浆 120 毫升'),
  (63, 3, '糯米层：水 80 毫升'),
  (63, 4, '糯米层：盐 1 茶匙'),
  (63, 5, '糯米层：班兰叶 1 片，打结'),
  (63, 6, '班兰层：班兰叶 10 片，切段，加水 120 毫升，用搅拌机打烂'),
  (63, 7, '班兰层：大鸡蛋 2 个'),
  (63, 8, '班兰层：细砂糖 100 克'),
  (63, 9, '班兰层：盐 ¼ 茶匙'),
  (63, 10, '班兰层：普通面粉 50 克'),
  (63, 11, '班兰层：玉米粉 20 克'),
  (63, 12, '班兰层：浓椰浆 280 毫升'),
  (63, 13, '油少许，抹刮刀和刀用');

INSERT INTO recipe_step (recipe_id, position, text) VALUES
  (63, 1, '糯米洗净，浸泡 3 小时，放在筛网里沥 10 分钟。18 厘米方形模的底部铺香蕉叶或烘焙纸。'),
  (63, 2, '烤箱水箱加水到 MAX 线。选中间的蒸汽模式（91 至 100°C），设 100°C、30 分钟（VA06 蒸汽量选中），开始预热。'),
  (63, 3, '在模具里把糯米和 120 毫升椰浆、80 毫升水、1 茶匙盐拌匀，铺平，放上班兰叶。'),
  (63, 4, '烤箱预热好后，戴上隔热手套，开门时站远一点，因为会有热蒸汽冒出来。把模具放在第 3 层的烤架上，关门，按开始，蒸 30 分钟。如果烤箱已经自己开始，先按暂停再开门，放好后重新设定时间，再按开始。'),
  (63, 5, '同时，班兰叶加 120 毫升水，用搅拌机打烂，过滤，加水到 120 毫升。慢慢搅拌鸡蛋、糖和盐。加入两种粉和少许椰浆，搅到没有粉粒，再加入其余的椰浆和班兰汁。过滤到小锅里。'),
  (63, 6, '时间到后，戴上隔热手套，开门时站远一点。取出模具，夹一粒糯米稍微放凉再尝：中间还硬的话，用 100°C 再蒸 5 分钟。拿掉班兰叶，用抹油的刮刀压平压紧，再用叉子刮花表面。'),
  (63, 7, '水箱重新加水到 MAX 线，不要把水洒在还热的玻璃门上。同一个模式设 95°C、30 分钟，开始预热。'),
  (63, 8, '蛋浆用小火加热，不停搅拌，直到能裹住汤匙背，但还很容易倒出来，马上关火。'),
  (63, 9, '烤箱预热好后，把热蛋浆过滤，顺着汤匙背倒在还热的糯米上。戳破气泡。戴上隔热手套，开门时站远一点，因为会有热蒸汽冒出来。把模具放进第 3 层，关门，按开始，蒸 30 分钟。如果烤箱已经自己开始，先按暂停再开门，放好后重新设定 30 分钟，再按开始。'),
  (63, 10, '烤箱如果还在运行，先按暂停。戴上隔热手套，开门时站远一点，因为会有热蒸汽冒出来。测试蛋浆：中间不会像液体那样晃动，竹签插进中间，拔出来没有湿的蛋浆。如果还没熟，用 95°C 再蒸 5 分钟后重新测试。熟了就戴着隔热手套取出模具。'),
  (63, 11, '连模放在架上冷却 1½ 至 2 小时，再用抹油的刀切块。倒掉水箱里剩下的水，把烤箱内部擦干。');

-- Images: rows in the lead file.

UPDATE article SET featured_image_id = 9181, featured_image_alt = '香蕉叶上的班兰糯米糕切块，下层是白色糯米，上层是平滑的绿色班兰层。' WHERE id = 193 AND lang = 'zh-MY';
UPDATE recipe SET hero_image_id = 9181 WHERE id = 63;
UPDATE article SET body_md = replace(replace(replace(body_md,
  '## 糯米层怎么做才紧实、不湿软' || char(10) || char(10),
  '## 糯米层怎么做才紧实、不湿软' || char(10) || char(10) || '![用刮刀把蒸好的糯米在方形模里压平压紧。](https://cdn.vattimalaysia.com/2027/01/kuih-seri-muka-pressing-rice.webp)' || char(10) || char(10)),
  '## 班兰层怎么蒸才平滑没有孔' || char(10) || char(10),
  '## 班兰层怎么蒸才平滑没有孔' || char(10) || char(10) || '![绿色的班兰蛋浆顺着汤匙背倒在模具里的糯米层上。](https://cdn.vattimalaysia.com/2027/01/kuih-seri-muka-pouring-custard.webp)' || char(10) || char(10)),
  '## 班兰糯米糕常见的失败原因和解决方法' || char(10) || char(10),
  '## 班兰糯米糕常见的失败原因和解决方法' || char(10) || char(10) || '![并排的两块班兰糯米糕：一块表面平滑，另一块布满小孔。](https://cdn.vattimalaysia.com/2027/01/kuih-seri-muka-smooth-and-pitted.webp)' || char(10) || char(10))
  WHERE id = 193 AND lang = 'zh-MY';
INSERT INTO article_image (article_id, image_id, position) VALUES (193, 9182, 1), (193, 9183, 2), (193, 9184, 3);
