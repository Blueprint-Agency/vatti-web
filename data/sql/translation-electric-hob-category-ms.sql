-- Electric hob category page, Malay edition: /ms/dapur-elektrik/. The category row,
-- its products and the publish switch are in second-category-electric-hob.sql.
--
-- Keyword (keyword-map.sql, 1 Jan 2027): dapur elektrik 1,300 (SD 19). The term also
-- covers portable cookers, which VATTI does not sell, so the page says so in its
-- first paragraph and in the FAQ.
--
-- Results page (Ubersuggest MY ms, collected 5 Dec 2026): AI Overview and images, a
-- marketplace, a shop's video, a fuel company's gas or electric article, two "best
-- of" lists on weak sites, TikTok. None compares built-in models, and the gas or
-- electric question ranks, so it is answered in the opening text.
--
-- Same facts, table, FAQ and products as the English. Malaysian Malay.

INSERT INTO product_category_i18n
  (category_id, lang, slug, name, h1, seo_title, meta_description, intro_md, overview_md, signature_image_alt) VALUES
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'ms-MY', 'dapur-elektrik', 'Dapur Elektrik',
   'Dapur Elektrik Terbina Dalam: Seramik, atau Induksi dan Seramik',
   'Dapur Elektrik Terbina Dalam di Malaysia | VATTI',
   'Dapur elektrik terbina dalam VATTI: seramik, atau induksi dan seramik, dengan dua, tiga atau lima zon. Bandingkan kuasa, lebar dan saiz lubang kaunter.',
   'Gas atau elektrik? Pilih gas jika anda kerap menumis dengan kuali bulat dan api besar. Pilih dapur elektrik jika anda mahu permukaan kaca yang rata tanpa api. VATTI menjual tiga dapur elektrik terbina dalam, bukan dapur mudah alih.',
   '## Tiga dapur elektrik terbina dalam VATTI

Dapur elektrik memanaskan periuk dengan elektrik, bukan api. Ketiga-tiga model ini dipasang di dalam kaunter. VATTI tidak menjual dapur elektrik mudah alih.

| Model | Jenis | Zon | Lebar | Lubang kaunter (L x D) | Kuasa setiap zon |
| --- | --- | --- | --- | --- | --- |
| [VH-IC9-LA](/vatti-cooker-hob-vh-ic9-la/) | Hibrid: induksi dan seramik | 2 | 750 mm | 720 x 390 mm | Induksi 2,000 W, Booster 2,300 W. Seramik 1,000 hingga 2,200 W |
| [ER3601T](/ceramic-cooker-hob-er3601t/) | Seramik | 3 | 580 mm | 560 x 490 mm | 1,200 W; 1,800 W; 1,000 atau 2,200 W |
| [ER5902T](/ceramic-cooker-hob-er5902t/) | Seramik | 5 | 900 mm | 880 x 495 mm | Dua zon 1,200 W; 1,800 W; 700 atau 1,700 W; 1,000 atau 2,200 W |

Pada VH-IC9-LA, zon kiri ialah induksi dan zon kanan seramik. Pada ER3601T dan ER5902T, zon dengan dua angka ada bulatan kecil dan besar, dan anda boleh menukar antara kedua-duanya. Lebar dan saiz lubang ini daripada katalog VATTI 2026, dengan lubang ditulis lebar x dalam. Minta [pengedar](/store-locations/) menyemak lubang kaunter anda sebelum membuat pesanan.

## Gas atau elektrik?

Dapur elektrik sesuai jika anda tidak mahu api terbuka, dan lebih kerap merebus, mengukus, mereneh atau menggoreng dengan kuali leper. Gas lebih sesuai jika anda menumis dengan kuali bulat hampir setiap malam, atau mahu terus memasak ketika bekalan elektrik terputus. Lihat [dapur gas terbina dalam](/ms/dapur-gas/) kami. Jika rumah anda ada dua dapur, anda boleh guna kedua-duanya: gas di dapur basah dan dapur elektrik di dapur kering.',
   'VATTI VH-IC9-LA pada kaunter batu, dengan zon induksi di kiri dan zon seramik di kanan.');

