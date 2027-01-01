-- Electric hob category page, Chinese edition: /zh/electric-hob-in-malaysia/. The
-- category row, its products and the publish switch are in
-- second-category-electric-hob.sql.
--
-- Keyword (keyword-map.sql, 1 Jan 2027): 电炉 480 (SD 62), 电陶炉 210 (SD 60).
-- Malaysian sellers title built-in models 嵌入式电炉 (ltlglobal.com.my).
--
-- Results page (Firecrawl KL): Facebook shop posts, a brand FAQ, a supplier's product
-- list, marketplaces. VATTI's own gas hob page shows for the built-in query.
--
-- Same facts, table, FAQ and products as the English.

INSERT INTO product_category_i18n
  (category_id, lang, slug, name, h1, seo_title, meta_description, intro_md, overview_md, signature_image_alt) VALUES
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'zh-MY', 'electric-hob-in-malaysia', '电炉',
   '嵌入式电炉：电陶炉，或电磁炉加电陶炉',
   '嵌入式电炉马来西亚 | VATTI 华帝电陶炉与电磁炉',
   '比较 VATTI 华帝三款嵌入式电炉：电陶炉，或电磁炉加电陶炉，两个、三个或五个炉区。逐款列出功率、宽度和台面开孔尺寸。',
   '三款嵌入式电炉，玻璃面平整，没有明火。两款是电陶炉，分别有三个和五个炉区；另一款一边是电磁炉区，一边是电陶炉区。选哪一款，先看您家里的锅和台面开孔。',
   '## VATTI 华帝的三款嵌入式电炉

电炉用电加热锅，不用明火。这三款都要嵌入台面安装。VATTI 华帝不卖可移动的台式电炉。

| 型号 | 类型 | 炉区 | 宽度 | 台面开孔（宽 x 深） | 各炉区功率 |
| --- | --- | --- | --- | --- | --- |
| [VH-IC9-LA](/vatti-cooker-hob-vh-ic9-la/) | 混合炉：电磁炉加电陶炉 | 2 | 750 mm | 720 x 390 mm | 电磁炉 2,000 W，加强模式 2,300 W；电陶炉 1,000 至 2,200 W |
| [ER3601T](/ceramic-cooker-hob-er3601t/) | 电陶炉 | 3 | 580 mm | 560 x 490 mm | 1,200 W；1,800 W；1,000 或 2,200 W |
| [ER5902T](/ceramic-cooker-hob-er5902t/) | 电陶炉 | 5 | 900 mm | 880 x 495 mm | 两个 1,200 W；1,800 W；700 或 1,700 W；1,000 或 2,200 W |

VH-IC9-LA 的左边是电磁炉区，右边是电陶炉区。ER3601T 和 ER5902T 上有两个功率的炉区，可以按锅的大小切换。尺寸来自 VATTI 2026 年产品目录。下单前，请让[经销商](/store-locations/)先核对您家台面的开孔。

## 电炉还是煤气炉？

不想要明火，平时多是煮汤、蒸、慢炖，或用平底锅煎炸，就选电炉。几乎每晚都用圆底镬大火快炒，或停电时也要能煮，就选煤气炉，可以看我们的[嵌入式煤气炉](/zh/cooker-hob-in-malaysia/)。家里有干湿两个厨房，也可以两种都装：湿厨房用煤气炉，干厨房用电炉。',
   '石材台面上的 VATTI VH-IC9-LA，左边是电磁炉区，右边是电陶炉区。');

-- The bullets the lead-model band prints. Only that band reads this table.
INSERT INTO product_spec_i18n (product_id, position, lang, raw_text)
SELECT p.id, v.column1, 'zh-MY', v.column2 FROM product p, (VALUES
  (3, '全触控面板'),
  (4, '烹饪定时'),
  (5, '智能联动（适用于指定抽油烟机型号）'),
  (6, '手机应用程序控制'),
  (7, '童锁')) v
 WHERE p.slug = 'vatti-cooker-hob-vh-ic9-la';

INSERT INTO category_guide (category_id, lang, position, heading, body_md, figure, figure_unit) VALUES
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'zh-MY', 1, '先看台面开孔',
   '哪一款装得下，台面开孔最快给出答案。开孔宽度：ER3601T 是 560 mm，VH-IC9-LA 是 720 mm，ER5902T 是 880 mm。新台面可以按任何一款来开孔，已有的开孔就必须对得上。', '560-880', 'mm'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'zh-MY', 2, '锅要配合炉区',
   'ER3601T 和 ER5902T 的说明书要求锅底直径比玻璃上的圆圈大 25 mm，所以 200 mm 的炉区要配锅底 225 mm 的锅。锅底要厚、光滑、完全平整。', '25', 'mm'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'zh-MY', 3, '电陶炉：锅不需要有磁性',
   '发热元件先把玻璃加热，玻璃再把锅加热。平底的铝锅和铜锅都能用。ER3601T 和 ER5902T 不要用铸铁锅或锅底粗糙的锅，说明书写明会刮花炉面。玻璃锅或砂煲，要厂家注明适用电陶炉才可以用。', NULL, NULL),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'zh-MY', 4, '电磁炉：更快，但要用对锅',
   '磁场直接加热锅，所以比电陶炉更快煮滚，调小火时也马上有反应。锅底要平，还要吸得住磁铁。怎么测试家里的锅，可以看[电磁炉可以用什么锅](/zh/buying-guide/induction-cookware/)。', NULL, NULL),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'zh-MY', 5, '混合炉：两种炉区各一个',
   '家里两种锅都有，适合选 VH-IC9-LA：要快就用电磁炉区，没有磁性的平底锅就放电陶炉区。VATTI 还没有公布这一款的适用锅具清单，想放铸铁锅，请先问我们。', NULL, NULL),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'zh-MY', 6, '两个、三个还是五个炉区',
   '两个炉区适合小家庭或干厨房，三个足够应付大多数家常菜。900 mm 宽的 ER5902T 有五个炉区，可以同时煮几道菜。想比较速度、能源和火力控制，可以看[电炉和电磁炉的区别](/zh/buying-guide/difference-between-induction-and-electric-cooker/)。', NULL, NULL);

