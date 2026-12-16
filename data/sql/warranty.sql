-- The eWarranty dropdowns, read out of the live WPForms markup at
-- https://vattimalaysia.com/vatti-ewarranty/ (form 1879) on 15 Aug 2026.
-- Hand-authored rather than generated: the source is one page of one plugin's
-- HTML, it changes when the client signs a dealer, and an importer for it would
-- be more code than the list.
--
-- Four things were cleaned on the way in, and nothing else:
--
--  1. `DE BATHLABZ SDN BHD` appears twice in the source select. Kept once.
--     That is why this is 79 rows and the plan says 80.
--  2. `&amp;` decoded back to `&`, and a stray U+206F inside
--     `WPC ⁯IDEAS ENTERPRISE` removed. Both are markup artefacts, not names.
--  3. Sorted alphabetically. The source order is almost-alphabetical and then
--     is not — DE HOMEBIZ before DARSON, Filken Kulai before FILKEN BUKIT
--     INDAH — which in a 79-option select means the visitor scans it twice.
--     Ordering is done in the query (ORDER BY name COLLATE NOCASE), so there is
--     no sort_order column here to drift out of step with it.
--  4. Built-in oven codes are the catalogue's `O7549` and `O7559`, not the
--     form's `O07549` and `07559`. Those two are typos in WPForms — the same
--     transposed zero that produced the wrong live product slug recorded in
--     CLAUDE.md § Gotchas. The slug has to stay wrong because it is a URL;
--     a dropdown label does not, and the code is what a service engineer
--     matches against the plate on the appliance.

