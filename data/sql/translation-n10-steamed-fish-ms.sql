-- N10, steamed fish, Malay edition (content schedule, November). Paired with
-- piece-n10-steamed-fish.sql (id 130) by translation_key
-- 'steamed-fish-recipe'; the Chinese edition is the -zh file.
--
-- Keyword (keyword-map.sql, Ubersuggest MY ms): `resepi ikan stim limau` 720
-- (SD 17), with `resepi ikan stim` 390 (SD 15) and `resepi ikan stim halia
-- chinese style` 390. The slug and title use "resepi", the spelling people
-- search; the section folder is the site's "resipi". This edition leads with
-- the lime style, which carries the Malay volume: its first recipe card is the
-- lime fish and its featured image is the lime plate (9115). The ginger and soy
-- style is the second card. Both are halal as written (no cooking wine).
--
-- Same facts and method as the English. Product pages keep their English
-- URLs; N9 and the oven category link to their Malay editions. Malaysian
-- Malay, not Indonesian.
--
-- Retargeted 2026-12-09 (improvement 31) to `siakap stim limau`, 4,400 a month
-- (Ubersuggest MY ms, SD 26; 8,100 in February), with `ikan siakap stim limau`
-- 1,600 and `siakap stim halia` 590. Every result on page one for the old
-- target titles the dish "Ikan Siakap Stim Limau" (Che Nom, rasa.my, Cookpad,
-- YouTube, under a video pack and an AI Overview); this page never said
-- siakap in its title and sat at 8.5 for `resepi ikan stim limau` (243
-- impressions, 5 Nov to 7 Dec) and 8.1 for `ikan stim halia` (219). Title,
-- H1, meta, headings and card names now say siakap. Slug unchanged. Added,
-- as in the English and Chinese: the time answer in the first paragraph, a
-- steaming time table by weight, a section on both sauces, two FAQs.

