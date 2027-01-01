-- N17, hood and hob, Simplified Chinese edition (content schedule, December),
-- for Malaysian Chinese readers. Follows the English outline in
-- piece-n17-hood-and-hob.sql (id 159) model for model and figure for figure,
-- written in Chinese rather than translated line by line. Paired with the
-- English and Malay editions by translation_key 'hood-and-hob'.
--
-- Keyword (keyword-map.sql, 2026-12-05): 烟灶搭配, competitor-based; secondary
-- 烟灶套装 and 烟灶联动. Ubersuggest MY zh holds no SERP or figure for 烟灶搭配,
-- 烟机灶具搭配 or 烟灶套装. The Chinese results that rank for the pairing are
-- buying guides titled 烟机灶具选购攻略 and marketplace listings titled
-- 烟灶套装 / 烟灶套餐, which carry 烟灶联动 as a feature; the one Malaysian page
-- found is a brand's hood and hob bundle. 抽油烟机 and 煤气炉 stay in the body as
-- the everyday words, not in the lead: the Chinese category pages hold them.
--
-- Same outline, models, figures, tables, FAQs and images as the English.
-- Product pages keep their English URLs; the categories and the guides point
-- at their Chinese editions. The English sentence linking the English-only
-- hood size tip is left out. No price, running cost or installation copy.
-- Image 9140 is shared with the English, so the Chinese alt goes in
-- featured_image_alt.

