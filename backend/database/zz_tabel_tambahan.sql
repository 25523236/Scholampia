-- tabel tambahan yang dipakai endpoint tapi belum ada di scholampia.sql (hasil export phpMyAdmin):
--   edukasi_anti_scam  -> backend/api/edukasi.php (halaman Edukasi)
--   mentoring_sessions -> backend/api/mentoring_sessions.php (booking mentoring)
-- namanya diawali "zz" supaya dijalankan SETELAH scholampia.sql. database "scholampia" dipilih otomatis
-- lewat MYSQL_DATABASE di docker-compose.yml.

SET NAMES utf8mb4;

CREATE TABLE IF NOT EXISTS edukasi_anti_scam (
  id_edukasi INT AUTO_INCREMENT PRIMARY KEY,
  judul VARCHAR(200) NOT NULL,
  kategori VARCHAR(50) NOT NULL DEFAULT 'Umum',
  ringkasan TEXT NOT NULL,
  konten TEXT NOT NULL,
  sumber VARCHAR(100) NOT NULL DEFAULT 'Tim Scholampia',
  durasi_baca VARCHAR(30) NOT NULL DEFAULT '3 menit',
  url VARCHAR(500) NULL,
  url_lain VARCHAR(500) NULL,
  tanggal_terbit DATE NOT NULL
) ENGINE=InnoDB;;

INSERT IGNORE INTO edukasi_anti_scam (id_edukasi, judul, kategori, ringkasan, konten, sumber, durasi_baca, url, url_lain, tanggal_terbit) VALUES
(1, 'Cara mengenali lomba dan beasiswa palsu sebelum mendaftar', 'Keamanan', 'Pelajari tanda-tanda penyelenggara yang mencurigakan, mulai dari biaya tidak wajar sampai kanal pendaftaran yang tidak resmi.', 'Pelajari tanda-tanda penyelenggara yang mencurigakan, mulai dari biaya tidak wajar sampai kanal pendaftaran yang tidak resmi.', 'indbeasiswa.com', '6 menit', 'https://indbeasiswa.com/hati-hati-penipuan-bermodus-beasiswa/', 'https://osc.medcom.id/community/sebelum-daftar-beasiswa-kenali-10-ciri-beasiswa-bodong-ini-sebelum-terlambat-7259', '2026-12-01'),
(2, 'Menyiapkan dokumen beasiswa dari nol', 'Beasiswa', 'Panduan menyiapkan berkas beasiswa dari awal, mulai dari daftar dokumen sampai cara merapikannya.', 'Panduan menyiapkan berkas beasiswa dari awal, mulai dari daftar dokumen sampai cara merapikannya.', 'lister.co.id', '5 menit', 'https://lister.co.id/blog/bimbingan-dokumen-beasiswa-p/', 'https://kampustimes.com/cara-mempersiapkan-dokumen-beasiswa-dengan-benar-strategi-agar-berkas-lebih-profesional-dan-mudah-lolos-seleksi', '2026-12-01'),
(3, 'Memilih lomba yang sesuai minat dan jadwalmu', 'Lomba', 'Strategi mempersiapkan diri dan memilih lomba mahasiswa supaya siap dan percaya diri.', 'Strategi mempersiapkan diri dan memilih lomba mahasiswa supaya siap dan percaya diri.', 'masoemuniversity.ac.id', '5 menit', 'https://masoemuniversity.ac.id/artikel/cara-mempersiapkan-diri-untuk-lomba-mahasiswa-strategi-efektif-agar-siap-dan-percaya-diri/', NULL, '2026-12-01'),
(4, 'Menulis esai motivasi yang meyakinkan', 'Tips Daftar', 'Tips dan strategi membuat esai yang menggugah tim seleksi beasiswa.', 'Tips dan strategi membuat esai yang menggugah tim seleksi beasiswa.', 'puslapdik.kemendikdasmen.go.id', '7 menit', 'https://puslapdik.kemendikdasmen.go.id/tips-dan-strategi-membuat-esai-yang-menggugah-tim-seleksi-beasiswa/', NULL, '2026-12-01'),
(5, 'Memahami hasil Cek Risiko AI', 'Keamanan', 'Cara kerja AI detector dan bagaimana membaca hasilnya dengan kritis.', 'Cara kerja AI detector dan bagaimana membaca hasilnya dengan kritis.', 'blog.rumahweb.com', '4 menit', 'https://blog.rumahweb.com/cek-ai-detector/', NULL, '2026-12-01'),
(6, 'Persiapan wawancara beasiswa', 'Beasiswa', 'Cara menjawab pertanyaan yang sering muncul saat wawancara beasiswa.', 'Cara menjawab pertanyaan yang sering muncul saat wawancara beasiswa.', 'idntimes.com', '6 menit', 'https://www.idntimes.com/life/education/cara-menjawab-pertanyaan-saat-wawancara-beasiswa-00-kkpdh-658ql8', NULL, '2026-12-01');;

CREATE TABLE IF NOT EXISTS mentoring_sessions (
  id_sesi INT AUTO_INCREMENT PRIMARY KEY,
  id_mentor INT NOT NULL,
  nama_peserta VARCHAR(100) NOT NULL,
  email_peserta VARCHAR(150) NOT NULL,
  jadwal_sesi DATETIME NOT NULL,
  topik VARCHAR(200) NOT NULL,
  status_sesi VARCHAR(20) NOT NULL DEFAULT 'terjadwal',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_sesi_mentor FOREIGN KEY (id_mentor) REFERENCES mentor(id_mentor)
) ENGINE=InnoDB;;