INSERT INTO category_reason (category_id, lang, position, title, body_md, icon) VALUES
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'zh-MY', 1, '每一款都有三重保护',
   '童锁、过热断电和余热提示，三款都有。余热灯熄灭后，玻璃仍可能烫伤人，请等它完全凉了再碰。', 'safety'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'zh-MY', 2, '触控操作，附定时',
   '三款都是全触控面板，都有烹饪定时，没有旋钮，不用绕着擦。', 'controls'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'zh-MY', 3, '炉区大小可以切换',
   'ER3601T 的双圈炉区，小锅用 1,000 W，大锅用 2,200 W。ER5902T 有两个双圈炉区。', 'power'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'zh-MY', 4, '加强模式，更快煮滚',
   'VH-IC9-LA 的电磁炉区是 2,000 W，加强模式可达 2,300 W。', 'heat'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'zh-MY', 5, '玻璃面平整好擦',
   '等玻璃凉了再擦。VH-IC9-LA 还有清洁模式，会把触控键锁住 20 秒。', 'clean'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'zh-MY', 6, '用手机查看炉子',
   'VH-IC9-LA 连上 Wi-Fi 并配对后，可以在应用程序里看每个炉区的状态，也能和指定的 VATTI 抽油烟机联动。', 'smart');

INSERT INTO category_faq (category_id, lang, position, question, answer_md) VALUES
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'zh-MY', 1, '电炉和电磁炉一样吗？',
   '不一定。电磁炉是电炉的其中一种。店里说的“电炉”，通常是指电陶炉，发热元件在玻璃下面。怎么分辨，可以看[电炉和电磁炉的区别](/zh/buying-guide/difference-between-induction-and-electric-cooker/)。'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'zh-MY', 2, '家里现有的锅可以用在电炉上吗？',
   '先看锅底，一定要平、要光滑。电陶炉区不需要有磁性的锅，但 ER3601T 和 ER5902T 千万不要用铸铁锅。电磁炉区要用吸得住磁铁的锅。哪种锅适合哪种炉区，可以看[电炉和电磁炉的区别](/zh/buying-guide/difference-between-induction-and-electric-cooker/)里的对照表。'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'zh-MY', 3, '电炉可以用炒锅吗？',
   '锅底平而光滑的炒锅才可以。圆底镬只有一小点碰到玻璃，大部分锅身热不起来。放在电磁炉区，还要吸得住磁铁。ER3601T 和 ER5902T 不要用铸铁炒锅。如果几乎每晚都用圆底镬，请选[煤气炉](/zh/cooker-hob-in-malaysia/)。'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'zh-MY', 4, '嵌入式电炉的台面开孔要多大？',
   '看型号。宽乘深，ER3601T 是 560 x 490 mm，VH-IC9-LA 是 720 x 390 mm，ER5902T 是 880 x 495 mm。上面的玻璃比开孔宽：分别是 580、750 和 900 mm。'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'zh-MY', 5, '电炉安全吗？',
   '电炉没有明火，也不用煤气，但玻璃会烫伤人。电陶炉区关掉后还会热很久。电磁炉区的热来自锅，通常凉得比较快，但一样会烫伤。余热灯熄灭后，也要小心。'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'zh-MY', 6, '电炉怎么清洁？',
   '等玻璃凉了再擦。ER3601T 和 ER5902T 不要用去污粉、钢丝球、烤箱清洁喷雾或蒸汽清洁机。这两款上的糖渍是例外，不要等：先关掉炉区，趁还温热时用随机附送的刮刀刮掉，凉了之后可能再也清不掉。手指不要碰到玻璃。'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'zh-MY', 7, 'VATTI 华帝有卖台式电炉吗？',
   '没有。三款电炉都是嵌入台面安装的。如果您想要可以移动或收起来的炉子，这几款不适合。'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'zh-MY', 8, '保修多久？在哪里买？',
   '炉具保修两年，适用于向授权经销商购买的原买家，购买时请到 [VATTI eWarranty](/vatti-ewarranty/) 登记。VATTI 马来西亚不在网上直接销售，请在[经销商名录](/store-locations/)里找最近的一家。');