INSERT INTO article (id, slug, path, section, title, h1, meta_description, body_md, word_count, reading_minutes, author, featured_image_id, published_at, modified_at, schema_disabled, is_published, lang, translation_key, featured_image_alt)
VALUES (131, 'resepi-ikan-stim-limau', 'resipi/resepi-ikan-stim-limau', 'recipe',
'Resepi Ikan Siakap Stim Limau dan Siakap Stim Halia',
'Resepi Ikan Siakap Stim Limau dan Siakap Stim Halia, dalam Ketuhar Stim',
'Siakap stim limau dengan kuah limau nipis, cili padi dan bawang putih, dan siakap stim halia gaya Cina dengan kicap. Berapa lama mengukus ikan ikut berat, dalam ketuhar stim atau kuali.',
'Siakap stim limau ialah masakan ikan yang ringkas, dan masa mengukus yang menentukan jadinya: kira-kira 10 hingga 12 minit untuk seekor siakap 600 hingga 700 g pada wap penuh, dan 6 hingga 8 minit untuk fillet atau ikan nipis seperti bawal. Beberapa minit terlebih dan isinya menjadi kering dan keras; terkurang dan isinya melekat pada tulang. Halaman ini memberi jadual masa mengukus ikut berat, cara membuat kedua-dua kuah, dan dua resepi, ikan siakap stim limau dengan cili padi dan bawang putih, dan siakap stim halia gaya Cina dengan kicap dan daun bawang, dengan cara ketuhar stim dan cara kuali.

### Ringkasan

- **Ikan:** seekor siakap atau ikan merah seberat 600 hingga 700 g untuk 3 hingga 4 orang.
- **Masa:** kira-kira 10 hingga 12 minit mengukus untuk ikan sebesar itu; jadual di bawah memberi masa untuk saiz lain.
- **Masak apabila:** isi di bahagian paling tebal, dekat kepala, putih sepenuhnya dan tertanggal dari tulang.
- **Tetapan ketuhar stim:** tahap wap paling tinggi.

## Memilih ikan

Mana-mana ikan isi putih yang pejal sesuai. **Siakap** ialah pilihan paling biasa di Malaysia. **Ikan merah** dan **kerapu** lebih pejal dan manis; **bawal** lebih nipis dan masak beberapa minit lebih cepat. Minta penjual ikan membuang sisik dan perutnya. Ikan segar matanya jernih, insangnya merah dan isinya melantun semula apabila ditekan.

Untuk ikan yang lebih tebal daripada 3 cm di bahagian paling tebal, toreh dua atau tiga kali secara serong di setiap sisi hingga ke tulang. Wap sampai ke tengah lebih cepat, dan bahagian tebal masak serentak dengan ekornya.

## Berapa lama mengukus ikan

Ikut berat ikan dan tebalnya di bahagian paling tebal. Masa di bawah dikira dari saat ikan dimasukkan ke dalam ketuhar stim yang sudah penuh wap pada tahap paling tinggi, atau diletakkan di atas rak di atas air yang mendidih kuat.

| Ikan | Saiz | Masa mengukus |
|---|---|---|
| Fillet | kira-kira 2 cm tebal | 6 hingga 8 minit |
| Bawal atau ikan nipis lain, seekor | 300 hingga 400 g | 6 hingga 8 minit |
| Ikan kecil, seekor | 400 hingga 600 g | 8 hingga 10 minit |
| Siakap atau ikan merah | 600 hingga 700 g | 10 hingga 12 minit |
| Ikan besar, seekor | 700 g hingga 1 kg | 12 hingga 15 minit |
| Kerapu tebal | lebih 1 kg | 15 hingga 18 minit |

Periksa pada masa paling singkat. Cucuk garpu pada torehan di bahagian paling tebal, dekat kepala: isinya patut putih sepenuhnya dan tertanggal dari tulang; jika masih nampak lutsinar, kukus 2 minit lagi. Toreh ikan yang lebih tebal daripada 3 cm seperti di atas, atau ekornya kering sebelum bahagian tengah masak. Ini masa memasak untuk hidangan ini, bukan angka daripada VATTI. Suhu lalai mod stim paling tinggi ialah 110°C pada VA05 dan 120°C pada VA06, dan boleh dilaraskan dari 101 hingga 120°C pada kedua-duanya.

**Fillet ikan.** Susun fillet selapis di atas pinggan, bahagian kulit di bawah, di atas beberapa hirisan halia. Potong sama tebal supaya semuanya masak serentak.

## Kuah ikan stim: kuah limau dan kuah kicap

Kedua-dua kuah dituang selepas air kukusan dibuang, supaya tiada apa yang mencairkannya.

- **Kuah siakap stim limau:** 150 ml stok ayam atau air didihkan bersama bawang putih, cili padi, 2 sudu besar sos ikan dan 1 sudu besar gula, kemudian air 4 hingga 5 biji limau nipis dikacau masuk selepas api ditutup. Rasa sebelum dituang: masam dahulu, kemudian masin, kemudian pedas.
- **Kuah kicap untuk siakap stim halia:** 3 sudu besar kicap cair, 3 sudu besar air, 1 sudu kecil gula dan 1 sudu kecil minyak bijan, dipanaskan hingga gula larut: satu bahagian kicap kepada satu bahagian air. Untuk rasa lebih ringan, guna 2 sudu besar kicap dan 4 sudu besar air; untuk rasa lebih dalam, guna stok ayam sebagai ganti air. Tuang minyak panas ke atas halia dan daun bawang dahulu, kemudian kuah di sekeliling ikan, bukan di atas halia.

## Kenapa mengukus dalam ketuhar stim

Di atas dapur, ikan dikukus di atas air mendidih dengan tudung tertutup. Haba datang dari bawah, air boleh kering, dan wap yang terkumpul menitis dari tudung ke atas ikan lalu mencairkan kuahnya. Dalam ketuhar stim, wap memenuhi seluruh ruang, jadi ikan masak sekata dari setiap sisi.

Kedua-dua ketuhar kombi VATTI boleh mengukus: [VA05](/built-in-combi-oven-va05/) ada mod stim rendah, sederhana dan tinggi, dan [VA06](/vatti-magic-series-combi-oven-va06/) ada tiga mod mengukus, tangki air 1.3 L dan, menurut VATTI, tiada air yang menitis. Gunakan tetapan paling tinggi untuk ikan. Panduan kami tentang [apa itu ketuhar stim](/ms/panduan-membeli/apa-itu-ketuhar-stim/) menerangkan cara ia berfungsi dan apa lagi yang boleh dimasak.

[![Ketuhar kombi VATTI VA05](https://cdn.vattimalaysia.com/2026/08/built-in-combi-oven-va05-front.webp)](/built-in-combi-oven-va05/)
[![Ketuhar kombi VATTI VA06](https://cdn.vattimalaysia.com/2026/08/vatti-magic-series-combi-oven-va06-front.webp)](/vatti-magic-series-combi-oven-va06/)

## Ikan siakap stim limau

Ikan siakap stim limau masam dan pedas: ikan dikukus bersama serai dan halia, kemudian disiram kuah panas air limau nipis, bawang putih, cili padi dan sos ikan. Ia hampir sama dengan ikan stim limau gaya Thai, dan caranya sama. Bahan dan langkahnya ada dalam kad resepi pertama di bawah.

Masukkan air limau selepas api ditutup. Air limau yang mendidih menjadi pahit, jadi panaskan kuah dahulu dan perah limau ke dalamnya sejurus sebelum dituang.

## Siakap stim halia gaya Cina

Gaya Cina menumpukan pada ikan itu sendiri: dikukus sekejap, air kukusan dibuang, kemudian halia muda dan daun bawang segar, minyak panas dan kuah kicap yang ringan. Pada Tahun Baru Cina, ikan stim dihidangkan seekor penuh, berkepala dan berekor, sebagai lambang rezeki yang melimpah. Bahan dan langkahnya ada dalam kad resepi kedua di bawah.

![Ikan stim gaya Kantonis di atas pinggan putih, ditabur halia, daun bawang dan cili merah dalam kicap cair, dengan semangkuk nasi di sebelahnya.](https://cdn.vattimalaysia.com/2026/11/steamed-fish-cantonese.webp)

Tiga perkara yang membezakannya:

- **Buang air kukusan.** Air itu membawa bau hanyir. Tuang keluar sebelum menambah kuah.
- **Bahan aromatik segar di atas.** Kukus ikan di atas halia tua dan daun bawang, kemudian buang dan tabur hirisan segar di atasnya.
- **Siram minyak panas.** Panaskan minyak hingga berkilat dan tuang ke atas halia dan daun bawang. Itulah yang mengeluarkan wanginya.

## Soalan lazim ikan stim

**Berapa lama mengukus ikan?**
Kira-kira 10 hingga 12 minit untuk seekor ikan 600 hingga 700 g pada wap penuh, dan 6 hingga 8 minit untuk fillet atau ikan nipis seperti bawal. Periksa bahagian paling tebal dekat kepala: isinya patut putih sepenuhnya dan tertanggal dari tulang. Untuk saiz lain, lihat jadual di atas: dari 6 minit untuk fillet hingga 18 minit untuk kerapu besar.

**Perlukah air mendidih sebelum ikan dimasukkan?**
Perlu. Masukkan ikan hanya apabila wap sudah naik: air dalam kuali mendidih kuat, atau ketuhar stim sudah dipanaskan pada tahap wap paling tinggi. Ikan yang dimasukkan sebelum wap naik masak perlahan dan tidak sekata, dan masa dalam jadual tidak lagi tepat.

**Bagaimana membuat kuah siakap stim limau?**
Didihkan 150 ml stok atau air bersama bawang putih, cili padi, sos ikan dan gula, tutup api, kemudian kacau air 4 hingga 5 biji limau nipis ke dalamnya. Buang air kukusan dahulu, kemudian tuang kuah panas ke atas ikan.

**Bolehkah mengukus ikan tanpa pengukus?**
Boleh. Dalam kuali, letakkan pinggan di atas rak di atas air mendidih, tutup dan kukus dengan api besar. Dalam ketuhar stim, letakkan pinggan di atas dulang dan gunakan tetapan wap paling tinggi.

**Kenapa ikan stim saya berbau hanyir?**
Biasanya kerana air kukusan dihidangkan bersamanya. Buang air itu, dan kukus ikan di atas halia dan serai atau daun bawang. Ikan yang segar paling penting.

**Bolehkah mengukus ikan beku?**
Cairkan dalam peti sejuk dahulu dan keringkan. Mengukus dari beku menjadikan bahagian luar terlebih masak sebelum bahagian tengah masak.

**Ikan apa paling sesuai untuk dikukus?**
Siakap paling biasa. Ikan merah dan kerapu lebih pejal dan manis; bawal lebih nipis dan lebih cepat masak.

## Kesimpulan

Ikan stim memerlukan ikan yang segar, masa mengukus yang singkat dan kuah yang ditambah di hujung. Dalam ketuhar stim ia hampir pasti menjadi: wap memenuhi seluruh ruang dan ikan masak sekata. Lihat [ketuhar kombi dan ketuhar stim VATTI](/ms/ketuhar-kombi/), atau baca [apa itu ketuhar stim](/ms/panduan-membeli/apa-itu-ketuhar-stim/) untuk melihat apa lagi yang boleh dimasak.

[Bandingkan ketuhar kombi VATTI](/ms/ketuhar-kombi/)
', 1150, 5, 'Vatti Malaysia', 9115, '2026-11-05T20:00:00+08:00', '2026-12-09T12:00:00+08:00', 0, 1, 'ms-MY', 'steamed-fish-recipe',
'Ikan stim limau: seekor siakap dikukus dalam kuah limau dan cili yang jernih, ditabur daun ketumbar, bawang putih, cili padi dan hirisan limau.');
INSERT INTO article_category (article_id, category_id, is_primary) VALUES (131, (SELECT id FROM blog_category WHERE slug = 'recipe'), 1);
INSERT INTO article_image (article_id, image_id, position) VALUES (131, 9114, 1);

INSERT INTO recipe (id, article_id, position, name, description, prep_minutes, cook_minutes, total_minutes, yield_qty, yield_label, cuisine, meal_category, calories, notes, hero_image_id) VALUES
  (19, 131, 1, 'Ikan Siakap Stim Limau',
   'Seekor ikan dikukus bersama serai dan halia, kemudian disiram kuah panas air limau nipis, bawang putih, cili padi dan sos ikan.',
   15, 15, 30, '4', '3 hingga 4 hidangan', 'Malaysia', 'Hidangan Utama', NULL,
   'Tiada ketuhar stim? Letakkan pinggan di atas rak dalam kuali di atas air yang mendidih kuat, tutup dan kukus dengan api besar untuk masa yang sama. Rasa kuah sebelum dituang: masam dahulu, kemudian masin, kemudian pedas.',
   9115),
  (20, 131, 2, 'Siakap Stim Halia Gaya Cina',
   'Seekor ikan dikukus hingga cukup masak, kemudian ditabur halia muda dan daun bawang segar, disiram minyak panas dan kuah kicap yang ringan.',
   15, 15, 30, '4', '3 hingga 4 hidangan', 'Kantonis, Malaysia', 'Hidangan Utama', NULL,
   'Tiada ketuhar stim? Letakkan pinggan di atas rak dalam kuali di atas air yang mendidih kuat, tutup dan kukus dengan api besar untuk masa yang sama. Untuk bawal atau fillet, kukus 6 hingga 8 minit.',
   9114);

INSERT INTO recipe_ingredient (recipe_id, position, text) VALUES
  (19, 1, '1 ekor siakap, 600 hingga 700 g, dibuang sisik dan perut'),
  (19, 2, '2 batang serai, diketuk'),
  (19, 3, '3 cm halia, dihiris'),
  (19, 4, '6 ulas bawang putih, dicincang halus'),
  (19, 5, '6 hingga 8 biji cili padi, dicincang'),
  (19, 6, '4 hingga 5 biji limau nipis, diperah, serta beberapa hirisan untuk hiasan'),
  (19, 7, '2 sudu besar sos ikan'),
  (19, 8, '1 sudu besar gula'),
  (19, 9, '150 ml stok ayam atau air'),
  (19, 10, 'Segenggam daun ketumbar atau daun sup, dicincang'),
  (20, 1, '1 ekor siakap atau ikan merah, 600 hingga 700 g, dibuang sisik dan perut'),
  (20, 2, '4 cm halia tua, dihiris, untuk mengukus'),
  (20, 3, '3 batang daun bawang, 2 dipotong panjang untuk mengukus, 1 dihiris halus'),
  (20, 4, '3 cm halia muda, dihiris halus, untuk ditabur'),
  (20, 5, '1 biji cili merah, dihiris halus (pilihan)'),
  (20, 6, 'Beberapa tangkai daun ketumbar (pilihan)'),
  (20, 7, '3 sudu besar kicap cair'),
  (20, 8, '1 sudu kecil gula'),
  (20, 9, '3 sudu besar air'),
  (20, 10, '1 sudu kecil minyak bijan'),
  (20, 11, '3 sudu besar minyak masak');

INSERT INTO recipe_step (recipe_id, position, text) VALUES
  (19, 1, 'Isi tangki air ketuhar stim dan panaskan dahulu pada tetapan wap paling tinggi.'),
  (19, 2, 'Bilas ikan, keringkan dan toreh dua atau tiga kali di setiap sisi.'),
  (19, 3, 'Letakkan serai dan halia di atas pinggan dalam yang tahan panas, dan letakkan ikan di atasnya.'),
  (19, 4, 'Letakkan pinggan di atas dulang dan kukus selama 10 hingga 12 minit, sehingga isi di bahagian paling tebal putih sepenuhnya.'),
  (19, 5, 'Sementara itu, didihkan stok, bawang putih, cili padi, sos ikan dan gula, kemudian tutup api.'),
  (19, 6, 'Kacau air limau ke dalam kuah panas selepas api ditutup, dan rasa masam, masin dan pedasnya.'),
  (19, 7, 'Keluarkan pinggan, buang air kukusan dan keluarkan serai dan halia.'),
  (19, 8, 'Tuang kuah limau panas ke atas ikan, tabur daun ketumbar dan hirisan limau, dan hidangkan segera.'),
  (20, 1, 'Isi tangki air ketuhar stim dan panaskan dahulu pada tetapan wap paling tinggi.'),
  (20, 2, 'Bilas ikan, keringkan bahagian dalam dan luar, dan toreh dua atau tiga kali di setiap sisi jika ia tebal.'),
  (20, 3, 'Letakkan halia tua dan daun bawang yang dipotong panjang di atas pinggan tahan panas, dan letakkan ikan di atasnya.'),
  (20, 4, 'Letakkan pinggan di atas dulang dan kukus selama 10 hingga 12 minit, sehingga isi di bahagian paling tebal putih sepenuhnya dan tertanggal dari tulang.'),
  (20, 5, 'Sementara itu, panaskan kicap cair, gula, air dan minyak bijan dalam periuk kecil hingga gula larut.'),
  (20, 6, 'Keluarkan pinggan, buang air kukusan dan buang halia dan daun bawang di bawahnya.'),
  (20, 7, 'Tabur halia muda, daun bawang dan cili yang dihiris di atas ikan.'),
  (20, 8, 'Panaskan minyak masak hingga berkilat dan tuang ke atas halia dan daun bawang sehingga berdesis.'),
  (20, 9, 'Tuang kuah kicap panas di sekeliling ikan, tabur daun ketumbar dan hidangkan segera bersama nasi.');

-- Appliance line ("Cooked in") and Recipe keywords, 2026-11-26. See refresh-recipes-2026-11.sql.
UPDATE recipe SET appliance_md = 'Ketuhar kombi [VA05](/built-in-combi-oven-va05/) atau [VA06](/vatti-magic-series-combi-oven-va06/), tahap stim tertinggi', keywords = 'siakap stim limau, ikan siakap stim limau, resepi ikan stim limau, resepi ketuhar stim' WHERE id = 19;
UPDATE recipe SET appliance_md = 'Ketuhar kombi [VA05](/built-in-combi-oven-va05/) atau [VA06](/vatti-magic-series-combi-oven-va06/), tahap stim tertinggi', keywords = 'siakap stim halia, ikan stim halia, ikan stim gaya cina, resepi ikan stim' WHERE id = 20;
