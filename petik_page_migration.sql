-- ============================================================
-- Halaman baru "Petik" (kebun petik buah) -- didesain dengan tema
-- gelap terpisah di situs publik (lihat #petikPage di index.html),
-- tapi datanya dikelola lewat sistem simple_pages yang sama
-- persis seperti Waterpark/Thana/Klene Holland/Glamping, supaya
-- bisa diedit/tambah/hapus dari tab "Petik" di admin.
--
-- Aman dijalankan berkali-kali (pakai INSERT ... WHERE NOT EXISTS).
-- ============================================================

INSERT INTO `simple_pages` (`slug`, `hero_title`, `hero_sub`, `hero_image`)
SELECT 'petik', 'Petik dari Akarnya.',
  'Rasakan langsung sejuknya kebun Kusuma Agrowisata -- petik apel, strawberry, jeruk, dan jambu segar bersama keluarga, langsung dari pohonnya.',
  'https://picsum.photos/seed/petik-forest-hero/1600/1000'
WHERE NOT EXISTS (SELECT 1 FROM `simple_pages` WHERE slug = 'petik');

-- ---- Kategori: Kebun Petik Pilihan ----
INSERT INTO `simple_page_categories` (`simple_page_id`, `title`, `col1_label`, `col2_label`, `col3_label`, `col4_label`, `sort_order`)
SELECT p.id, 'Kebun Petik Pilihan', 'Nama Kebun', 'Deskripsi Singkat', 'URL Foto', 'Catatan (opsional)', 1
FROM `simple_pages` p
WHERE p.slug = 'petik'
  AND NOT EXISTS (
    SELECT 1 FROM `simple_page_categories` c2 WHERE c2.simple_page_id = p.id AND c2.title = 'Kebun Petik Pilihan'
  );

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Kebun Apel', 'Petik apel Batu segar langsung dari pohon, ditemani pemandu kebun.', 'https://picsum.photos/seed/petik-kebun-apel/700/900', '', 1
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id
WHERE p.slug = 'petik' AND c.title = 'Kebun Petik Pilihan'
  AND NOT EXISTS (SELECT 1 FROM `simple_page_category_rows` r WHERE r.category_id = c.id AND r.col1 = 'Kebun Apel');

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Kebun Strawberry', 'Petik strawberry manis, cocok untuk anak-anak.', 'https://picsum.photos/seed/petik-kebun-strawberry/700/500', '', 2
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id
WHERE p.slug = 'petik' AND c.title = 'Kebun Petik Pilihan'
  AND NOT EXISTS (SELECT 1 FROM `simple_page_category_rows` r WHERE r.category_id = c.id AND r.col1 = 'Kebun Strawberry');

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Kebun Jeruk', 'Jelajahi barisan pohon jeruk pegunungan yang sejuk.', 'https://picsum.photos/seed/petik-kebun-jeruk/700/500', '', 3
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id
WHERE p.slug = 'petik' AND c.title = 'Kebun Petik Pilihan'
  AND NOT EXISTS (SELECT 1 FROM `simple_page_category_rows` r WHERE r.category_id = c.id AND r.col1 = 'Kebun Jeruk');

INSERT INTO `simple_page_category_rows` (`category_id`, `col1`, `col2`, `col3`, `col4`, `sort_order`)
SELECT c.id, 'Kebun Jambu Merah', 'Petik jambu merah matang di tengah udara pegunungan yang sejuk, lalu nikmati langsung di kebun.', 'https://picsum.photos/seed/petik-kebun-jambu/700/900', '', 4
FROM `simple_page_categories` c JOIN `simple_pages` p ON c.simple_page_id = p.id
WHERE p.slug = 'petik' AND c.title = 'Kebun Petik Pilihan'
  AND NOT EXISTS (SELECT 1 FROM `simple_page_category_rows` r WHERE r.category_id = c.id AND r.col1 = 'Kebun Jambu Merah');
