-- ============================================================
-- fnb_menu_image_migration.sql
-- ------------------------------------------------------------
-- Kolom `image_url` untuk tabel fnb_menu_items. Sebelumnya kolom
-- ini belum ada sama sekali walau Admin Panel (Login.html, field
-- "Gambar Menu (URL)") dan situs publik (dynamic-fnb.js) sudah
-- sama-sama mengandalkan `image_url` per item menu.
-- Jalankan file ini SEKALI di database yang sama dengan tabel
-- `fnb_menu_items` sudah ada.
-- ============================================================

ALTER TABLE `fnb_menu_items`
  ADD COLUMN `image_url` VARCHAR(255) DEFAULT NULL AFTER `category`;
