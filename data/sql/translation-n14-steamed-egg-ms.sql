-- N14, Chinese steamed egg, Malay edition (content schedule, December). Paired
-- with piece-n14-steamed-egg.sql (id 150) by translation_key
-- 'chinese-steamed-egg-recipe'; the Chinese edition is the -zh file.
--
-- Keyword (keyword-map.sql, Ubersuggest MY ms, 2026-12-02): `telur kukus` 390
-- (SD 24), with `resepi telur kukus` 170 (SD 14). The slug and title spell
-- "resepi", as searched; the section folder is the site's "resipi". Malay
-- searchers also type the English loanword (`steam egg` measures 2,900 in the
-- Malay data), so the title carries it. Page one titles the dish "telur kukus
-- Chinese style" (Rasa, Ajinomoto, TikTok), so this page does too.
--
-- Same recipe, figures, method and VATTI claims as the English; nothing added.
-- Oven method corrected 2027-01-01 to the built-in programme H03: the sources
-- and the reasons are in the English file.
-- Halal as written: the minced meat variation is chicken only. Product pages
-- keep their English URLs; N9, the oven category and the other recipes link to
-- their Malay editions. Malaysian Malay, not Indonesian. No em dashes.

INSERT INTO article (id, slug, path, section, title, h1, meta_description, body_md, word_count, reading_minutes, author, featured_image_id, published_at, modified_at, schema_disabled, is_published, lang, translation_key, featured_image_alt)
VALUES (151, 'resepi-telur-kukus', 'resipi/resepi-telur-kukus', 'recipe',
'Resepi Telur Kukus Chinese Style (Steam Egg) yang Licin',
'Resepi Telur Kukus Chinese Style, Licin Setiap Kali, dalam Ketuhar Stim',
'Telur kukus licin: 3 biji telur, air suam 1.5 hingga 2 kali isipadunya, tapis dan tutup. Guna program ketuhar H03, atau kukus dalam kuali 12 hingga 15 minit.',
'Telur kukus Chinese style (steam egg, 蒸水蛋) yang licin memerlukan tiga perkara: telur yang dipukul dan dicairkan dengan air suam sebanyak 1.5 hingga 2 kali isipadunya, ditapis supaya tiada buih, dan dikukus perlahan dengan bekas bertutup. Dalam ketuhar kombi VATTI, gunakan program telur kukus yang sedia ada, H03; dalam kuali, kukus dengan api kecil kira-kira 12 hingga 15 minit untuk 3 biji telur dalam pinggan cetek. Wap yang terlalu kuat dan air yang menitis ke permukaan itulah yang menjadikannya berlubang-lubang seperti sarang lebah. Resepi ini menunjukkan cara mendapat permukaan licin seperti kaca dalam ketuhar stim, serta cara mengukus dalam kuali.

### Ringkasan

- **Telur:** 3 biji telur besar, kira-kira 150 ml selepas dipukul.
- **Air:** 1.5 kali isipadu telur untuk telur yang masak lembut (225 ml), 2 kali untuk telur yang sangat licin dan cukup-cukup menjadi (300 ml). Suam, kira-kira 40°C.
- **Dalam ketuhar stim:** program telur kukus yang sedia ada, H03 pada VA05 dan VA06, pada saiz yang sepadan dengan bilangan telur anda. Suhu dan masa ditetapkan oleh program itu sendiri. Tutup pinggan secara longgar dengan pinggan tahan panas, atau dengan pembalut plastik tahan panas yang dicucuk beberapa lubang.
- **Dalam kuali:** 12 hingga 15 minit di atas air yang mereneh perlahan dalam pinggan cetek, 8 hingga 10 minit dalam mangkuk kecil individu.
- **Masak apabila:** bahagian tengahnya bergoyang sebagai satu ketulan apabila pinggan digoyang sedikit, dan tiada cecair mengalir apabila pinggan dicondongkan.

## Nisbah telur dan air

Sukat telur, jangan kira bilangannya. Saiz telur berbeza-beza, jadi "sebiji telur dengan sekian sudu air" memberi hasil yang lain setiap kali. Pukul telur, tuang ke dalam jag penyukat dan baca isipadunya, kemudian tambah air sebanyak 1.5 hingga 2 kali ganda. Pada 1.5 kali, telur kekal bentuknya apabila disudu; pada 2 kali, ia cukup-cukup menjadi dan hampir cair di mulut. Lebih daripada itu dan ia tidak akan menjadi langsung.

Gunakan air suam, kira-kira 40°C, terasa suam di tangan tetapi tidak panas: air masak yang dibiarkan sejuk sekejap paling sesuai. Air sejuk dari peti sejuk membuat telur masak tidak sekata, dan air panas mula memasak telur sebelum sampai ke pinggan. Stok ayam tanpa garam sebagai ganti air memberi rasa lebih lemak; jika stoknya bergaram, kurangkan garam separuh.

## Kenapa telur kukus berlubang

Lubang dan liang pada telur kukus datang daripada dua punca.

- **Haba yang terlalu kuat.** Telur masak dan mengeras jauh di bawah takat didih air. Di bawah wap yang mendidih kuat, air dalam adunan mula menggelegak sebelum telur menjadi, dan buih itu terperangkap sebagai lubang.
- **Air menitis ke atasnya.** Di atas dapur, wap berkumpul di bawah tudung dan menitis semula, meninggalkan kesan lekuk dan lapisan berair di permukaan.

Jadi caranya: pukul telur perlahan-lahan tanpa memasukkan udara, tapis adunan dengan penapis halus, pecahkan atau buang buih di permukaan, tutup pinggan, dan pastikan wapnya tidak terlalu kuat.

## Kenapa ketuhar stim memudahkannya

Dalam kuali, untuk mengekalkan wap yang perlahan anda perlu kecilkan api, sendal tudung dengan sebatang penyepit dan meneka. Dengan program telur kukus, ketuhar mengawal haba untuk anda, wap kekal stabil dalam ruang tertutup, dan tiada tudung di atas mangkuk yang mengumpul air.

Kedua-dua ketuhar kombi VATTI ada program telur kukus yang sedia ada, H03 ("Steamed eggs"), dengan pilihan satu, tiga atau lima biji telur: [VA05](/built-in-combi-oven-va05/) dan [VA06](/vatti-magic-series-combi-oven-va06/). Pilih saiz yang sepadan dengan bilangan telur anda, tiga biji untuk resepi ini, dan letakkan pinggan di aras ketiga. Program itu menetapkan suhu dan masanya sendiri, jadi tiada apa lagi yang perlu dilaraskan; manual VA05 tidak menyatakan angkanya. Apabila program tamat, periksa telur dengan ujian goyang. Helaian spesifikasi VA06 juga menyenaraikan "no water dripping" (tiada air menitis). Kedua-dua ketuhar juga ada fungsi stim nasi untuk nasi yang dimakan bersamanya. Panduan kami tentang [apa itu ketuhar stim](/ms/panduan-membeli/apa-itu-ketuhar-stim/) menerangkan cara ia berfungsi dan apa lagi yang boleh dimasak.

[![Ketuhar kombi VATTI VA05](https://cdn.vattimalaysia.com/2026/08/built-in-combi-oven-va05-front.webp)](/built-in-combi-oven-va05/)
[![Ketuhar kombi VATTI VA06](https://cdn.vattimalaysia.com/2026/08/vatti-magic-series-combi-oven-va06-front.webp)](/vatti-magic-series-combi-oven-va06/)

Pinggan masih elok ditutup dalam ketuhar stim: permukaan telur kekal rata, dan tiada kos tambahan. Tutup secara longgar dengan pinggan tahan panas, atau dengan pembalut plastik tahan panas yang dicucuk beberapa lubang, dan jangan sekali-kali tutup rapat.

## Hiasan dan variasi

Hiasan klasiknya sesudu kicap cair dengan beberapa titis minyak bijan dan taburan daun bawang. Bawang goreng atau sesudu minyak bawang menjadikannya lebih Malaysia. Tiga variasi menggunakan adunan telur yang sama. Kami belum menguji masanya dalam ketuhar, jadi periksa sendiri sama ada sudah masak:

- **Dengan ayam cincang.** Perap 100 g ayam cincang dengan 1 sudu kecil kicap cair, ½ sudu kecil tepung jagung dan secubit serbuk lada putih, ratakan nipis di pinggan dan tuang telur di atasnya. Kukus sehingga telur pejal dan ayam masak sepenuhnya, tanpa bahagian yang masih merah jambu.
- **Telur kukus tiga jenis telur (三色蛋).** Potong dadu sebiji telur pitan (century egg) dan sebiji telur masin yang sudah dimasak, tabur di pinggan dan tuang 2 biji telur segar yang dipukul bersama airnya. Jangan masukkan garam: telur masin sudah memberi rasa masin. Kukus sehingga bahagian tengahnya bergoyang sebagai satu ketulan, kira-kira 12 hingga 15 minit dalam kuali.
- **Dengan udang.** Kukus telur biasa sehingga permukaannya mula pejal, susun 6 ekor udang yang dikupas di atasnya dan kukus lagi sehingga udang bertukar merah jambu dan isinya tidak lagi lutsinar.

## Soalan lazim telur kukus

**Berapakah nisbah telur dan air untuk telur kukus?**
1 bahagian telur yang dipukul kepada 1.5 hingga 2 bahagian air suam, mengikut isipadu. Sukat telur dalam jag dan darabkan: 3 biji telur besar menghasilkan kira-kira 150 ml, jadi tambah 225 ml air untuk telur yang masak lembut atau 300 ml untuk telur yang sangat licin.

**Kenapa telur kukus saya tidak licin?**
Biasanya kerana wap terlalu kuat, atau ada buih dalam adunan. Tapis telur yang dipukul, pecahkan buihnya, tutup pinggan, dan gunakan program telur kukus pada ketuhar atau api kecil di bawah kuali. Wap yang kuat membuat air dalam telur menggelegak sebelum telur menjadi, dan itu meninggalkan lubang.

**Kenapa telur kukus saya berair?**
Sama ada air menitis ke atasnya dari tudung, atau terlalu banyak air dalam adunan. Tutup pinggan secara longgar dengan pinggan tahan panas, atau dengan pembalut plastik tahan panas yang dicucuk beberapa lubang, dan hadkan air kepada tidak lebih daripada dua kali isipadu telur. Bahagian tengah yang berair juga boleh bermakna ia perlu dikukus sekejap lagi.

**Berapa lama mengukus telur?**
Dalam kuali, kira-kira 12 hingga 15 minit dengan api kecil untuk 3 biji telur dalam pinggan cetek, dan 8 hingga 10 minit dalam mangkuk kecil individu. Mangkuk yang dalam mengambil masa lebih lama. Dalam ketuhar kombi VATTI, gunakan program telur kukus, H03, pada saiz yang sepadan dengan bilangan telur anda; masanya ditetapkan secara automatik oleh program itu. Dengan mana-mana cara, telur masak apabila bahagian tengahnya bergoyang sebagai satu ketulan dan tiada cecair mengalir apabila dicondongkan.

**Bolehkah membuat telur kukus tanpa pengukus?**
Boleh. Letakkan pinggan di atas rak dalam kuali atau periuk dalam di atas air mendidih, tutup, kemudian kecilkan api supaya air hanya mereneh. Sendal tudung sedikit terbuka dengan sebatang penyepit supaya wapnya perlahan.

**Bolehkah telur kukus disimpan atau dipanaskan semula?**
Paling sedap dimakan segera. Bakinya boleh disimpan bertutup dalam peti sejuk hingga keesokan hari; panaskan semula dengan wap perlahan selama beberapa minit, kerana haba yang kuat membuat telur berair dan liat.

## Lagi resepi untuk ketuhar VATTI

- [Resepi ikan stim limau dan ikan stim halia gaya Cina](/ms/resipi/resepi-ikan-stim-limau/)
- [Kek kukus coklat moist](/ms/resipi/resepi-kek-kukus-coklat-moist/)
- [Cendawan enoki pedas kukus](/ms/resipi/resepi-cendawan-enoki-pedas/)

## Kesimpulan

Telur kukus yang licin bergantung pada menyukat air, menapis telur dan mengekalkan wap yang perlahan. Program telur kukus pada ketuhar kombi VATTI menjaga habanya, dan VA06 dibina supaya tidak menitis, jadi sebahagian besar kerja sudah selesai. Lihat [ketuhar kombi dan ketuhar stim VATTI](/ms/ketuhar-kombi/), atau baca [apa itu ketuhar stim](/ms/panduan-membeli/apa-itu-ketuhar-stim/) untuk melihat apa lagi yang boleh dimasaknya.

[Bandingkan ketuhar kombi VATTI](/ms/ketuhar-kombi/)
', 1210, 6, 'Vatti Malaysia', NULL, '2026-12-02T20:00:00+08:00', '2027-01-01T00:15:00+08:00', 0, 1, 'ms-MY', 'chinese-steamed-egg-recipe', NULL);
INSERT INTO article_category (article_id, category_id, is_primary) VALUES (151, (SELECT id FROM blog_category WHERE slug = 'recipe'), 1);

INSERT INTO recipe (id, article_id, position, name, description, prep_minutes, cook_minutes, total_minutes, yield_qty, yield_label, cuisine, meal_category, calories, notes, hero_image_id, appliance_md, keywords) VALUES
  (41, 151, 1, 'Telur Kukus Chinese Style yang Licin (蒸水蛋)',
   'Telur dipukul bersama air suam, ditapis dan dikukus perlahan bertutup sehingga licin dan lembut, kemudian disiram kicap cair, minyak bijan dan daun bawang.',
   5, NULL, NULL, '2-3', '2 hingga 3 hidangan sebagai lauk sampingan', 'Cina, Malaysia', 'Lauk Sampingan', NULL,
   'Tiada ketuhar stim? Letakkan pinggan bertutup di atas rak dalam kuali di atas air mendidih, kemudian kecilkan api supaya air hanya mereneh, dan sendal tudung sedikit terbuka dengan sebatang penyepit. Kukus 12 hingga 15 minit dan biarkan 2 minit selepas api ditutup. Dalam mangkuk kecil individu, kukus 8 hingga 10 minit.',
   NULL,
   'Ketuhar kombi [VA05](/built-in-combi-oven-va05/) atau [VA06](/vatti-magic-series-combi-oven-va06/), program telur kukus H03',
   'telur kukus, resepi telur kukus, telur kukus chinese style, steam egg, 蒸水蛋, resepi ketuhar stim');

INSERT INTO recipe_ingredient (recipe_id, position, text) VALUES
  (41, 1, '3 biji telur besar (kira-kira 150 ml selepas dipukul)'),
  (41, 2, '225 hingga 300 ml air suam atau stok ayam tanpa garam, 1.5 hingga 2 kali isipadu telur yang dipukul'),
  (41, 3, '¼ sudu kecil garam (separuhkan jika stoknya bergaram)'),
  (41, 4, '2 sudu kecil kicap cair'),
  (41, 5, '½ sudu kecil minyak bijan'),
  (41, 6, '1 sudu kecil air suam, untuk kuah'),
  (41, 7, '1 batang daun bawang, dihiris halus'),
  (41, 8, '1 sudu kecil bawang goreng (pilihan)');

INSERT INTO recipe_step (recipe_id, position, text) VALUES
  (41, 1, 'Isi tangki air ketuhar stim.'),
  (41, 2, 'Pukul telur bersama garam sehingga putih dan kuning telur sebati, dengan mengacau, bukan memukul laju, supaya tiada udara masuk.'),
  (41, 3, 'Tuang telur ke dalam jag penyukat, catat isipadunya dan kacau masuk air suam kira-kira 40°C sebanyak 1.5 hingga 2 kali isipadu itu.'),
  (41, 4, 'Tapis adunan dengan penapis halus ke dalam pinggan cetek tahan panas, kemudian pecahkan atau buang buih di permukaan.'),
  (41, 5, 'Tutup pinggan secara longgar dengan pinggan tahan panas, atau dengan pembalut plastik tahan panas yang dicucuk beberapa lubang. Jangan tutup rapat.'),
  (41, 6, 'Pilih program telur kukus pada ketuhar, H03, dan saiz tiga biji telur, kemudian mulakan. Selepas ketuhar siap dipanaskan, letakkan pinggan di atas rak di aras ketiga, tutup pintu dan biarkan program berjalan. Suhu dan masa ditetapkan oleh program itu sendiri.'),
  (41, 7, 'Periksa apabila program tamat: bahagian tengahnya patut bergoyang sebagai satu ketulan, dan tiada cecair mengalir apabila pinggan dicondongkan. Jika masih cair, jalankan program sekali lagi, periksa setiap beberapa minit dan keluarkan sebaik sahaja bahagian tengahnya pejal.'),
  (41, 8, 'Biarkan pinggan bertutup selama 2 minit supaya telur menjadi sepenuhnya.'),
  (41, 9, 'Campurkan kicap cair, minyak bijan dan air suam, siram ke atas telur, tabur daun bawang dan bawang goreng, dan hidangkan panas dengan nasi.');

-- Image, once the English file's image row (9130) is switched on:
UPDATE article SET featured_image_id = 9130, featured_image_alt = 'Telur kukus Chinese style yang licin dalam pinggan putih cetek, permukaannya berkilat dengan kicap cair, minyak bijan dan hirisan daun bawang.' WHERE id = 151 AND lang = 'ms-MY';
UPDATE recipe SET hero_image_id = 9130 WHERE id = 41;
