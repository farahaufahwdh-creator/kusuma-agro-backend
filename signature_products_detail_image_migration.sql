-- ============================================================
-- signature_products_detail_image_migration.sql
-- ------------------------------------------------------------
-- Menambahkan kolom `detail_image_url` pada tabel `signature_products`.
-- Kolom ini menyimpan foto KHUSUS untuk pop-up detail (berbeda
-- dari `image_url` yang dipakai untuk foto thumbnail di kartu
-- Signature Packages pada homepage, section id="koleksi").
--
-- Jalankan file ini SETELAH:
--   1. signature_products_migration.sql
--   2. signature_products_detail_info_migration.sql
-- ============================================================

ALTER TABLE `signature_products`
  ADD COLUMN `detail_image_url` VARCHAR(255) DEFAULT NULL AFTER `detail_info`;