-- Added since the extraction:
--   Filken Puchong, 2026-09-29, with its /store/filken-puchong/ page.
--   91 ELECTRICAL TRADING SDN BHD (Miri), 2026-10-15, with its
--   /store/91-electrical-trading-miri/ page.
--   KBO Kuche Bath Outlet (SS2), 2026-10-29, with its
--   /store/kbo-kuche-bath-outlet-ss2/ page.
--   2026-11-04, reconciled against the store pages: ALAT DAPUR Puncak Alam
--   (new that day), and five dealers that had a store page but no option here:
--   DARSON XTRA (MUAR), Emart Kompleks Karamunsing, Harmoni Bath & Kitchen,
--   Home Style Marketing Sdn Bhd, VIVA NUEVA SDN BHD. Each is named as its
--   store page names it.
--   HEMOS, 2026-12-09, with its /store/hemos-puchong/ page. The shop trades
--   as HEMOS; its company is HOMEWORKS KL SDN BHD (1651496-X), which is not
--   the Johor HOMEWORKS SDN BHD below, so it is its own option.
--   MLIFE KITCHEN & BATH WAREHOUSE, 2026-12-09, with its
--   /store/mlife-kitchen-bath-warehouse-melaka/ page.
--
-- ONE OPTION PER DEALER, NOT PER BRANCH (client, 2026-11-04). The branch
-- options were merged that day, 88 to 55:
--   ALAT DAPUR              <- Cheras, Puncak Alam, Semenyih, Shah Alam
--   BRIGHT SCOTT ELECTRICAL SDN BHD <- (Prima Square), Sandakan
--   DARSON ELECTRONICS SDN BHD <- ( EMART ), DARSON XTRA (MUAR)
--   DE BATHLABZ SDN BHD     <- (Batu Tiga)
--   EASTONE GALLERY SDN BHD <- & Marketing, Tunjung
--   EMART                   <- (Nusa Bestari), (Plentong)
--   ESH ELECTRICAL SDN BHD  <- EkoCheras, Metro Prima, The Starling, Petaling Jaya
--   FILKEN                  <- Bukit Indah, Kulai, Puchong, Grand Filken Setia Indah
--   HOMEWORKS SDN BHD       <- (Southern)
--   KBO Kuche Bath Outlet   <- Kepong, Kuchai Lama, SS2, Megastore Semenyih,
--                              Megastore Uptown, KBO Total Home DIY
--   MUM KITCH               <- (Bandar Sunway), (Bukit Jalil)
--   Nikko Kitchen & Design  <- (Melaka), (Muar)
--   PERFECT ELECTRICAL      <- Setia Alam, USJ Taipan
--   SK HARDWARE SDN BHD     <- (Kuching), (Bintulu)
--   TANRADIO.COM ELECTRICAL SDN BHD <- Johor Jaya, Batu Pahat, Kulai, Seri Alam,
--                              Tun Aminah
--   VINTAGE BATH & KITCHEN  <- Kota Kinabalu, Tawau, TAI & TAI -TAWAU (the
--                              Tawau shop's company; its store page is Vintage)
-- Kept apart on purpose, as different companies or names: Emart Kompleks
-- Karamunsing (Sabah, not the Johor EMART), SK LIFESTYLES (MIRI).
--
-- db:check fails if a store page has no option here. A store page matches the
-- option its name starts with, so a new branch of a listed dealer needs no
-- edit; a new dealer gets one option, without a branch name. Branches whose
-- page name does not start with the option are paired in WARRANTY_ALIAS in
-- scripts/db-check.mjs.
--
-- Renamed since the extraction, to match their store pages:
--   Kbo Megastore Sdn Bhd (Kuchai Lama) -> KBO Kuche Bath Outlet (Kuchai Lama)
--   KBO MEGASTORE SDN BHD (JINJANG)     -> KBO Kuche Bath Outlet (Kepong)
--   2026-10-29. KBO Uptown and Mum Kitch Bukit Jalil stay on this list though
--   their store pages are gone: a past buyer still registers against the shop
--   they bought from.

INSERT INTO warranty_dealer (name) VALUES
  ('91 ELECTRICAL TRADING SDN BHD'),
  ('ADAMAS TRADING (M) SDN. BHD.'),
  ('ALAT DAPUR'),
  ('BAN HIN BEE SDN BHD ( KITCHENTECH)'),
  ('BENOVA MARKETING SDN BHD'),
  ('BRIGHT SCOTT ELECTRICAL SDN BHD'),
  ('CASA SANITARY SDN.BHD.'),
  ('DARSON ELECTRONICS SDN BHD'),
  ('DE BATHLABZ SDN BHD'),
  ('DE HOMEBIZ SDN BHD'),
  ('EASTONE GALLERY SDN BHD'),
  ('ELLE ONNI TRADING'),
  ('EMART'),
  ('Emart Kompleks Karamunsing'),
  ('ESH ELECTRICAL SDN BHD'),
  ('EUROTAN ENTERPRISE SDN BHD'),
  ('FELICITA HOMES DECO'),
  ('FILKEN'),
  ('Flo Plus Home Sdn Bhd'),
  ('Harmoni Bath & Kitchen'),
  ('HEMOS'),
  ('HENG FOONG SANITARYWARE TRADING'),
  ('HK HOME ELECTRICAL SDN.BHD.'),
  ('HOME CARE KITCHEN SUPPLY SDN BHD'),
  ('Home Style Marketing Sdn Bhd'),
  ('HOMEWORKS SDN BHD'),
  ('IN CERAMICS SDN.BHD'),
  ('JF HOME APPLIANCES SDN BHD'),
  ('JW SANITARY HOME SDN BHD'),
  ('Kah Hoe Enterprise'),
  ('KBO Kuche Bath Outlet'),
  ('Kitchenwise Sdn Bhd'),
  ('LIVING PORTAL (M) SDN BHD'),
  ('LTL Global'),
  ('MANDI B.P. SDN BHD'),
  ('MLIFE KITCHEN & BATH WAREHOUSE'),
  ('MULTI SKILL KITCHEN DESIGN SDN BHD'),
  ('MUM KITCH'),
  ('Nikko Kitchen & Design'),
  ('NOVO BATH HOME SDN BHD'),
  ('P&Y LIGHTING SDN BHD'),
  ('PERFECT ELECTRICAL'),
  ('SIN JIN DA HARDWARE SDN.BHD.'),
  ('SK HARDWARE SDN BHD'),
  ('SK LIFESTYLES (MIRI) SDN.BHD'),
  ('STANDARD KITCHEN SDN.BHD.'),
  ('TAHOL MARKETING'),
  ('TANRADIO.COM ELECTRICAL SDN BHD'),
  ('THYE HIN TRADING (M) SDN BHD'),
  ('UNION MOTORS & ELECTRICAL SUPPLIES SDN. BHD.'),
  ('URBANEZ SDN BHD'),
  ('Vatti Flagship Store Atria Mall'),
  ('VINTAGE BATH & KITCHEN'),
  ('VIVA NUEVA SDN BHD'),
  ('WORLD BATH & KITCHEN SDN BHD'),
  ('WPC IDEAS ENTERPRISE'),
  ('XAM-MAX ENTERPRISE SDN BHD');

-- Source order, which is the order the appliances matter in and not
-- alphabetical: the hood and the hob are what most registrations are for.
INSERT INTO warranty_product_type (id, name, sort_order) VALUES
  (1, 'Hood', 1),
  (2, 'Hob', 2),
  (3, 'Built-in Oven', 3),
  (4, 'Combi Oven', 4),
  (5, 'Steam Oven', 5),
  (6, 'Microwave', 6),
  (7, 'Dishwasher', 7),
  (8, 'One Tap Water Purifier', 8);

-- Model codes, in the source select's order. V917 ships in two colourways with
-- byte-identical specs (CLAUDE.md § Gotchas); they stay two options here
-- because a warranty claim has to name the unit that is actually in the kitchen.
-- Same for the two DWID3s. V959, VH-IC9-LA and DWID3 joined the site after the
-- extraction and were added here on 2026-12-16; db:check now fails when a
-- published product has no option. Retired models stay, for past buyers.
INSERT INTO warranty_model (type_id, code, sort_order) VALUES
  (1, 'V931', 1),
  (1, 'V935', 2),
  (1, 'V936', 3),
  (1, 'V937', 4),
  (1, 'V991', 5),
  (1, 'V993', 6),
  (1, 'V995', 7),
  (1, 'V996', 8),
  (1, 'V999', 9),
  (1, 'V998', 10),
  (1, 'V919', 11),
  (1, 'V997', 12),
  (1, 'V929', 13),
  (1, 'V960', 14),
  (1, 'V938', 15),
  (1, 'V917 (White)', 16),
  (1, 'V917 (Carbon Grey)', 17),
  (1, 'V959', 18),

  (2, 'C836G', 1),
  (2, 'C835G', 2),
  (2, 'C720S', 3),
  (2, 'M821G', 4),
  (2, 'C821G', 5),
  (2, 'C822G', 6),
  (2, 'C830G', 7),
  (2, 'C861G', 8),
  (2, 'C823G', 9),
  (2, 'M822G', 10),
  (2, 'ER5902T', 11),
  (2, 'ER3601T', 12),
  (2, 'VH-IC9-LA', 13),

  (3, 'O755P', 1),
  (3, 'O7549', 2),
  (3, 'O7559', 3),

  (4, 'VA01', 1),
  (4, 'VA03', 2),
  (4, 'VA04', 3),
  (4, 'VA05', 4),
  (4, 'VA06', 5),

  (5, 'Z4501', 1),

  (6, 'M626', 1),

  (7, 'DWBB7', 1),
  (7, 'DWID3 (AG Grey)', 2),
  (7, 'DWID3 (White)', 3),

  (8, 'WDHG01 + V818WD', 1);
