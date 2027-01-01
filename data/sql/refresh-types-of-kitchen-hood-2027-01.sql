-- Improvement 32 (content schedule, January 2027): rewrite
-- buying-guide/types-of-range-hoods for `types of kitchen hood`, and refresh the
-- types section of its two live editions, /ms/panduan-membeli/hood-dapur/ and
-- /zh/buying-guide/types-of-range-hoods/. All three URLs stay.
--
-- Approved by the owner and published on 1 January 2027.
--
-- Search Console (sc-domain, 1 Oct to 31 Dec 2026), all three indexed:
--   en: 1,457 impressions at about 20 since Sep 2025. common types of hoods 72
--       at 16.4, kitchen hood type 35 at 14.0, cooker hood types 33 at 43.5, best
--       range hood 30 at 36.2, chimney hood vs slimline hood 8.
--   ms: hood dapur 564 at 5.2, hud dapur 67, dapur hood 21, jenis kitchen hood 8.
--   zh: 抽油烟机 845 at 4.6, 油烟机 559 at 5.0, 抽油烟机怎么选 157 at 5.8, and
--       about 40 clicks.
-- So the English page is rewritten, while the Malay and Chinese ones, which rank
-- for the head terms, keep their title, H1, description, opening and every other
-- section. Only the types section grows, plus the small corrections below.
--
-- Target (Ubersuggest MY en, 1 Jan 2027): `types of kitchen hood` 210 (SD 21),
-- kitchen hood types 260 (SD 14). jenis hood dapur 20 (SD 34); 抽油烟机种类 has
-- no figure. what-is-a-chimney-hood (56 at 7.7) and best-kitchen-hood-malaysia
-- (48 at 10.1) also show for `kitchen hood type`; this page links to the second.
--
-- Results page (Ubersuggest MY, collected 22 Nov 2026): AI Overview, a Malaysian
-- brand guide at 2, images, People Also Ask, a US brand guide, a Singapore brand
-- guide, an encyclopedia page. All list chimney, slim, telescopic or built-in,
-- and island, then filters and ducted or recirculating. None gives a hanging
-- height per type, says which type suits wok frying with figures, or says what
-- an island does to the choice.
--
-- Removed from the English page: links to two rival brands and a third-party
-- filter site, three pictures of other makers' hoods and filters, and a caption
-- naming the V993, V999 and V931 beside the wrong labels.
--
-- Corrected against VATTI's data:
--   * "sliding hoods are ideal for kitchen islands": VATTI's lifting hoods hang
--     on a wall, and it makes no island hood.
--   * one mounting height, 60 to 75 cm, for every hood. Corrected again the same
--     day: see "Heights" below.
--   * "up to 2500 m3/h and 50 dB": the range is 1,860 to 3,690 m3/h and 46.5 to
--     54 dB.
--   * Malay: oil capture was given as 92% for most hoods without the 85% of the
--     V931, V937, V993 and V999. Both editions said other brands rarely print
--     static pressure, a claim about rivals nobody can check.
--   * Chinese: the last button went to the English hood page.
--
--   * The V999 is grouped with the side-suction hoods. VATTI's photos (images
--     9005 and 9006) show its front panel opening and the inlet in place, and its
--     dimension drawing gives one slanted body and no lowered inlet. The V993
--     drawing gives one (325 to 475 mm).
--   * Malay and Chinese: slim hoods were "low"; they are shallow, 911 mm tall.
--
-- Types: product data names the T-type (V931, V937), lifting (V993), slim (V995,
-- V998), hidden (V938) and slant or side (V917, V929, V997, V999) hoods. The
-- V919, V959 and V960 are placed by their pictures and drawings.
-- TO CONFIRM WITH VATTI: this page's grouping of the V999, V919, V959 and V960.
-- Heights, corrected 1 January 2027 on the owner's decision ("The manuals are
-- right, change the heights"): this page first gave 300 to 700 mm by type, from
-- VATTI's dimension sheets, and recommended slanted and lifting hoods for frying
-- because they hung low. All 13 manuals (p.2) give a 650 mm minimum, so height no
-- longer separates the types. They are compared by where they take in smoke,
-- airflow, pressure, oil capture (product_facet) and how they fit the cabinets.

-- The cover (399) stays. The other ten body pictures go; their files stay on R2.
-- The ventilation diagram (406) goes too: its black labels vanish in dark mode.
DELETE FROM article_image WHERE article_id = (SELECT id FROM article WHERE path = 'buying-guide/types-of-range-hoods' AND lang = 'en-MY') AND image_id <> 399;
DELETE FROM image WHERE id IN (400, 401, 402, 403, 404, 405, 406, 407, 408, 409);

-- The scraped link index still listed the old body's links, the rival brands
-- among them. The body below carries its own.
DELETE FROM article_link WHERE article_id = (SELECT id FROM article WHERE path = 'buying-guide/types-of-range-hoods' AND lang = 'en-MY');

UPDATE article SET
  title = 'Types of Kitchen Hood: Which Suits a Malaysian Kitchen?',
  h1 = 'Types of Kitchen Hood: Six Kinds Compared for Malaysian Cooking',
  meta_description = 'Six types of kitchen hood compared: T-type, slanted, lifting, slim, hidden and island. Suction, oil capture, cabinet fit and the safe height above the hob.',
  word_count = 1892,
  reading_minutes = 8,
  modified_at = '2027-01-01T12:25:00+08:00',
  body_md = 'There are six types of kitchen hood: T-type, slanted, lifting, slim, hidden and island. The first five hang on a wall. An island hood hangs from the ceiling. For daily frying in a Malaysian kitchen, compare airflow, air pressure and oil capture first, because the strongest VATTI hoods are not all one type. Then choose the type that fits your cabinets.

