-- ============================================================
-- Isi konten ASLI halaman Glamping dari PDF "Pricelist Glamping
-- Kusuma Agrowisata" -- 4 tipe tenda (Gatchi/Pandora/Village/Village
-- Suite), rate sewa campsite (weekday/weekend), dan daftar harga
-- sewa perlengkapan camping. Menggantikan placeholder kosong yang
-- lama.
--
-- Aman dijalankan berkali-kali: baris & kategori lama dengan judul
-- yang sama dihapus dulu sebelum insert ulang.
-- ============================================================

UPDATE `simple_pages`
SET hero_title = 'Pricelist Glamping<br>Kusuma Agrowisata',
    hero_sub = 'Rasakan sensasi liburan yang berbeda di Kusuma Agrowisata -- menginap di tengah kebun dengan pemandangan gunung, dilengkapi tenda glamping yang nyaman.'
WHERE slug = 'glamping';

-- ---- Kategori 1: Tipe Glamping ----
DELETE r FROM `simple_page_category_rows` r
JOIN `simple_page_categories` c ON r.category_id = c.id
JOIN `simple_pages` p ON c.simple_page_id = p.id
WHERE p.slug = 'glamping' AND c.title = 'Tipe Glamping (Update Harga 7 September 2025)';

DELETE c FROM `simple_page_categories` c
JOIN `simple_pages` p ON c.simple_page_id = p.id
WHERE p.slug = 'glamping' AND c.title = 'Tipe Glamping (Update Harga 7 September 2025)';

INSERT INTO `simple_page_categories` (`simple_page_id`, `title`, `col1_label`, `col2_label`, `col3_label`, `col4_label`, `sort_order`)
SELECT p.id, 'Tipe Glamping (Update Harga 7 September 2025)', 'Tipe Glamping', 'Harga', 'Kapasitas Tenda', 'Fasilitas Utama', 1
FROM `simple_pages` p WHERE p.slug = 'glamping';

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Gatchi', 'Rp650.000 nett', '1 Tenda Naturehike (2-3 orang)',
  'Kasur busa sesuai kapasitas, 2 bantal & 2 selimut, sprei, lampu tenda, 2 kursi (BB maks 80kg), meja lipat, flysheet & lampu gantung, rak & kompor portable, alat masak & makan, gas portable, dinner grill 250gr beef. Termasuk area parkir & akses listrik, kamar mandi air hangat, tiket Waterpark & spot foto Kleine Holland.', 1
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id WHERE p.slug = 'glamping' AND c.title = 'Tipe Glamping (Update Harga 7 September 2025)';

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Pandora', 'Rp750.000 nett', '1 Tenda Glamping (4 orang)',
  '2 kasur busa 200x90cm, 4 bantal, 4 selimut, 2 sprei, lampu tenda, 4 kursi, meja lipat, rak kayu besi & lampu rangkaian, rak & kompor portable, alat masak & makan, gas portable, dinner grill 250gr beef. Termasuk area parkir & akses listrik, kamar mandi air hangat, tiket Waterpark & spot foto Kleine Holland.', 2
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id WHERE p.slug = 'glamping' AND c.title = 'Tipe Glamping (Update Harga 7 September 2025)';

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Village', 'Rp1.100.000 nett', '1 Tenda Naturehike (6 orang)',
  '2 kasur busa 200x140cm, 6 bantal, 6 selimut, 2 sprei, lampu tenda, 6 kursi, meja lipat, rak kayu besi & lampu rangkaian, rak & kompor portable, alat masak & makan, gas portable, dinner grill 500gr beef. Termasuk area parkir & akses listrik, kamar mandi air hangat, tiket Waterpark & spot foto Kleine Holland.', 3
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id WHERE p.slug = 'glamping' AND c.title = 'Tipe Glamping (Update Harga 7 September 2025)';

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Village Suite', 'Rp1.500.000 nett', '1 Tenda Naturehike (4 orang)',
  '2 kasur, 4 bantal, 4 selimut, 2 sprei, lampu tenda, 4 set amenities, fire pit, 4 kursi & meja lipat, lampu rangkaian, rak & kompor portable, alat masak & makan, gas portable, dinner grill 500gr beef. Termasuk area parkir & akses listrik, kamar mandi air hangat, tiket Waterpark & spot foto Kleine Holland.', 4
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id WHERE p.slug = 'glamping' AND c.title = 'Tipe Glamping (Update Harga 7 September 2025)';

-- ---- Kategori 2: Rate Sewa Campsite ----
DELETE r FROM `simple_page_category_rows` r
JOIN `simple_page_categories` c ON r.category_id = c.id
JOIN `simple_pages` p ON c.simple_page_id = p.id
WHERE p.slug = 'glamping' AND c.title = 'Rate Sewa Campsite';