-- The bullets the lead-model band prints. Only that band reads this table.
INSERT INTO product_spec_i18n (product_id, position, lang, raw_text)
SELECT p.id, v.column1, 'ms-MY', v.column2 FROM product p, (VALUES
  (3, 'Panel sentuh penuh'),
  (4, 'Pemasa memasak'),
  (5, 'Smart Auto Link (model hood terpilih)'),
  (6, 'Kawalan melalui aplikasi'),
  (7, 'Kunci kanak-kanak')) v
 WHERE p.slug = 'vatti-cooker-hob-vh-ic9-la';

INSERT INTO category_guide (category_id, lang, position, heading, body_md, figure, figure_unit) VALUES
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'ms-MY', 1, 'Mulakan dengan lubang kaunter',
   'Lubang pada kaunter paling cepat menyingkirkan model yang tidak muat. Lebarnya 560 mm untuk ER3601T, 720 mm untuk VH-IC9-LA dan 880 mm untuk ER5902T. Kaunter baharu boleh dipotong untuk mana-mana model. Lubang yang sedia ada mesti sepadan.', '560-880', 'mm'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'ms-MY', 2, 'Padankan periuk dengan zon',
   'Untuk ER3601T dan ER5902T, manual meminta tapak periuk yang 25 mm lebih lebar daripada bulatan pada kaca. Jadi zon 200 mm sesuai dengan periuk bertapak 225 mm. Tapaknya perlu tebal, licin dan rata sepenuhnya.', '25', 'mm'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'ms-MY', 3, 'Seramik: tidak perlu magnet',
   'Elemen memanaskan kaca, kemudian kaca memanaskan periuk. Periuk aluminium dan tembaga yang rata boleh digunakan. Jangan guna besi tuang atau periuk bertapak kasar pada ER3601T dan ER5902T, kerana manualnya menyatakan ia mencalarkan permukaan dapur. Guna periuk kaca atau periuk tanah hanya jika pengeluarnya menanda sesuai untuk hob seramik.', NULL, NULL),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'ms-MY', 4, 'Induksi: lebih cepat, dengan periuk yang sesuai',
   'Medan magnet memanaskan periuk itu sendiri, jadi air mendidih lebih cepat berbanding seramik dan haba berubah serta-merta apabila anda mengecilkannya. Tapak periuk mesti rata dan melekat pada magnet. Panduan [periuk untuk induction cooker](/ms/panduan-membeli/periuk-untuk-induction-cooker/) menunjukkan cara mengujinya.', NULL, NULL),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'ms-MY', 5, 'Hibrid: satu zon setiap jenis',
   'VH-IC9-LA sesuai untuk rumah yang ada kedua-dua jenis periuk. Guna zon induksi untuk memasak cepat, dan zon seramik untuk periuk rata yang tidak melekat pada magnet. VATTI belum menerbitkan senarai periuk untuk model ini, jadi tanya kami dahulu sebelum menggunakan besi tuang.', NULL, NULL),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'ms-MY', 6, 'Dua, tiga atau lima zon',
   'Dua zon sesuai untuk keluarga kecil atau dapur kering. Tiga zon cukup untuk kebanyakan masakan keluarga. Lima zon, pada ER5902T selebar 900 mm, membolehkan anda memasak beberapa hidangan serentak. Untuk kelajuan, tenaga dan kawalan haba, baca [beza dapur elektrik dan induction](/ms/panduan-membeli/beza-dapur-elektrik-dan-induction/).', NULL, NULL);

INSERT INTO category_reason (category_id, lang, position, title, body_md, icon) VALUES
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'ms-MY', 1, 'Tiga perlindungan pada setiap model',
   'Setiap dapur ada kunci kanak-kanak, pemutus panas lampau dan amaran haba baki. Kaca yang panas masih boleh melecurkan anda selepas lampu amaran padam, jadi jangan sentuh sehingga ia sejuk.', 'safety'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'ms-MY', 2, 'Kawalan sentuh dan pemasa',
   'Ketiga-tiganya ada panel sentuh penuh dan pemasa memasak. Tiada tombol yang perlu dibersihkan di sekelilingnya.', 'controls'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'ms-MY', 3, 'Zon yang boleh bertukar saiz',
   'Zon berganda pada ER3601T berfungsi pada 1,000 W untuk periuk kecil dan 2,200 W untuk periuk lebar. ER5902T ada dua zon berganda.', 'power'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'ms-MY', 4, 'Booster untuk mendidih lebih cepat',
   'Zon induksi pada VH-IC9-LA berfungsi pada 2,000 W. Booster menaikkannya kepada 2,300 W.', 'heat'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'ms-MY', 5, 'Kaca rata yang mudah dilap',
   'Biarkan kaca sejuk, kemudian lap. VH-IC9-LA juga ada mod pembersihan yang mengunci kawalan sentuh selama 20 saat.', 'clean'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'ms-MY', 6, 'Semak dapur dari telefon',
   'VH-IC9-LA menunjukkan status setiap zon dalam aplikasi, selepas dipasangkan melalui Wi-Fi. Ia juga boleh dihubungkan dengan hood VATTI yang terpilih.', 'smart');

