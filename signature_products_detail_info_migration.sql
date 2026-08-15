-- ============================================================
-- signature_products_detail_info_migration.sql
-- ------------------------------------------------------------
-- Menambahkan kolom `detail_info` pada tabel `signature_products`.
-- Kolom ini menyimpan informasi lanjutan yang ditampilkan di
-- pop-up ketika sebuah kartu "Signature Packages" diklik oleh
-- pengunjung di index.html (section id="koleksi").
--
-- Jalankan file ini SETELAH signature_products_migration.sql.
-- ============================================================

ALTER TABLE `signature_products`
  ADD COLUMN `detail_info` TEXT DEFAULT NULL AFTER `short_desc`;

-- Contoh isi awal (opsional, silakan sesuaikan lewat Admin Panel)
UPDATE `signature_products`
SET `detail_info` = 'Tulis di sini informasi lanjutan tentang produk ini: bahan, cara penyajian, keunggulan, atau cerita di balik produknya. Bisa beberapa paragraf.'
WHERE `detail_info` IS NULL;
