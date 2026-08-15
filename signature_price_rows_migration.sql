-- ============================================================
-- signature_price_rows_migration.sql
-- ------------------------------------------------------------
-- Mengganti pendekatan pop-up "Signature Packages" (index.html,
-- id="koleksi") dari teks bebas (detail_info) menjadi TABEL HARGA
-- yang bisa diatur dari Admin Panel, mengikuti pola yang sama
-- persis dengan `packages` + `package_price_rows` (Wisata Petik
-- Apel dkk).
--
-- Tiap baris = 1 item tiket/paket, contoh:
--   Tiket Masuk           Rp 25.000   Fasilitas: Waterpark & Kleine Holland
--   Paket Petik Dahsyat 1 Rp 30.000   Fasilitas: Petik Buah Jambu/Jeruk/Naga, Kleine Holland
--
-- Jalankan file ini SETELAH signature_products_migration.sql.
-- (File signature_products_detail_info_migration.sql dan
--  signature_products_detail_image_migration.sql dari sebelumnya
--  boleh tetap ada / tidak dipakai lagi, tidak perlu dihapus.)
-- ============================================================

ALTER TABLE `signature_products`
  ADD COLUMN `operating_hours_text` VARCHAR(150) DEFAULT 'Buka Setiap Hari (08:00 - 16:00 WIB)' AFTER `badge`;

CREATE TABLE IF NOT EXISTS `signature_price_rows` (
  `id`                   INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `signature_product_id` INT UNSIGNED NOT NULL,
  `item_name`            VARCHAR(150) NOT NULL,
  `price`                INT UNSIGNED NOT NULL DEFAULT 0,
  `facility_desc`        TEXT DEFAULT NULL,
  `sort_order`           INT NOT NULL DEFAULT 0,
  FOREIGN KEY (`signature_product_id`) REFERENCES `signature_products`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Contoh data awal (opsional, silakan sesuaikan lewat Admin Panel).
-- Mengisi baris contoh untuk produk signature pertama (id=1) kalau ada.
INSERT INTO `signature_price_rows` (`signature_product_id`, `item_name`, `price`, `facility_desc`, `sort_order`)
SELECT `id`, 'Tiket Masuk', 25000, 'Fasilitas : Waterpark & Kleine Holland', 0 FROM `signature_products` WHERE `id` = 1
UNION ALL
SELECT `id`, 'Paket Petik Dahsyat 1', 30000, 'Fasilitas : Petik Buah Jambu/ Buah Jeruk/ Buah Naga, Kleine Holland', 1 FROM `signature_products` WHERE `id` = 1
UNION ALL
SELECT `id`, 'Paket Petik Dahsyat 2', 35000, 'Fasilitas : Petik Buah Apel/ Buah Strawberry/ Buah Melon, Kleine Holland', 2 FROM `signature_products` WHERE `id` = 1
UNION ALL
SELECT `id`, 'Tiket Terusan', 50000, 'Fasilitas : Petik Buah Apel/ Buah Strawberry/ Buah Melon, Kleine Holland, Waterpark, Animal Feeding', 3 FROM `signature_products` WHERE `id` = 1;