INSERT INTO article (id, slug, path, section, title, h1, meta_description, body_md, word_count, reading_minutes, author, featured_image_id, published_at, modified_at, schema_disabled, is_published, lang, translation_key, featured_image_alt)
VALUES (161, 'hood-and-hob', 'buying-guide/hood-and-hob', 'buying-guide',
'烟灶搭配指南：抽油烟机和炉具怎么配才对',
'烟灶搭配：抽油烟机怎么配合你的炉具',
'烟灶搭配看三件事：宽度、炉具火力和油烟往哪里排。按厨房类型推荐五组 VATTI 华帝烟灶套装组合，每组都附上官方数字。',
'烟灶搭配要看三件事：抽油烟机至少和炉具一样宽，吸力要跟得上炉具最猛的炉头，还要决定油烟是走排烟管排出去，还是内循环过滤后回到厨房。宽度在 VATTI 华帝很简单：每一款 VATTI 抽油烟机都是 90 cm 机型，宽 895 至 898 mm，而每一款 VATTI 炉具宽 580 至 900 mm。真正拉开差距的是火力。炒锅用的炉头有 5 至 6 kW，冒出的油烟和热气远多于电陶炉，上面那台抽油烟机就应该按这个来选。

### 简短回答

- **宽度：**抽油烟机至少要和炉具一样宽。每款 VATTI 抽油烟机宽 895 至 898 mm；VATTI 十二款炉具中有十款比它窄，最宽的两款 C830G 和 ER5902T 宽 900 mm，同属 90 cm。
- **火力：**炉具火力越猛，抽油烟机需要的风量越大。VATTI 煤气炉最猛的炉头火力由 4.5 至 6.0 kW；VATTI 抽油烟机风量由 1,860 至 3,690 m³/h。
- **排烟：**每款 VATTI 抽油烟机都可以接排烟管或内循环使用。天天猛火爆炒的大火力煤气炉，在大楼允许的情况下最好接排烟管。
- **联动：**[V929](/vatti-aetheris-series-cooker-hood-v929/) 抽油烟机和 [C836G](/vatti-flexi-hob-c836g/) 煤气炉，是 VATTI 指明的 Smart Auto Link 烟灶联动组合：炉具一点火，抽油烟机就自动启动。

[请在 WhatsApp 问我们哪一组适合你](https://wa.me/60123366082)

## 1. 先配宽度

抽油烟机只能吸走它覆盖范围内的油烟。外侧炉头的油烟从炉具两边往上冒，抽油烟机比炉具窄，油烟就会从旁边溜走，电机再强也没用。原则很简单：**抽油烟机至少和炉具一样宽，稍微宽一点更好。**

每款 VATTI 抽油烟机宽 895 至 898 mm，所以要看的只是它能盖住多少炉具。以 896 mm 的 VATTI 抽油烟机为准：

| 炉具 | 类型 | 炉具宽度 | 火力 | 与 896 mm 抽油烟机相比 |
| --- | --- | --- | --- | --- |
| [C830G](/vatti-3-burner-gas-hob-c830g/) | 煤气炉，3 炉头 | 900 mm | 6.0 kW | 同属 90 cm（炉具宽 4 mm） |
| [ER5902T](/ceramic-cooker-hob-er5902t/) | 电陶炉，5 炉区 | 900 mm | 每区 700 至 2,200 W | 同属 90 cm（炉具宽 4 mm） |
| [C836G](/vatti-flexi-hob-c836g/) | 煤气炉，2 炉头 | 860 mm | 5.5 kW | 抽油烟机宽 36 mm |
| [C861G](/vatti-magic-series-cooker-hob-c861g/) | 煤气炉，2 炉头 | 820 mm | 4.8 kW | 抽油烟机宽 76 mm |
| [C720S](/professional-series-c720s/) | 煤气炉，3 炉头 | 780 mm | 5.2 kW | 抽油烟机宽 116 mm |
| [C822G](/vatti-flexi-hob-c822g/) | 煤气炉，2 炉头 | 780 mm | 5.2 kW | 抽油烟机宽 116 mm |
| [C835G](/vatti-ai-hob-c835g/) | 煤气炉，2 炉头 | 780 mm | 4.5 kW | 抽油烟机宽 116 mm |
| [M822G](/vatti-oylimpic-hob-m822g/) | 煤气炉加红外线 | 780 mm | 4.5 kW，另有 3.8 kW 红外线 | 抽油烟机宽 116 mm |
| [C821G](/professional-series-c821g/) | 煤气炉，2 炉头 | 750 mm | 4.8 kW | 抽油烟机宽 146 mm |
| [C823G](/vatti-flexi-hob-c823g/) | 煤气炉，2 炉头 | 750 mm | 4.8 kW | 抽油烟机宽 146 mm |
| [VH-IC9-LA](/vatti-cooker-hob-vh-ic9-la/) | 电磁炉加电陶炉 | 750 mm | 电磁炉区 2,000 / 2,300 W | 抽油烟机宽 146 mm |
| [ER3601T](/ceramic-cooker-hob-er3601t/) | 电陶炉，3 炉区 | 580 mm | 每区 1,000 至 2,200 W | 抽油烟机宽 316 mm |

宽度取自每款型号的官方尺寸图。其他系列的抽油烟机尺寸和测量方法，请看我们的[抽油烟机尺寸指南](/tips-tricks/how-to-measure-suction-power/)（英文）。

## 2. 再配吸力和火力

宽度决定抽油烟机在哪里接住油烟，火力决定油烟有多少。煤气炉开到最大火炒锅，冒出的热气、水汽和油雾，比电陶炉上慢慢炖的一锅汤快得多；应付得了后者的抽油烟机，不一定应付得了前者。

VATTI 煤气炉最猛的炉头火力由 **4.5 kW 至 6.0 kW**，电陶炉和电磁炉每区 **700 W 至 2,300 W**。VATTI 抽油烟机的风量由 **1,860 至 3,690 m³/h**，静压 **420 至 1,700 Pa**，油脂分离率 **85% 至 95%**。VATTI 没有公布两者之间的换算公式，所以先看炉具，再看抽油烟机上对应的那个数字：

| 你的炉具 | 抽油烟机看这个数字 | 这一项领先的 VATTI 抽油烟机 |
| --- | --- | --- |
| 煤气炉，5 kW 以上，天天炒锅 | 风量和油脂分离率 | [V960](/vatti-stellar-series-cooker-hood-v960/) 3,690 m³/h、[V938](/vatti-hidden-series-range-hood-v938/) 3,650 m³/h、[V919](/vatti-magic-series-cooker-hood-v919/) 3,050 m³/h；[V959](/vatti-cooker-hood-v959/) 油脂分离率 95% |
| 煤气炉，4.5 至 4.8 kW，日常煮食 | 风量，再按噪音和功能选 | [V997](/vatti-range-hood-v997/) 2,800 m³/h、48 dB，[V999](/athena-series-lifting-type-range-hood-v999/) 2,500 m³/h |
| 电陶炉或电磁炉 | 噪音和油脂分离率 | [V929](/vatti-aetheris-series-cooker-hood-v929/) 46.5 dB，最安静的 VATTI 抽油烟机 |
| 任何炉具，烟管长或共用 | 静压 | V960 1,700 Pa、V938 1,600 Pa |

电炉没有明火，往上冒的热气较少，但锅里的食物一样会冒烟：在电磁炉上煎炸，和在煤气炉上一样需要抽油烟机。电炉有哪几种，可以看[电炉和电磁炉的区别](/zh/buying-guide/difference-between-induction-and-electric-cooker/)。

## 3. 决定油烟往哪里去：接排烟管还是内循环

接排烟管的抽油烟机把油烟排到室外；内循环（无烟管）抽油烟机把空气过滤后送回厨房。每款 VATTI 抽油烟机都可以**接排烟管或内循环**使用：内循环时，出风口装上蜂窝状内循环滤网代替排烟管。滤网呈圆形，直径约 200 mm、高 215 mm，专为厨房墙壁不能打孔的公寓而设计。

![VATTI 华帝蜂窝状内循环滤网，黑色圆柱形网罩，旁边是尺寸图：顶部直径 200 mm，底部 170 mm，高 215 mm。](https://cdn.vattimalaysia.com/2026/11/hood-honeycomb-filter-photo-and-size.webp)

这个选择会改变烟灶搭配。内循环能去掉油脂和气味，但热气和水汽会回到厨房，所以炉具火力越猛，接排烟管就越值得。内循环时，油脂分离率和噪音比静压更重要；高楼接排烟管时，静压最重要。两者的分别请看[免打孔抽油烟机指南](/zh/buying-guide/which-is-better-ducted-or-ductless-range-hood/)。

## 4. 烟灶联动：一点火就启动

部分 VATTI 抽油烟机和炉具具备 **Smart Auto Link 烟灶联动**：炉具一点火，抽油烟机就自动启动，第一分钟的油烟也不会错过。VATTI 在以下型号列出此功能，注明适用于另一方的“指定型号”：

- **抽油烟机：**[V929](/vatti-aetheris-series-cooker-hood-v929/)、[V938](/vatti-hidden-series-range-hood-v938/)、[V959](/vatti-cooker-hood-v959/)、[V960](/vatti-stellar-series-cooker-hood-v960/) 和 [V997](/vatti-range-hood-v997/)。
- **炉具：**[C836G](/vatti-flexi-hob-c836g/) 和 [VH-IC9-LA](/vatti-cooker-hob-vh-ic9-la/)。

VATTI 唯一指明的组合是 **V929 配 C836G**。其他组合，购买前请先[问我们](https://wa.me/60123366082)。没有联动，任何一款 VATTI 抽油烟机照样能吸走任何炉具的油烟，只是要用手按开，或者在每款 VATTI 抽油烟机都有的手势感应前挥一挥手。

## 按厨房类型推荐 VATTI 烟灶搭配

五组搭配，每组都按宽度、火力和排烟方式配对。所有数字都是 VATTI 为该型号公布的数字。

| 厨房 | 炉具 | 抽油烟机 | 为什么这样配 |
| --- | --- | --- | --- |
| 湿厨房，每晚炒锅 | [C822G](/vatti-flexi-hob-c822g/)，780 mm，每个炉头 5.2 kW | [V959](/vatti-cooker-hood-v959/)，896 mm | 2,825 m³/h、1,100 Pa，油脂分离率 95%，全系列最高 |
| 湿厨房，三道菜同时煮 | [C830G](/vatti-3-burner-gas-hob-c830g/)，900 mm，三炉头，6.0 kW | [V960](/vatti-stellar-series-cooker-hood-v960/)，896 mm | 火力最猛的炉具，配风量最大的抽油烟机，3,690 m³/h |
| 高楼公寓，共用烟管长 | [C861G](/vatti-magic-series-cooker-hob-c861g/)，820 mm，4.8 kW | [V938](/vatti-hidden-series-range-hood-v938/)，896 mm | 静压 1,600 Pa 应付长烟管，藏在吊柜里 |
| 公寓，不能接排烟管 | [VH-IC9-LA](/vatti-cooker-hob-vh-ic9-la/)，750 mm，电磁炉加电陶炉 | [V919](/vatti-magic-series-cooker-hood-v919/)，896 mm，内循环 | 炉具没有明火；3,050 m³/h，空气回到厨房前先分离 92% 油脂 |
| 开放式干厨房 | [C836G](/vatti-flexi-hob-c836g/)，860 mm，5.5 kW，热效率 73% | [V929](/vatti-aetheris-series-cooker-hood-v929/)，896 mm | 最安静的 VATTI 抽油烟机，46.5 dB，也是 VATTI 指明的烟灶联动组合 |

### 湿厨房，每晚炒锅：C822G 配 V959

[![VATTI C822G 煤气炉](https://cdn.vattimalaysia.com/2026/08/vatti-flexi-hob-c822g-front.webp)](/vatti-flexi-hob-c822g/)
[![VATTI V959 抽油烟机](https://cdn.vattimalaysia.com/2026/08/vatti-cooker-hood-v959-front.webp)](/vatti-cooker-hood-v959/)

[C822G](/vatti-flexi-hob-c822g/) 两个铜炉头各有 5.2 kW，配铸铁锅架。每晚这样的火力下炒锅，油就多，而 [V959](/vatti-cooker-hood-v959/) 能把 95% 的油脂留在机内，是 VATTI 公布的最高数字，同时有 2,825 m³/h 风量和 1,100 Pa 静压。炉具宽 780 mm，完全在 896 mm 的抽油烟机范围之内。

### 湿厨房，三道菜同时煮：C830G 配 V960

[![VATTI C830G 煤气炉](https://cdn.vattimalaysia.com/2026/08/vatti-3-burner-gas-hob-c830g-front.webp)](/vatti-3-burner-gas-hob-c830g/)
[![VATTI V960 抽油烟机](https://cdn.vattimalaysia.com/2026/08/vatti-stellar-series-cooker-hood-v960-front.webp)](/vatti-stellar-series-cooker-hood-v960/)

[C830G](/vatti-3-burner-gas-hob-c830g/) 宽 900 mm，三个铜炉头，火力 6.0 kW，是 VATTI 炉具中最高的火力数字。三口锅同时开火，整个炉面都在冒烟，所以配上风量最大的 [V960](/vatti-stellar-series-cooker-hood-v960/)：3,690 m³/h，静压 1,700 Pa。两者同属 90 cm。

### 高楼公寓，共用烟管长：C861G 配 V938

[![VATTI C861G 煤气炉](https://cdn.vattimalaysia.com/2026/08/vatti-magic-series-cooker-hob-c861g-front.webp)](/vatti-magic-series-cooker-hob-c861g/)
[![VATTI V938 抽油烟机](https://cdn.vattimalaysia.com/2026/08/vatti-hidden-series-range-hood-v938-front.webp)](/vatti-hidden-series-range-hood-v938/)

住得高，问题出在烟管：又长、又有转弯，还和同一条烟管上的每户共用。[V938](/vatti-hidden-series-range-hood-v938/) 以 1,600 Pa 静压和 3,650 m³/h 风量顶住阻力，而且藏在吊柜里，很适合厨房连着客厅的公寓。下面配 [C861G](/vatti-magic-series-cooker-hob-c861g/)：4.8 kW，热效率 65%，炉头可以翻起 90 度，玻璃台面一抹就干净。

### 公寓，不能接排烟管：VH-IC9-LA 配 V919

[![VATTI VH-IC9-LA 电磁炉加电陶炉](https://cdn.vattimalaysia.com/2026/08/vatti-cooker-hob-vh-ic09al-front.webp)](/vatti-cooker-hob-vh-ic9-la/)
[![VATTI V919 抽油烟机](https://cdn.vattimalaysia.com/2026/08/vatti-magic-series-cooker-hood-v919-front.webp)](/vatti-magic-series-cooker-hood-v919/)

墙壁不能打孔，抽油烟机只能内循环，漏掉的都会留在厨房里。[VH-IC9-LA](/vatti-cooker-hob-vh-ic9-la/) 没有明火，左边电磁炉区 2,000 W（加强模式 2,300 W），右边电陶炉区 1,000 / 2,200 W。上面的 [V919](/vatti-magic-series-cooker-hood-v919/) 风量 3,050 m³/h，油脂分离率 92%，还有延时关机功能，关机后会再运转一会儿。

### 开放式干厨房：C836G 配 V929

[![VATTI C836G 煤气炉](https://cdn.vattimalaysia.com/2026/08/vatti-flexi-hob-c836g-front.webp)](/vatti-flexi-hob-c836g/)
[![VATTI V929 抽油烟机](https://cdn.vattimalaysia.com/2026/08/vatti-aetheris-series-cooker-hood-v929-front.webp)](/vatti-aetheris-series-cooker-hood-v929/)

厨房对着饭桌，抽油烟机的声音和它的吸力一样重要。[V929](/vatti-aetheris-series-cooker-hood-v929/) 是最安静的 VATTI 抽油烟机，只有 46.5 dB，风量仍有 3,125 m³/h、静压 1,300 Pa。下面的 [C836G](/vatti-flexi-hob-c836g/) 宽 860 mm，火力 5.5 kW，热效率 73%，是 VATTI 炉具中最高的。这正是 VATTI 指明的烟灶联动组合：炉具一点火，V929 就自动启动。

厨房格局的分别，请看[干湿厨房指南](/zh/buying-guide/wet-kitchen-vs-dry-kitchen/)。

## 烟灶搭配常见问题

**抽油烟机要和炉具一样大吗？**
抽油烟机至少要和炉具一样宽，稍微宽一点更好，因为外侧炉头的油烟会从两边往上冒。每款 VATTI 抽油烟机宽 895 至 898 mm，和最宽的 VATTI 炉具同属 90 cm，比其他所有 VATTI 炉具都宽。

**抽油烟机和炉具一定要同一个牌子吗？**
不一定。抽油烟机能吸走下面任何炉具的油烟。唯一需要配对的，是炉具点火时自动启动的烟灶联动：VATTI 的叫 Smart Auto Link，VATTI 指明的组合是 V929 抽油烟机配 C836G 炉具。

**煤气炉要配多大吸力的抽油烟机？**
煤气炉火力越猛，抽油烟机需要的风量越大。VATTI 煤气炉最猛的炉头火力由 4.5 至 6.0 kW，每款 VATTI 抽油烟机风量至少 1,860 m³/h；5 kW 以上天天炒锅，V960（3,690 m³/h）、V938（3,650 m³/h）和 V919（3,050 m³/h）是系列中最强的。

**抽油烟机要装在炉具上方多高？**
任何一款 VATTI 抽油烟机，从放锅的表面量到抽油烟机的最低处，至少要有 650 mm。每一本 VATTI 抽油烟机说明书都写明这个最低距离；如果炉具要求的距离更大，就按炉具的要求。钻孔前，请先向经销商确认高度。

**煤气炉可以配内循环抽油烟机吗？**
可以。每款 VATTI 抽油烟机都能用蜂窝状滤网内循环，去掉油脂和气味，但热气和水汽会回到厨房。大火力煤气炉天天猛火爆炒的话，只要大楼允许，接排烟管更好。

**什么是烟灶套装？**
一起挑选、互相配合的抽油烟机和炉具：炉具负责煮，上面的抽油烟机负责带走油烟、水汽和油脂。好的烟灶套装宽度相配，抽油烟机的吸力跟得上炉头的火力；部分 VATTI 型号还能烟灶联动，一点火抽油烟机就启动。

## 总结

先配宽度，再让抽油烟机的吸力配合炉具的火力，最后决定油烟往哪里排。选 VATTI，宽度自然配得上，真正要选的是一台吸力跟得上你煮食习惯的抽油烟机。想深入了解，请看[抽油烟机推荐](/zh/buying-guide/best-kitchen-hood-malaysia/)和[煤气炉推荐](/zh/buying-guide/best-gas-hob-malaysia/)，或比较 [VATTI 抽油烟机](/zh/kitchen-hood-in-malaysia/)和 [VATTI 炉具](/zh/cooker-hob-in-malaysia/)全系列。

[比较 VATTI 抽油烟机](/zh/kitchen-hood-in-malaysia/)
', 2400, 7, 'Vatti Malaysia', 9140, '2026-12-05T12:00:00+08:00', '2026-12-05T12:00:00+08:00', 0, 1, 'zh-MY', 'hood-and-hob',
'VATTI 华帝 V929 抽油烟机在点着火的 VATTI 煤气炉上方自动启动，炉头和抽油烟机之间画着联动信号。');
INSERT INTO article_category (article_id, category_id, is_primary) VALUES (161, (SELECT id FROM blog_category WHERE slug = 'buying-guide'), 1);
