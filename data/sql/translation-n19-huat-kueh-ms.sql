-- N19, huat kueh, Malay edition (content schedule, January 2027). Paired with
-- piece-n19-huat-kueh.sql (id 165) by translation_key 'huat-kueh-recipe'; the
-- Chinese edition is the -zh file. Published
-- 2027-01-01.
--
-- Keyword (keyword-map.sql, Ubersuggest MY ms, 2026-12-31): `huat kuih` 390
-- (SD 20). `apam cina`, the Malay name for it, has autocomplete but no figure
-- and rides in the title. `apam beras` (2,900) and `kuih apam` (2,400) are a
-- different kuih and are not targeted.
--
-- Results page (Ubersuggest SERP MY ms for huat kuih, collected 2026-12-07;
-- Firecrawl KL and pages read 2026-12-31): images, AI Overview, short videos,
-- then English recipe blogs, YouTube, a rice flour maker's recipe in English and
-- Facebook. For resepi huat kuih, one Malay page: a countertop steamer seller's
-- short recipe with no reasons why the tops stay shut. Malay videos use rice,
-- rice flour or plain flour, in cups, steamed 15 to 20 minutes on high. Nothing
-- in Malay gives a time by cup size, a table of failures or a steam oven method.
--
-- Same recipes, figures, method and VATTI claims as the English; the one
-- addition is the cup measure beside every gram figure (cawan sukat 250 ml), and
-- a sentence saying grams are more accurate. Moulds are "acuan" throughout, so
-- "cawan" only ever means a measure. Product pages keep their English URLs; the
-- oven category, the steam oven guide and the recipes link to their Malay
-- editions. The page says what is in the cake (no egg, lard or alcohol) and
-- makes no halal claim. Malaysian Malay.

