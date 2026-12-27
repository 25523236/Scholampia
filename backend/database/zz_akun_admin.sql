-- akun MySQL kedua buat login phpMyAdmin (layer 2).
--   root  : akun utama, boleh semuanya (password = DB_PASS di file .env)
--   admin : akun terbatas, cuma boleh ngurus database scholampia (password di bawah)
-- file ini dijalankan otomatis oleh MySQL cuma sekali, waktu volume db_data masih kosong.
-- kalau volume sudah terlanjur ada, jalankan manual (lihat panduan).

CREATE USER IF NOT EXISTS 'admin'@'%' IDENTIFIED BY 'AdminDb2026';

-- semua hak, tapi cuma di database scholampia (database lain seperti mysql nggak kelihatan)
GRANT ALL PRIVILEGES ON `scholampia`.* TO 'admin'@'%';

FLUSH PRIVILEGES;
