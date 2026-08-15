-- ============================================================
-- FIX: kolom jam operasional Thana (Sunrise/Sunset) belum pernah
-- dibuat di tabel `simple_pages`, padahal admin (Login.html) dan
-- backend (Simplepages.php::extract_fields) sudah baca/tulis
-- field ini sejak awal. Akibatnya PUT /api/simple-pages/thana
-- gagal menyimpan jam yang diubah dari admin (kolom tidak ada),
-- dan index.html publik tetap menampilkan jam lama/placeholder.
-- Jalankan file ini sekali di database yang sudah berjalan.
-- ============================================================

ALTER TABLE `simple_pages`
  ADD COLUMN `hours_sunrise_open`  VARCHAR(10) DEFAULT NULL AFTER `about_p2`,
  ADD COLUMN `hours_sunrise_close` VARCHAR(10) DEFAULT NULL AFTER `hours_sunrise_open`,
  ADD COLUMN `hours_sunset_open`   VARCHAR(10) DEFAULT NULL AFTER `hours_sunrise_close`,
  ADD COLUMN `hours_sunset_close`  VARCHAR(10) DEFAULT NULL AFTER `hours_sunset_open`;

-- Isi default awal untuk Thana biar konsisten sama tampilan lama
-- (04:00-10:00 Sunrise, 14:00-22:00 Sunset) sebelum admin sempat
-- ubah lewat form Edit Hero: Thana.
UPDATE `simple_pages`
SET `hours_sunrise_open`  = '04:00',
    `hours_sunrise_close` = '10:00',
    `hours_sunset_open`   = '14:00',
    `hours_sunset_close`  = '22:00'
WHERE `slug` = 'thana';
