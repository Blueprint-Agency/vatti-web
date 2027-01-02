-- N23, kuih seri muka in a steam oven, for Ramadan from about 8 February 2027
-- (content schedule, January 2027). THE MALAY EDITION LEADS: it holds the only
-- measured primary, so it is the piece file and declares the images. English and
-- Chinese are translation-n23-kuih-seri-muka-{en,zh}.sql, sharing
-- translation_key 'kuih-seri-muka-recipe'. Links to the VA05 and VA06, N9 (what
-- a steam oven is), the steamed recipes, and up to the oven pillar.
--
-- Published 2027-01-01, the day it was approved. The owner chose not to wait for a
-- test cook. Each edition says so beside the oven settings and on the recipe card.
-- Take that line out once it has been tested in a VATTI oven.
--
-- Target (Ubersuggest MY ms, 2027-01-01): `resepi kuih seri muka` 720 (SD 26),
-- `resepi kuih seri muka sukatan cawan` 590 (SD 21), so every gram figure has its
-- cup measure (250 ml cup). `kuih seri muka` 9,900 is a buying and picture search
-- as well. `kuih seri muka gula merah` 140 is a variation here, not a second card.
--
-- Results page (Ubersuggest SERP MY ms, collected 2026-11-24; pages read
-- 2027-01-01): a video first, AI Overview, then YouTube, recipe sites, a shop,
-- Facebook. Four Malay pages read. All steam the rice, press it and steam the
-- custard; they give 15 to 30 minutes for the custard. None gives a tin depth, a
-- temperature, a doneness test, a cooling time or storage, and none explains
-- pits or layers that separate.
--
-- VATTI facts, from the two instruction manuals (read 2027-01-01): steam modes
-- 50 to 90°C (default 60), 91 to 100°C (default 100) and 101 to 120°C (VA05 p.19,
-- VA06 p.21); preheat, food in, start after 1 minute (VA05 p.10, VA06 p.12); 6
-- inch steamed cake H28 at level 3 on wire rack or steam pan (VA05 p.21, VA06
-- p.23); steamed food 3 to 5 cm high and the MAX line (VA05 p.25, VA06 p.27); no
-- sealed containers (p.3 in both); steam volume apart from temperature on the
-- VA06 only (pp.9 and 11). 1.3 L tank: VA06 spec. NOT from a manual, so they
-- are untested: 95°C, medium steam volume, every time, every tin size, the
-- 200 ml of liquid. The low mode is ruled out by name because its default may not
-- cook the egg. Nothing here relies on the steamed egg or steamed fish recipes'
-- settings.
--
-- 71°C for egg dishes: FoodSafety.gov. 2 hours at room temperature: WHO. No other
-- brand, price, running cost or installation copy, and no halal claim. Calories
-- NULL. Images: see the foot.

