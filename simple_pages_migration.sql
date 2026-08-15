-- ============================================================
-- MIGRASI: Simple Pages (Waterpark, Thana, Klene Holland, Glamping)
-- ------------------------------------------------------------
-- Polanya SENGAJA dibuat sama persis seperti outbound_packages +
-- outbound_categories + outbound_category_rows, supaya tiap
-- halaman placeholder ini bisa punya "Kategori & Baris Detail"
-- persis seperti Outbound Packages di admin.
-- ============================================================

CREATE TABLE IF NOT EXISTS `simple_pages` (
  `id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `slug` VARCHAR(50) NOT NULL UNIQUE,
  `hero_title` VARCHAR(200) DEFAULT NULL,
  `hero_sub` TEXT DEFAULT NULL,
  `hero_image` VARCHAR(255) DEFAULT NULL,
  `about_title` VARCHAR(200) DEFAULT NULL,
  `about_image` VARCHAR(255) DEFAULT NULL,
  `about_p1` TEXT DEFAULT NULL,
  `about_p2` TEXT DEFAULT NULL,
  `hours_sunrise_open`  VARCHAR(10) DEFAULT NULL, -- khusus dipakai tab Thana
  `hours_sunrise_close` VARCHAR(10) DEFAULT NULL,
  `hours_sunset_open`   VARCHAR(10) DEFAULT NULL,
  `hours_sunset_close`  VARCHAR(10) DEFAULT NULL,
  `gallery` TEXT DEFAULT NULL, -- JSON array string, contoh: ["url1","url2","url3","url4"]
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `simple_page_categories` (
  `id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `simple_page_id` INT UNSIGNED NOT NULL,
  `title` VARCHAR(150) NOT NULL,
  `col1_label` VARCHAR(50) NOT NULL DEFAULT 'Nama',
  `col2_label` VARCHAR(50) NOT NULL DEFAULT 'Keterangan',
  `col3_label` VARCHAR(50) NOT NULL DEFAULT 'Info',
  `col4_label` VARCHAR(50) NOT NULL DEFAULT 'Catatan',
  `sort_order` INT NOT NULL DEFAULT 0,
  FOREIGN KEY (`simple_page_id`) REFERENCES `simple_pages`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `simple_page_category_rows` (
  `id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `category_id` INT UNSIGNED NOT NULL,
  `col1` VARCHAR(150) DEFAULT NULL,
  `col2` TEXT DEFAULT NULL,
  `col3` VARCHAR(100) DEFAULT NULL,
  `col4` TEXT DEFAULT NULL,
  `sort_order` INT NOT NULL DEFAULT 0,
  FOREIGN KEY (`category_id`) REFERENCES `simple_page_categories`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ---- Seed 4 baris awal, isinya dikosongkan/placeholder sama seperti
-- ---- teks statis yang sekarang ada di index.html, supaya GET langsung
-- ---- ada datanya (tidak error 404) sebelum admin sempat mengedit. ----
INSERT INTO `simple_pages` (`slug`, `hero_title`, `hero_sub`, `hero_image`, `about_title`, `about_image`, `about_p1`, `about_p2`, `gallery`) VALUES
('waterpark', 'Judul Halaman\nWaterpark di Sini',
  'Ini teks placeholder. Ganti judul, deskripsi singkat, dan foto latar di bagian ini sesuai konten Waterpark yang sebenarnya.',
  'https://picsum.photos/seed/waterpark-placeholder/1600/1000',
  'Botanical Water Trails',
  'https://picsum.photos/seed/waterpark-about/700/600',
  'Tulis deskripsi jalur air alami di sini — sumber mata air, proses filtrasi alami, atau jalur botani yang bisa dilalui pengunjung.',
  'Tambahkan paragraf kedua bila perlu, atau hapus bagian ini kalau tidak dibutuhkan.',
  '["https://picsum.photos/seed/wp-gal-1/700/900","https://picsum.photos/seed/wp-gal-2/500/500","https://picsum.photos/seed/wp-gal-3/500/500","https://picsum.photos/seed/wp-gal-4/1400/500"]'),

('thana', 'Judul Halaman\nThana di Sini',
  'Ini teks placeholder. Ganti judul, deskripsi singkat, dan foto latar di bagian ini sesuai konten Thana yang sebenarnya.',
  'https://picsum.photos/seed/thana-placeholder/1600/1000',
  'Judul Section Placeholder',
  'https://picsum.photos/seed/thana-about/700/600',
  'Tulis deskripsi Thana di sini — konsep ruang relaksasi, fasilitas yang tersedia, atau suasana yang ditawarkan.',
  'Tambahkan paragraf kedua bila perlu, atau hapus bagian ini kalau tidak dibutuhkan.',
  '["https://picsum.photos/seed/thana-gal-1/700/900","https://picsum.photos/seed/thana-gal-2/500/500","https://picsum.photos/seed/thana-gal-3/500/500","https://picsum.photos/seed/thana-gal-4/1400/500"]'),

('klene-holland', 'Judul Halaman\nKlene Holland di Sini',
  'Ini teks placeholder. Ganti judul, deskripsi singkat, dan foto latar di bagian ini sesuai konten Klene Holland yang sebenarnya.',
  'https://picsum.photos/seed/klene-holland-placeholder/1600/1000',
  'Judul Section Placeholder',
  'https://picsum.photos/seed/klene-holland-about/700/600',
  'Tulis deskripsi Klene Holland di sini — sejarah bangunan, gaya arsitektur, atau kegiatan yang bisa dilakukan pengunjung.',
  'Tambahkan paragraf kedua bila perlu, atau hapus bagian ini kalau tidak dibutuhkan.',
  '["https://picsum.photos/seed/kh-gal-1/700/900","https://picsum.photos/seed/kh-gal-2/500/500","https://picsum.photos/seed/kh-gal-3/500/500","https://picsum.photos/seed/kh-gal-4/1400/500"]'),

('glamping', 'Nature, Elevated',
  'Immerse yourself in curated serenity. Rasakan sensasi menginap di tenda glamping nyaman, dikelilingi kebun dan udara pegunungan yang sejuk khas Kusuma Agrowisata.',
  'https://picsum.photos/seed/glamping-placeholder/1600/1000',
  'Bermalam di Tengah Kebun',
  'https://picsum.photos/seed/glamping-about/700/600',
  'Setiap tenda glamping Kusuma Agrowisata sudah dilengkapi kasur, bantal, selimut, dan lampu tenda -- tinggal datang dan menikmati malam berbintang tanpa repot bawa perlengkapan sendiri.',
  'Seluruh tipe tenda sudah termasuk akses parkir, listrik, kamar mandi air hangat, serta akses Waterpark & spot foto Kleine Holland. Check-in pukul 14.00 WIB, check-out pukul 10.00 WIB.',
  '["https://picsum.photos/seed/glamping-gal-1/700/900","https://picsum.photos/seed/glamping-gal-2/500/500","https://picsum.photos/seed/glamping-gal-3/500/500","https://picsum.photos/seed/glamping-gal-4/1400/500"]');

-- ---- Seed "Wahana" -- kategori & baris kartu untuk halaman Waterpark
-- ---- (dirender sebagai kartu foto+deskripsi, bukan tabel harga -- lihat
-- ---- dynamic-simplepages.js renderCategoriesAsCards() untuk prefix 'wp').
-- ---- col1=nama wahana, col2=deskripsi singkat, col3=URL foto.
-- ---- col4 tidak ditampilkan di kartu publik, bebas dipakai untuk catatan internal. ----
INSERT INTO `simple_page_categories` (`simple_page_id`, `title`, `col1_label`, `col2_label`, `col3_label`, `col4_label`, `sort_order`)
SELECT id, 'Wahana', 'Nama Wahana', 'Deskripsi Singkat', 'URL Foto', 'Catatan (opsional)', 1 FROM `simple_pages` WHERE `slug` = 'waterpark';

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Kolam Body Slide', 'Seluncuran curam dengan sensasi meluncur bebas menuju kolam penampung yang dalam. Cocok untuk remaja dan dewasa penyuka tantangan.', 'https://picsum.photos/seed/wp-wahana-1/500/400', '', 1
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id WHERE p.slug = 'waterpark' AND c.title = 'Wahana';

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Kolam Racer Slide', 'Dua jalur seluncuran bersisian untuk balapan seru bareng teman atau keluarga, dengan aliran air yang terjaga aman.', 'https://picsum.photos/seed/wp-wahana-2/500/400', '', 2
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id WHERE p.slug = 'waterpark' AND c.title = 'Wahana';

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Kolam Air Hangat Keluarga', 'Kolam air hangat dengan kedalaman ramah anak, lengkap dengan area bermain air mini untuk momen santai bersama si kecil.', 'https://picsum.photos/seed/wp-wahana-3/500/400', '', 3
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id WHERE p.slug = 'waterpark' AND c.title = 'Wahana';

-- ============================================================
-- Seed konten Glamping dari pricelist PDF (Pricelist Glamping
-- Kusuma Agrowisata, update 7 September 2025).
-- ============================================================

-- "Sanctuaries" -- WAJIB judulnya persis ini, dynamic-simplepages.js
-- mengenalinya lewat title untuk dirender sebagai kartu bento (bukan
-- tabel) -- col1=nama tenda, col2=deskripsi, col3=URL foto, col4=harga.
INSERT INTO `simple_page_categories` (`simple_page_id`, `title`, `col1_label`, `col2_label`, `col3_label`, `col4_label`, `sort_order`)
SELECT id, 'Sanctuaries', 'Nama Tenda', 'Deskripsi Singkat', 'URL Foto', 'Harga', 1 FROM `simple_pages` WHERE `slug` = 'glamping';

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Gatchi', 'Tenda Naturehike kapasitas 2-3 orang, lengkap kasur busa, 2 bantal, 2 selimut, dan sprei. Sudah termasuk akses Waterpark & spot foto Kleine Holland.', 'https://picsum.photos/seed/glamping-gatchi/700/500', 'Rp650.000 nett/malam', 1
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id WHERE p.slug = 'glamping' AND c.title = 'Sanctuaries';

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Pandora', 'Tenda glamping kapasitas 4 orang dengan 2 kasur busa 200x90cm, 4 bantal, 4 selimut. Sudah termasuk akses Waterpark & spot foto Kleine Holland.', 'https://picsum.photos/seed/glamping-pandora/700/500', 'Rp750.000 nett/malam', 2
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id WHERE p.slug = 'glamping' AND c.title = 'Sanctuaries';

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Village', 'Tenda Naturehike kapasitas 6 orang dengan 2 kasur busa 200x140cm, 6 bantal, 6 selimut. Sudah termasuk akses Waterpark & spot foto Kleine Holland.', 'https://picsum.photos/seed/glamping-village/700/500', 'Rp1.100.000 nett/malam', 3
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id WHERE p.slug = 'glamping' AND c.title = 'Sanctuaries';

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Village Suite', 'Tenda premium kapasitas 4 orang lengkap fire pit, lampu rangkaian, dan 4 set amenities. Sudah termasuk akses Waterpark & spot foto Kleine Holland.', 'https://picsum.photos/seed/glamping-villagesuite/700/500', 'Rp1.500.000 nett/malam', 4
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id WHERE p.slug = 'glamping' AND c.title = 'Sanctuaries';

-- "Rate Sewa Campsite" -- judul BEBAS (bukan "Sanctuaries"), otomatis
-- dirender sebagai tabel harga biasa oleh dynamic-simplepages.js.
INSERT INTO `simple_page_categories` (`simple_page_id`, `title`, `col1_label`, `col2_label`, `col3_label`, `col4_label`, `sort_order`)
SELECT id, 'Rate Sewa Campsite', 'Jadwal', 'Harga', 'Kapasitas', 'Fasilitas', 2 FROM `simple_pages` WHERE `slug` = 'glamping';

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Weekday', 'Rp250.000/mobil', 'Maksimal 4 orang', 'Venue, listrik, kamar mandi (air hangat/dingin), free tiket masuk Kleine Holland', 1
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id WHERE p.slug = 'glamping' AND c.title = 'Rate Sewa Campsite';

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Weekend', 'Rp350.000/mobil', 'Maksimal 4 orang', 'Venue, listrik, kamar mandi (air hangat/dingin), free tiket masuk Kleine Holland', 2
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id WHERE p.slug = 'glamping' AND c.title = 'Rate Sewa Campsite';

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Check-in / Check-out', '14.00 WIB / 10.00 WIB', '-', 'Harga belum termasuk perlengkapan camping (tenda, kabel roll listrik, makanan, dll.)', 3
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id WHERE p.slug = 'glamping' AND c.title = 'Rate Sewa Campsite';

-- "Sewa Perlengkapan Camping" -- 3 kategori terpisah supaya
-- pengelompokan Kitchen Set / Sleeping System / Lain-lain di PDF
-- tetap kelihatan sebagai judul section masing-masing.
INSERT INTO `simple_page_categories` (`simple_page_id`, `title`, `col1_label`, `col2_label`, `col3_label`, `col4_label`, `sort_order`)
SELECT id, 'Sewa Perlengkapan -- Kitchen Set', 'Item', 'Harga', '', '', 3 FROM `simple_pages` WHERE `slug` = 'glamping';
INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, x.item, x.harga, '', '', x.sort_order FROM `simple_page_categories` c
JOIN `simple_pages` p ON c.simple_page_id = p.id
JOIN (
  SELECT 'Kompor + Set' AS item, 'Rp 50.000' AS harga, 1 AS sort_order
  UNION ALL SELECT 'Gas', 'Rp 25.000', 2
  UNION ALL SELECT 'Nesting Set', 'Rp 30.000', 3
) x ON 1=1
WHERE p.slug = 'glamping' AND c.title = 'Sewa Perlengkapan -- Kitchen Set';

INSERT INTO `simple_page_categories` (`simple_page_id`, `title`, `col1_label`, `col2_label`, `col3_label`, `col4_label`, `sort_order`)
SELECT id, 'Sewa Perlengkapan -- Sleeping System', 'Item', 'Harga', '', '', 4 FROM `simple_pages` WHERE `slug` = 'glamping';
INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, x.item, x.harga, '', '', x.sort_order FROM `simple_page_categories` c
JOIN `simple_pages` p ON c.simple_page_id = p.id
JOIN (
  SELECT 'Sleeping Bag' AS item, 'Rp 20.000' AS harga, 1 AS sort_order
  UNION ALL SELECT 'Matras', 'Rp 15.000', 2
  UNION ALL SELECT 'Set Kasur 90x200 (1 Bantal, 1 Selimut)', 'Rp 75.000', 3
  UNION ALL SELECT 'Bantal', 'Rp 10.000', 4
  UNION ALL SELECT 'Selimut', 'Rp 10.000', 5
) x ON 1=1
WHERE p.slug = 'glamping' AND c.title = 'Sewa Perlengkapan -- Sleeping System';

INSERT INTO `simple_page_categories` (`simple_page_id`, `title`, `col1_label`, `col2_label`, `col3_label`, `col4_label`, `sort_order`)
SELECT id, 'Sewa Perlengkapan -- Lain-lain', 'Item', 'Harga', '', '', 5 FROM `simple_pages` WHERE `slug` = 'glamping';
INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, x.item, x.harga, '', '', x.sort_order FROM `simple_page_categories` c
JOIN `simple_pages` p ON c.simple_page_id = p.id
JOIN (
  SELECT 'Meja Lipat' AS item, 'Rp 25.000' AS harga, 1 AS sort_order
  UNION ALL SELECT 'Kursi Lipat', 'Rp 25.000', 2
  UNION ALL SELECT 'Lampu Tenda Alkaline + Baterai', 'Rp 25.000', 3
  UNION ALL SELECT 'Baterai Alkaline', 'Rp 5.000', 4
  UNION ALL SELECT 'Lampu Krompyong', 'Rp 50.000', 5
  UNION ALL SELECT 'Kayu Bakar', 'Rp 25.000', 6
  UNION ALL SELECT 'Bonfire (5 Kayu Bakar)', 'Rp 150.000', 7
  UNION ALL SELECT 'Flysheet 3x4', 'Rp 150.000', 8
  UNION ALL SELECT 'Dome Shelter', 'Rp 300.000', 9
) x ON 1=1
WHERE p.slug = 'glamping' AND c.title = 'Sewa Perlengkapan -- Lain-lain';