INSERT INTO category_faq (category_id, lang, position, question, answer_md) VALUES
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'ms-MY', 1, 'Adakah dapur elektrik sama dengan dapur induksi?',
   'Tidak semestinya. Induksi ialah satu jenis dapur elektrik. Di kedai, "dapur elektrik" biasanya bermaksud jenis seramik, dengan elemen pemanas di bawah kaca. Panduan [beza dapur elektrik dan induction](/ms/panduan-membeli/beza-dapur-elektrik-dan-induction/) menunjukkan cara membezakannya.'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'ms-MY', 2, 'Bolehkah saya guna periuk sedia ada di atas dapur elektrik?',
   'Periksa tapaknya dahulu. Tapak mesti rata dan licin. Zon seramik tidak memerlukan periuk bermagnet, tetapi jangan sekali-kali guna besi tuang pada ER3601T atau ER5902T. Zon induksi memerlukan periuk yang melekat pada magnet. Panduan [beza dapur elektrik dan induction](/ms/panduan-membeli/beza-dapur-elektrik-dan-induction/) menyenaraikan periuk yang sesuai untuk setiap jenis.'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'ms-MY', 3, 'Bolehkah kuali digunakan di atas dapur elektrik?',
   'Hanya kuali yang tapaknya rata dan licin. Kuali bulat menyentuh kaca pada satu titik kecil, jadi sebahagian besarnya tidak panas. Di atas zon induksi, magnet juga mesti melekat padanya. Jangan guna kuali besi tuang pada ER3601T atau ER5902T. Jika anda memasak dengan kuali bulat hampir setiap malam, pilih [dapur gas](/ms/dapur-gas/).'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'ms-MY', 4, 'Berapakah saiz lubang kaunter untuk dapur elektrik terbina dalam?',
   'Bergantung pada model. ER3601T memerlukan 560 x 490 mm, VH-IC9-LA 720 x 390 mm dan ER5902T 880 x 495 mm, lebar x dalam. Kaca di atasnya lebih lebar: 580, 750 dan 900 mm.'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'ms-MY', 5, 'Adakah dapur elektrik selamat?',
   'Ia tiada api terbuka dan tiada gas, tetapi kacanya boleh melecurkan anda. Zon seramik kekal panas lama selepas dimatikan. Zon induksi dipanaskan oleh periuk, jadi biasanya ia sejuk lebih awal, tetapi ia juga boleh melecurkan. Berhati-hati walaupun selepas lampu amaran padam.'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'ms-MY', 6, 'Bagaimanakah cara membersihkan dapur elektrik?',
   'Tunggu sehingga kaca sejuk, kemudian lap. Pada ER3601T dan ER5902T, jangan guna serbuk penyental, span dawai, semburan pembersih oven atau pembersih stim. Gula pula jangan ditunggu pada dua model ini: matikan dapur dan kikis dengan pengikis yang dibekalkan semasa zon masih suam, kerana ia mungkin tidak dapat ditanggalkan selepas sejuk. Jangan sentuh kaca dengan jari.'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'ms-MY', 7, 'Adakah VATTI menjual dapur elektrik mudah alih?',
   'Tidak. Ketiga-tiga dapur elektrik ini dipasang di dalam kaunter. Jika anda mahu dapur yang boleh dialih atau disimpan, model ini tidak sesuai.'),
  ((SELECT id FROM product_category WHERE slug = 'electric-hob-in-malaysia'), 'ms-MY', 8, 'Apakah warantinya, dan di mana boleh beli?',
   'Dua tahun untuk dapur, bagi pembeli asal daripada pengedar sah. Daftarkan di [eWaranti VATTI](/vatti-ewarranty/) semasa membeli. VATTI Malaysia tidak menjual dalam talian, jadi cari pengedar terdekat dalam [direktori pengedar](/store-locations/).');
