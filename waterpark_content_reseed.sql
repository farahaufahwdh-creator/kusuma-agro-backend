-- ============================================================
-- RESEED konten "Wahana" halaman Waterpark dengan data ASLI
-- (Jenis Kolam & Wahana Air + Fasilitas Tambahan), menggantikan
-- data placeholder generik dari simple_pages_migration.sql
-- (Kolam Body Slide / Racer Slide / Air Hangat Keluarga, dst).
--
-- Aman dijalankan berkali-kali: baris lama di kategori "Wahana"
-- dihapus dulu sebelum insert ulang, kategori "Fasilitas Tambahan"
-- juga dihapus dulu kalau sudah pernah ada supaya tidak dobel.
-- ============================================================

-- ---- 1) Kategori "Wahana" -> ganti judul jadi "Jenis Kolam & Wahana Air"
--         dan hapus baris lama (placeholder) di kategori itu ----
DELETE r FROM `simple_page_category_rows` r
JOIN `simple_page_categories` c ON r.category_id = c.id
JOIN `simple_pages` p ON c.simple_page_id = p.id
WHERE p.slug = 'waterpark' AND c.title = 'Wahana';

UPDATE `simple_page_categories` c
JOIN `simple_pages` p ON c.simple_page_id = p.id
SET c.title = 'Jenis Kolam & Wahana Air'
WHERE p.slug = 'waterpark' AND c.title = 'Wahana';

-- Kalau kategori "Wahana" belum pernah ada sama sekali (DB baru), buat dulu.
INSERT INTO `simple_page_categories` (`simple_page_id`, `title`, `col1_label`, `col2_label`, `col3_label`, `col4_label`, `sort_order`)
SELECT p.id, 'Jenis Kolam & Wahana Air', 'Nama Wahana', 'Deskripsi Singkat', 'URL Foto', 'Catatan (opsional)', 1
FROM `simple_pages` p
WHERE p.slug = 'waterpark'
  AND NOT EXISTS (
    SELECT 1 FROM `simple_page_categories` c2 WHERE c2.simple_page_id = p.id AND c2.title = 'Jenis Kolam & Wahana Air'
  );

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Kolam Apel (Kiddy Pool)', 'Kolam dangkal yang aman untuk anak-anak, dilengkapi ember tumpah, pancuran air, perosotan mini, dan hiasan patung buah warna-warni.', 'https://picsum.photos/seed/wp-kolam-apel/500/400', '', 1
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id WHERE p.slug = 'waterpark' AND c.title = 'Jenis Kolam & Wahana Air';

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Wahana Jambu (Body Slide)', 'Seluncuran air tipe body slide yang berkelok-kelok dari ketinggian cukup tinggi untuk memacu adrenalin.', 'https://picsum.photos/seed/wp-wahana-jambu/500/400', '', 2
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id WHERE p.slug = 'waterpark' AND c.title = 'Jenis Kolam & Wahana Air';

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Racer Slide', 'Seluncuran lurus berjajar yang bisa digunakan untuk meluncur bersamaan atau balapan dengan teman.', 'https://picsum.photos/seed/wp-racer-slide/500/400', '', 3
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id WHERE p.slug = 'waterpark' AND c.title = 'Jenis Kolam & Wahana Air';

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Wahana Strawberry (Family Slide)', 'Perosotan berukuran lebih lebar dan pendek, sangat cocok untuk berseluncur bersama keluarga atau anak-anak.', 'https://picsum.photos/seed/wp-wahana-strawberry/500/400', '', 4
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id WHERE p.slug = 'waterpark' AND c.title = 'Jenis Kolam & Wahana Air';

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Kolam Arus', 'Kolam mengalir santai yang mengitari area, pas untuk bersantai menggunakan ban pelampung.', 'https://picsum.photos/seed/wp-kolam-arus/500/400', '', 5
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id WHERE p.slug = 'waterpark' AND c.title = 'Jenis Kolam & Wahana Air';

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Kolam Kopi (Hot Water Pool)', 'Kolam air hangat yang dangkal untuk relaksasi tubuh setelah dinginnya bermain air di area Batu.', 'https://picsum.photos/seed/wp-kolam-kopi/500/400', '', 6
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id WHERE p.slug = 'waterpark' AND c.title = 'Jenis Kolam & Wahana Air';

-- ---- 2) Kategori baru "Fasilitas Tambahan di Area Waterpark" ----
DELETE r FROM `simple_page_category_rows` r
JOIN `simple_page_categories` c ON r.category_id = c.id
JOIN `simple_pages` p ON c.simple_page_id = p.id
WHERE p.slug = 'waterpark' AND c.title = 'Fasilitas Tambahan di Area Waterpark';