"Kitchen hood", "cooker hood" and "range hood" all mean the same appliance.

### Quick answer

- **Daily wok frying:** choose by the figures. The hidden [V960](/vatti-stellar-series-cooker-hood-v960/) moves the most air, 3,690 m³/h at 1,700 Pa. The slanted [V959](/vatti-cooker-hood-v959/) holds back the most oil, up to 95%.
- **Cover over a wide hob:** a T-type hood, with a canopy 500 mm deep.
- **Small kitchen:** a slim hood, with a front edge only 136 mm deep.
- **Unbroken cabinets:** a hidden hood, where only the front panel shows.
- **Hob on an island:** an island hood. VATTI does not make one, and its hoods are designed for a wall.
- **Height above the hob:** at least 650 mm for every VATTI hood, whatever the type.

[Ask us which type fits your kitchen](https://wa.me/60123366082)

## Types of kitchen hood compared

The figures are the lowest and highest among VATTI''s models of each type.

| Type | Where it takes in smoke | Airflow and pressure | Oil capture | VATTI models | Suits |
| --- | --- | --- | --- | --- | --- |
| T-type | A flat canopy overhead | 1,860 to 2,500 m³/h, 420 to 1,050 Pa | 85% | [V931](/artemis-series-t-type-range-hood-v931/), [V937](/triple-intake-series-t-type-cooker-hood-v937/) | Wide hobs, several pots at once |
| Slanted | A leaning panel behind the pan | 2,250 to 3,125 m³/h, 900 to 1,300 Pa | 85 to 95% | [V929](/vatti-aetheris-series-cooker-hood-v929/), [V997](/vatti-range-hood-v997/), [V919](/vatti-magic-series-cooker-hood-v919/), [V917](/vatti-cooker-hood-v917-carbon-grey/), [V959](/vatti-cooker-hood-v959/), [V999](/athena-series-lifting-type-range-hood-v999/) | Daily frying, with the V959 or V929 |
| Lifting | An inlet that lowers when it runs | 2,500 m³/h, 850 Pa | 85% | [V993](/athena-series-lifting-type-range-hood-v993/) | Everyday cooking, with more space when it is off |
| Slim | Behind a thin front panel | 2,050 to 2,850 m³/h, 450 to 1,250 Pa | 92% | [V995](/slim-series-type-range-hood-v995/), [V998](/vatti-smart-oxygen-range-hood-v998/) | Small kitchens, wall cabinets |
| Hidden | A panel that drops open below the cabinet | 3,650 to 3,690 m³/h, 1,600 to 1,700 Pa | 92% | [V938](/vatti-hidden-series-range-hood-v938/), [V960](/vatti-stellar-series-cooker-hood-v960/) | Heavy frying, long ducts, clean cabinet lines |
| Island | A canopy hung from the ceiling | Not applicable | Not applicable | None | A hob in the middle of the room |

**The height is the same for every type.** The manuals of all 13 VATTI hoods give a 650 mm minimum, measured from the surface the pans stand on to the lowest part of the hood, and say to follow the hob''s own height requirement if it is larger. Confirm the height with your dealer before you drill. VATTI''s separate dimension drawings, and the drawing on page 11 of most manuals, show a lower height. Use the 650 mm on page 2.

## T-type hoods

A T-type hood has a wide, flat canopy with a chimney rising from the middle, like a letter T. The chimney hides the duct, so this type is often called a chimney hood. Both VATTI models have a canopy 500 mm deep, the deepest in the range, so it covers more of the hob than the other types.

The [V931](/artemis-series-t-type-range-hood-v931/) is the simpler of VATTI''s two, at 1,860 m³/h and 420 Pa. It suits a short, direct duct. The [V937](/triple-intake-series-t-type-cooker-hood-v937/) pulls through three intakes instead of one, so the outer burners are covered as well, at 2,500 m³/h and 1,050 Pa. Our guide to the [T-shape hood](/tips-tricks/what-is-t-shape-hood/) goes further.

[![VATTI V937 T-type cooker hood](https://cdn.vattimalaysia.com/2023/11/VATTI_V937_front_NEW.webp)](/triple-intake-series-t-type-cooker-hood-v937/)
[![VATTI V931 T-type cooker hood](https://cdn.vattimalaysia.com/2026/08/artemis-series-t-type-range-hood-v931-front.webp)](/artemis-series-t-type-range-hood-v931/)

## Slanted hoods, also called side-suction hoods

A slanted hood has a front panel that slopes in toward the wall, and it takes in smoke behind the pan instead of from a canopy overhead. The lower edge sits back from your face, so there is less hood in front of you while you cook. The six models differ a lot, so compare their figures:

- **[V929](/vatti-aetheris-series-cooker-hood-v929/):** 3,125 m³/h, 1,300 Pa and 46.5 dB, the quietest VATTI hood.
- **[V997](/vatti-range-hood-v997/):** draws from above and from the side, at 2,800 m³/h and 1,200 Pa.
- **[V919](/vatti-magic-series-cooker-hood-v919/):** 3,050 m³/h and up to 1,300 Pa.
- **[V959](/vatti-cooker-hood-v959/):** holds back up to 95% of the oil, the highest in the range.
- **[V917](/vatti-cooker-hood-v917-carbon-grey/):** 2,250 m³/h and 900 Pa, with a heat clean that needs no water.
- **[V999](/athena-series-lifting-type-range-hood-v999/):** 2,500 m³/h and 1,000 Pa. In VATTI''s photos its front panel opens and the inlet stays in place, so we group it with the side-suction hoods here.

[![VATTI V929 slanted cooker hood](https://cdn.vattimalaysia.com/2026/08/vatti-aetheris-series-cooker-hood-v929-front.webp)](/vatti-aetheris-series-cooker-hood-v929/)
[![VATTI V997 cooker hood](https://cdn.vattimalaysia.com/2026/08/vatti-range-hood-v997-front.webp)](/vatti-range-hood-v997/)
[![VATTI V959 slanted cooker hood](https://cdn.vattimalaysia.com/2026/08/vatti-cooker-hood-v959-front.webp)](/vatti-cooker-hood-v959/)

## Lifting hoods

A lifting hood has an inlet that comes down toward the hob when it runs and goes back up when it stops. The intake comes down while you cook and is out of the way the rest of the time. On the [V993](/athena-series-lifting-type-range-hood-v993/), VATTI''s drawing shows the body growing from 325 mm to 475 mm as the inlet lowers, a drop of 150 mm. Measure the 650 mm minimum with the inlet lowered.

The V993 moves 2,500 m³/h at 850 Pa and runs at 50 dB. Its data sheet gives an oil capture of up to 85%, against 92% for most VATTI hoods.

[![VATTI V993 lifting cooker hood](https://cdn.vattimalaysia.com/2026/08/athena-series-lifting-type-range-hood-v993-front.webp)](/athena-series-lifting-type-range-hood-v993/)

## Slim hoods

A slim hood keeps its body shallow so it can sit in line with wall cabinets. Both VATTI slim hoods are 136 mm deep at the front edge. They take in smoke behind the front panel, and slim does not have to mean weak.

The [V995](/slim-series-type-range-hood-v995/) is for lighter cooking and a short duct, at 2,050 m³/h and 450 Pa. The [V998](/vatti-smart-oxygen-range-hood-v998/) is the stronger one, at 2,850 m³/h and 1,250 Pa, and also works in a high-rise unit with a long duct.

[![VATTI V995 slim cooker hood](https://cdn.vattimalaysia.com/2026/08/slim-series-type-range-hood-v995-front.webp)](/slim-series-type-range-hood-v995/)
[![VATTI V998 slim cooker hood](https://cdn.vattimalaysia.com/2026/08/vatti-smart-oxygen-range-hood-v998-front.webp)](/vatti-smart-oxygen-range-hood-v998/)

## Hidden hoods

A hidden hood sits up in the wall cabinet with only its front panel showing. When you switch it on, the panel opens downward and forward to guide smoke in. When you switch it off, the cabinet line closes again.

VATTI''s two strongest hoods are this type. The [V938](/vatti-hidden-series-range-hood-v938/) moves 3,650 m³/h at 1,600 Pa and the [V960](/vatti-stellar-series-cooker-hood-v960/) moves 3,690 m³/h at 1,700 Pa. Plan the space in front of them: the open panel reaches 362 mm forward on the V938 and 350 mm on the V960. Measure the 650 mm minimum above the hob with the panel open, because it drops when the hood runs.

[![VATTI V938 hidden cooker hood](https://cdn.vattimalaysia.com/2026/08/vatti-hidden-series-range-hood-v938-front.webp)](/vatti-hidden-series-range-hood-v938/)
[![VATTI V960 cooker hood](https://cdn.vattimalaysia.com/2026/08/vatti-stellar-series-cooker-hood-v960-front.webp)](/vatti-stellar-series-cooker-hood-v960/)

## Wall hood or island hood?

Choose by where the hob is, because the hood has to sit over it.

| | Wall hood | Island hood |
| --- | --- | --- |
| Where the hob is | Against a wall | On an island or peninsula |
| What holds the hood up | The wall | The ceiling |
| Smoke | The wall blocks drifting on one side | Air can move on all four sides, so smoke drifts more |
| Duct route | Out through the wall or along the cabinets | Up through the ceiling |
| VATTI models | All 13 | None |

If you fry often and have not fixed the layout yet, put the hob against a wall. On the V929, V997 and V998, VATTI''s drawings keep the centre of the burner within 280 mm of the wall. Beyond that, the panel no longer catches the smoke well. An island still works for prep and dining, with the hob on the wall behind it.

## Ducted or recirculating: which should your hood be?

This is a separate choice from the type. A ducted hood sends smoke, heat and steam outside. A recirculating hood filters the air and returns it to the kitchen, so the heat and moisture stay in the room.

Every VATTI hood can work either way. Without a duct it uses a honeycomb recirculation filter on the air outlet. If your building allows a duct and you fry often, choose ducted. Our guide to [ducted and ductless hoods](/buying-guide/which-is-better-ducted-or-ductless-range-hood/) covers condos and rented homes.

## Suction and height: how to compare kitchen hoods

Four figures matter once you know the type.

- **Airflow, in m³/h.** How much air the hood moves. VATTI''s hoods run from 1,860 to 3,690 m³/h.
- **Air pressure, in Pa.** How well the hood pushes air through a long or bent duct. The range runs from 420 to 1,700 Pa. For a high-rise unit with a shared duct, start at 1,000 Pa.
- **Noise, in dB.** From 46.5 to 54 dB across the range.
- **Height above the hob.** At least 650 mm for every VATTI hood, or the hob''s own requirement if that is larger. Do not go much higher than you need to: the manuals list a hood mounted too high as a cause of weak suction.

Width is simple: the hood should be at least as wide as the hob. Every VATTI hood is 895 to 898 mm wide. Our guide to [matching a hood and hob](/buying-guide/hood-and-hob/) has the hob sizes.

## Which type of kitchen hood suits Malaysian cooking?

| How you cook and where | Type to look at | VATTI models |
| --- | --- | --- |
| Wok on high heat most days | Hidden or slanted, by airflow and oil capture | V960, V938, V959, V929 |
| Frying in a high-rise unit with a long duct | Hidden or slanted, 1,000 Pa or more | V960, V938, V929 |
| Several pots across a wide hob | T-type | V937 |
| Everyday cooking in a landed house | Lifting | V993 |
| Small kitchen | Slim | V998, V995 |
| Open kitchen, where noise carries | Slanted, the quietest model | V929 at 46.5 dB |

For one pick per kitchen with every figure side by side, read our [best kitchen hood guide](/buying-guide/best-kitchen-hood-malaysia/).

## Types of kitchen hood FAQs

**What are the main types of kitchen hood?**
T-type, slanted, lifting, slim, hidden and island. The first five are fixed to a wall or wall cabinet, and an island hood hangs from the ceiling. Each type can be ducted or recirculating.

**Which type of kitchen hood is best for heavy frying?**
No single type. Compare airflow, air pressure and oil capture. The hidden V960 and V938 move the most air, and the V929 is the strongest slanted hood. Oil capture is up to 95% on the V959, 92% on most VATTI hoods, and 85% on the V931, V937, V993 and V999. A duct to the outside matters too, because it also takes the heat and steam away.

**What is the difference between a chimney hood and a slim hood?**
A chimney hood has a visible canopy and a tall chimney. The canopy is 500 mm deep on VATTI''s T-types. A slim hood is only 136 mm deep at the front edge. The slim hood takes less space, and the chimney hood covers more of the hob. Both need at least 650 mm above the hob.

**How high should a kitchen hood be above the hob?**
At least 650 mm for any VATTI hood, from the surface the pans stand on to the lowest part of the hood. Every VATTI hood manual gives that minimum and says to follow the hob''s own height requirement if it is larger. Confirm the height with your dealer before you drill, and before the cabinets are made.

**Can I put a VATTI hood over a kitchen island?**
No. VATTI''s hoods are drawn for a wall or a wall cabinet, and it does not make an island model. If you want a VATTI hood, plan the hob against a wall.

**Is a hidden hood weaker than a chimney hood?**
Not in VATTI''s range. The two hidden hoods, the V938 and V960, have the highest airflow and air pressure of all 13 models.

**Do all types of kitchen hood need a duct?**
No. Any VATTI hood can recirculate through a filter instead. It catches oil and reduces smell, but heat and steam stay in the kitchen, so a duct is better for daily frying.

## Final thoughts

Start with where your hob is, then how you cook. A hob on a wall gives you five types to choose from. Daily frying points to high airflow and oil capture, a small kitchen to a slim hood, and a clean cabinet line to a hidden one. Then check the air pressure against your duct and the height against the manual. You can compare all the models on the [VATTI kitchen hood page](/kitchen-hood-in-malaysia/).

[Compare VATTI kitchen hoods](/kitchen-hood-in-malaysia/)

## References

- VATTI, dimension drawings and manuals, linked under Documents on each hood''s product page: the 650 mm minimum height (manuals, p.2), widths, panel reach and burner distance.
- VATTI, Kitchen Solutions Catalog 2026, hood pages and drawings: airflow, air pressure, noise and oil capture.
'
WHERE path = 'buying-guide/types-of-range-hoods' AND lang = 'en-MY';

-- Malay: the types section is new; everything else is as it was, apart from the
-- corrections listed in the header.
UPDATE article SET
  word_count = 1321,
  reading_minutes = 6,
  modified_at = '2027-01-01T12:25:00+08:00',
  body_md = 'Masakan Malaysia keras untuk sebuah dapur. Menumis sambal, menggoreng ikan, memasak dengan kuali api besar: semuanya menghasilkan asap dan wap minyak yang, tanpa hood yang betul, akan melekat di kabinet, siling dan langsir dalam masa beberapa bulan. Panduan ini menerangkan cara memilih **hood dapur** yang betul-betul mampu menghadapi masakan kita, dengan angka yang patut anda baca pada setiap spesifikasi.

### Jawapan ringkas

Pilih hood berdasarkan tiga angka: **aliran udara** (m³/jam) untuk berapa banyak udara yang disedut, **tekanan statik** (Pa) untuk sejauh mana ia boleh menolak asap melalui saluran yang panjang, dan **bunyi** (dB) untuk keselesaan setiap hari. Untuk kondo tingkat tinggi dengan saluran yang panjang, tekanan statik ialah angka yang paling penting, jadi semak angka ini dahulu.

[Tanya kami di WhatsApp](https://wa.me/60123366082)

## Kenapa dapur Malaysia memerlukan hood yang lebih kuat

Masakan Barat banyak menggunakan ketuhar. Masakan Malaysia menumis dan menggoreng. Menumis dengan api besar menghasilkan lebih banyak asap dan wap minyak dalam lima minit berbanding ketuhar dalam sejam, dan asap itu naik dengan cepat. Hood yang direka untuk masakan Barat selalunya tidak cukup kuat untuk kuali, dan hasilnya ialah dapur yang berbau dan kabinet yang melekit.

## Jenis-jenis hood dapur

Ada enam jenis hood dapur: jenis T, condong, angkat, nipis, tersembunyi dan pulau (island). Lima yang pertama dipasang pada dinding. Hood pulau digantung dari siling. Angka dalam jadual ini ialah yang paling rendah dan paling tinggi antara model VATTI bagi setiap jenis.

| Jenis | Cara menyedut asap | Aliran udara dan tekanan | Tapisan minyak | Model VATTI | Sesuai untuk |
| --- | --- | --- | --- | --- | --- |
| Jenis T | Kanopi rata di atas | 1,860 hingga 2,500 m³/jam, 420 hingga 1,050 Pa | 85% | [V931](/artemis-series-t-type-range-hood-v931/), [V937](/triple-intake-series-t-type-cooker-hood-v937/) | Dapur gas yang lebar, beberapa periuk serentak |
| Condong | Panel condong di belakang kuali | 2,250 hingga 3,125 m³/jam, 900 hingga 1,300 Pa | 85 hingga 95% | [V929](/vatti-aetheris-series-cooker-hood-v929/), [V997](/vatti-range-hood-v997/), [V919](/vatti-magic-series-cooker-hood-v919/), [V917](/vatti-cooker-hood-v917-carbon-grey/), [V959](/vatti-cooker-hood-v959/), [V999](/athena-series-lifting-type-range-hood-v999/) | Menggoreng setiap hari, dengan V959 atau V929 |
| Angkat (lifting) | Ruang sedutan turun apabila dihidupkan | 2,500 m³/jam, 850 Pa | 85% | [V993](/athena-series-lifting-type-range-hood-v993/) | Masakan harian, dengan lebih ruang apabila dimatikan |
| Nipis (slim) | Di belakang panel hadapan yang nipis | 2,050 hingga 2,850 m³/jam, 450 hingga 1,250 Pa | 92% | [V995](/slim-series-type-range-hood-v995/), [V998](/vatti-smart-oxygen-range-hood-v998/) | Dapur kecil, sebaris dengan kabinet dinding |
| Tersembunyi | Panel terbuka di bawah kabinet | 3,650 hingga 3,690 m³/jam, 1,600 hingga 1,700 Pa | 92% | [V938](/vatti-hidden-series-range-hood-v938/), [V960](/vatti-stellar-series-cooker-hood-v960/) | Kerap menggoreng, saluran panjang, barisan kabinet yang kemas |
| Pulau (island) | Kanopi dari siling | Tidak berkenaan | Tidak berkenaan | Tiada | Dapur masak di tengah ruang |

**Ketinggian pemasangan sama untuk semua jenis.** Manual kesemua 13 hood VATTI menetapkan sekurang-kurangnya 650 mm, diukur dari permukaan tempat periuk diletakkan hingga ke bahagian paling bawah hood. Jika manual dapur gas atau hob anda menetapkan jarak yang lebih besar, ikut jarak itu. Sahkan ketinggian dengan pengedar anda sebelum menebuk dinding. Lukisan dimensi VATTI, dan lukisan pada halaman 11 kebanyakan manual, menunjukkan ketinggian yang lebih rendah. Gunakan angka 650 mm pada halaman 2.

**Hood jenis T (cerobong).** Badan rata di atas dapur gas dengan cerobong menegak ke siling. Kanopinya sedalam 500 mm, paling dalam dalam rangkaian VATTI, jadi ia meliputi lebih banyak bahagian dapur gas. V931 sesuai untuk saluran yang pendek. V937 menyedut melalui tiga ruang, jadi tungku di tepi turut diliputi.

**Hood condong.** Panelnya condong ke arah dinding dan menyedut asap dari belakang kuali, bukan dari kanopi di atas. Untuk masakan kuali setiap hari, bandingkan aliran udara dan tapisan minyak setiap model. V929 ialah hood VATTI yang paling senyap, 46.5 dB, dan V959 menapis sehingga 95% minyak. Dalam foto VATTI, panel hadapan V999 terbuka dan ruang sedutannya kekal di tempatnya, jadi di sini kami mengumpulkannya bersama hood condong (sedutan sisi).

**Hood angkat (lifting type).** Ruang sedutannya turun 150 mm ke arah dapur gas apabila hood dihidupkan dan naik semula apabila dimatikan. Ukur jarak 650 mm itu semasa ruang sedutan diturunkan. Contohnya V993.

**Hood nipis (slim).** Badannya cetek, jadi ia sebaris dengan kabinet dinding dan sesuai untuk dapur kecil. Bahagian hadapannya hanya sedalam 136 mm. V995 untuk masakan ringan, dan V998 untuk saluran yang lebih panjang, pada 1,250 Pa.

**Hood tersembunyi.** Badan hood diletakkan di dalam kabinet dinding, dan dari dapur anda hanya nampak panel hadapan. V938 dan V960 ialah dua hood VATTI yang paling kuat. Badan V938 sedalam 325 mm dan panelnya turun 105 mm untuk membuka ruang sedutan apabila ia berjalan. Ukur jarak 650 mm dari permukaan tempat periuk diletakkan semasa panel terbuka.

### Hood dinding atau hood pulau?

Ikut kedudukan dapur gas anda, kerana hood mesti berada di atasnya. Jika dapur gas di tepi dinding, pilih mana-mana daripada lima jenis hood dinding. Jika di tengah pulau dapur, anda memerlukan hood pulau, dan VATTI tidak membuatnya. Untuk rumah yang kerap menggoreng, letakkan dapur gas di tepi dinding: dinding menghalang asap daripada merebak di satu sisi, dan pada V929, V997 dan V998, lukisan VATTI menetapkan tengah tungku tidak lebih 280 mm dari dinding.

## Tiga angka yang perlu dibaca

### Aliran udara (m³/jam)

Berapa banyak udara yang disedut dalam sejam. Hood VATTI berada antara **1,860 m³/jam** ([V931](/artemis-series-t-type-range-hood-v931/)) hingga **3,690 m³/jam** ([V960](/vatti-stellar-series-cooker-hood-v960/)). Untuk dapur terbuka atau masakan kuali yang kerap, pilih yang lebih tinggi.

### Tekanan statik (Pa)

Ini angka yang paling kerap diabaikan, dan yang paling penting di kondo. Aliran udara mengukur udara di hood itu sendiri. Tekanan statik mengukur sejauh mana hood masih boleh menolak udara apabila saluran panjang, berliku, atau berkongsi dengan unit lain. Di tingkat tinggi, hood yang kuat pada kertas tetapi rendah tekanan statiknya akan terasa lemah pada waktu makan malam, apabila semua jiran memasak serentak.

Rangkaian VATTI bermula dari **420 Pa** hingga **1,700 Pa**:

- **Saluran pendek dan terus**, seperti di kebanyakan rumah teres: [V931](/artemis-series-t-type-range-hood-v931/) (420 Pa) atau [V995](/slim-series-type-range-hood-v995/) (450 Pa) sudah memadai.
- **Kondo tingkat tinggi, saluran panjang atau berliku**: mulakan dari 1,000 Pa ke atas. [V997](/vatti-range-hood-v997/) 1,200 Pa, [V929](/vatti-aetheris-series-cooker-hood-v929/) 1,300 Pa, [V938](/vatti-hidden-series-range-hood-v938/) 1,600 Pa dan [V960](/vatti-stellar-series-cooker-hood-v960/) 1,700 Pa.

### Bunyi (dB)

Hood yang terlalu bising akan dimatikan terlalu awal, dan asap yang tinggal akan melekat. Rangkaian VATTI berada antara **46.5 dB** ([V929](/vatti-aetheris-series-cooker-hood-v929/), yang paling senyap) hingga 54 dB. Perbezaan 3 dB sudah boleh didengar dengan jelas.

## Bersaluran atau tanpa tebuk dinding

Hood bersaluran menolak asap ke luar rumah dan membuang asap, bau, haba serta kelembapan. Hood tanpa tebuk dinding (kitar semula) menapis udara dan mengembalikannya ke dapur. Ia menangkap minyak dan mengurangkan bau, tetapi haba dan wap kekal.

Pilih bersaluran jika bangunan membenarkannya. Jika tidak, semua hood VATTI boleh berfungsi dalam kedua-dua mod. Baca [hood dapur tanpa tebuk dinding](/ms/panduan-membeli/hood-dapur-tanpa-tebuk-dinding/) untuk penjelasan penuh.

## Tapisan minyak dan pembersihan

Kebanyakan hood VATTI menapis **92%** minyak, [V959](/vatti-cooker-hood-v959/) sehingga **95%**, dan V931, V937, V993 serta V999 sehingga 85%. Lebih banyak minyak yang ditangkap di dalam hood, lebih sedikit yang melekat di kabinet dan siling anda.

Minyak yang ditangkap perlu dibersihkan, dan di sini hood VATTI berbeza:

- **Cuci automatik dengan haba**, seperti pada [V917](/vatti-cooker-hood-v917-carbon-grey/): kitaran 17 minit dalam tujuh peringkat yang memanaskan ruang dalam hood sehingga minyak cair, lalu kipas membuangnya. Tiada air untuk diisi atau dibuang.
- **Cuci automatik dengan wap**, seperti pada [V997](/vatti-range-hood-v997/), dan pada [V938](/vatti-hidden-series-range-hood-v938/) yang menggunakan wap dan air panas bersama.

## Waranti

Setiap hood VATTI datang dengan waranti **10 tahun untuk motor**, 2 tahun untuk hood, dan 2+3 tahun untuk komponen cuci automatik selepas [pendaftaran eWaranti](/vatti-ewarranty/). Motor ialah bahagian yang bekerja setiap kali anda memasak.

## Soalan lazim

**Berapa m³/jam yang saya perlukan untuk masakan kuali?**
Untuk dapur biasa, hood dalam rangkaian VATTI semuanya melebihi 1,800 m³/jam, yang mencukupi untuk kebanyakan dapur. Untuk dapur terbuka atau masakan api besar setiap hari, pilih 2,500 m³/jam ke atas.

**Saya tinggal di kondo tingkat tinggi. Apa yang patut saya cari?**
Tekanan statik 1,000 Pa ke atas. Saluran di kondo selalunya panjang dan dikongsi, dan tekanan statiklah yang menentukan sama ada asap benar-benar keluar.

**Hood jenis apa yang paling mudah dibersihkan?**
Hood dengan cuci automatik. Cuci dengan haba tidak perlu air langsung; cuci dengan wap membersihkan kipas dan ruang dalam. Kedua-duanya jauh lebih mudah daripada membuka dan menyental penapis setiap minggu.

**Adakah hood VATTI sesuai dengan dapur gas jenama lain?**
Ya, hood menyedut asap dari mana-mana dapur gas. Ciri auto-sambung, iaitu hood bermula sendiri apabila dapur dinyalakan, hanya berfungsi dengan dapur VATTI yang menyokongnya.

**Di mana saya boleh membeli hood VATTI?**
Melalui pengedar sah VATTI di seluruh Malaysia. Cari yang terdekat di [senarai pengedar](/store-locations/), atau hantar gambar dapur anda kepada kami di WhatsApp dan kami akan cadangkan model yang sesuai.

## Kesimpulan

Hood dapur yang betul untuk rumah Malaysia bukan sekadar yang paling kuat di atas kertas. Baca aliran udara untuk saiz dapur, tekanan statik untuk saluran anda, dan bunyi untuk keselesaan setiap hari. Pilih bersaluran jika boleh, dan pilih hood yang mudah dibersihkan supaya ia terus berfungsi seperti hari pertama.

Untuk panduan dalam Bahasa Inggeris, baca [types of kitchen hood](/buying-guide/types-of-range-hoods/).

[Bandingkan hood dapur VATTI](/ms/hood-dapur/)
'
WHERE path = 'panduan-membeli/hood-dapur' AND lang = 'ms-MY';

-- Chinese: the same.
UPDATE article SET
  word_count = 2044,
  reading_minutes = 5,
  modified_at = '2027-01-01T12:25:00+08:00',
  body_md = '马来西亚的煮法对厨房来说很吃力。炒参巴、煎鱼、用炒锅猛火爆炒，都会产生大量油烟和油气；没有合适的抽油烟机，几个月内橱柜、天花板和窗帘就会黏满油垢。这篇指南告诉你**抽油烟机怎么选**，才真正应付得了我们的煮法，以及每份规格表上该看哪些数字。

### 简短回答

选抽油烟机看三个数字：**风量**（m³/h），代表吸走多少空气；**静压**（Pa），代表能把油烟推过多长的烟管；**噪音**（dB），关系到每天用得舒不舒服。高楼公寓的烟管长，静压是最重要的数字，所以先看这一项。

[请在 WhatsApp 联系我们](https://wa.me/60123366082)

## 为什么马来西亚厨房需要更强的抽油烟机

西式煮食多用烤箱，马来西亚煮食则以爆炒和煎炸为主。用炒锅猛火爆炒五分钟，产生的油烟和油气比烤箱烤一小时还多，而且油烟上升得很快。为西式煮食设计的油烟机往往应付不了炒锅，结果就是厨房有味、橱柜黏手。

## 抽油烟机的种类

抽油烟机有六种：T 型、斜吸式（侧吸式）、升降式、纤薄型、隐藏式和岛式。前五种装在墙上，岛式从天花板吊下来。下表的数字是每一种 VATTI 型号中的最低值和最高值。

| 种类 | 从哪里吸油烟 | 风量和静压 | 油脂分离率 | VATTI 型号 | 适合 |
| --- | --- | --- | --- | --- | --- |
| T 型 | 上方的平板集烟罩 | 1,860 至 2,500 m³/h，420 至 1,050 Pa | 85% | [V931](/artemis-series-t-type-range-hood-v931/)、[V937](/triple-intake-series-t-type-cooker-hood-v937/) | 宽炉面、几个锅同时煮 |
| 斜吸式 | 锅后方的斜面板 | 2,250 至 3,125 m³/h，900 至 1,300 Pa | 85% 至 95% | [V929](/vatti-aetheris-series-cooker-hood-v929/)、[V997](/vatti-range-hood-v997/)、[V919](/vatti-magic-series-cooker-hood-v919/)、[V917](/vatti-cooker-hood-v917-carbon-grey/)、[V959](/vatti-cooker-hood-v959/)、[V999](/athena-series-lifting-type-range-hood-v999/) | 每天煎炸，选 V959 或 V929 |
| 升降式 | 开机时吸烟腔下降 | 2,500 m³/h，850 Pa | 85% | [V993](/athena-series-lifting-type-range-hood-v993/) | 日常煮食，又想关机时空间大一点 |
| 纤薄型 | 薄面板后方 | 2,050 至 2,850 m³/h，450 至 1,250 Pa | 92% | [V995](/slim-series-type-range-hood-v995/)、[V998](/vatti-smart-oxygen-range-hood-v998/) | 小厨房、与吊柜齐平 |
| 隐藏式 | 吊柜下方打开的面板 | 3,650 至 3,690 m³/h，1,600 至 1,700 Pa | 92% | [V938](/vatti-hidden-series-range-hood-v938/)、[V960](/vatti-stellar-series-cooker-hood-v960/) | 常煎炸、烟管长、整齐的橱柜线条 |
| 岛式 | 从天花板吊下的集烟罩 | 不适用 | 不适用 | 没有 | 炉具在厨房中间 |

**安装高度，每一种都一样。** VATTI 全部 13 款抽油烟机的说明书都规定，从放锅的表面量到抽油烟机的最低处，至少要有 650 mm。如果炉具说明书要求的距离更大，就按炉具的要求。钻孔前，请先向经销商确认高度。VATTI 另外提供的尺寸图，以及多数说明书第 11 页的安装图，标的高度都比较低，请以第 2 页的 650 mm 为准。

**T 型（烟囱式）抽油烟机。** 平板机身装在煤气炉上方，烟囱直通天花板。集烟罩深 500 mm，是 VATTI 系列中最深的，能盖住更多炉面。V931 适合短烟管；V937 有三个吸烟腔，两边的炉头也照顾得到。

**斜吸式（侧吸式）抽油烟机。** 面板向墙面倾斜，从锅的后方吸烟，而不是靠上方的集烟罩。每天爆炒的家庭，要比较各型号的风量和油脂分离率。V929 是 VATTI 最安静的一款，46.5 dB；V959 的油脂分离率最高，达 95%。从 VATTI 的产品图看，V999 打开的是前面板，吸烟口位置不变，所以本文把它归在侧吸式。

**升降式抽油烟机。** 开机时，吸烟腔会向煤气炉下降 150 mm，关机后再升回去。650 mm 的距离，要在吸烟腔降下来时量。例如 V993。

**纤薄型抽油烟机。** 机身浅，可以和吊柜齐平，适合小厨房。前缘只有 136 mm 深。V995 适合煮得清淡的家庭；V998 静压 1,250 Pa，烟管较长也用得上。

**隐藏式抽油烟机。** 机身藏在吊柜里，从厨房只看得到前面板。V938 和 V960 是 VATTI 吸力最强的两款。V938 机身深 325 mm，运转时面板下降 105 mm，打开吸烟口。从放锅的表面量起的 650 mm，要在面板打开时量。

### 墙式还是岛式？

看炉具放在哪里，因为抽油烟机要装在炉具正上方。炉具靠墙，前面五种都可以选。炉具在中岛上，就需要岛式抽油烟机，而 VATTI 没有生产岛式。常煎炸的家庭，建议把炉具放在墙边：墙会挡住一边的油烟，而且 V929、V997 和 V998 的尺寸图都要求炉头中心离墙不超过 280 mm。

## 要看的三个数字

### 风量（m³/h）

每小时吸走多少空气。VATTI 华帝抽油烟机的风量由 **1,860 m³/h**（[V931](/artemis-series-t-type-range-hood-v931/)）到 **3,690 m³/h**（[V960](/vatti-stellar-series-cooker-hood-v960/)）。开放式厨房或常用炒锅爆炒的家庭，选数字高一点的。

### 静压（Pa）

这是最常被忽略的数字，却是住公寓最要紧的一个。风量测的是油烟机本身的进风量；静压测的则是烟管又长、又弯、或与其他单位共用时，油烟机还能推动多少空气。住高楼的话，纸面风量很大但静压低的油烟机，到了晚餐时间、邻居都在煮饭时，就会显得无力。

VATTI 系列的静压由 **420 Pa** 到 **1,700 Pa**：

- **烟管短而直**，像大多数排屋：[V931](/artemis-series-t-type-range-hood-v931/)（420 Pa）或 [V995](/slim-series-type-range-hood-v995/)（450 Pa）就够用。
- **高楼公寓、烟管长或弯**：从 1,000 Pa 以上开始选。[V997](/vatti-range-hood-v997/) 1,200 Pa、[V929](/vatti-aetheris-series-cooker-hood-v929/) 1,300 Pa、[V938](/vatti-hidden-series-range-hood-v938/) 1,600 Pa、[V960](/vatti-stellar-series-cooker-hood-v960/) 1,700 Pa。

### 噪音（dB）

太吵的油烟机往往太早被关掉，剩下的油烟就会黏在厨房里。VATTI 系列的噪音介于 **46.5 dB**（[V929](/vatti-aetheris-series-cooker-hood-v929/)，最安静）到 54 dB 之间。相差 3 dB 已经听得出明显分别。

## 外排式还是免打孔

外排式抽油烟机把油烟排到屋外，油烟、气味、热气和湿气一并带走。免打孔（内循环）抽油烟机则把空气过滤后送回厨房：能拦截油脂、减少气味，但热气和水汽会留下。

大楼允许的话，选外排式。不允许的话，每一款 VATTI 抽油烟机两种模式都能用。详细说明请看[免打孔抽油烟机](/zh/buying-guide/which-is-better-ducted-or-ductless-range-hood/)。

## 油脂分离与清洁

大多数 VATTI 华帝抽油烟机的油脂分离率为 **92%**，[V959](/vatti-cooker-hood-v959/) 高达 **95%**，V931、V937 和 Athena 系列（V993、V999）则为 85%。机内拦下的油越多，黏在橱柜和天花板上的就越少。

拦下的油总要清理，而 VATTI 抽油烟机在这方面有所不同：

- **热熔自动清洗**，例如 [V917](/vatti-cooker-hood-v917-carbon-grey/)：17 分钟、七个阶段的清洗程序，把机内加热到油脂融化，再由风机把油排出。不用加水，也不用倒水。
- **蒸汽自动清洗**，例如 [V997](/vatti-range-hood-v997/)；[V938](/vatti-hidden-series-range-hood-v938/) 则同时使用蒸汽和热水。

## 保修

每台 VATTI 抽油烟机的**电机保修 10 年**，整机保修 2 年；完成[电子保修登记](/vatti-ewarranty/)后，自动清洗部件享有 2+3 年保修。电机是每次煮食都在工作的部件。

## 常见问题

**用炒锅爆炒需要多大风量？**
一般厨房的话，VATTI 系列的抽油烟机风量全都超过 1,800 m³/h，足够应付大多数厨房。开放式厨房或天天猛火煮食，建议选 2,500 m³/h 以上。

**我住高楼公寓，应该注意什么？**
静压 1,000 Pa 以上。公寓的烟管通常又长又共用，油烟能不能真正排出去，靠的就是静压。

**哪种抽油烟机最容易清洁？**
有自动清洗功能的。热熔清洗完全不用水；蒸汽清洗能清洁风机和机内腔体。两者都比每周拆下油网刷洗轻松得多。

**VATTI 抽油烟机可以配其他品牌的煤气炉吗？**
可以，抽油烟机能吸走任何煤气炉的油烟。至于烟灶联动，也就是点火时油烟机自动启动的功能，只适用于支持此功能的 VATTI 煤气炉。

**在哪里可以买到 VATTI 抽油烟机？**
通过全马各地的 VATTI 授权经销商购买。可在[经销商名单](/store-locations/)找到离你最近的一家，或把厨房照片通过 WhatsApp 发给我们，我们会推荐合适的型号。

## 总结

适合马来西亚家庭的抽油烟机，不只是纸面上最强的那一台。看风量配合厨房大小，看静压配合你的烟管，看噪音决定每天用得舒不舒服。能外排就选外排，再挑一台容易清洁的，让它一直像第一天那样好用。

本文的英文版是 [types of kitchen hood](/buying-guide/types-of-range-hoods/)。

[查看 VATTI 抽油烟机](/zh/kitchen-hood-in-malaysia/)
'
WHERE path = 'buying-guide/types-of-range-hoods' AND lang = 'zh-MY';
