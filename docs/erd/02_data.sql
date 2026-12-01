-- 02_data.sql  |  data contoh Scholampia (tugas kelompok P21)
-- Kelompok 3, kelas E
--
-- jalanin 01_skema.sql dulu, baru file ini. tabelnya harus masih kosong.
-- tabel induk diisi duluan biar gak kena error FK (#1452).
-- kolom password isinya hash bcrypt, password aslinya jangan ditaruh di repo ya.
--
-- yang sengaja dikosongin / gak punya pasangan (buat ngetes LEFT JOIN + IS NULL):
--   jenjang 6 belum dipakai program mana pun
--   penyelenggara 4, 5, 8 belum punya sesi mentoring
--   paket 1 dan 5 belum pernah dibeli
--   user 8 belum pernah transaksi (admin 1-4 juga gak punya)
--   ada beberapa kolom NULL di program, penyelenggara, artikel, transaksi, sesi
USE scholampia;
SET NAMES utf8mb4;

-- 1. user
INSERT INTO `user` (id_user, nama, email, password, role, tanggal_daftar) VALUES
(1, 'Assyifa Nur Fauziyah Jaelani', 'assyifa.nfjaa@gmail.com', '$2y$10$ZLg.XDlF.3hmHP09eyJPNu7nqH2GndXDZU2TCsHvaTzWLeifAZjGa', 'admin', '2026-12-01'),
(2, 'Firstly Javierrazel Hermawan', 'firstly.udniez@gmail.com', '$2y$10$v/yP2prrGwjifWvE4d0GBO1RCa5SECuj.5d3P/KwKkM/MLwjOvRoq', 'admin', '2026-12-01'),
(3, 'Hafidz Afrian', 'hafidzafrian.304@gmail.com', '$2y$10$mNzOjWM7.1gGKFuS.o91pu4XYgd/y5MU9v8EWaaJuPES2CwjYwfiy', 'admin', '2026-12-01'),
(4, 'Diah Putri Pertiwi', 'diahputripertiwi1@gmail.com', '$2y$10$oDUMzkqNnXgqUurJDAjVoudhlQQVzglTzsTBMb5mepnK9CIEwhvUK', 'admin', '2026-12-01'),
(5, 'Raka Pratama Wijaya', 'raka.wijaya@students.uii.ac.id', '$2y$10$IIrU/LUF.2wYENZzxMvlQO8H8f4GL.3razoQO/0FMkGK1.lJc0ei2', 'user', '2026-12-02'),
(6, 'Nabila Putri Maharani', 'nabila.maharani@mail.ugm.ac.id', '$2y$10$3HCzKa1hXAaphlXuER.ty.nCHLthqjJbcxBtr8zVT8hES6kOxjNzC', 'user', '2026-12-03'),
(7, 'Dimas Aditya Nugroho', 'dimas.nugroho@student.itb.ac.id', '$2y$10$2FgpjJvUIVArtt7pMOEX1ODhkOll4hUrTOT4JSloBlyxmavKN4kRS', 'user', '2026-12-05'),
(8, 'Salsabila Azzahra', 'salsa.azzahra@students.uii.ac.id', '$2y$10$J7I.O.9AEmnzE6HQOeNgrOUUWvourrx3gVl3bV6ViUIYb3H0urUQW', 'user', '2026-12-08');

-- 2. paket_langganan
INSERT INTO paket_langganan (id_paket, nama_paket, durasi_hari, harga) VALUES
(1, 'Paket Gratis (Free Tier)', 0, 0.00),
(2, 'Paket Pelajar 1 Bulan', 30, 20000.00),
(3, 'Paket Semester 6 Bulan', 180, 100000.00),
(4, 'Paket Tahunan 1 Tahun', 365, 150000.00),
(5, 'Paket Trial Kampus 7 Hari', 7, 5000.00);

-- 3. penyelenggara
INSERT INTO penyelenggara (id_penyelenggara, nama_penyelenggara, jenis_penyelenggara, email_resmi, kontak_resmi, website_resmi, foto_profil, riwayat_pencapaian, status_verifikasi) VALUES
(1, 'Lembaga Pengelola Dana Pendidikan (LPDP)', 'lembaga_resmi', 'bantuan.lpdp@kemenkeu.go.id', '1500652', 'https://lpdp.kemenkeu.go.id', 'assets/img/mentor/lpdp.png', 'Penyelenggara resmi beasiswa magister dan doktoral Kementerian Keuangan RI.', 'terverifikasi'),
(2, 'Kementerian Pendidikan Tinggi, Sains, dan Teknologi (Kemdiktisaintek)', 'lembaga_resmi', 'puspresnas@kemdikbud.go.id', '021-5703303', 'https://pusatprestasinasional.kemdikbud.go.id', 'assets/img/mentor/kemdikti.png', 'Penyelenggara resmi kompetisi nasional mahasiswa seperti GEMASTIK, PKM, dan PILMAPRES.', 'terverifikasi'),
(3, 'Djarum Foundation', 'lembaga_resmi', 'info@djarumbeasiswaplus.org', '021-53653555', 'https://djarumbeasiswaplus.org', 'assets/img/mentor/djarum.png', 'Penyelenggara program Djarum Beasiswa Plus beserta pelatihan soft skills bagi mahasiswa S1/D4.', 'terverifikasi'),
(4, 'Bank Indonesia Institute', 'lembaga_resmi', 'bicara@bi.go.id', '131', 'https://www.bi.go.id', 'assets/img/mentor/bi.png', 'Penyelenggara Beasiswa Bank Indonesia dan komunitas Generasi Baru Indonesia (GenBI).', 'terverifikasi'),
(5, 'Kompas Gramedia', 'lembaga_resmi', 'corporate@kompasgramedia.com', '021-53677834', 'https://www.kompasgramedia.com', NULL, 'Penyelenggara berbagai kompetisi jurnalistik, esai nasional, dan inovasi digital mahasiswa.', 'menunggu'),
(6, 'Aulia Rahma Sari, S.Kom., M.Sc.', 'alumni_pemenang', 'aulia.rahmasari@alumni.ui.ac.id', '081227100101', 'https://linkedin.com/in/auliarahmasari', 'assets/img/mentor/aulia.jpg', 'Awardee Beasiswa LPDP Reguler Luar Negeri (University of Manchester) & Juara 2 GEMASTIK UX Design.', 'terverifikasi'),
(7, 'Muhammad Farhan Hakim, S.T.', 'alumni_pemenang', 'farhan.hakim@alumni.itb.ac.id', '081328200202', 'https://linkedin.com/in/mfarhanhakim', 'assets/img/mentor/farhan.jpg', 'Beswan Djarum Angkatan 39 & Peraih Medali Emas PIMNAS Bidang Karsa Cipta.', 'terverifikasi'),
(8, 'Clarissa Putri Wijaya, S.E.', 'alumni_pemenang', 'clarissa.pw@alumni.ugm.ac.id', '085729300303', NULL, NULL, 'Penerima Beasiswa Bank Indonesia & Finalis Mahasiswa Berprestasi Nasional.', 'menunggu');

-- 4. jenjang
INSERT INTO jenjang (id_jenjang, nama_jenjang) VALUES
(1, 'SMA/SMK Sederajat'),
(2, 'D3'),
(3, 'D4/S1'),
(4, 'S2'),
(5, 'S3'),
(6, 'Fresh Graduate');

-- 5. program
INSERT INTO program (id_program, id_penyelenggara, id_admin_verifikator, judul_program, kategori, lokasi, biaya_pendaftaran, deskripsi, syarat_ketentuan, tanggal_mulai, tanggal_tutup, poster_url, status_verifikasi) VALUES
(1, 1, 1, 'Beasiswa LPDP Tahap 1 Tahun 2027', 'beasiswa', 'Dalam & Luar Negeri', 0.00, 'Program beasiswa pendanaan penuh untuk jenjang Magister dan Doktor dari Kementerian Keuangan RI.', 'WNI, lulusan D4/S1 atau S2, memiliki sertifikat bahasa Inggris resmi (TOEFL/IELTS), dan surat rekomendasi.', '2027-01-15', '2027-02-17', 'assets/img/poster/lpdp-2027.jpg', 'terverifikasi'),
(2, 3, 1, 'Djarum Beasiswa Plus 2027', 'beasiswa', 'Nasional (Indonesia)', 0.00, 'Beasiswa prestasi yang dilengkapi pelatihan kepemimpinan dan soft skills bagi mahasiswa aktif.', 'Mahasiswa aktif semester 4 jenjang S1/D4 dari perguruan tinggi mitra, IPK minimal 3.00.', '2027-01-20', '2027-03-10', 'assets/img/poster/djarum-2027.jpg', 'terverifikasi'),
(3, 4, 2, 'Beasiswa Bank Indonesia (GenBI) Periode Ganjil 2027', 'beasiswa', 'Nasional (Indonesia)', 0.00, 'Bantuan biaya pendidikan dan pengembangan kapasitas kepemimpinan bagi mahasiswa PTN/PTS mitra BI.', 'Mahasiswa aktif S1/D3 minimal semester 3, IPK minimal 3.25, tidak sedang menerima beasiswa lain.', '2026-12-15', '2027-01-25', 'assets/img/poster/bi-genbi-2027.jpg', 'terverifikasi'),
(4, 2, 3, 'Pagelaran Mahasiswa Nasional Bidang TIK (GEMASTIK) 2027', 'lomba', 'Daring & Luring (Nasional)', 0.00, 'Kompetisi nasional resmi Kemdiktisaintek untuk meningkatkan kompetensi mahasiswa di bidang TIK.', 'Tim terdiri dari 3 mahasiswa aktif D3/D4/S1 dari perguruan tinggi yang sama terdaftar di PDDikti.', '2027-01-10', '2027-02-28', 'assets/img/poster/gemastik-2027.jpg', 'terverifikasi'),
(5, 2, 4, 'Pemilihan Mahasiswa Berprestasi (PILMAPRES) 2027', 'lomba', 'Nasional (Indonesia)', 0.00, 'Ajang kompetisi tahunan bergengsi untuk menjaring mahasiswa berprestasi akademik dan nonakademik.', 'Mahasiswa aktif maksimal semester 6 (S1/D4) atau semester 4 (D3), memiliki karya unggulan dan kemampuan bahasa Inggris.', '2027-01-05', '2027-02-15', 'assets/img/poster/pilmapres-2027.jpg', 'terverifikasi'),
(6, 2, 2, 'Kompetisi Inovasi Bisnis Mahasiswa (KIBM) 2027', 'lomba', 'Nasional (Indonesia)', 0.00, 'Kompetisi kewirausahaan mahasiswa untuk mendorong lahirnya wirausaha muda kreatif berbasis inovasi.', 'Kelompok mahasiswa aktif D3/D4/S1 beranggotakan 3-5 orang dengan proposal rencana bisnis orisinal.', '2026-12-10', '2027-01-30', 'assets/img/poster/kibm-2027.jpg', 'terverifikasi'),
(7, 5, NULL, 'Kompetisi Esai Nasional Inovasi Pendidikan 2027', 'lomba', 'Daring (Nasional)', 50000.00, 'Lomba penulisan esai gagasan inovasi pembelajaran digital tingkat SMA dan Mahasiswa.', 'Pelajar SMA/SMK atau mahasiswa aktif S1/D3, karya orisinal belum pernah dipublikasikan.', '2027-01-08', '2027-02-20', NULL, 'menunggu');

-- 6. program_jenjang
INSERT INTO program_jenjang (id_program, id_jenjang) VALUES
(1, 4),
(1, 5),
(2, 3),
(3, 2),
(3, 3),
(4, 2),
(4, 3),
(5, 2),
(5, 3),
(6, 2),
(6, 3),
(7, 1),
(7, 2),
(7, 3);

-- 7. artikel_edukasi
INSERT INTO artikel_edukasi (id_artikel, id_admin, judul_artikel, kategori_edukasi, isi_konten, gambar_perbandingan, tanggal_publikasi) VALUES
(1, 1, 'Waspada Modus Tebus Sertifikat Berbayar Setelah Pengumuman Lomba', 'Modus Penipuan Lomba', 'Penyelenggara lomba yang kredibel selalu mencantumkan rincian biaya pendaftaran maupun biaya sertifikat sejak awal di buku panduan resmi, bukan menagihnya secara mendadak setelah peserta diumumkan menang.', 'assets/img/edukasi/banding-sertifikat.png', '2026-12-02'),
(2, 2, 'Cara Mengecek Keaslian Domain dan Verifikasi Kontak Penyelenggara Beasiswa', 'Panduan Verifikasi', 'Periksa ekstensi domain situs web penyelenggara (.go.id, .ac.id, atau domain resmi lembaga) serta cocokkan nomor kontak dengan kanal media sosial terverifikasi sebelum mengirimkan berkas pribadi.', 'assets/img/edukasi/banding-domain.png', '2026-12-04'),
(3, 3, 'Mengenal Ciri Engagement Farming pada Poster Lomba di Media Sosial', 'Literasi Digital', 'Hati-hati terhadap poster lomba yang mewajibkan peserta mengikuti puluhan akun sponsor tidak relevan dan membagikan unggahan ke banyak grup tanpa kejelasan dewan juri maupun mekanisme penilaian.', 'assets/img/edukasi/banding-poster.png', '2026-12-06'),
(4, 4, 'Data Pribadi yang Tidak Boleh Diberikan Saat Mendaftar Beasiswa', 'Keamanan Data Pribadi', 'Pendaftaran beasiswa resmi tidak pernah meminta kode OTP, PIN perbankan, kata sandi email, maupun foto swafoto memegang KTP secara sembarangan melalui formulir daring tidak resmi.', NULL, '2026-12-08'),
(5, 1, 'Checklist 5 Langkah Verifikasi Mandiri Sebelum Membayar Biaya Lomba', 'Panduan Verifikasi', 'Gunakan 5 langkah verifikasi sebelum transfer: cek legalitas panitia, baca buku panduan lengkap, pastikan rekening tujuan atas nama lembaga, cek rekam jejak edisi sebelumnya, dan simpan bukti transaksi.', 'assets/img/edukasi/checklist-verifikasi.png', '2026-12-10');

-- 8. analisis_risiko
INSERT INTO analisis_risiko (id_analisis, id_user, tautan_diperiksa, poster_diperiksa, teks_pengumuman, skor_risiko, kategori_risiko, ringkasan_indikator, tanggal_analisis) VALUES
(1, 5, 'https://lpdp.kemenkeu.go.id', NULL, 'Pendaftaran Beasiswa LPDP Tahap 1 Tahun 2027 resmi dibuka tanpa pungutan biaya pendaftaran apa pun.', 8, 'rendah', 'Domain resmi pemerintah (.go.id), penyelenggara terverifikasi, dan tidak ada permintaan biaya.', '2026-12-03 10:15:00'),
(2, 5, NULL, 'uploads/scan/poster_olimpiade_x.jpg', 'Olimpiade Sains Nasional Mandiri: Gratis daftar, namun pemenang medali emas wajib menebus sertifikat cetak Rp125.000 dalam 24 jam.', 58, 'sedang', 'Ketentuan biaya sertifikat baru muncul setelah pengumuman juara dan terdapat tekanan batas waktu transfer.', '2026-12-04 14:20:00'),
(3, 6, 'https://beasiswa-bantuan-pendidikan-cepat.blogspot.com', 'uploads/scan/pamflet_scam1.png', 'Selamat Anda lolos seleksi awal Beasiswa Pendidikan 2027! Segera transfer biaya administrasi pencairan Rp350.000 ke rekening pribadi.', 92, 'tinggi', 'Menggunakan domain blog gratis, menjanjikan kelulusan tanpa seleksi jelas, dan meminta transfer ke rekening pribadi.', '2026-12-05 19:45:00'),
(4, 6, 'https://djarumbeasiswaplus.org', NULL, NULL, 12, 'rendah', 'Situs resmi Djarum Foundation dapat diverifikasi dan persyaratan seleksi tercantum transparan.', '2026-12-07 09:30:00'),
(5, 7, NULL, NULL, 'Lomba Desain Poster Nasional Berhadiah 50 Juta! Wajib follow 15 akun sponsor dan kirim foto KTP + KK lewat WhatsApp panitia.', 85, 'tinggi', 'Dominasi syarat interaksi media sosial (engagement farming) serta permintaan dokumen kependudukan sensitif via pesan pribadi.', '2026-12-09 16:10:00');

-- 9. transaksi_langganan
INSERT INTO transaksi_langganan (id_transaksi, id_user, id_paket, metode_pembayaran, jumlah_bayar, tanggal_transaksi, tanggal_berakhir, status_pembayaran) VALUES
(1, 5, 3, 'QRIS', 100000.00, '2026-12-02 11:00:00', '2027-05-31', 'berhasil'),
(2, 6, 2, 'Virtual Account', 20000.00, '2026-12-03 15:30:00', '2027-01-02', 'berhasil'),
(3, 5, 2, 'QRIS', 20000.00, '2026-12-10 08:45:00', '2027-01-09', 'berhasil'),
(4, 7, 2, 'QRIS', 20000.00, '2026-12-11 13:20:00', NULL, 'menunggu'),
(5, 6, 4, 'Virtual Account', 150000.00, '2026-12-12 10:05:00', NULL, 'kedaluwarsa');

-- 10. sesi_mentoring
INSERT INTO sesi_mentoring (id_mentoring, id_user, id_penyelenggara, topik_mentoring, jadwal_sesi, tautan_meeting, status_sesi) VALUES
(1, 5, 6, 'Bedah Esai Kontribusi dan Persiapan Wawancara Beasiswa LPDP', '2026-12-15 19:30:00', 'https://meet.google.com/sch-lpdp-001', 'terjadwal'),
(2, 5, 7, 'Strategi Penyusunan Proposal GEMASTIK dan Manajemen Tim Lomba', '2026-12-18 16:00:00', 'https://zoom.us/j/98123456701', 'terjadwal'),
(3, 6, 3, 'Sosialisasi Tahapan Seleksi Tes Tulis dan Wawancara Djarum Beasiswa Plus', '2026-12-12 10:00:00', 'https://meet.google.com/sch-djarum-02', 'selesai'),
(4, 6, 1, 'Konsultasi Pemilihan Universitas Tujuan dan LoA Unconditional LPDP', '2026-12-22 14:00:00', NULL, 'menunggu'),
(5, 5, 2, 'Klinik Persiapan Karya Unggulan dan Bahasa Inggris PILMAPRES 2027', '2026-12-20 13:00:00', NULL, 'dibatalkan');

-- cek cepat jumlah baris (blok lalu jalankan kalau mau, hapus tanda -- nya)
-- harusnya: 8, 5, 8, 6, 7, 14, 5, 5, 5, 5
-- SELECT 'user' AS tabel, COUNT(*) AS jumlah FROM `user`
-- UNION ALL SELECT 'paket_langganan', COUNT(*) FROM paket_langganan
-- UNION ALL SELECT 'penyelenggara', COUNT(*) FROM penyelenggara
-- UNION ALL SELECT 'jenjang', COUNT(*) FROM jenjang
-- UNION ALL SELECT 'program', COUNT(*) FROM program
-- UNION ALL SELECT 'program_jenjang', COUNT(*) FROM program_jenjang
-- UNION ALL SELECT 'artikel_edukasi', COUNT(*) FROM artikel_edukasi
-- UNION ALL SELECT 'analisis_risiko', COUNT(*) FROM analisis_risiko
-- UNION ALL SELECT 'transaksi_langganan', COUNT(*) FROM transaksi_langganan
-- UNION ALL SELECT 'sesi_mentoring', COUNT(*) FROM sesi_mentoring;
