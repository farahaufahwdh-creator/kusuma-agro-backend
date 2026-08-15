-- ============================================================
-- package_images_migration.sql
-- ------------------------------------------------------------
-- Tabel galeri foto tambahan per paket (dipakai slider foto di
-- kartu paket situs publik, lihat createCardSlider() di
-- dynamic-packages.js). Sebelumnya Package_model.php SUDAH
-- membaca tabel ini (get_all) tapi tabelnya belum pernah dibuat
-- oleh migrasi manapun, dan belum ada kode yang menulis ke sana.
-- Jalankan file ini SEKALI di database yang sama dengan tabel
-- `packages` sudah ada.
-- ============================================================

CREATE TABLE IF NOT EXISTS `package_images` (
  `id`         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `package_id` INT UNSIGNED NOT NULL,
  `image_url`  VARCHAR(255) NOT NULL,
  `sort_order` INT NOT NULL DEFAULT 0,
  FOREIGN KEY (`package_id`) REFERENCES `packages`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