DELETE c FROM `simple_page_categories` c
JOIN `simple_pages` p ON c.simple_page_id = p.id
WHERE p.slug = 'waterpark' AND c.title = 'Fasilitas Tambahan di Area Waterpark';

INSERT INTO `simple_page_categories` (`simple_page_id`, `title`, `col1_label`, `col2_label`, `col3_label`, `col4_label`, `sort_order`)
SELECT p.id, 'Fasilitas Tambahan di Area Waterpark', 'Nama Wahana', 'Deskripsi Singkat', 'URL Foto', 'Catatan (opsional)', 2
FROM `simple_pages` p WHERE p.slug = 'waterpark';

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Foam Party (Mandi Busa)', 'Acara seru-seruan mandi busa yang biasanya diadakan pada jam tertentu (high season / akhir pekan).', 'https://picsum.photos/seed/wp-foam-party/500/400', '', 1
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id WHERE p.slug = 'waterpark' AND c.title = 'Fasilitas Tambahan di Area Waterpark';

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Playground Non-Air', 'Area bermain kering luar ruangan untuk balita atau anak-anak yang tidak ingin basah-basahan.', 'https://picsum.photos/seed/wp-playground/500/400', '', 2
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id WHERE p.slug = 'waterpark' AND c.title = 'Fasilitas Tambahan di Area Waterpark';

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Fasilitas Pendukung', 'Penyewaan gazebo (sekitar Rp50.000 / 2 jam), loker penyimpanan, ban/pelampung, kafetaria, dan ruang bilas.', 'https://picsum.photos/seed/wp-fasilitas-pendukung/500/400', '', 3
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id WHERE p.slug = 'waterpark' AND c.title = 'Fasilitas Tambahan di Area Waterpark';

-- ---- 3) Tambahan menu Apple House & Strawberry House supaya masing-masing
--         kafetaria punya 4 item (2 item pertama sudah ada di
--         fnb_reseed_migration.sql) -- isinya contoh/random dulu, tinggal
--         diganti admin lewat tab Waterpark & F&B > Food & Coffee. ----
INSERT INTO `fnb_menu_items`
  (`venue`, `name`, `desc`, `category`, `price`, `stock`, `status`, `is_promo`, `is_low_stock`, `today_sold`, `display_order`)
SELECT * FROM (SELECT
  'apple-house' AS venue, 'Apple Cinnamon Porridge' AS name,
  'Oatmeal hangat dimasak dengan kayu manis, disajikan dengan potongan apel segar dan madu.' AS `desc`,
  'FOOD' AS category, 38000 AS price, 25 AS stock, 'available' AS status, 0 AS is_promo, 0 AS is_low_stock, 12 AS today_sold, 3 AS display_order
) AS tmp
WHERE NOT EXISTS (SELECT 1 FROM `fnb_menu_items` WHERE venue='apple-house' AND name='Apple Cinnamon Porridge');

INSERT INTO `fnb_menu_items`
  (`venue`, `name`, `desc`, `category`, `price`, `stock`, `status`, `is_promo`, `is_low_stock`, `today_sold`, `display_order`)
SELECT * FROM (SELECT
  'apple-house', 'Apple Cider Latte',
  'Espresso dipadukan dengan sari apel hangat dan susu creamy, ditaburi kayu manis bubuk.',
  'BEVERAGE', 28000, 18, 'available', 1, 1, 15, 4
) AS tmp
WHERE NOT EXISTS (SELECT 1 FROM `fnb_menu_items` WHERE venue='apple-house' AND name='Apple Cider Latte');

INSERT INTO `fnb_menu_items`
  (`venue`, `name`, `desc`, `category`, `price`, `stock`, `status`, `is_promo`, `is_low_stock`, `today_sold`, `display_order`)
SELECT * FROM (SELECT
  'strawberry-house', 'Strawberry Chicken Salad',
  'Salad segar dengan potongan ayam panggang, strawberry, dan dressing madu-lemon.',
  'FOOD', 42000, 20, 'available', 0, 0, 9, 3
) AS tmp
WHERE NOT EXISTS (SELECT 1 FROM `fnb_menu_items` WHERE venue='strawberry-house' AND name='Strawberry Chicken Salad');

INSERT INTO `fnb_menu_items`
  (`venue`, `name`, `desc`, `category`, `price`, `stock`, `status`, `is_promo`, `is_low_stock`, `today_sold`, `display_order`)
SELECT * FROM (SELECT
  'strawberry-house', 'Strawberry Iced Tea',
  'Teh hitam dingin dengan sirup strawberry alami dan potongan buah segar.',
  'BEVERAGE', 20000, 45, 'available', 0, 0, 22, 4
) AS tmp
WHERE NOT EXISTS (SELECT 1 FROM `fnb_menu_items` WHERE venue='strawberry-house' AND name='Strawberry Iced Tea');
