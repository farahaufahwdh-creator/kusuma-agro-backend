-- ============================================================
-- signature_products_migration.sql
-- ------------------------------------------------------------
-- Tabel untuk section "Kusuma Signature Collection" di homepage
-- (index.html, section id="koleksi"). Sebelumnya section ini
-- statis/placeholder (6 kartu "Nama Produk 1..6" hardcode di
-- HTML). Migrasi ini membuatnya bisa dikelola dari Admin Panel,
-- tab Package Management.
-- ============================================================

CREATE TABLE IF NOT EXISTS `signature_products` (
  `id`            INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `name`          VARCHAR(150) NOT NULL,
  `badge`         VARCHAR(50) DEFAULT NULL,
  `image_url`     VARCHAR(255) DEFAULT NULL,
  `short_desc`    TEXT DEFAULT NULL,
  `price`         INT UNSIGNED NOT NULL DEFAULT 0,
  `link_url`      VARCHAR(255) DEFAULT NULL,
  `display_order` INT NOT NULL DEFAULT 0,
  `created_at`    DATETIME DEFAULT CURRENT_TIMESTAMP,
  `updated_at`    DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Contoh data awal, silakan sesuaikan/hapus lewat Admin Panel
INSERT INTO `signature_products`
  (`name`, `badge`, `image_url`, `short_desc`, `price`, `link_url`, `display_order`) VALUES
  ('Nama Produk 1', 'Edisi Musim', 'https://picsum.photos/seed/shop-item-1/500/420',
   'Deskripsi singkat produk placeholder — ganti dengan detail bahan, keunggulan, atau cerita produknya di sini.', 0, '#', 1),
  ('Nama Produk 2', 'Best Seller', 'https://picsum.photos/seed/shop-item-2/500/420',
   'Deskripsi singkat produk placeholder — ganti dengan detail bahan, keunggulan, atau cerita produknya di sini.', 0, '#', 2),
  ('Nama Produk 3', 'Eksklusif', 'https://picsum.photos/seed/shop-item-3/500/420',
   'Deskripsi singkat produk placeholder — ganti dengan detail bahan, keunggulan, atau cerita produknya di sini.', 0, '#', 3),
  ('Nama Produk 4', 'Terbatas', 'https://picsum.photos/seed/shop-item-4/500/420',
   'Deskripsi singkat produk placeholder — ganti dengan detail bahan, keunggulan, atau cerita produknya di sini.', 0, '#', 4),
  ('Nama Produk 5', 'Spesial', 'https://picsum.photos/seed/shop-item-5/500/420',
   'Deskripsi singkat produk placeholder — ganti dengan detail bahan, keunggulan, atau cerita produknya di sini.', 0, '#', 5),
  ('Nama Produk 6', 'Favorit', 'https://picsum.photos/seed/shop-item-6/500/420',
   'Deskripsi singkat produk placeholder — ganti dengan detail bahan, keunggulan, atau cerita produknya di sini.', 0, '#', 6);
