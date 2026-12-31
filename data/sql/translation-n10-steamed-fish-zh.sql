-- N10, steamed fish, Chinese edition (content schedule, November). Paired
-- with piece-n10-steamed-fish.sql (id 130) by translation_key
-- 'steamed-fish-recipe'; keeps the English path, as every zh-MY article does.
--
-- Keyword (keyword-map.sql, 2026-11-05): `清蒸鱼`, secondary `蒸鱼`,
-- competitor basis. Nothing measures on Ubersuggest MY zh. Malaysian Chinese
-- recipes rank under 清蒸鱼 and 家常蒸鱼 (Lee Kum Kee Malaysia, SanTaste,
-- Double Camel's Malaysian page), so the title carries 清蒸鱼. The Cantonese
-- style leads, as in the English; the lime style is 马来酸柑蒸鱼, the second card.
--
-- Same facts and method as the English. Product pages are English; N9 and the
-- oven category link to their Chinese editions. Simplified Chinese as written
-- in Malaysia (siakap 金目鲈, limau nipis 青柠, cili padi 指天椒).
--
-- Refreshed 2026-12-09 (improvement 31), ahead of the Chinese New Year peak.
-- Search Console (5 Nov to 7 Dec): 5,458 impressions at about 5 for 0.6% CTR;
-- 蒸鱼 984, 清蒸鱼 452, 清蒸鱼的做法 332, 蒸鱼食谱 313, 港蒸鱼做法 279, 蒸鱼要多久
-- 274, 蒸鱼时间 250, and the sauce (清蒸鱼汁做法 109, 清蒸鱼酱汁做法 108,
-- 港蒸鱼酱汁做法 107). Ubersuggest MY zh now measures 蒸鱼 1,600 (SD 40),
-- 清蒸鱼 480 (SD 46), 蒸鱼时间 390 (SD 31), 蒸鱼要多久 140, 港蒸鱼 140,
-- 清蒸鱼酱汁 110. The pages beside ours lead on the time by weight and the
-- sauce, so: the time answer in the first paragraph, title and meta; a
-- steaming time table by weight; a 清蒸鱼酱汁做法 section; a 清蒸鱼片 note; two
-- FAQs. Same blocks as the English and Malay editions.

INSERT INTO article (id, slug, path, section, title, h1, meta_description, body_md, word_count, reading_minutes, author, featured_image_id, published_at, modified_at, schema_disabled, is_published, lang, translation_key, featured_image_alt)
VALUES (132, 'steamed-fish-recipe', 'recipe/steamed-fish-recipe', 'recipe',
'清蒸鱼做法：蒸鱼时间表与港式蒸鱼酱汁',
'清蒸鱼做法：蒸鱼要多久、酱汁怎么调，用蒸烤箱来蒸',
'蒸鱼要多久？600 至 700 克的整条鱼大约蒸 10 至 12 分钟。附按重量的蒸鱼时间表、港式清蒸鱼酱汁做法和马来酸柑蒸鱼，蒸烤箱和炒锅都能蒸。',
'蒸鱼要多久？600 至 700 克的整条金目鲈或红鱼，用蒸烤箱最高蒸汽档或大火，大约蒸 10 至 12 分钟；鱼片或鲳鱼这类薄身的鱼，6 至 8 分钟。多蒸几分钟，鱼肉就又干又紧；蒸不够，肉又粘着骨头。这一页有按重量排的蒸鱼时间表、两种酱汁的调法，以及两道食谱：配豉油、姜丝和葱丝的港式清蒸鱼，和加青柠与指天椒的马来酸柑蒸鱼，蒸烤箱和炒锅的蒸法都有。

### 一览

- **鱼：**一条 600 至 700 克的金目鲈（siakap）或红鱼，够 3 至 4 人吃。
- **时间：**这个大小的鱼，大约蒸 10 至 12 分钟；其他大小看下面的蒸鱼时间表。
- **熟了的样子：**最厚的部位、靠近鱼头的地方，鱼肉全白，一拨就离骨。
- **蒸烤箱设定：**最高的蒸汽档。

## 怎么选鱼

肉质结实的白肉鱼都适合。**金目鲈**（siakap）是马来西亚最常见的选择。**红鱼**和**石斑**肉更结实、更鲜甜；**鲳鱼**较薄，熟得快一两分钟。请鱼贩帮你去鳞去肚。新鲜的鱼眼睛清亮、鱼鳃鲜红，按下去鱼肉会弹回来。

鱼身最厚处超过 3 厘米的话，在两面各斜切两三刀，切到骨头。蒸汽更快进到中间，厚的部位和鱼尾就能同时熟。

## 蒸鱼要多久：按重量看蒸鱼时间

看鱼的重量，也看最厚的部位有多厚。下面的时间，从鱼放进已经充满蒸汽、开到最高蒸汽档的蒸烤箱算起；用炒锅的话，从鱼放到大滚水上方的蒸架上算起。

| 鱼 | 大小 | 蒸的时间 |
|---|---|---|
| 鱼片 | 约 2 厘米厚 | 6 至 8 分钟 |
| 鲳鱼等薄身整条鱼 | 300 至 400 克 | 6 至 8 分钟 |
| 小条整鱼 | 400 至 600 克 | 8 至 10 分钟 |
| 金目鲈或红鱼 | 600 至 700 克 | 10 至 12 分钟 |
| 大条整鱼 | 700 克至 1 公斤 | 12 至 15 分钟 |
| 厚身石斑 | 1 公斤以上 | 15 至 18 分钟 |

先按最短的时间检查。用叉子插进靠近鱼头、最厚部位的刀口：鱼肉要全白，一拨就离骨；还有点透明的话，再蒸 2 分钟。鱼身超过 3 厘米厚，就要像上面说的斜切几刀，不然鱼尾干了，中间还没熟。这些是这道菜的烹调时间，不是 VATTI 华帝公布的数据。最高蒸汽档的默认温度，VA05 是 110°C，VA06 是 120°C，两款都可以在 101 至 120°C 之间调整。

**清蒸鱼片：**鱼片带皮的一面朝下，在垫了几片姜的碟子上平铺一层。厚薄切得一样，才会一起熟。

## 清蒸鱼酱汁做法

两种酱汁都是倒掉蒸鱼水之后才加，汁才不会被冲淡。

- **港式蒸鱼酱汁：**生抽 3 汤匙、水 3 汤匙、糖 1 茶匙、麻油 1 茶匙，加热到糖溶化，也就是生抽和水一比一。想淡一点，用生抽 2 汤匙、水 4 汤匙；想更鲜，用鸡汤代替水。先把热油淋在姜丝和葱丝上，再把豉油汁淋在鱼的四周，不要淋在姜葱上。
- **马来酸柑蒸鱼汤汁：**鸡汤或清水 150 毫升，加蒜末、指天椒、鱼露 2 汤匙和糖 1 汤匙煮滚，熄火后再拌入 4 至 5 粒青柠的汁。淋之前先试味：先酸，再咸，后辣。

## 为什么用蒸烤箱蒸

在炉头上蒸，鱼放在滚水上、盖上锅盖。热从下面来，水可能烧干，锅盖上的水汽滴到鱼身上，把汁冲淡。用蒸烤箱，蒸汽充满整个箱体，鱼四面受热均匀。

两款 VATTI 华帝蒸烤箱都能蒸：[VA05](/built-in-combi-oven-va05/) 有低、中、高三种蒸汽模式，[VA06](/vatti-magic-series-combi-oven-va06/) 有三种蒸汽模式和 1.3 L 水箱，VATTI 华帝也标明它不滴水。蒸鱼用最高档。我们的[蒸烤箱有必要买吗](/zh/buying-guide/what-is-a-steam-oven/)指南说明它怎么运作、还能做什么。

[![VATTI 华帝 VA05 蒸烤箱](https://cdn.vattimalaysia.com/2026/08/built-in-combi-oven-va05-front.webp)](/built-in-combi-oven-va05/)
[![VATTI 华帝 VA06 蒸烤箱](https://cdn.vattimalaysia.com/2026/08/vatti-magic-series-combi-oven-va06-front.webp)](/vatti-magic-series-combi-oven-va06/)

## 港式清蒸鱼

港式做法重在鱼本身：蒸的时间短，倒掉蒸出来的水，再铺上新鲜姜丝和葱丝，淋热油和清淡的豉油汁。农历新年团圆饭上，整条清蒸鱼寓意年年有余，蒸好后连头带尾整条上桌。材料和步骤在下面第一张食谱卡里。

三个关键：

- **倒掉蒸鱼水。**腥味都在那里，加酱汁前先倒掉。
- **新鲜的香料放上面。**鱼垫着老姜和葱段蒸，蒸好后丢掉，再铺上新切的姜丝、葱丝。
- **热油要够热。**油烧到冒烟前，淋在姜丝和葱丝上，“滋”一声，香味就出来了。

## 马来酸柑蒸鱼

马来酸柑蒸鱼（ikan stim limau）又酸又辣：鱼和香茅、姜一起蒸，再淋上用青柠汁、蒜末、指天椒和鱼露煮成的热汤汁。它和泰式青柠蒸鱼很接近，做法也一样。材料和步骤在下面第二张食谱卡里。

![马来酸柑蒸鱼：一整条金目鲈泡在清澈的青柠辣椒汤汁里，上面有芫荽、蒜末、指天椒和青柠片。](https://cdn.vattimalaysia.com/2026/11/ikan-stim-limau.webp)

青柠汁要离火再加。青柠汁一煮就会变苦，所以先把汤汁煮热，倒在鱼上之前才挤进青柠汁。

## 蒸鱼常见问题

**鱼要蒸多久？**
600 至 700 克的整条鱼，用最大蒸汽蒸大约 10 至 12 分钟；鱼片或鲳鱼这类薄身的鱼，6 至 8 分钟。看靠近鱼头最厚的部位：鱼肉要全白，一拨就离骨。其他大小看上面的蒸鱼时间表：从鱼片的 6 分钟，到大条石斑的 18 分钟。

**蒸鱼要等水滚了才放吗？**
要。蒸汽足了才放鱼：炒锅里的水要大滚，蒸烤箱要先用最高蒸汽档预热好。蒸汽还没上来就放鱼，鱼会熟得慢又不均匀，时间表里的时间也就不准了。

**清蒸鱼酱汁怎么调？**
港式的做法是生抽和水一比一：生抽 3 汤匙、水 3 汤匙，加糖 1 茶匙和麻油 1 茶匙，加热到糖溶化。倒掉蒸鱼水、把热油淋在姜丝和葱丝上之后，再把酱汁淋在鱼的四周。

**没有蒸笼可以蒸鱼吗？**
可以。用炒锅的话，把碟子架在滚水上方的蒸架上，盖好大火蒸。用蒸烤箱的话，把碟子放在托盘上，用最高的蒸汽档。

**为什么我的蒸鱼有腥味？**
通常是因为蒸鱼水一起上桌了。把它倒掉，鱼下面垫姜和葱再蒸。最重要的还是鱼要新鲜。

**冷冻鱼可以直接蒸吗？**
先放冰箱解冻，再抹干。直接从冷冻状态蒸，外面会过熟，中间还没熟。

**哪种鱼最适合清蒸？**
金目鲈最常见。红鱼和石斑肉更结实、更鲜甜；鲳鱼较薄，熟得较快。

## 总结

蒸鱼靠的是新鲜的鱼、短时间的蒸，以及最后才加的酱汁。用蒸烤箱几乎不会失手：蒸汽充满整个箱体，鱼受热均匀。看看 [VATTI 华帝蒸烤箱](/zh/combi-and-steam-oven-in-malaysia/)，或读读[蒸烤箱有必要买吗](/zh/buying-guide/what-is-a-steam-oven/)，看看它还能做什么。

[比较 VATTI 华帝蒸烤箱](/zh/combi-and-steam-oven-in-malaysia/)
', 1700, 5, 'Vatti Malaysia', 9114, '2026-11-05T20:00:00+08:00', '2026-12-09T12:00:00+08:00', 0, 1, 'zh-MY', 'steamed-fish-recipe',
'一整条港式清蒸金目鲈放在白色碟子上，铺着姜丝、葱丝和红辣椒丝，泡在清淡的豉油里，旁边有一碗白饭。');
INSERT INTO article_category (article_id, category_id, is_primary) VALUES (132, (SELECT id FROM blog_category WHERE slug = 'recipe'), 1);
INSERT INTO article_image (article_id, image_id, position) VALUES (132, 9115, 1);

INSERT INTO recipe (id, article_id, position, name, description, prep_minutes, cook_minutes, total_minutes, yield_qty, yield_label, cuisine, meal_category, calories, notes, hero_image_id) VALUES
  (21, 132, 1, '港式清蒸鱼',
   '整条鱼蒸到刚熟，再铺上新鲜姜丝、葱丝，淋上热油和清淡的豉油汁。',
   15, 15, 30, '4', '3 至 4 人份', '粤菜、马来西亚', '主菜', NULL,
   '没有蒸烤箱？把碟子架在炒锅里大滚水上方的蒸架上，盖好大火蒸同样的时间。鲳鱼或鱼片蒸 6 至 8 分钟。',
   9114),
  (22, 132, 2, '马来酸柑蒸鱼（Ikan Stim Limau）',
   '整条鱼和香茅、姜一起蒸，再淋上青柠汁、蒜末、指天椒和鱼露煮成的热汤汁。',
   15, 15, 30, '4', '3 至 4 人份', '马来西亚', '主菜', NULL,
   '没有蒸烤箱？把碟子架在炒锅里大滚水上方的蒸架上，盖好大火蒸同样的时间。淋汁前先试味：先酸，再咸，后辣。',
   9115);

INSERT INTO recipe_ingredient (recipe_id, position, text) VALUES
  (21, 1, '金目鲈（siakap）或红鱼 1 条，600 至 700 克，去鳞去肚'),
  (21, 2, '老姜 4 厘米，切片，蒸鱼时垫底'),
  (21, 3, '青葱 3 根，2 根切段垫底，1 根切细丝'),
  (21, 4, '嫩姜 3 厘米，切细丝，铺面'),
  (21, 5, '红辣椒 1 条，切细丝（可选）'),
  (21, 6, '芫荽少许（可选）'),
  (21, 7, '生抽 3 汤匙'),
  (21, 8, '糖 1 茶匙'),
  (21, 9, '水 3 汤匙'),
  (21, 10, '麻油 1 茶匙'),
  (21, 11, '食油 3 汤匙'),
  (22, 1, '金目鲈（siakap）1 条，600 至 700 克，去鳞去肚'),
  (22, 2, '香茅 2 根，拍扁'),
  (22, 3, '姜 3 厘米，切片'),
  (22, 4, '蒜头 6 瓣，剁碎'),
  (22, 5, '指天椒（cili padi）6 至 8 条，切碎'),
  (22, 6, '青柠（limau nipis）4 至 5 粒，挤汁，另留几片装饰'),
  (22, 7, '鱼露 2 汤匙'),
  (22, 8, '糖 1 汤匙'),
  (22, 9, '鸡汤或清水 150 毫升'),
  (22, 10, '芫荽或唐芹一把，切碎');

INSERT INTO recipe_step (recipe_id, position, text) VALUES
  (21, 1, '把蒸烤箱的水箱加满，用最高蒸汽档预热。'),
  (21, 2, '鱼洗净，里外抹干，鱼身厚的话两面各斜切两三刀。'),
  (21, 3, '耐热碟上铺老姜片和葱段，把鱼放在上面。'),
  (21, 4, '把碟子放在托盘上蒸 10 至 12 分钟，蒸到最厚处鱼肉全白、一拨就离骨。'),
  (21, 5, '同时把生抽、糖、水和麻油放进小锅加热，煮到糖溶化。'),
  (21, 6, '取出碟子，倒掉蒸鱼水，丢掉垫底的姜片和葱段。'),
  (21, 7, '把嫩姜丝、葱丝和辣椒丝铺在鱼上。'),
  (21, 8, '食油烧到冒烟前，淋在姜丝和葱丝上，让它“滋滋”作响。'),
  (21, 9, '把热豉油汁淋在鱼的四周，放上芫荽，配白饭马上上桌。'),
  (22, 1, '把蒸烤箱的水箱加满，用最高蒸汽档预热。'),
  (22, 2, '鱼洗净抹干，两面各斜切两三刀。'),
  (22, 3, '深一点的耐热碟上铺香茅和姜片，把鱼放在上面。'),
  (22, 4, '把碟子放在托盘上蒸 10 至 12 分钟，蒸到最厚处鱼肉全白。'),
  (22, 5, '同时把鸡汤、蒜末、指天椒、鱼露和糖煮滚，然后熄火。'),
  (22, 6, '离火后把青柠汁拌进热汤汁里，试试酸、咸、辣够不够。'),
  (22, 7, '取出碟子，倒掉蒸鱼水，拿走香茅和姜片。'),
  (22, 8, '把热的青柠汤汁淋在鱼上，撒上芫荽和青柠片，马上上桌。');

-- Appliance line ("Cooked in") and Recipe keywords, 2026-11-26. See refresh-recipes-2026-11.sql.
UPDATE recipe SET appliance_md = '[VA05](/built-in-combi-oven-va05/) 或 [VA06](/vatti-magic-series-combi-oven-va06/) 蒸烤一体机，最高蒸汽档', keywords = '清蒸鱼, 港式清蒸鱼, 清蒸鱼做法, 蒸鱼时间, 港式蒸鱼酱汁, 蒸烤箱食谱' WHERE id = 21;
UPDATE recipe SET appliance_md = '[VA05](/built-in-combi-oven-va05/) 或 [VA06](/vatti-magic-series-combi-oven-va06/) 蒸烤一体机，最高蒸汽档', keywords = '酸柑蒸鱼, 泰式柠檬蒸鱼, ikan stim limau, 蒸烤箱食谱' WHERE id = 22;