DELETE c FROM `simple_page_categories` c
JOIN `simple_pages` p ON c.simple_page_id = p.id
WHERE p.slug = 'glamping' AND c.title = 'Rate Sewa Campsite';

INSERT INTO `simple_page_categories` (`simple_page_id`, `title`, `col1_label`, `col2_label`, `col3_label`, `col4_label`, `sort_order`)
SELECT p.id, 'Rate Sewa Campsite', 'Jenis', 'Harga', 'Kapasitas', 'Fasilitas', 2
FROM `simple_pages` p WHERE p.slug = 'glamping';

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Weekday', 'Rp250.000/mobil', 'Maks 4 orang',
  'Venue, listrik, kamar mandi (air hangat/dingin), free tiket masuk Kleine Holland. Harga tidak termasuk perlengkapan camping (tenda, kabel roll listrik, makanan, dll).', 1
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id WHERE p.slug = 'glamping' AND c.title = 'Rate Sewa Campsite';

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Weekend', 'Rp350.000/mobil', 'Maks 4 orang',
  'Venue, listrik, kamar mandi (air hangat/dingin), free tiket masuk Kleine Holland. Harga tidak termasuk perlengkapan camping (tenda, kabel roll listrik, makanan, dll).', 2
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id WHERE p.slug = 'glamping' AND c.title = 'Rate Sewa Campsite';

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Check-in', '14.00 WIB', '-', '-', 3
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id WHERE p.slug = 'glamping' AND c.title = 'Rate Sewa Campsite';

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Check-out', '10.00 WIB', '-', '-', 4
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id WHERE p.slug = 'glamping' AND c.title = 'Rate Sewa Campsite';

-- ---- Kategori 3: Sewa Perlengkapan Camping ----
DELETE r FROM `simple_page_category_rows` r
JOIN `simple_page_categories` c ON r.category_id = c.id
JOIN `simple_pages` p ON c.simple_page_id = p.id
WHERE p.slug = 'glamping' AND c.title = 'Sewa Perlengkapan Camping';

DELETE c FROM `simple_page_categories` c
JOIN `simple_pages` p ON c.simple_page_id = p.id
WHERE p.slug = 'glamping' AND c.title = 'Sewa Perlengkapan Camping';

INSERT INTO `simple_page_categories` (`simple_page_id`, `title`, `col1_label`, `col2_label`, `col3_label`, `col4_label`, `sort_order`)
SELECT p.id, 'Sewa Perlengkapan Camping', 'Item', 'Harga', 'Kelompok', '', 3
FROM `simple_pages` p WHERE p.slug = 'glamping';

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, v.item, v.harga, v.kelompok, '', v.urutan FROM (
  SELECT 'Kompor + Set' AS item, 'Rp50.000' AS harga, 'Kitchen Set' AS kelompok, 1 AS urutan
  UNION ALL SELECT 'Gas', 'Rp25.000', 'Kitchen Set', 2
  UNION ALL SELECT 'Nesting Set', 'Rp30.000', 'Kitchen Set', 3
  UNION ALL SELECT 'Sleeping Bag', 'Rp20.000', 'Sleeping System', 4
  UNION ALL SELECT 'Matras', 'Rp15.000', 'Sleeping System', 5
  UNION ALL SELECT 'Set Kasur 90x200 (1 Bantal, 1 Selimut)', 'Rp75.000', 'Sleeping System', 6
  UNION ALL SELECT 'Bantal', 'Rp10.000', 'Sleeping System', 7
  UNION ALL SELECT 'Selimut', 'Rp10.000', 'Sleeping System', 8
  UNION ALL SELECT 'Meja Lipat', 'Rp25.000', 'Lain-lain', 9
  UNION ALL SELECT 'Kursi Lipat', 'Rp25.000', 'Lain-lain', 10
  UNION ALL SELECT 'Lampu Tenda Alkaline + Baterai', 'Rp25.000', 'Lain-lain', 11
  UNION ALL SELECT 'Baterai Alkaline', 'Rp5.000', 'Lain-lain', 12
  UNION ALL SELECT 'Lampu Krompyong', 'Rp50.000', 'Lain-lain', 13
  UNION ALL SELECT 'Kayu Bakar', 'Rp25.000', 'Lain-lain', 14
  UNION ALL SELECT 'Bonfire (5 Kayu Bakar)', 'Rp150.000', 'Lain-lain', 15
  UNION ALL SELECT 'Flysheet 3x4', 'Rp150.000', 'Lain-lain', 16
  UNION ALL SELECT 'Dome Shelter', 'Rp300.000', 'Lain-lain', 17
) v
CROSS JOIN `simple_page_categories` c
JOIN `simple_pages` p ON c.simple_page_id = p.id
WHERE p.slug = 'glamping' AND c.title = 'Sewa Perlengkapan Camping';