INSERT INTO article (id, slug, path, section, title, h1, meta_description, body_md, word_count, reading_minutes, author, featured_image_id, published_at, modified_at, schema_disabled, is_published, lang, translation_key)
VALUES (191, 'resepi-kuih-seri-muka', 'resipi/resepi-kuih-seri-muka', 'recipe',
'Resepi Kuih Seri Muka Sukatan Cawan, Licin Tanpa Lubang',
'Resepi Kuih Seri Muka Pandan dalam Ketuhar Stim atau Atas Dapur',
'Resepi kuih seri muka sukatan cawan dan gram: pulut padat, kastard pandan licin tanpa lubang. Kukus dua peringkat dalam ketuhar stim atau di atas dapur.',
'Kunci resepi kuih seri muka ini ialah memasak dua lapisannya berasingan: pulut dikukus dahulu selama 30 minit dan ditekan padat, kemudian kastard pandan yang sudah dipekatkan sedikit dituang panas ke atasnya dan dikukus 30 minit lagi dengan wap yang lebih lembut. Dalam ketuhar stim VATTI, gunakan 100°C untuk pulut dan 95°C untuk kastard. Resepi ini untuk loyang 18 cm, dengan sukatan cawan dan gram, dan boleh juga dikukus di atas dapur.

### Ringkasan

- **Loyang:** segi empat sama 18 cm (7 inci), dalam sekurang-kurangnya 5 cm.
- **Pulut:** 300 g (1½ cawan) beras pulut, direndam 3 jam, dengan 200 ml (¾ cawan + 1 sudu besar) cecair sahaja supaya padat.
- **Kastard:** 2 biji telur, 280 ml santan pekat dan 120 ml air pandan, dipekatkan atas api kecil sebelum dituang.
- **Kukus:** 30 minit pada 100°C, kemudian 30 minit pada 95°C.
- **Masak apabila:** bahagian tengah tidak berkocak seperti cecair dan lidi keluar bersih.
- **Potong:** selepas sejuk 1½ hingga 2 jam, dengan pisau yang disapu minyak.
- **Hasil:** 16 potong.

## Mengukus kuih seri muka dalam ketuhar stim VATTI

[VA05](/built-in-combi-oven-va05/) dan [VA06](/vatti-magic-series-combi-oven-va06/) mempunyai tiga mod stim. Untuk kuih ini, gunakan mod yang di tengah bagi kedua-dua lapisan dan tukar suhunya sahaja.

| | VA05 | VA06 |
| --- | --- | --- |
| Mod stim untuk kuih seri muka | Mod tengah, 91 hingga 100°C | Mod tengah, 91 hingga 100°C |
| Pulut | 100°C, suhu lalai mod itu | 100°C, suhu lalai mod itu |
| Kastard | Turunkan ke 95°C | Turunkan ke 95°C |
| Jumlah stim | Tiada tetapan berasingan dalam manualnya | Sederhana |
| Aras para | Aras 3, atas rak dawai | Aras 3, atas rak dawai |
| Prapanas | Automatik. Berbunyi, kemudian mula selepas 1 minit | Automatik. Meminta makanan dimasukkan, kemudian mula selepas 1 minit |
| Tangki air | Kapasiti tidak diterbitkan | 1.3 L |

**Jangan guna mod stim paling rendah untuk kastard.** Dalam kedua-dua manual, julatnya 50 hingga 90°C dan suhu lalainya hanya 60°C, jadi telur mungkin tidak masak. "Wap lembut" di sini bermaksud 95°C, bukan mod paling rendah.

Suhu mod, prapanas dan aras 3 diambil daripada manual, yang menyenaraikan aras itu untuk kek kukus 6 inci. Manual tidak memberi tetapan untuk kuih seri muka. Jadi 95°C, jumlah stim sederhana dan semua masa di sini ialah pilihan resepi ini: nilai dengan lidi, bukan jam sahaja. Oven [O7559](/vatti-built-in-air-fryer-oven-07559/) tiada fungsi stim dalam helaian spesifikasinya, jadi gunakan pengukus di atas dapur. Lihat [apa itu ketuhar stim](/ms/panduan-membeli/apa-itu-ketuhar-stim/) jika anda masih memilih.

Kami belum menguji tempoh memasak ini dalam ketuhar VATTI. Pastikan bahagian tengahnya sudah masak sebelum dihidang: 71°C pada termometer makanan.

[![Ketuhar kombi VATTI VA05](https://cdn.vattimalaysia.com/2026/08/built-in-combi-oven-va05-front.webp)](/built-in-combi-oven-va05/)
[![Ketuhar kombi VATTI VA06](https://cdn.vattimalaysia.com/2026/08/vatti-magic-series-combi-oven-va06-front.webp)](/vatti-magic-series-combi-oven-va06/)

## Lapisan pulut yang padat dan tidak basah

1. **Rendam 3 jam, kemudian toskan betul-betul.** Biarkan beras dalam penapis selama 10 minit. Air rendaman yang tertinggal ialah punca biasa pulut lembik.
2. **Hadkan cecair kepada 200 ml.** Beras yang direndam sudah menyerap air. Santan yang terlalu banyak menjadikan pulut lembut seperti bubur.
3. **Kukus sehingga jernih.** Gigit sebutir: tiada teras putih yang keras.
4. **Tekan semasa panas.** Gunakan belakang sudu atau spatula yang disapu minyak, dan tekan rata sehingga tebalnya kira-kira 1.5 cm. Tekan bahagian tepi dan sudut juga.
5. **Gores permukaannya sedikit dengan garpu.** Permukaan yang kasar membantu kastard melekat.

## Kastard pandan yang licin tanpa lubang

Lubang datang daripada buih udara dan wap yang terlalu panas. Empat perkara menghalangnya:

- **Kacau, jangan pukul.** Kacau telur dan gula perlahan-lahan sehingga gula larut. Jangan sampai berbuih.
- **Tapis dua kali.** Sekali sebelum dipanaskan, sekali lagi semasa menuang.
- **Pekatkan sedikit atas api kecil.** Kacau tanpa henti sehingga kastard menyalut belakang sudu tetapi masih mudah dituang. Tutup api serta-merta. Jika terlalu pekat atau berketul, permukaan kuih akan beralun.
- **Kukus pada 95°C.** Di bawah takat didih, air dalam kastard tidak menggelegak dan tidak meninggalkan lubang.

Tuang kastard panas ke atas pulut yang masih panas, melalui belakang sudu supaya pulut tidak terusik. Pecahkan buih di permukaan dengan hujung lidi.

## Saiz loyang dan tebal lapisan

Loyang yang dalam memerlukan masa lebih lama di bahagian tengah. Kedua-dua manual mengesyorkan makanan kukus setinggi 3 hingga 5 cm, jadi kekalkan tebal kuih kira-kira 3 hingga 3.5 cm.

| Loyang | Sukatan | Tebal kuih | Masa kastard pada 95°C |
| --- | --- | --- | --- |
| Segi empat 18 cm | Resepi ini | Kira-kira 3.5 cm | 30 minit |
| Bulat 20 cm | Resepi ini | Kira-kira 3.5 cm | 30 minit |
| Segi empat 20 cm | Resepi ini | Kira-kira 3 cm | 25 hingga 30 minit |
| Segi empat 23 cm | 1½ kali resepi | Kira-kira 3.3 cm | 30 hingga 35 minit |

Untuk lapisan pulut, kukus 30 minit pada 100°C bagi semua saiz. Loyang logam lebih cepat panas daripada kaca atau seramik. Alas dasarnya dengan daun pisang atau kertas pembakar supaya kuih senang dikeluarkan. Jangan balut loyang dengan ketat: manual melarang makanan dipanaskan dalam bekas tertutup rapat.

## Masalah kuih seri muka dan cara membaikinya

| Apa yang anda lihat | Punca yang mungkin | Apa yang perlu diubah |
| --- | --- | --- |
| Pulut basah atau lembik | Beras tidak ditos, atau terlalu banyak santan | Tos 10 minit dan hadkan cecair kepada 200 ml. Kukus pulut 5 minit lagi pada 100°C sebelum menuang kastard |
| Kastard meresap ke dalam pulut | Pulut tidak cukup padat, atau kastard terlalu cair | Tekan lebih kuat, dan pekatkan kastard sehingga menyalut sudu |
| Dua lapisan terpisah | Pulut sudah sejuk atau berminyak semasa kastard dituang, atau kuih dipotong panas | Tuang semasa kedua-duanya panas, gores permukaan pulut, dan tunggu kuih sejuk |
| Permukaan berlubang | Wap terlalu panas, atau kastard berbuih | Turunkan ke 95°C, kacau perlahan, tapis dan pecahkan buih |
| Permukaan beralun atau berbonggol | Kastard terlalu pekat atau berketul sebelum dituang | Tutup api lebih awal dan tapis semasa menuang |
| Air bertakung di atas | Wap menitis | Kosongkan para di atas kuih. Di atas dapur, balut tudung dengan kain. Serap air dengan tisu dapur |
| Bahagian tengah masih cair | Loyang terlalu dalam atau masa tidak cukup | Kukus 5 minit lagi pada 95°C, kemudian uji semula |

## Cara mengukus kuih seri muka di atas dapur

1. Isi pengukus dengan air yang cukup untuk 35 minit dan didihkan. Balut tudung dengan kain bersih, dan ikat hujung kain di atas tudung, jauh daripada api.
2. Kukus pulut selama 30 minit dengan api sederhana besar. Pakai sarung tangan, keluarkan loyang, buang daun pandan, kemudian tekan dan gores pulut. Pekatkan kastard seperti dalam kad resepi.
3. Tambah air panas, didihkan semula, kemudian kecilkan ke api sederhana kecil. Air patut mereneh, bukan menggelegak kuat.
4. Letak semula loyang, tuang kastard panas ke atas pulut dan kukus 25 hingga 30 minit. Buka tudung sekejap setiap 10 minit untuk melepaskan wap. Buka ke arah yang bertentangan dengan anda supaya wap tidak mengenai muka.
5. Uji dengan lidi, sama seperti dalam ketuhar.

## Cara potong kuih seri muka dengan kemas

1. Sejukkan dalam loyang di atas rak selama 1½ hingga 2 jam, sehingga dasar loyang tidak lagi terasa panas.
2. Jika kastard masih lembut, sejukkan dalam peti sejuk selama 30 minit.
3. Larikan pisau di sekeliling tepi, kemudian keluarkan kuih.
4. Sapu pisau nipis dengan minyak. Tekan lurus ke bawah, jangan gergaji.
5. Lap dan sapu minyak semula selepas setiap potongan. Loyang 18 cm memberi 16 potong, 4 kali 4.

## Jadual untuk berbuka puasa, dan cara menyimpan

Kuih ini mengandungi santan dan telur. Pertubuhan Kesihatan Sedunia (WHO) menyarankan makanan bermasak tidak dibiarkan pada suhu bilik lebih daripada 2 jam, jadi siapkan dekat dengan waktu berbuka. Untuk berbuka sekitar 7.30 malam:

| Masa | Apa yang dibuat |
| --- | --- |
| 1.00 petang | Rendam beras pulut |
| 4.00 petang | Toskan beras, panaskan ketuhar dan kukus pulut |
| 4.50 petang | Tekan pulut, panaskan ketuhar semula, pekatkan dan tuang kastard, kukus lapisan kedua |
| 5.40 petang | Keluarkan dan sejukkan |
| 7.15 malam | Potong dan hidang |

Dua jam itu dikira dari masa kuih keluar dari ketuhar, termasuk masa menyejukkan. Dalam jadual ini, masukkan bakinya ke dalam peti sejuk sebelum 7.40 malam.

Simpan bakinya dalam bekas bertutup di dalam peti sejuk dan habiskan dalam 2 hari. Pulut menjadi keras apabila sejuk. Untuk memanaskannya, pindahkan kuih ke pinggan logam tanpa penutup, kemudian kukus semula pada 100°C selama 5 hingga 8 minit, sehingga panas sepenuhnya. Kami tidak menyarankan pembekuan, kerana kastard mudah berair selepas dinyahbeku.

## Variasi kuih seri muka

- **Gula merah:** cairkan 110 g gula melaka dalam 100 ml air dengan 2 helai daun pandan, tapis, tambah air sehingga 180 ml (⅔ cawan + 1 sudu besar) dan sejukkan. Gunakan sebagai ganti gula dan air pandan.
- **Bunga telang:** rendam 15 kuntum dalam 40 ml air panas, tapis, kemudian tambah air sehingga 40 ml semula. Bahagikan beras, santan dan garam kepada dua. Campur satu bahagian dengan air biru dan satu lagi dengan 40 ml air biasa, kemudian letak berselang-seli di dalam loyang.
- **Pulut hitam:** ia perlu direndam dan dikukus lebih lama. Kukus sehingga butirnya lembut di tengah, bukan ikut jam.

## Soalan lazim kuih seri muka

**Kenapa kuih seri muka berlubang?**
Wapnya terlalu panas, atau kastard ada buih udara. Kacau perlahan, tapis, pecahkan buih dan kukus lapisan atas pada 95°C atau atas api yang membuat air mereneh sahaja.

**Kenapa lapisan kuih seri muka terpisah?**
Biasanya kerana kastard dituang ke atas pulut yang sudah sejuk. Tuang semasa kedua-dua lapisan panas, gores permukaan pulut dengan garpu, dan jangan potong sebelum sejuk.

**Berapa lama kuih seri muka perlu dikukus?**
Kira-kira 60 minit semuanya untuk loyang 18 cm: 30 minit pada 100°C untuk pulut dan 30 minit pada 95°C untuk kastard. Masa prapanas tidak termasuk.

**Bagaimana tahu kastard sudah masak?**
Goyangkan loyang: bahagian tengah patut bergerak sebagai satu ketulan, bukan berkocak. Lidi di tengah patut keluar tanpa kastard basah. Jika ada termometer makanan, bahagian tengah patut sekurang-kurangnya 71°C, suhu selamat untuk hidangan telur.

**Kuih seri muka tahan berapa lama?**
Tidak lebih 2 jam pada suhu bilik, termasuk masa menyejukkan, dan 2 hari dalam peti sejuk. Kukus semula sebelum dimakan supaya pulut lembut.

**Boleh buat kuih seri muka tanpa telur?**
Bukan dengan membuang telur daripada resepi ini, kerana telur membantu kastard mengeras. Gunakan resepi yang memang dibuat tanpa telur, biasanya dengan lebih banyak tepung.

**Boleh guna santan kotak?**
Boleh. Resepi ini menggunakan dua kotak 200 ml: 120 ml untuk pulut dan 280 ml untuk kastard. Goncang kotak dahulu supaya santan sebati.

## Lagi resepi untuk ketuhar VATTI

- [Kek kukus coklat moist, sukatan cawan](/ms/resipi/resepi-kek-kukus-coklat-moist/)
- [Ikan siakap stim limau dan stim halia](/ms/resipi/resepi-ikan-stim-limau/)
- [Cendawan enoki pedas kukus](/ms/resipi/resepi-cendawan-enoki-pedas/)
- [Tart nenas, terbuka dan gulung](/ms/resipi/resepi-tart-nenas/)

## Kesimpulan

Toskan pulut, tekan padat, pekatkan kastard sedikit dan kukus lapisan atas dengan lebih lembut: itulah yang membezakan kuih seri muka yang licin dengan yang berlubang. Ketuhar stim memudahkannya kerana anda menetapkan 95°C dan bukan meneka api. Lihat [ketuhar terbina dalam VATTI](/ms/ketuhar-kombi/) yang boleh mengukus, membakar dan air fry dalam satu ruang.

[Bandingkan ketuhar kombi VATTI](/ms/ketuhar-kombi/)

## Rujukan

- VATTI, [manual arahan VA05](https://cdn.vattimalaysia.com/2023/08/VA05-instruction-manual.pdf) (bahasa Inggeris): bekas tertutup, halaman 3; langkah penggunaan, halaman 10; jeda sebelum membuka pintu, halaman 18; mod stim, halaman 19; kek kukus, halaman 21; tangki air dan tinggi makanan, halaman 24 dan 25.
- VATTI, [manual arahan VA06](https://cdn.vattimalaysia.com/2024/03/Megic-Series-Combi-Oven-VA06-Instruction-Manual.pdf) (bahasa Inggeris): bekas tertutup, halaman 3; tahap jumlah stim, halaman 9; langkah penggunaan, halaman 11 dan 12; mod stim, halaman 21; kek kukus, halaman 23; tangki air dan tinggi makanan, halaman 26 dan 27.
- Pertubuhan Kesihatan Sedunia (WHO), [Five keys to safer food](https://www.who.int/docs/librariesprovider2/default-document-library/5keys_en.pdf) (bahasa Inggeris): makanan bermasak pada suhu bilik.
- FoodSafety.gov, [Safe minimum internal temperatures](https://www.foodsafety.gov/food-safety-charts/safe-minimum-internal-temperatures) (bahasa Inggeris): suhu selamat untuk hidangan telur.', 1795, 8, 'Vatti Malaysia', NULL, '2027-01-01T18:10:00+08:00', '2027-01-01T18:10:00+08:00', 0, 1, 'ms-MY', 'kuih-seri-muka-recipe');
INSERT INTO article_category (article_id, category_id, is_primary) VALUES (191, (SELECT id FROM blog_category WHERE slug = 'recipe'), 1);

INSERT INTO recipe (id, article_id, position, name, description, prep_minutes, cook_minutes, total_minutes, yield_qty, yield_label, cuisine, meal_category, calories, notes, hero_image_id, appliance_md, keywords) VALUES
  (61, 191, 1, 'Kuih Seri Muka Pandan',
   'Pulut kukus bersantan yang ditekan padat, dengan lapisan kastard pandan yang licin di atasnya.',
   210, 60, 270, '16', '16 potong', 'Malaysia', 'Kuih', NULL,
   'Kami belum menguji tempoh memasak ini dalam ketuhar VATTI. Pastikan bahagian tengahnya sudah masak sebelum dihidang: 71°C pada termometer makanan. Masa penyediaan termasuk rendaman 3 jam. Tambah 1½ hingga 2 jam untuk menyejukkan sebelum dipotong. Sukatan cawan menggunakan cawan 250 ml; gram lebih tepat. Tiada ketuhar stim? Kukus pulut 30 minit dengan api sederhana besar dan kastard 25 hingga 30 minit dengan api sederhana kecil, tudung dibalut kain dan hujung kain diikat di atas, jauh daripada api.',
   NULL,
   'Ketuhar kombi [VA05](/built-in-combi-oven-va05/) atau [VA06](/vatti-magic-series-combi-oven-va06/), mod stim tengah: 100°C untuk pulut, 95°C untuk kastard',
   'resepi kuih seri muka, kuih seri muka, seri muka pandan, resepi seri muka pandan, kuih seri muka sukatan cawan, pulut seri muka, kuih salat, kuih berbuka puasa, kuih kukus');

INSERT INTO recipe_ingredient (recipe_id, position, text) VALUES
  (61, 1, 'Pulut: 300 g (1½ cawan) beras pulut'),
  (61, 2, 'Pulut: 120 ml (½ cawan) santan pekat'),
  (61, 3, 'Pulut: 80 ml (⅓ cawan) air'),
  (61, 4, 'Pulut: 1 sudu kecil garam'),
  (61, 5, 'Pulut: 1 helai daun pandan, disimpul'),
  (61, 6, 'Kastard: 10 helai daun pandan, dipotong, dan 120 ml (½ cawan) air untuk dikisar'),
  (61, 7, 'Kastard: 2 biji telur gred A'),
  (61, 8, 'Kastard: 100 g (½ cawan) gula kastor'),
  (61, 9, 'Kastard: ¼ sudu kecil garam'),
  (61, 10, 'Kastard: 50 g (⅓ cawan + 1 sudu besar) tepung gandum'),
  (61, 11, 'Kastard: 20 g (2½ sudu besar) tepung jagung'),
  (61, 12, 'Kastard: 280 ml (1 cawan + 2 sudu besar) santan pekat'),
  (61, 13, 'Sedikit minyak untuk spatula dan pisau');

INSERT INTO recipe_step (recipe_id, position, text) VALUES
  (61, 1, 'Basuh beras pulut dan rendam 3 jam. Tos dalam penapis selama 10 minit. Alas dasar loyang segi empat sama 18 cm dengan daun pisang atau kertas pembakar.'),
  (61, 2, 'Isi tangki air ketuhar sehingga garisan MAX. Pilih mod stim tengah (91 hingga 100°C), tetapkan 100°C selama 30 minit (jumlah stim sederhana pada VA06) dan mulakan prapanas.'),
  (61, 3, 'Gaul beras dengan 120 ml santan, 80 ml air dan 1 sudu kecil garam di dalam loyang. Ratakan dan letakkan daun pandan di atasnya.'),
  (61, 4, 'Apabila ketuhar siap dipanaskan, pakai sarung tangan ketuhar dan berdiri jauh sedikit semasa membuka pintu, kerana stim panas akan keluar. Letakkan loyang di atas rak dawai di aras 3, tutup pintu dan tekan mula. Kukus 30 minit. Jika ketuhar sudah bermula sendiri, jeda dahulu sebelum membuka pintu, kemudian tetapkan masa semula dan mulakan semula.'),
  (61, 5, 'Sementara itu, kisar daun pandan dengan 120 ml air, tapis dan tambah air sehingga 120 ml. Kacau telur, gula dan garam perlahan-lahan. Masukkan kedua-dua tepung dan sedikit santan, kacau sehingga tiada ketulan, kemudian masukkan baki santan dan air pandan. Tapis ke dalam periuk.'),
  (61, 6, 'Apabila masa tamat, pakai sarung tangan ketuhar dan berdiri jauh sedikit semasa membuka pintu. Keluarkan loyang, biarkan sebutir pulut sejuk sekejap dan rasa: jika masih keras di tengah, masukkan semula loyang, tutup pintu, tetapkan 5 minit lagi pada 100°C dan mulakan semula ketuhar. Buang daun pandan, tekan pulut sehingga rata dan padat dengan spatula berminyak, dan gores permukaannya dengan garpu.'),
  (61, 7, 'Isi semula tangki sehingga garisan MAX. Jangan tumpahkan air pada pintu kaca yang masih panas. Tetapkan mod yang sama pada 95°C selama 30 minit dan mulakan prapanas.'),
  (61, 8, 'Panaskan kastard atas api kecil sambil dikacau tanpa henti, sehingga menyalut belakang sudu tetapi masih mudah dituang. Tutup api serta-merta.'),
  (61, 9, 'Apabila ketuhar siap dipanaskan, tapis kastard panas ke atas pulut yang masih panas, melalui belakang sudu. Pecahkan buih. Pakai sarung tangan ketuhar dan berdiri jauh sedikit semasa membuka pintu, kerana stim panas akan keluar. Masukkan loyang di aras 3, tutup pintu, tekan mula dan kukus 30 minit. Jika ketuhar sudah bermula sendiri, jeda dahulu sebelum membuka pintu, kemudian tetapkan semula 30 minit dan mulakan semula.'),
  (61, 10, 'Jika ketuhar masih berjalan, jeda dahulu. Pakai sarung tangan ketuhar dan berdiri jauh sedikit semasa membuka pintu, kerana stim panas akan keluar. Uji kastard: bahagian tengah tidak berkocak seperti cecair, dan lidi di tengah keluar tanpa kastard basah. Jika belum, tutup pintu, tetapkan 5 minit lagi pada 95°C dan mulakan semula ketuhar, kemudian uji semula. Apabila sudah masak, pakai sarung tangan ketuhar dan keluarkan loyang.'),
  (61, 11, 'Sejukkan dalam loyang di atas rak selama 1½ hingga 2 jam, kemudian potong dengan pisau berminyak. Buang baki air tangki dan lap ruang ketuhar.');

-- Images: four, on R2. The first is the cover and the recipe card.

INSERT INTO image (id, url, legacy_url, alt, width, height) VALUES
  (9181, 'https://cdn.vattimalaysia.com/2027/01/kuih-seri-muka-slices.webp', NULL,
   'Potongan kuih seri muka di atas daun pisang, lapisan pulut putih di bawah dan lapisan pandan hijau yang licin di atas.', 1344, 752),
  (9182, 'https://cdn.vattimalaysia.com/2027/01/kuih-seri-muka-pressing-rice.webp', NULL,
   'Spatula menekan pulut kukus sehingga rata dan padat dalam loyang segi empat sama.', 1344, 752),
  (9183, 'https://cdn.vattimalaysia.com/2027/01/kuih-seri-muka-pouring-custard.webp', NULL,
   'Kastard pandan hijau dituang melalui belakang sudu ke atas lapisan pulut dalam loyang.', 1344, 752),
  (9184, 'https://cdn.vattimalaysia.com/2027/01/kuih-seri-muka-smooth-and-pitted.webp', NULL,
   'Dua potong kuih seri muka bersebelahan: satu dengan permukaan hijau yang licin, satu lagi berlubang-lubang.', 1344, 752);
UPDATE article SET featured_image_id = 9181, featured_image_alt = 'Potongan kuih seri muka di atas daun pisang, lapisan pulut putih di bawah dan lapisan pandan hijau yang licin di atas.' WHERE id = 191 AND lang = 'ms-MY';
UPDATE recipe SET hero_image_id = 9181 WHERE id = 61;
UPDATE article SET body_md = replace(replace(replace(body_md,
  '## Lapisan pulut yang padat dan tidak basah' || char(10) || char(10),
  '## Lapisan pulut yang padat dan tidak basah' || char(10) || char(10) || '![Spatula menekan pulut kukus sehingga rata dan padat dalam loyang segi empat sama.](https://cdn.vattimalaysia.com/2027/01/kuih-seri-muka-pressing-rice.webp)' || char(10) || char(10)),
  '## Kastard pandan yang licin tanpa lubang' || char(10) || char(10),
  '## Kastard pandan yang licin tanpa lubang' || char(10) || char(10) || '![Kastard pandan hijau dituang melalui belakang sudu ke atas lapisan pulut dalam loyang.](https://cdn.vattimalaysia.com/2027/01/kuih-seri-muka-pouring-custard.webp)' || char(10) || char(10)),
  '## Masalah kuih seri muka dan cara membaikinya' || char(10) || char(10),
  '## Masalah kuih seri muka dan cara membaikinya' || char(10) || char(10) || '![Dua potong kuih seri muka bersebelahan: satu dengan permukaan hijau yang licin, satu lagi berlubang-lubang.](https://cdn.vattimalaysia.com/2027/01/kuih-seri-muka-smooth-and-pitted.webp)' || char(10) || char(10))
  WHERE id = 191 AND lang = 'ms-MY';
INSERT INTO article_image (article_id, image_id, position) VALUES (191, 9182, 1), (191, 9183, 2), (191, 9184, 3);