INSERT INTO article (id, slug, path, section, title, h1, meta_description, body_md, word_count, reading_minutes, author, featured_image_id, published_at, modified_at, schema_disabled, is_published, lang, translation_key, featured_image_alt)
VALUES (166, 'resepi-huat-kuih', 'resipi/resepi-huat-kuih', 'recipe',
'Resepi Huat Kuih (Apam Cina) Merekah dan Gebu, Sukatan Cawan',
'Resepi Huat Kuih untuk Tahun Baru Cina, Dikukus dalam Ketuhar Stim',
'Resepi huat kuih merah jambu dan gula melaka, sukatan cawan dan gram. Kukus 18 hingga 20 minit dengan wap paling kuat, dan sebab kuih tidak merekah.',
'Huat kuih (apam Cina, 发糕) merekah di atas apabila tiga perkara ada serentak: serbuk penaik yang masih baru, acuan keras yang diisi 90% penuh, dan wap yang kuat dari minit pertama. Kukus acuan 100 ml selama 18 hingga 20 minit dalam mod stim paling panas tanpa membuka pintu. Resepi ini menghasilkan enam biji kuih gebu tanpa telur, merah jambu atau gula melaka, dalam ketuhar kombi VATTI atau kuali, dan menunjukkan apa yang perlu diubah jika kuih tidak merekah.

### Ringkasan

- **Adunan (merah jambu):** 200 g (1⅔ cawan) tepung gandum, 50 g (⅓ cawan) tepung beras dan 1 sudu besar (12 g) serbuk penaik kepada 240 ml cecair.
- **Acuan:** acuan keras 100 ml, lebar kira-kira 7 cm, dialas cawan kertas dan diisi 90% penuh.
- **Wap:** mod stim paling panas pada 110°C, siap dipanaskan sebelum acuan dimasukkan.
- **Masa:** 18 hingga 20 minit, pintu tertutup.
- **Masak apabila:** bahagian atas merekah menjadi tiga atau empat kelopak dan lidi keluar bersih.
- **Hasil:** 6 biji. Gandakan untuk sedulang 12 biji.
- **Tahan:** 3 hari dalam peti sejuk atau 1 bulan dalam peti beku. Simpan dalam peti sejuk dalam masa 2 jam.

## Kenapa huat kuih merekah

Huat (发) bermaksud naik dan juga makmur, sebab itulah kuih yang merekah luas menjadi pilihan pada Tahun Baru Cina. Cara ia merekah mudah sahaja. Wap memasak kulit kuih dahulu, sedangkan adunan di tengah masih basah dan sedang naik. Apabila bahagian tengah menolak cukup kuat, kulitnya terbelah, biasanya menjadi tiga atau empat kelopak.

Jadi, apa sahaja yang membantu kuih merekah sebenarnya membantu bahagian tengahnya naik cepat dan tegak: serbuk penaik yang masih aktif, wap yang kuat dari mula, dan acuan yang tidak mengembang ke tepi. Jika wap lemah pada mulanya, seluruh kuih masak pada kadar yang sama dan permukaannya kekal licin membulat.

## Kenapa huat kuih tidak merekah, dan cara membetulkannya

Lihat kuih yang sudah siap, kemudian cari puncanya.

| Apa yang anda lihat | Punca yang mungkin | Apa yang perlu diubah |
| --- | --- | --- |
| Licin membulat, tidak merekah | Wap lemah pada mulanya, atau acuan dimasukkan sebelum wap cukup | Tunggu sehingga ketuhar siap dipanaskan atau air dalam kuali menggelegak, kemudian masukkan acuan dengan cepat |
| Leper dan padat | Serbuk penaik lama, atau adunan dibiarkan selepas digaul | Masukkan ½ sudu kecil serbuk penaik ke dalam air panas: ia patut berbuih serta-merta. Kukus sebaik sahaja acuan diisi |
| Melebar ke tepi seperti mufin | Cawan kertas lembik tanpa acuan, atau acuan diisi kurang daripada tiga suku | Letakkan cawan kertas dalam acuan logam atau seramik dan isi 90% penuh |
| Rekahan kecil dan rapat, kenyal di dalam | Adunan terlalu pekat, atau terlebih gaul | Berhenti sebaik sahaja tiada tepung kering. Jika adunan tidak mengalir dari sudu, tambah 1 sudu besar air |
| Permukaan basah dan berlubang | Air menitis ke atas kuih | Di atas dapur, balut tudung dengan kain dan ikat hujungnya di atas. Dalam ketuhar, kosongkan para di atas kuih |
| Merekah, kemudian mendap | Pintu atau tudung dibuka awal, atau bahagian tengah belum masak | Jangan buka sebelum masa paling singkat untuk saiz acuan anda, kemudian uji dengan lidi |

## Mengukus huat kuih dalam ketuhar kombi VATTI

Dua ketuhar dalam rangkaian semasa VATTI boleh mengukus: [VA05](/built-in-combi-oven-va05/) dan [VA06](/vatti-magic-series-combi-oven-va06/). Gunakan wap paling kuat pada mana-mana satu. Ruang tertutup yang penuh dengan wap sesuai untuk huat kuih, kerana setiap acuan di atas dulang bermula serentak dan tiada tudung untuk dibuka.

| | VA05 | VA06 |
| --- | --- | --- |
| Mod stim untuk huat kuih | Paling panas daripada tiga, 101 hingga 120°C | Paling panas daripada tiga, 101 hingga 120°C, dengan jumlah stim tinggi |
| Tetapkan pada 110°C | Suhu lalai mod itu | Turunkan daripada suhu lalai, 120°C |
| Prapanas | Automatik. Berbunyi, kemudian mula selepas 1 minit | Automatik. Meminta makanan dimasukkan, kemudian mula selepas 1 minit |
| Program kukus pau (H01) | 12 biji pau, aras 2 | 12 biji pau, aras 2 |
| Cara wap masuk | Dua saluran wap; wap cepat memenuhi ruang dan sampai ke makanan dari setiap arah | Dua penyejat suntikan terus dan susunan muncung wap |
| Kapasiti | 70 L | 70 L |
| Ruang dalam, L x T x D | 480 x 370 x 430 mm | Tidak diterbitkan |
| Tangki air | Kapasiti tidak diterbitkan | 1.3 L |
| Titisan air | Tidak dinyatakan | "No water dripping" pada helaian spesifikasinya |
| Fungsi penapaian, untuk adunan yis | Ada | Ada |

Suhu, prapanas dan program pau diambil daripada dua manual arahan yang disenaraikan di bahagian bawah halaman ini. Manual tidak memberi tetapan atau masa untuk huat kuih, jadi 110°C dan masa di sini ialah pilihan resepi ini: nilai melalui rekahan dan lidi. Ketuhar air fryer terbina dalam [O7559](/vatti-built-in-air-fryer-oven-07559/) boleh membakar dan air fry, tetapi helaian spesifikasinya tidak menyenaraikan fungsi stim, jadi ia bukan ketuhar untuk kuih ini. Panduan kami menerangkan [apa itu ketuhar stim](/ms/panduan-membeli/apa-itu-ketuhar-stim/) dan apa lagi yang boleh dimasak.

Kami belum menguji tempoh mengukus ini dalam ketuhar VATTI. Pastikan lidi keluar bersih sebelum anda mengeluarkan kuih.

[![Ketuhar kombi VATTI VA05](https://cdn.vattimalaysia.com/2026/08/built-in-combi-oven-va05-front.webp)](/built-in-combi-oven-va05/)
[![Ketuhar kombi VATTI VA06](https://cdn.vattimalaysia.com/2026/08/vatti-magic-series-combi-oven-va06-front.webp)](/vatti-magic-series-combi-oven-va06/)

## Cara menyusun dulang dan acuan huat kuih

1. **Pilih acuan yang keras.** Acuan tart atau mufin logam paling cepat panas, dan ini membantu kuih merekah. Acuan seramik dan cawan teh kecil juga boleh: rendam dalam air panas selama 5 minit, kemudian lap kering. Silikon lambat panas, jadi kuih mungkin tidak merekah.
2. **Alas acuan.** Cawan kertas di dalam setiap acuan memudahkan kuih dikeluarkan. Cawan kertas sahaja akan melendut dan adunan melebar.
3. **Jarakkan 3 cm** di atas dulang stim di aras 2, aras yang digunakan oleh kedua-dua manual untuk dua belas biji pau, supaya wap sampai ke sisi setiap acuan. Ruang dalam VA05 selebar 480 mm dan sedalam 430 mm, jadi dua belas acuan 7 cm dalam susunan empat kali tiga memerlukan kira-kira 37 x 27 cm. VATTI tidak menerbitkan saiz dulang stim, jadi susun acuan kosong di atasnya dahulu.
4. **Kosongkan ruang di atas.** Kuih naik melepasi bibir acuan, jadi biarkan para di atasnya kosong.
5. **Isi tangki air** sehingga garisan MAX sebelum mula, supaya wap tidak terhenti di tengah jalan.
6. **Bancuh adunan pusingan kedua secara berasingan.** Serbuk penaik mula bertindak sebaik sahaja basah, jadi adunan yang menunggu giliran 20 minit kurang naik.

## Masa mengukus huat kuih mengikut saiz acuan

Saiz acuan yang menentukan masa, bukan bilangan kuih di atas dulang. Masa untuk acuan 100 ml mengikut kebiasaan huat kuih, iaitu 15 hingga 20 minit. Yang lain ialah anggaran permulaan daripadanya, bukan angka VATTI.

| Acuan | Adunan dalam setiap satu | Masa selepas prapanas |
| --- | --- | --- |
| Mini, 50 ml | 45 ml | 12 hingga 14 minit |
| Biasa, 100 ml | 90 ml | 18 hingga 20 minit |
| Ramekin, 175 ml | 155 ml | 22 hingga 25 minit |
| Satu mangkuk besar, 600 ml | Seluruh adunan | 40 hingga 45 minit |

Uji pada masa paling awal dengan lidi di tengah kuih yang paling besar. Jika ketuhar masih berjalan, jeda dahulu. Berdiri jauh sedikit daripada stim semasa membuka pintu. Jika lidi masih melekit, tutup pintu, tetapkan 3 minit lagi dan mulakan semula ketuhar.

Untuk mangkuk besar, pilih yang lebar supaya adunan tidak lebih daripada kira-kira 5 cm dalam: kedua-dua manual menyarankan makanan yang dikukus setinggi 3 hingga 5 cm.

## Tepung, bahan penaik dan perisa huat kuih

### Tepung gandum atau tepung beras?

Tepung gandum menghasilkan huat kuih yang lembut dan gebu. Tepung beras menghasilkan huat kuih tradisional: lebih putih, lebih padat dan sedikit kenyal, tetapi lebih cepat keras apabila sejuk. Resepi ini menggunakan empat bahagian tepung gandum kepada satu bahagian tepung beras, supaya kuih lembut dengan sedikit rasa asal. Untuk versi tepung gandum sahaja, gunakan 250 g (2 cawan) tepung gandum.

### Serbuk penaik, yis atau garam buah?

| Bahan penaik | Cara guna | Hasilnya |
| --- | --- | --- |
| Serbuk penaik (resepi ini) | 1 sudu besar (12 g) untuk 250 g tepung. Gaul, isi dan terus kukus | Rasa bersih, isi lembut, siap dalam 40 minit |
| Yis | 1 sudu kecil yis segera dan cecair suam. Perap 45 hingga 60 minit sehingga berbuih, gaulkan 1 sudu kecil serbuk penaik, kemudian isi acuan 80% penuh | Bau seperti roti, liang lebih halus dan rekahan lebih kecil |
| Garam buah | Dikacau masuk paling akhir, dan acuan mesti dikukus dalam satu atau dua minit kerana buihnya cepat hilang. Ikut resepi yang khusus untuknya | Rekahan luas dan rasa sedikit masin |

VA05 dan VA06 kedua-duanya mempunyai fungsi penapaian, tempat yang stabil untuk memerap adunan yis.

### Gula melaka, pandan dan dua warna

- **Gula melaka:** kad resepi kedua di bawah. Kuihnya berwarna perang dan harum seperti karamel.
- **Pandan:** kisar 10 helai daun pandan dengan 120 ml air dalam resepi, tapis, tambah air sehingga 120 ml semula, dan gunakan sebagai ganti air biasa. Pewarna merah jambu tidak diperlukan.
- **Dua warna:** simpan satu pertiga adunan putih, warnakan yang lain, dan sudukan adunan putih di atas supaya kedua-dua warna kelihatan pada rekahan.

## Cara menyimpan dan memanaskan semula huat kuih

Sejukkan kuih di atas rak, di luar acuan, supaya bahagian bawahnya tidak basah. Kuih paling sedap pada hari yang sama. Kuih ini lembap dan bersantan, jadi jangan biarkan lama di luar: had Pertubuhan Kesihatan Sedunia (WHO) untuk makanan bermasak pada suhu bilik ialah 2 jam. Dalam tempoh itu, makan atau simpan dalam peti sejuk, tahan sehingga 3 hari, atau dalam peti beku selama 1 bulan, dibalut satu demi satu. Kuih yang sejuk menjadi keras. Wap melembutkannya semula, tanpa pembalut atau penutup dan pada tetapan yang sama, sehingga panas di bahagian tengah: kira-kira 5 minit dari peti sejuk, atau 10 minit dari peti beku.

## Soalan lazim huat kuih

**Kenapa huat kuih saya tidak merekah?**
Biasanya wap lemah semasa acuan dimasukkan, serbuk penaik sudah lama, atau acuan terlalu lembik atau kurang diisi. Tunggu ketuhar siap dipanaskan, atau air dalam kuali menggelegak, sebelum memasukkan acuan. Uji serbuk penaik dalam air panas, dan isi acuan keras 90% penuh.

**Berapa lama huat kuih perlu dikukus?**
18 hingga 20 minit pada wap kuat untuk acuan 100 ml, 12 hingga 14 minit untuk acuan mini 50 ml dan 40 hingga 45 minit untuk satu mangkuk besar. Jangan buka pintu atau tudung sebelum masa paling singkat untuk saiz acuan anda.

**Boleh guna tepung naik sendiri untuk huat kuih?**
Boleh. Gunakan 250 g (2 cawan) tepung naik sendiri sebagai ganti kedua-dua tepung, dan kurangkan serbuk penaik kepada 1 sudu kecil, kerana tepung itu sudah mengandungi bahan penaik.

**Huat kuih boleh dimakan, atau untuk sembahyang sahaja?**
Boleh dimakan, dan resepi ini memang untuk dimakan. Huat kuih untuk meja sembahyang kadangkala kosong rasanya dan kering, kerana yang penting ialah rupanya. Kuih ini tiada telur, lemak haiwan atau alkohol. Hidangkan sejurus sebelum sembahyang, dan makan atau simpan dalam peti sejuk dalam masa 2 jam. Kukus 5 minit untuk melembutkannya semula.

**Adakah huat kuih sama dengan huat kueh, fatt koh dan apam Cina?**
Ya. Huat kuih dan huat kueh ialah dua ejaan bagi nama Hokkien, fatt koh nama Kantonis dan fa gao nama Mandarin, semuanya untuk 发糕. Ramai orang Melayu memanggilnya apam Cina. Apam beras pula kuih lain, dinaikkan dengan yis dan permukaannya biasanya licin.

**Bagaimana mengukus huat kuih tanpa ketuhar stim?**
Didihkan air dalam kuali atau pengukus sehingga menggelegak, balut tudung dengan kain, ikat hujung kain di atas tudung, jauh daripada api, dan kukus dengan api besar untuk masa yang sama. Mulakan dengan air yang cukup untuk 25 minit, atau 50 minit untuk mangkuk besar, supaya tudung tidak perlu dibuka untuk menambah air.

**Boleh bakar huat kuih?**
Hasilnya tidak sama. Haba kering memerangkan bahagian atas dan membentuk kerak, jadi anda mendapat mufin biasa. Dalam ketuhar kombi, gunakan stim sahaja, bukan mod membakar atau stim bakar.

## Lagi resepi untuk ketuhar VATTI

- [Ikan siakap stim limau dan stim halia](/ms/resipi/resepi-ikan-stim-limau/)
- [Tart nenas, terbuka dan gulung](/ms/resipi/resepi-tart-nenas/)
- [Kek kukus coklat moist, sukatan cawan](/ms/resipi/resepi-kek-kukus-coklat-moist/)
- [Telur kukus Chinese style yang licin](/ms/resipi/resepi-telur-kukus/)

## Kesimpulan

Panaskan ketuhar sepenuhnya, guna acuan keras, isi 90% penuh dan jangan buka pintu: itulah sebahagian besar rahsia huat kuih yang merekah. Ketuhar stim membantu pada bahagian yang sering gagal di atas dapur, iaitu wap yang kuat dan sekata untuk setiap acuan dari mula. Lihat [ketuhar terbina dalam VATTI](/ms/ketuhar-kombi/) yang boleh mengukus, membakar dan air fry dalam satu ruang.

[Bandingkan ketuhar kombi VATTI](/ms/ketuhar-kombi/)

## Rujukan

- VATTI, [manual arahan VA05](https://cdn.vattimalaysia.com/2023/08/VA05-instruction-manual.pdf) (bahasa Inggeris): langkah penggunaan, halaman 10; jeda sebelum membuka pintu, halaman 18; mod stim, halaman 19; program, halaman 20; tinggi makanan, halaman 25.
- VATTI, [manual arahan VA06](https://cdn.vattimalaysia.com/2024/03/Megic-Series-Combi-Oven-VA06-Instruction-Manual.pdf) (bahasa Inggeris): langkah penggunaan, halaman 11 dan 12; mod stim, halaman 21; program, halaman 22; tinggi makanan, halaman 27.
- Pertubuhan Kesihatan Sedunia (WHO), [Five keys to safer food](https://www.who.int/docs/librariesprovider2/default-document-library/5keys_en.pdf) (bahasa Inggeris): makanan bermasak pada suhu bilik.', 1886, 9, 'Vatti Malaysia', NULL, '2027-01-01T18:20:00+08:00', '2027-01-01T18:20:00+08:00', 0, 1, 'ms-MY', 'huat-kueh-recipe', NULL);
INSERT INTO article_category (article_id, category_id, is_primary) VALUES (166, (SELECT id FROM blog_category WHERE slug = 'recipe'), 1);

INSERT INTO recipe (id, article_id, position, name, description, prep_minutes, cook_minutes, total_minutes, yield_qty, yield_label, cuisine, meal_category, calories, notes, hero_image_id, appliance_md, keywords) VALUES
  (57, 166, 1, 'Huat Kuih Merah Jambu (Apam Cina)',
   'Kuih kukus gebu tanpa telur dengan santan, berwarna merah jambu dan dikukus dengan wap kuat sehingga merekah.',
   20, 20, 40, '6', '6 biji', 'Cina, Malaysia', 'Kuih', NULL,
   'Kami belum menguji tempoh mengukus ini dalam ketuhar VATTI. Pastikan lidi keluar bersih sebelum anda mengeluarkan kuih. Tiada ketuhar stim? Didihkan air dalam kuali atau pengukus, balut tudung dengan kain, ikat hujung kain di atas tudung, jauh daripada api, dan kukus dengan api besar untuk masa yang sama. Untuk 12 biji, gandakan semua bahan dan kukus di atas satu dulang. Untuk tepung naik sendiri, gunakan 250 g (2 cawan) sebagai ganti kedua-dua tepung dan 1 sudu kecil serbuk penaik. Sukatan cawan menggunakan cawan 250 ml; gram lebih tepat.',
   NULL,
   'Ketuhar kombi [VA05](/built-in-combi-oven-va05/) dalam mod stim paling panas pada 110°C, atau [VA06](/vatti-magic-series-combi-oven-va06/) dengan tetapan sama dan jumlah stim tinggi',
   'huat kuih, resepi huat kuih, huat kueh, apam cina, resepi apam cina, fatt koh, fa gao, kuih tahun baru cina, kuih kukus'),
  (58, 166, 2, 'Huat Kuih Gula Melaka',
   'Huat kuih perang yang harum dengan gula melaka dan pandan, dikukus dengan wap kuat sehingga merekah.',
   50, 20, 70, '6', '6 biji', 'Cina, Malaysia', 'Kuih', NULL,
   'Kami belum menguji tempoh mengukus ini dalam ketuhar VATTI. Pastikan lidi keluar bersih sebelum anda mengeluarkan kuih. Sejukkan air gula sepenuhnya: air gula panas mengaktifkan serbuk penaik di dalam mangkuk, bukan di dalam ketuhar. Lebih gelap gula melaka, lebih gelap kuihnya.',
   NULL,
   'Ketuhar kombi [VA05](/built-in-combi-oven-va05/) dalam mod stim paling panas pada 110°C, atau [VA06](/vatti-magic-series-combi-oven-va06/) dengan tetapan sama dan jumlah stim tinggi',
   'huat kuih gula melaka, huat kueh gula melaka, apam gula melaka kukus, resepi huat kuih gula melaka');

INSERT INTO recipe_ingredient (recipe_id, position, text) VALUES
  (57, 1, '200 g (1⅔ cawan) tepung gandum'),
  (57, 2, '50 g (⅓ cawan) tepung beras'),
  (57, 3, '1 sudu besar (12 g) serbuk penaik yang masih baru'),
  (57, 4, '¼ sudu kecil garam'),
  (57, 5, '100 g (½ cawan) gula kastor'),
  (57, 6, '120 ml (½ cawan) air, pada suhu bilik'),
  (57, 7, '120 ml (½ cawan) santan'),
  (57, 8, '2 sudu besar (30 ml) minyak masak, dan sedikit lagi untuk bahagian atas'),
  (57, 9, 'Beberapa titik pewarna merah jambu atau merah'),
  (58, 1, '130 g (¾ cawan) gula melaka, dicincang'),
  (58, 2, '150 ml (½ cawan + 1½ sudu besar) air'),
  (58, 3, '2 helai daun pandan, disimpul'),
  (58, 4, '200 g (1⅔ cawan) tepung gandum'),
  (58, 5, '50 g (⅓ cawan) tepung beras'),
  (58, 6, '1 sudu besar (12 g) serbuk penaik yang masih baru'),
  (58, 7, '¼ sudu kecil garam'),
  (58, 8, '100 ml (⅓ cawan + 1 sudu besar) santan'),
  (58, 9, '2 sudu besar (30 ml) minyak masak, dan sedikit lagi untuk bahagian atas');

INSERT INTO recipe_step (recipe_id, position, text) VALUES
  (57, 1, 'Alas enam acuan keras 100 ml dengan cawan kertas. Isi tangki air ketuhar sehingga garisan MAX, tetapkan mod stim paling panas pada 110°C selama 20 minit (jumlah stim tinggi pada VA06) dan mulakan. Ketuhar dipanaskan sementara anda membancuh.'),
  (57, 2, 'Kacau gula dan garam dalam air sehingga larut, kemudian masukkan santan, minyak dan pewarna.'),
  (57, 3, 'Ayak tepung gandum, tepung beras dan serbuk penaik ke dalam mangkuk besar.'),
  (57, 4, 'Apabila ketuhar hampir siap dipanaskan, tuang cecair dan kacau sekadar sehingga tiada lagi tepung kering. Adunan patut jatuh perlahan dari sudu seperti reben.'),
  (57, 5, 'Terus isi acuan 90% penuh dan susun berjarak 3 cm di atas dulang stim. Jika suka, celup lidi dalam minyak dan lukis tanda pangkah di atas setiap satu supaya kuih merekah di situ.'),
  (57, 6, 'Apabila ketuhar siap dipanaskan, pakai sarung tangan ketuhar dan berdiri jauh sedikit semasa membuka pintu, kerana stim panas akan keluar. Masukkan dulang stim di aras 2, tutup pintu, tekan mula dan kukus 18 hingga 20 minit. Jika ketuhar sudah bermula sendiri, jeda dahulu sebelum membuka pintu, kemudian tetapkan masa semula dan mulakan semula. Jangan buka pintu sebelum 18 minit.'),
  (57, 7, 'Jika ketuhar masih berjalan, jeda dahulu. Pakai sarung tangan ketuhar dan berdiri jauh sedikit semasa membuka pintu, kerana stim panas akan keluar. Cucuk lidi di tengah kuih; ia patut keluar bersih. Jika belum, tutup pintu, tetapkan 3 minit lagi dan mulakan semula ketuhar.'),
  (57, 8, 'Pakai sarung tangan ketuhar dan keluarkan dulang. Biarkan kuih 5 minit, keluarkan dari acuan dan sejukkan di atas rak. Buang baki air dalam tangki.'),
  (58, 1, 'Didihkan perlahan gula melaka, air dan daun pandan sehingga gula larut, kira-kira 5 minit. Tapis, tambah air sehingga 220 ml jika perlu, dan sejukkan sepenuhnya, kira-kira 30 minit.'),
  (58, 2, 'Alas enam acuan keras 100 ml dengan cawan kertas. Isi tangki air ketuhar sehingga garisan MAX, tetapkan mod stim paling panas pada 110°C selama 20 minit (jumlah stim tinggi pada VA06) dan mulakan. Ketuhar dipanaskan sementara anda membancuh.'),
  (58, 3, 'Ayak tepung gandum, tepung beras, serbuk penaik dan garam ke dalam mangkuk besar.'),
  (58, 4, 'Kacau santan dan minyak ke dalam air gula yang sejuk. Apabila ketuhar hampir siap dipanaskan, tuang ke dalam tepung dan kacau sekadar sehingga tiada lagi tepung kering.'),
  (58, 5, 'Terus isi acuan 90% penuh dan susun berjarak 3 cm di atas dulang stim. Jika suka, lukis tanda pangkah di atas setiap satu dengan lidi yang dicelup minyak.'),
  (58, 6, 'Apabila ketuhar siap dipanaskan, pakai sarung tangan ketuhar dan berdiri jauh sedikit semasa membuka pintu, kerana stim panas akan keluar. Masukkan dulang stim di aras 2, tutup pintu, tekan mula dan kukus 18 hingga 20 minit. Jika ketuhar sudah bermula sendiri, jeda dahulu sebelum membuka pintu, kemudian tetapkan masa semula dan mulakan semula. Jangan buka pintu sebelum 18 minit. Kemudian, jika ketuhar masih berjalan, jeda dahulu. Pakai sarung tangan ketuhar dan berdiri jauh sedikit daripada stim semasa membuka pintu. Kuih patut merekah dan lidi patut keluar bersih. Jika belum, tutup pintu, tetapkan 3 minit lagi dan mulakan semula ketuhar.'),
  (58, 7, 'Pakai sarung tangan ketuhar dan keluarkan dulang. Biarkan kuih 5 minit, keluarkan dari acuan dan sejukkan di atas rak. Buang baki air dalam tangki.');

-- Images: rows in the English file.

UPDATE article SET featured_image_id = 9150, featured_image_alt = 'Lima biji huat kuih merah jambu di atas pinggan, setiap satu merekah menjadi kelopak, dengan limau mandarin di sebelahnya.' WHERE id = 166 AND lang = 'ms-MY';
UPDATE recipe SET hero_image_id = 9150 WHERE id = 57;
UPDATE recipe SET hero_image_id = 9151 WHERE id = 58;
UPDATE article SET body_md = replace(replace(replace(body_md,
  '## Kenapa huat kuih tidak merekah, dan cara membetulkannya' || char(10) || char(10),
  '## Kenapa huat kuih tidak merekah, dan cara membetulkannya' || char(10) || char(10) || '![Dua biji huat kuih merah jambu bersebelahan: satu merekah luas menjadi kelopak, satu lagi licin membulat dan tertutup.](https://cdn.vattimalaysia.com/2027/01/huat-kueh-split-and-smooth.webp)' || char(10) || char(10)),
  '## Cara menyusun dulang dan acuan huat kuih' || char(10) || char(10),
  '## Cara menyusun dulang dan acuan huat kuih' || char(10) || char(10) || '![Dua belas acuan logam beralas cawan kertas, diisi hampir penuh dengan adunan merah jambu, dalam susunan empat kali tiga di atas dulang stim berlubang.](https://cdn.vattimalaysia.com/2027/01/huat-kueh-cups-on-steam-tray.webp)' || char(10) || char(10)),
  '### Gula melaka, pandan dan dua warna' || char(10) || char(10),
  '### Gula melaka, pandan dan dua warna' || char(10) || char(10) || '![Huat kuih gula melaka berwarna perang yang merekah di atas rak penyejuk, di sebelah seketul gula melaka dan daun pandan.](https://cdn.vattimalaysia.com/2027/01/huat-kueh-gula-melaka.webp)' || char(10) || char(10))
  WHERE id = 166 AND lang = 'ms-MY';
INSERT INTO article_image (article_id, image_id, position) VALUES (166, 9153, 1), (166, 9152, 2), (166, 9151, 3);
