-- ============================================================
-- signature_products_extra_fields_migration.sql
-- ------------------------------------------------------------
-- Menyamakan field form "Signature Packages" (Admin Panel) dengan
-- form "Package Management": menambahkan Slug, Effective Date,
-- Galeri Foto Tambahan (slider di kartu), Subjudul di Keranjang
-- WhatsApp, dan Catatan Min. Peserta.
--
-- Tabel harga (`signature_price_rows`, dari migrasi sebelumnya)
-- TIDAK diganggu / tetap dipakai seperti sebelumnya.
--
-- Jalankan file ini SETELAH:
--   1. signature_products_migration.sql
--   2. signature_price_rows_migration.sql
-- ============================================================

ALTER TABLE `signature_products`
  ADD COLUMN `slug`           VARCHAR(100) DEFAULT NULL AFTER `id`,
  ADD COLUMN `effective_date` VARCHAR(50)  DEFAULT NULL AFTER `badge`,
  ADD COLUMN `cart_subtitle`  VARCHAR(150) DEFAULT NULL AFTER `link_url`,
  ADD COLUMN `min_pax_note`   VARCHAR(50)  DEFAULT NULL AFTER `cart_subtitle`;

-- Isi slug default dari nama produk yang sudah ada, biar tidak kosong/duplikat.
UPDATE `signature_products`
SET `slug` = CONCAT('signature-', `id`)
WHERE `slug` IS NULL OR `slug` = '';

CREATE TABLE IF NOT EXISTS `signature_product_images` (
  `id`                   INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `signature_product_id` INT UNSIGNED NOT NULL,
  `image_url`            VARCHAR(255) NOT NULL,
  `sort_order`           INT NOT NULL DEFAULT 0,
  FOREIGN KEY (`signature_product_id`) REFERENCES `signature_products`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
