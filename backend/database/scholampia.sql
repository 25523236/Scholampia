-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: db
-- Waktu pembuatan: 22 Des 2026 pada 06.22
-- Versi server: 8.0.46
-- Versi PHP: 8.3.38

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Basis data: `scholampia`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `jadwal_sesi`
--

CREATE TABLE `jadwal_sesi` (
  `id_jadwal` int NOT NULL,
  `id_mentor` int NOT NULL,
  `id_program` int NOT NULL,
  `topik` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mulai` datetime NOT NULL,
  `selesai` time NOT NULL,
  `kuota` smallint NOT NULL DEFAULT '0',
  `terisi` smallint NOT NULL DEFAULT '0',
  `tautan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('tersedia','penuh','selesai','dibatalkan') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'tersedia'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `jadwal_sesi`
--

INSERT INTO `jadwal_sesi` (`id_jadwal`, `id_mentor`, `id_program`, `topik`, `mulai`, `selesai`, `kuota`, `terisi`, `tautan`, `status`) VALUES
(1, 1, 1, 'Panduan pendaftaran', '2026-12-14 19:00:00', '20:30:00', 15, 9, 'https://meet.example.com/scholampia/nadia-lpdp-sesi1', 'selesai'),
(2, 1, 1, 'Sesi bimbingan', '2027-01-13 19:30:00', '21:00:00', 20, 7, 'https://meet.example.com/scholampia/nadia-lpdp-sesi2', 'tersedia'),
(3, 1, 17, 'Overview program', '2027-01-20 19:00:00', '20:00:00', 15, 7, 'https://meet.example.com/scholampia/nadia-chevening-sesi1', 'tersedia'),
(4, 2, 9, 'Tahapan dan timeline seleksi', '2026-12-21 20:00:00', '21:00:00', 15, 11, 'https://meet.example.com/scholampia/fajar-djarum-sesi1', 'selesai'),
(5, 2, 24, 'Sesi bimbingan', '2027-01-12 19:00:00', '20:30:00', 12, 12, 'https://meet.example.com/scholampia/fajar-gemastik-sesi1', 'penuh'),
(6, 2, 9, 'Q&A', '2027-01-25 20:00:00', '21:00:00', 15, 4, 'https://meet.example.com/scholampia/fajar-djarum-sesi2', 'tersedia'),
(7, 3, 37, 'Overview program', '2026-12-28 16:00:00', '17:30:00', 20, 12, 'https://meet.example.com/scholampia/salsabila-nudc-sesi1', 'selesai'),
(8, 3, 38, 'Sesi bimbingan', '2027-01-14 16:30:00', '18:00:00', 10, 4, 'https://meet.example.com/scholampia/salsabila-kdmi-sesi1', 'tersedia'),
(9, 3, 37, 'Q&A', '2027-01-27 16:00:00', '17:00:00', 20, 3, 'https://meet.example.com/scholampia/salsabila-nudc-sesi2', 'dibatalkan'),
(10, 4, 16, 'Panduan pendaftaran', '2026-12-24 19:30:00', '21:00:00', 15, 11, 'https://meet.example.com/scholampia/rizky-iisma-sesi1', 'selesai'),
(11, 4, 11, 'Overview program', '2027-01-16 19:30:00', '20:30:00', 15, 4, 'https://meet.example.com/scholampia/rizky-bi-sesi1', 'tersedia'),
(12, 4, 16, 'Sesi bimbingan', '2027-01-30 19:30:00', '21:00:00', 12, 4, 'https://meet.example.com/scholampia/rizky-iisma-sesi2', 'tersedia'),
(13, 5, 29, 'Overview program', '2026-12-12 15:30:00', '16:30:00', 20, 15, 'https://meet.example.com/scholampia/dewi-osn-sesi1', 'selesai'),
(14, 5, 29, 'Sesi bimbingan', '2027-01-15 15:30:00', '17:00:00', 20, 20, 'https://meet.example.com/scholampia/dewi-osn-sesi2', 'penuh'),
(15, 5, 29, 'Penutup', '2027-02-02 15:30:00', '16:30:00', 20, 9, 'https://meet.example.com/scholampia/dewi-osn-sesi3', 'tersedia'),
(16, 6, 25, 'Panduan pendaftaran', '2026-12-17 18:30:00', '20:00:00', 15, 9, 'https://meet.example.com/scholampia/bima-pkm-sesi1', 'selesai'),
(17, 6, 25, 'Sesi bimbingan', '2027-01-17 18:30:00', '20:00:00', 15, 3, 'https://meet.example.com/scholampia/bima-pkm-sesi2', 'tersedia'),
(18, 6, 25, 'Q&A', '2027-02-01 18:30:00', '19:30:00', 15, 4, 'https://meet.example.com/scholampia/bima-pkm-sesi3', 'tersedia'),
(19, 7, 2, 'Overview program', '2026-12-09 19:00:00', '20:00:00', 15, 11, 'https://meet.example.com/scholampia/kevin-unggulan-sesi1', 'selesai'),
(20, 7, 2, 'Panduan pendaftaran', '2027-01-18 19:00:00', '20:30:00', 15, 7, 'https://meet.example.com/scholampia/kevin-unggulan-sesi2', 'tersedia'),
(21, 7, 2, 'Sesi bimbingan', '2027-02-04 19:00:00', '20:30:00', 15, 8, 'https://meet.example.com/scholampia/kevin-unggulan-sesi3', 'tersedia'),
(22, 8, 21, 'Overview program', '2027-01-19 10:00:00', '11:00:00', 10, 2, 'https://meet.example.com/scholampia/laras-cahaya-sesi1', 'tersedia'),
(23, 8, 21, 'Q&A', '2027-02-06 10:00:00', '11:00:00', 10, 3, 'https://meet.example.com/scholampia/laras-cahaya-sesi2', 'tersedia'),
(24, 9, 19, 'Tahapan dan timeline seleksi', '2027-01-05 17:00:00', '18:00:00', 15, 11, 'https://meet.example.com/scholampia/ayu-mext-sesi1', 'selesai'),
(25, 9, 19, 'Sesi bimbingan', '2027-01-21 17:00:00', '18:30:00', 15, 7, 'https://meet.example.com/scholampia/ayu-mext-sesi2', 'tersedia'),
(26, 10, 26, 'Tahapan dan timeline seleksi', '2027-01-01 13:00:00', '14:00:00', 20, 12, 'https://meet.example.com/scholampia/tari-arkavidia-sesi1', 'selesai'),
(27, 10, 41, 'Sesi bimbingan', '2027-01-11 15:00:00', '16:30:00', 15, 8, 'https://meet.example.com/scholampia/tari-compfest-sesi1', 'tersedia'),
(28, 10, 26, 'Q&A', '2027-01-23 13:00:00', '14:00:00', 20, 4, 'https://meet.example.com/scholampia/tari-arkavidia-sesi2', 'tersedia'),
(29, 11, 5, 'Panduan pendaftaran', '2027-01-07 19:00:00', '20:00:00', 20, 16, 'https://meet.example.com/scholampia/daffa-utg1tel-sesi1', 'selesai'),
(30, 11, 5, 'Sesi bimbingan', '2027-01-22 19:00:00', '20:30:00', 20, 4, 'https://meet.example.com/scholampia/daffa-utg1tel-sesi2', 'tersedia'),
(31, 12, 6, 'Overview program', '2026-12-16 14:00:00', '15:00:00', 15, 9, 'https://meet.example.com/scholampia/salma-danaabadi-sesi1', 'selesai'),
(32, 12, 6, 'Panduan pendaftaran', '2026-12-20 14:00:00', '15:00:00', 15, 10, 'https://meet.example.com/scholampia/salma-danaabadi-sesi2', 'selesai'),
(33, 13, 3, 'Overview program', '2026-12-30 15:00:00', '16:00:00', 15, 11, 'https://meet.example.com/scholampia/fikri-hafizah-sesi1', 'selesai'),
(34, 13, 3, 'Q&A', '2027-01-24 15:00:00', '16:00:00', 15, 8, 'https://meet.example.com/scholampia/fikri-hafizah-sesi2', 'tersedia'),
(35, 14, 4, 'Panduan pendaftaran', '2026-12-26 15:30:00', '16:30:00', 15, 12, 'https://meet.example.com/scholampia/naufal-santriuii-sesi1', 'selesai'),
(36, 14, 4, 'Sesi bimbingan', '2027-01-26 15:30:00', '17:00:00', 15, 4, 'https://meet.example.com/scholampia/naufal-santriuii-sesi2', 'tersedia'),
(37, 15, 27, 'Sesi bimbingan', '2027-01-08 19:30:00', '21:00:00', 15, 9, 'https://meet.example.com/scholampia/alya-pilmapres-sesi1', 'selesai'),
(38, 15, 27, 'Penutup', '2027-01-28 19:30:00', '20:30:00', 15, 7, 'https://meet.example.com/scholampia/alya-pilmapres-sesi2', 'tersedia'),
(39, 16, 28, 'Overview program', '2026-12-16 10:00:00', '11:00:00', 15, 11, 'https://meet.example.com/scholampia/raka-epicuii-sesi1', 'selesai'),
(40, 16, 28, 'Panduan pendaftaran', '2026-12-23 10:00:00', '11:30:00', 15, 11, 'https://meet.example.com/scholampia/raka-epicuii-sesi2', 'selesai');

-- --------------------------------------------------------

--
-- Struktur dari tabel `materi_kelas`
--

CREATE TABLE `materi_kelas` (
  `id` int NOT NULL,
  `id_program` int NOT NULL,
  `urutan` tinyint NOT NULL,
  `judul` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `isi` text COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `materi_kelas`
--

INSERT INTO `materi_kelas` (`id`, `id_program`, `urutan`, `judul`, `isi`) VALUES
(1, 1, 1, 'Overview program', 'Beasiswa LPDP Dalam Negeri membiayai studi S2/S3 di PTN/PTS mitra Indonesia dengan dana UKT, buku, penelitian, dan biaya hidup bulanan penuh.'),
(2, 1, 2, 'Tahapan dan timeline seleksi', 'Alur seleksinya: seleksi administrasi (Feb-Mar 2027), Tes Bakat Skolastik (Apr 2027), wawancara substansi (Mei-Jun 2027), lalu pengumuman Jul 2027. Pendaftaran 15 Jan-17 Feb 2027.'),
(3, 1, 3, 'Panduan pendaftaran', 'Daftar lewat portal beasiswalpdp.kemenkeu.go.id: buat akun, pilih jalur Dalam Negeri, unggah KTP, ijazah legalisir, TOEFL/IELTS, esai komitmen kembali, rencana studi, dan surat rekomendasi.'),
(4, 1, 4, 'Sesi bimbingan', 'Mentor membahas penyusunan esai kontribusi & komitmen kembali, rencana studi, serta latihan wawancara substansi dari pengalaman alumni penerima.'),
(5, 1, 5, 'Q&A', 'Pertanyaan yang dijawab: syarat IPK/usia, skor bahasa Inggris, cara memilih program studi, dan persiapan Tes Bakat Skolastik.'),
(6, 1, 6, 'Penutup', 'Mulai siapkan sertifikat bahasa Inggris dan draf esai sebelum pendaftaran dibuka 15 Jan 2027; cek selalu pengumuman di domain resmi dan jangan bayar pungutan apa pun.'),
(7, 2, 1, 'Overview program', 'Beasiswa Unggulan Masyarakat Berprestasi dari Puslapdik Kemendikdasmen untuk mahasiswa baru/aktif berprestasi, menanggung UKT/SPP, biaya hidup bulanan, dan buku.'),
(8, 2, 2, 'Tahapan dan timeline seleksi', 'Edisi 2026/2027: pendaftaran Agustus (20-24 Agustus 2026), seleksi administrasi dan pengumuman September, wawancara dan pengumuman final Oktober.'),
(9, 2, 3, 'Panduan pendaftaran', 'Daftar di beasiswaunggulan.kemendikdasmen.go.id dengan registrasi NIK, lengkapi formulir, unggah KTM/LoA, KHS, UKBI, sertifikat prestasi, esai karya tulis, dan surat rekomendasi.'),
(10, 2, 4, 'Sesi bimbingan', 'Mentor membimbing penyusunan esai karya tulis, merapikan portofolio prestasi nasional/internasional, serta persiapan UKBI dan wawancara daring.'),
(11, 2, 5, 'Q&A', 'Pertanyaan yang dijawab: prestasi yang dihitung 3 tahun terakhir, kelayakan akreditasi PT minimal B, pengecualian guru/dosen, dan persiapan UKBI.'),
(12, 2, 6, 'Penutup', 'Karena edisi ini sudah selesai, siapkan berkas lebih awal untuk edisi berikutnya dan pantau pengumuman di laman resmi Puslapdik.'),
(13, 3, 1, 'Overview program', 'Beasiswa Hafizah dan Hafiz UII untuk calon mahasiswa penghafal Al-Qur\'an kategori 15 juz (bebas UKA & UKK) dan 30 juz (ditambah bantuan hidup Rp450.000 per bulan).'),
(14, 3, 2, 'Tahapan dan timeline seleksi', 'Seleksi berlangsung dalam dua periode: periode 1 pendaftaran 16-30 Jan 2026 dengan ujian hafalan 23-24 Feb dan wawancara 6 Maret; periode 2 pendaftaran 23 Mar-5 Apr 2026.'),
(15, 3, 3, 'Panduan pendaftaran', 'Daftar lewat sistem PMB UII jalur Beasiswa Hafizah dan Hafiz, lalu unggah rapor semester 1-5, syahadah hafalan minimal 15 juz, asesmen diri, dan surat pengabdian bagi lulusan 2026.'),
(16, 3, 4, 'Sesi bimbingan', 'Mentor membahas persiapan verifikasi hafalan, pengaturan waktu belajar, dan kelengkapan administrasi beasiswa tahfiz.'),
(17, 3, 5, 'Q&A', 'Pertanyaan yang dijawab: beda kategori 15 juz dan 30 juz, biaya pendaftaran Rp200.000/Rp400.000 (Kedokteran), dan alur ujian hafalan serta wawancara.'),
(18, 3, 6, 'Penutup', 'Rapikan hafalan dan berkas sebelum jadwal ujian, dan selalu cek pengumuman di pmb.uii.ac.id/beasiswa untuk periode berikutnya.'),
(19, 4, 1, 'Overview program', 'Beasiswa Santri UII untuk calon mahasiswa berlatar belakang pesantren: bebas UKA dan UKK, tinggal gratis di Pondok Pesantren UII, plus pembinaan keagamaan.'),
(20, 4, 2, 'Tahapan dan timeline seleksi', 'Dua periode: periode 1 pendaftaran 9-31 Maret 2026, tes tulis 16 April, wawancara 20 April; periode 2 pendaftaran Mei dengan tes tulis 18 Juni dan wawancara 20 Juni 2026.'),
(21, 4, 3, 'Panduan pendaftaran', 'Daftar lewat PMB UII jalur Beasiswa Santri, unggah TOEFL/TOAFL min. 450, rapor 1-5, asesmen diri, dua esai min. 1.500 kata, sertifikat prestasi, dan surat pengabdian (lulusan 2026).'),
(22, 4, 4, 'Sesi bimbingan', 'Mentor membahas penyusunan dua esai bertema cendekiawan Muslim & prestasi inspiratif, persiapan tes potensi akademik, Bahasa Arab, Bahasa Inggris, serta adaptasi di pondok.'),
(23, 4, 5, 'Q&A', 'Pertanyaan yang dijawab: syarat lulusan 2026 vs 2027, batas tiga pilihan prodi (kecuali Kedokteran), skor TOEFL/TOAFL, dan teknis tes tulis.'),
(24, 4, 6, 'Penutup', 'Mulai tulis esai sejak awal karena minimal 1.500 kata, dan pastikan jadwal technical meeting tidak terlewat.'),
(25, 5, 1, 'Overview program', 'UTG 1 Telkom University adalah jalur ujian tulis online gelombang 1 untuk tahun akademik 2027/2028 dengan peluang beasiswa hingga 100% (Unggulan) atau potongan (Pintar).'),
(26, 5, 2, 'Tahapan dan timeline seleksi', 'Pendaftaran 5 Des 2026-29 Jan 2027, tes online 31 Jan 2027; tanggal pengumuman hasil belum dicantumkan dan penetapan beasiswa mengikuti info kampus.'),
(27, 5, 3, 'Panduan pendaftaran', 'Buat akun di smb.telkomuniversity.ac.id, beli PIN Rp400.000, pilih maksimal 5 program studi, lengkapi data, cetak kartu peserta, lalu ikuti tes online.'),
(28, 5, 4, 'Sesi bimbingan', 'Mentor membahas strategi tes skolastik online, cara memilih program studi, dan kelengkapan administrasi pendaftaran.'),
(29, 5, 5, 'Q&A', 'Pertanyaan yang dijawab: batas usia 25 tahun pada Agustus 2027, jumlah pilihan prodi, beda Beasiswa Unggulan dan Pintar, serta kapan hasil diumumkan.'),
(30, 5, 6, 'Penutup', 'Latihan soal akademik sebelum 31 Jan 2027 dan pantau pengumuman hasil yang jadwalnya belum dicantumkan; beli PIN hanya lewat kanal resmi.'),
(31, 6, 1, 'Overview program', 'Beasiswa Dana Abadi UNAND adalah bantuan pendidikan internal untuk mahasiswa aktif Universitas Andalas Semester Genap 2026/2027 lewat lima jalur: KIP-K tidak eligible, bina lingkungan dosen/tendik, anak nagari, prestasi, dan aktivis.'),
(32, 6, 2, 'Tahapan dan timeline seleksi', 'Pendaftaran mahasiswa 8-23 Des 2026, fakultas memverifikasi lalu mengirim usulan ke Direktorat Kemahasiswaan paling lambat 28 Des 2026; tanggal pengumuman belum dicantumkan.'),
(33, 6, 3, 'Panduan pendaftaran', 'Pilih jalur yang sesuai, siapkan dokumen per jalur (misal KHS IPK di atas 3,5 untuk prestasi, SK Ketua Ormawa untuk aktivis), lalu serahkan ke Dekanat fakultas masing-masing.'),
(34, 6, 4, 'Sesi bimbingan', 'Mentor membahas penyusunan berkas beasiswa, kelengkapan dokumen akademik, dan cara memastikan kriteria tiap jalur terpenuhi.'),
(35, 6, 5, 'Q&A', 'Pertanyaan yang dijawab: bedanya tiap jalur, kuota jalur aktivis satu orang per fakultas, dan alur pengajuan lewat fakultas.'),
(36, 6, 6, 'Penutup', 'Karena penutupan 23 Des 2026 sudah dekat, segera lengkapi berkas dan datangi Dekanat fakultas.'),
(37, 9, 1, 'Overview program', 'Djarum Beasiswa Plus adalah beasiswa prestasi Djarum Foundation untuk mahasiswa S1/D4 semester 4 di kampus mitra, berisi dana pendidikan plus pembinaan soft skills. Mentor dari alumni penerima akan berbagi pengalaman nyata selama menjalani program.'),
(38, 9, 2, 'Tahapan dan timeline seleksi', 'Tahapannya pendaftaran online, seleksi administrasi, tes tertulis online, tes tertulis luring dan wawancara, lalu pengumuman akhir. Pada edisi 2026/2027 pendaftaran berlangsung 8 April - 10 Juni 2026 dan pengumuman 1 Oktober 2026.'),
(39, 9, 3, 'Panduan pendaftaran', 'Siapkan pas foto berjaket almamater, scan KTM dan KTP, transkrip legalisir sampai semester III, sertifikat organisasi/prestasi, dan surat tidak menerima beasiswa lain sesuai ukuran file yang ditentukan. Pastikan kampus kamu ada di daftar kampus mitra sebelum mengisi formulir.'),
(40, 9, 4, 'Sesi bimbingan', 'Mentor alumni membahas cara menyusun rekam jejak organisasi yang meyakinkan, persiapan tes tertulis, dan latihan wawancara. Pembahasan juga menyentuh nilai-nilai pembinaan seperti leadership dan nation building.'),
(41, 9, 5, 'Q&A', 'Pertanyaan yang dijawab seputar syarat IPK dan semester, pengalaman organisasi yang dihitung, isi tes tertulis, serta kehidupan sebagai penerima setelah lolos. Peserta juga bisa menanyakan cara memastikan informasi berasal dari kanal resmi.'),
(42, 9, 6, 'Penutup', 'Rapikan dokumen jauh sebelum penutupan pendaftaran dan gunakan hanya situs serta kontak resmi (info@djarumbeasiswaplus.org). Langkah berikutnya: daftar saat periode dibuka lagi dan ikuti pengumuman di situs resmi.'),
(43, 11, 1, 'Overview program', 'Beasiswa Bank Indonesia memberi bantuan pendidikan sekaligus keanggotaan komunitas GenBI (Generasi Baru Indonesia). Mentor alumni penerima GenBI akan bercerita tentang manfaat dan tanggung jawab sebagai penerima.'),
(44, 11, 2, 'Tahapan dan timeline seleksi', 'Seleksi dimulai dari seleksi berkas di kampus mitra, lalu wawancara oleh kampus dan/atau kantor perwakilan BI, kemudian pengumuman penerima. Jadwal berbeda tiap kampus, pada 2026 banyak kampus membuka pendaftaran sekitar April.'),
(45, 11, 3, 'Panduan pendaftaran', 'Siapkan Form A1, KTP/KTM, KHS, CV, surat motivasi dan rekomendasi, surat pernyataan tanpa beasiswa lain, serta SKTM bila ada. Kirim sesuai pengumuman kemahasiswaan kampus, karena tiap kampus punya format pengumpulan sendiri.'),
(46, 11, 4, 'Sesi bimbingan', 'Mentor alumni GenBI membahas cara menulis surat motivasi yang jujur dan spesifik, menonjolkan kegiatan sosial, dan latihan wawancara. Dibahas juga gambaran kegiatan GenBI seperti capacity building dan literasi keuangan.'),
(47, 11, 5, 'Q&A', 'Pertanyaan yang dijawab mencakup syarat IPK dan batas usia, apakah boleh menerima beasiswa lain, peran aktif di GenBI, dan bagaimana mengecek kampus dan program studi yang termasuk mitra.'),
(48, 11, 6, 'Penutup', 'Pastikan informasi hanya dari kemahasiswaan kampus atau kanal resmi Bank Indonesia, dan jangan membayar pihak mana pun yang menjanjikan kelulusan. Langkah berikutnya: pantau pengumuman kampus untuk periode seleksi berikutnya.'),
(49, 16, 1, 'Overview program', 'IISMA membiayai pertukaran satu semester (sekitar 16 minggu) di universitas mitra luar negeri untuk mahasiswa S1 dan vokasi. Mentor, alumni awardee, menjelaskan gambaran program dan syarat inti edisi 2024 (IPK min. 3,0, semester 4/6, skor TOEFL/IELTS), serta perubahan skema pendanaan sejak 2025.'),
(50, 16, 2, 'Tahapan dan timeline seleksi', 'Alur yang dibahas: nominasi kepala prodi, pengajuan berkas ke kantor urusan internasional kampus, pendaftaran lewat portal IISMA, seleksi berkas, lalu wawancara. Peserta diminta mencatat tenggat kampus yang biasanya lebih awal dari tenggat portal.'),
(51, 16, 3, 'Panduan pendaftaran', 'Cara menyiapkan dokumen: surat pernyataan bermeterai dari pelamar dan kepala prodi, transkrip berbahasa Inggris, KTP, dan sertifikat bahasa Inggris yang skornya dikirim ke kode institusi IISMA. Dibahas juga cara memilih universitas dan mata kuliah tujuan.'),
(52, 16, 4, 'Sesi bimbingan', 'Alumni awardee mereview rencana studi dan motivasi peserta, lalu mengajak latihan wawancara dalam bahasa Inggris. Fokusnya menjelaskan alasan memilih kampus tujuan dan kontribusi sepulang dari luar negeri.'),
(53, 16, 5, 'Q&A', 'Pertanyaan yang akan dijawab: cara memilih kampus dan mata kuliah tujuan, skor bahasa Inggris yang aman, nominasi dari kaprodi, hal yang ditanggung dan tidak ditanggung, serta cara memastikan info terbaru lewat portal resmi.'),
(54, 16, 6, 'Penutup', 'Tips akhir: mulai tes bahasa Inggris lebih awal, cek portal iisma.kemdikbud.go.id dan akun resmi untuk info edisi terbaru, dan jangan bayar pihak mana pun yang menjanjikan kelulusan IISMA.'),
(55, 17, 1, 'Overview program', 'Chevening membiayai penuh master satu tahun di universitas UK untuk calon pemimpin dengan minimal 2.800 jam pengalaman kerja setelah S1. Mentor, alumni penerima Chevening, menjelaskan bahwa fresh graduate belum memenuhi syarat dan apa yang bisa disiapkan sekarang.'),
(56, 17, 2, 'Tahapan dan timeline seleksi', 'Siklus 2027/28: pendaftaran Agustus-Oktober 2026, penilaian reading committee sampai Januari 2027, shortlist Februari, wawancara Maret-April di British Embassy, hasil mulai Juni, dan batas unconditional offer 8 Juli 2027. Peserta diminta memetakan kapan siklus berikutnya membuka pendaftaran.'),
(57, 17, 3, 'Panduan pendaftaran', 'Langkahnya meliputi eligibility checker, access code, riwayat kerja yang dihitung otomatis jadi 2.800 jam, tiga pilihan program master UK, dua referee, dan empat esai berbahasa Inggris. Dibahas juga aturan bahwa esai tidak boleh dibuat dengan AI.'),
(58, 17, 4, 'Sesi bimbingan', 'Alumni penerima Chevening mengulas contoh pengalaman kepemimpinan dan membangun relasi untuk esai, membantu memilih tiga program master, dan melatih wawancara panel. Peserta membawa draf esai untuk dikomentari.'),
(59, 17, 5, 'Q&A', 'Pertanyaan yang akan dijawab: cara menghitung jam kerja, apakah magang dan kerja sukarela dihitung, apa yang terjadi bila bekerja kurang dari dua tahun, memilih kampus tujuan, dan komitmen kembali ke Indonesia selama minimal dua tahun.'),
(60, 17, 6, 'Penutup', 'Tips akhir: kumpulkan pengalaman kerja dan kepemimpinan dari sekarang, pantau chevening.org untuk pembukaan siklus berikutnya, dan waspadai pihak yang meminta bayaran untuk meloloskan seleksi Chevening.'),
(61, 19, 1, 'Overview program', 'MEXT Gakubu 2027 membiayai penuh S1 di Jepang, termasuk satu tahun sekolah persiapan, tunjangan sekitar 117.000 yen per bulan, dan tiket pulang-pergi. Mentor, alumni penerima MEXT S1, menjelaskan bidang IPS-A/B dan IPA-A/B/C serta kehidupan di sekolah persiapan.'),
(62, 19, 2, 'Tahapan dan timeline seleksi', 'Seleksi gugur di Kedubes Jepang Jakarta: dokumen, ujian tulis (Inggris, Matematika, IPA/IPS, Jepang), lalu wawancara, dilanjutkan seleksi MEXT dan pengumuman final Februari 2027. Peserta diajak membandingkan jadwal edisi 2027 untuk memperkirakan siklus berikutnya.'),
(63, 19, 3, 'Panduan pendaftaran', 'Langkahnya: registrasi online untuk nomor ujian, cetak email konfirmasi, isi Application Form, legalisasi transkrip dan ijazah, surat rekomendasi guru, lalu kirim satu amplop bertulisan \'Gakubu 2027_[nomor ujian]\'. Dibahas juga syarat nilai rapor minimal 85 dan batas usia 24 tahun.'),
(64, 19, 4, 'Sesi bimbingan', 'Alumni penerima mereview strategi belajar untuk ujian tulis memakai soal tahun-tahun sebelumnya, cara memilih bidang dan pilihan kampus, serta simulasi wawancara. Peserta juga berlatih menjelaskan alasan studi di Jepang.'),
(65, 19, 5, 'Q&A', 'Pertanyaan yang akan dijawab: kebutuhan JLPT bagi IPS, perbedaan IPA dan IPS, apakah EJU atau UTBK memberi nilai tambah, biaya hidup dengan tunjangan 117.000 yen, dan peluang masuk kedokteran.'),
(66, 19, 6, 'Penutup', 'Tips akhir: pantau situs id.emb-japan.go.id untuk pembukaan edisi berikutnya (edisi 2027 dibuka April), kumpulkan nilai rapor dan legalisasi sejak awal, dan jangan bayar pihak yang menjanjikan kelulusan MEXT karena pendaftaran gratis.'),
(67, 21, 1, 'Overview program', 'Mengenal tujuan Beasiswa Cahaya Nusantara dan profil penerima yang dicari yayasan.'),
(68, 21, 2, 'Tahapan dan timeline seleksi', 'Memahami urutan seleksi berkas, wawancara daring, dan pengumuman beserta tenggatnya.'),
(69, 21, 3, 'Panduan pendaftaran', 'Cara mengisi formulir dan menyiapkan esai motivasi sesuai ketentuan yayasan.'),
(70, 21, 4, 'Sesi bimbingan', 'Latihan wawancara dan koreksi esai bersama perwakilan yayasan.'),
(71, 21, 5, 'Q&A', 'Tanya jawab seputar kriteria penilaian dan proses penentuan penerima.'),
(72, 21, 6, 'Penutup', 'Rangkuman langkah akhir dan tips menjaga keamanan data saat mendaftar.'),
(73, 24, 1, 'Overview program', 'Gemastik 2027 adalah kompetisi TIK nasional tahunan dari Belmawa Kemdiktisaintek dengan 11 divisi (mis. Pemrograman, Keamanan Siber, UX) untuk tim maksimal 3 mahasiswa.'),
(74, 24, 2, 'Tahapan dan timeline seleksi', 'Pendaftaran Jun-Jul 2027, penyisihan daring Agustus, pengumuman finalis September, dan babak final nasional luring Oktober 2027.'),
(75, 24, 3, 'Panduan pendaftaran', 'Operator kampus mendaftarkan akun tim, lalu anggota melengkapi data dan mengunggah proposal/laporan karya di portal Gemastik; siapkan KTM aktif dan surat pengesahan kemahasiswaan.'),
(76, 24, 4, 'Sesi bimbingan', 'Mentor membahas pemilihan divisi, pengembangan perangkat lunak dan desain UX, serta kepemimpinan tim dan presentasi karya.'),
(77, 24, 5, 'Q&A', 'Pertanyaan yang dijawab: syarat satu kampus per tim, wajib 1 dosen pembimbing, cara memilih divisi, dan alur penyisihan ke final.'),
(78, 24, 6, 'Penutup', 'Bentuk tim dan cari dosen pembimbing sebelum pendaftaran dibuka Juni 2027, lalu pantau portal resmi karena semuanya gratis.'),
(79, 25, 1, 'Overview program', 'PKM adalah program Belmawa Kemdiktisaintek yang mendanai karya mahasiswa (riset, karsa cipta, kewirausahaan, pengabdian, gagasan) dan puncaknya PIMNAS ke-40 dengan Piala Adhikarta Kertawidya.'),
(80, 25, 2, 'Tahapan dan timeline seleksi', 'Unggah proposal Feb-Mar 2027, pengumuman pendanaan Mei, pelaksanaan dan PKP2 Jun-Sep, lalu PIMNAS ke-40 sekitar Okt/Nov 2027.'),
(81, 25, 3, 'Panduan pendaftaran', 'Lewati seleksi internal kampus, operator mengunggah akun pengusul di Simbelmawa, lalu tim 3-5 orang dengan 1 dosen pendamping mengunggah proposal sesuai pedoman terbaru.'),
(82, 25, 4, 'Sesi bimbingan', 'Mentor membimbing penyusunan proposal PKM di Simbelmawa, riset terapan, dan latihan presentasi pitch untuk PIMNAS.'),
(83, 25, 5, 'Q&A', 'Pertanyaan yang dijawab: beda skema PKM-RE sampai PKM-AI, komposisi tim dan dosen pendamping, dan cara kerja pendanaan serta PKP2.'),
(84, 25, 6, 'Penutup', 'Tentukan skema dan ide sejak sekarang agar proposal siap sebelum unggah Februari 2027; semua tahap gratis.'),
(85, 26, 1, 'Overview program', 'Arkavidia 2027 dari HMIF ITB adalah kompetisi IT nasional dengan cabang Competitive Programming, Datavidia, Hackavidia, dan Arkalogica untuk tim 2-3 orang.'),
(86, 26, 2, 'Tahapan dan timeline seleksi', 'Pendaftaran Des 2026-Jan 2027 (tutup 31 Jan 2027), penyisihan daring Februari, lalu babak final dan seminar di ITB Bandung Maret 2027.'),
(87, 26, 3, 'Panduan pendaftaran', 'Registrasi akun di arkavidia.id, daftarkan tim dan unggah kartu pelajar/KTM, bayar sesuai invoice resmi (Rp60.000-Rp120.000 per tim), lalu ikuti penyisihan daring.'),
(88, 26, 4, 'Sesi bimbingan', 'Mentor membahas strategi hackathon, pembuatan prototipe aplikasi, dan pengalaman kompetisi IT kampus seperti COMPFEST dan Arkavidia.'),
(89, 26, 5, 'Q&A', 'Pertanyaan yang dijawab: cabang mana yang cocok untuk SMA/SMK atau mahasiswa, besaran biaya per tim, dan format penyisihan daring.'),
(90, 26, 6, 'Penutup', 'Pendaftaran sedang berjalan, jadi segera bentuk tim dan bayar hanya lewat dashboard resmi arkavidia.id.'),
(91, 27, 1, 'Overview program', 'PILMAPRES UII 2027 adalah seleksi mahasiswa berprestasi tingkat UII (individu) dengan syarat IPK minimal 3,50 dan hadiah juara 1 Rp3.000.000, juara 2 Rp2.500.000, juara 3 Rp1.750.000, finalis Rp500.000.'),
(92, 27, 2, 'Tahapan dan timeline seleksi', 'Seleksi fakultas 4 Nov-18 Des 2026, delegasi dikirim paling lambat 22 Des, PILMAPRES Challenges 1-28 Jan 2027, wawancara 4 Feb, presentasi 8 Feb, dan pengumuman 15 Feb 2027.'),
(93, 27, 3, 'Panduan pendaftaran', 'Ikuti seleksi di fakultas, tunggu fakultas mengirim delegasi, lalu kerjakan PILMAPRES Challenges dan kirim dokumen universitas paling lambat 29 Jan 2027.'),
(94, 27, 4, 'Sesi bimbingan', 'Mentor membahas penyusunan gagasan kreatif, portofolio prestasi, teknik presentasi, dan simulasi wawancara.'),
(95, 27, 5, 'Q&A', 'Pertanyaan yang dijawab: syarat semester dan IPK, bedanya seleksi fakultas dan universitas, isi PILMAPRES Challenges, dan format evaluasi dokumen.'),
(96, 27, 6, 'Penutup', 'Pastikan fakultas sudah mengirim delegasimu sebelum 22 Des 2026, lalu fokus rapikan portofolio dan latihan presentasi.'),
(97, 28, 1, 'Overview program', 'EPIC UII 2027 adalah kompetisi gagasan PPK Ormawa untuk organisasi mahasiswa UII yang menyusun ide pemberdayaan masyarakat dengan 15 tema (Smart Farming, Rumah Sampah Digital, Kampung Iklim, dan lainnya).'),
(98, 28, 2, 'Tahapan dan timeline seleksi', 'Pengajuan lewat SIMPRESTASI UII 25 Nov-26 Des 2026; tahapan seleksi dan pengumuman lanjutan belum dirinci dan menunggu informasi pengelola.'),
(99, 28, 3, 'Panduan pendaftaran', 'Ormawa membuka portal SIMPRESTASI UII, mempelajari panduan PPK Ormawa, menyiapkan proposal/gagasan beserta dokumen pendukung, dan mengajukannya selama masa pendaftaran.'),
(100, 28, 4, 'Sesi bimbingan', 'Mentor membahas perancangan program pemberdayaan masyarakat, pemetaan masalah, penyusunan proposal, dan indikator keberhasilan program.'),
(101, 28, 5, 'Q&A', 'Pertanyaan yang dijawab: pemilihan tema, susunan tim dan dosen pendamping, dokumen yang diminta, serta mengapa hadiah belum dicantumkan.'),
(102, 28, 6, 'Penutup', 'Pendaftaran tutup 26 Des 2026, jadi finalkan proposal secepatnya dan pantau pengumuman resmi di portal.'),
(103, 29, 1, 'Overview program', 'OSN adalah olimpiade sains tingkat nasional Kemendikdasmen; jenjang SMA punya 9 bidang (Matematika, Fisika, Kimia, Informatika, Biologi, Astronomi, Ekonomi, Kebumian, Geografi). Mentor adalah peraih medali perak OSN SMA, jadi materi fokus ke jalur SMA.'),
(104, 29, 2, 'Tahapan dan timeline seleksi', 'Jalurnya OSN-S di sekolah, OSN-K kab/kota, OSN-P provinsi, semifinal nasional, lalu final nasional; sekolah hanya boleh mengirim maksimal 5 siswa per bidang. Kita bahas pola jadwal edisi 2026 (pendaftaran Februari, OSN-K Juni, OSN-P Juli, final September) supaya persiapan bisa dimulai jauh hari.'),
(105, 29, 3, 'Panduan pendaftaran', 'Pendaftaran dilakukan operator sekolah lewat portal BPTI dengan SSO PDData, lengkap dengan surat keterangan kepala sekolah dan pakta integritas. Kita bahas cara memastikan siswa lolos seleksi OSN-S di sekolah dan memilih satu bidang yang paling cocok.'),
(106, 29, 4, 'Sesi bimbingan', 'Mentor berbagi pengalaman jalur medali perak OSN SMA: cara memilih bidang, menyusun jadwal belajar materi olimpiade, dan strategi menghadapi soal seleksi bertingkat. Sesi juga membahas latihan soal tahun-tahun sebelumnya.'),
(107, 29, 5, 'Q&A', 'Pertanyaan yang akan dijawab: cara memilih bidang, sumber belajar dan bank soal, kebiasaan belajar peraih medali, cara membagi waktu dengan pelajaran sekolah, serta alur setelah dapat medali.'),
(108, 29, 6, 'Penutup', 'Mulai dari bidang yang paling kamu kuasai, konfirmasi jadwal seleksi sekolah ke guru pembina, dan pantau pengumuman resmi Puspresnas/BPTI. Jaga kejujuran, karena peserta yang terbukti curang bisa didiskualifikasi.'),
(109, 37, 1, 'Overview program', 'NUDC adalah kompetisi debat bahasa Inggris format British Parliamentary yang dikelola Belmawa; satu tim berisi 2 debater dan 1 N1 adjudicator.'),
(110, 37, 2, 'Tahapan dan timeline seleksi', 'Mulai dari seleksi kampus, lalu seleksi wilayah daring, dan terakhir babak nasional luring (penyisihan lalu babak eliminasi). Edisi 2025: wilayah 20-21 September dan nasional 20-26 Oktober di Unsoed.'),
(111, 37, 3, 'Panduan pendaftaran', 'Pendaftaran lewat operator kampus di portal Simbelmawa dengan surat rekomendasi pimpinan PT dan KTM; kuota first come first serve, jadi siapkan berkas lebih awal.'),
(112, 37, 4, 'Sesi bimbingan', 'Mentor (finalis NUDC 2023) membahas analisis mosi, menyusun kasus, peran tiap posisi BP, rebuttal dan POI, plus simulasi debat singkat dengan masukan langsung.'),
(113, 37, 5, 'Q&A', 'Pertanyaan yang akan dijawab: cara berlatih mosi, strategi posisi BP, persiapan mental di babak penyisihan, dan hal yang dinilai juri.'),
(114, 37, 6, 'Penutup', 'Latihan mosi rutin bersama tim, pantau pengumuman jadwal berikutnya di Simbelmawa, dan daftar hanya lewat operator kampus resmi.'),
(115, 38, 1, 'Overview program', 'KDMI adalah kompetisi debat bahasa Indonesia format British Parliamentary dari Belmawa; satu tim berisi 2 debater dan 1 N1 adjudicator.'),
(116, 38, 2, 'Tahapan dan timeline seleksi', 'Seleksi kampus, lalu seleksi wilayah daring, dan babak nasional luring. Edisi 2025: wilayah 27-28 September, nasional 20-26 Oktober di Unsoed.'),
(117, 38, 3, 'Panduan pendaftaran', 'Daftar lewat operator kampus di portal Simbelmawa dengan surat rekomendasi pimpinan PT dan KTM; kuota first come first serve, jadi jangan menunda.'),
(118, 38, 4, 'Sesi bimbingan', 'Mentor (juara 1 KDMI 2024) membahas strategi menyusun kasus dan peran tiap posisi BP, cara menjawab mosi isu kebijakan dalam bahasa Indonesia, serta latihan rebuttal dan POI.'),
(119, 38, 5, 'Q&A', 'Pertanyaan yang akan dijawab: cara memilih argumen kuat, mengatur pembagian peran dua debater, menghadapi mosi sulit, dan hal yang dinilai juri di babak nasional.'),
(120, 38, 6, 'Penutup', 'Latihan mosi rutin, biasakan simulasi dengan waktu pidato sebenarnya, dan pantau pengumuman edisi berikutnya di Simbelmawa lewat operator kampus.'),
(121, 41, 1, 'Overview program', 'COMPFEST 18 Competition adalah rangkaian lomba IT dari Fasilkom UI dengan cabang seperti AI Innovation Challenge, Data Analytics Dash, CTF, Competitive Programming, dan Indie Game Ignite. Sesi ini membantu memilih cabang yang cocok dengan kemampuan dan pengalaman tim.'),
(122, 41, 2, 'Tahapan dan timeline seleksi', 'Alurnya pendaftaran dua batch, babak penyisihan daring, pengumuman finalis 11 September, lalu final 26-27 September 2026. Peserta diajak menyusun jadwal persiapan mundur dari tanggal penyisihan cabang pilihan.'),
(123, 41, 3, 'Panduan pendaftaran', 'Dibahas cara membaca guidebook, membentuk tim, dan mengisi formulir pendaftaran di compfest.id, termasuk mengecek biaya dan syarat peserta yang tertulis di guidebook cabang.'),
(124, 41, 4, 'Sesi bimbingan', 'Mentor yang pernah meraih Best Team di COMPFEST Software Engineering Academy 2024 berbagi cara membagi peran tim, mengelola waktu pengerjaan, dan menyiapkan presentasi untuk babak final.'),
(125, 41, 5, 'Q&A', 'Pertanyaan yang dijawab mencakup pemilihan cabang, strategi penyisihan, kerja sama tim lintas kampus, serta apa yang dinilai juri di babak final.'),
(126, 41, 6, 'Penutup', 'Tips akhir: daftar sebelum batch ditutup, baca guidebook sampai tuntas, dan manfaatkan sesi pengenalan serta mentoring dari panitia. Langkah berikutnya adalah menyusun tim dan memantau pengumuman edisi COMPFEST berikutnya.');

-- --------------------------------------------------------

--
-- Struktur dari tabel `mentor`
--

CREATE TABLE `mentor` (
  `id_mentor` int NOT NULL,
  `nama` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis` enum('lembaga_resmi','alumni_pemenang') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'alumni_pemenang',
  `kampus` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bio` text COLLATE utf8mb4_unicode_ci,
  `keahlian` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status_verifikasi` enum('menunggu','terverifikasi','ditolak') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'terverifikasi'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `mentor`
--

INSERT INTO `mentor` (`id_mentor`, `nama`, `jenis`, `kampus`, `bio`, `keahlian`, `foto`, `status_verifikasi`) VALUES
(1, 'Nadia Rahmawati', 'alumni_pemenang', 'Universitas Indonesia (UI) â€” Kebijakan Publik (S2)', 'Alumni penerima Beasiswa LPDP Dalam Negeri jenjang Magister di Universitas Indonesia yang aktif membimbing pelamar beasiswa S2/S3 tanah air.', 'Esai kontribusi LPDP Dalam Negeri, rencana studi, & persiapan wawancara substansi', 'assets/img/mentor/mentor-nadia.png', 'terverifikasi'),
(2, 'Fajar Pratama', 'alumni_pemenang', 'Institut Teknologi Sepuluh Nopember (ITS) â€” Teknik Informatika (S1)', 'Lulusan Teknik Informatika ITS yang meraih predikat Beswan Djarum sekaligus menjuarai kompetisi teknologi nasional Gemastik Kemdiktisaintek.', 'Pengembangan perangkat lunak, desain UX, kepemimpinan organisasi Beswan Djarum', 'assets/img/mentor/mentor-fajar.png', 'terverifikasi'),
(3, 'Salsabila Putri', 'alumni_pemenang', 'Universitas Gadjah Mada (UGM) â€” Ilmu Hubungan Internasional (S1)', 'Alumni UGM yang aktif di dunia debat mahasiswa dan kini melatih tim debat kampus. Membantu peserta NUDC dan KDMI menyusun strategi dari penyisihan sampai grand final.', 'Debat bahasa Inggris dan Indonesia, penyusunan argumen (case building), dan manajemen tim debat', 'assets/img/mentor/mentor-salsabila.png', 'terverifikasi'),
(4, 'Rizky Hidayat', 'alumni_pemenang', 'Universitas Airlangga (UNAIR) â€” Manajemen (S1)', 'Alumni UNAIR yang pernah menjalani satu semester pertukaran lewat IISMA dan aktif di komunitas GenBI kampus. Fokus membantu mahasiswa S1 menyusun esai dan berkas.', 'Esai motivasi IISMA, pemilihan kampus tujuan, dan persiapan wawancara beasiswa Bank Indonesia', 'assets/img/mentor/mentor-rizky.png', 'terverifikasi'),
(5, 'Dewi Anggraini', 'alumni_pemenang', 'Institut Teknologi Bandung (ITB) â€” Matematika (S1)', 'Mantan peserta OSN jenjang SMA yang sekarang kuliah di ITB. Membimbing pelajar SMA dari seleksi sekolah sampai tingkat nasional.', 'Persiapan Olimpiade Sains Nasional jenjang SMA (Matematika), strategi belajar bertahap, dan manajemen waktu pelajar', 'assets/img/mentor/mentor-dewi.png', 'terverifikasi'),
(6, 'Bima Saputra', 'alumni_pemenang', 'Universitas Brawijaya (UB) â€” Teknologi Pangan (S1)', 'Peraih medali emas PIMNAS yang mendampingi tim mahasiswa merancang gagasan PKM dari tahap penyusunan proposal hingga presentasi final.', 'Penyusunan proposal PKM Simbelmawa, riset terapan, dan presentasi pitch PIMNAS', 'assets/img/mentor/mentor-bima.png', 'terverifikasi'),
(7, 'Kevin Wijaya', 'alumni_pemenang', 'Universitas Gadjah Mada (UGM) â€” Teknik Elektro (S1)', 'Alumni penerima Beasiswa Unggulan Masyarakat Berprestasi Kemendikdasmen yang memandu persiapan berkas UKBI dan wawancara.', 'Seleksi Beasiswa Unggulan Kemendikdasmen, penyusunan esai karya tulis & portofolio prestasi', 'assets/img/mentor/mentor-kevin.png', 'terverifikasi'),
(8, 'Laras Kusuma', 'lembaga_resmi', 'Yayasan Cahaya Nusantara (lembaga FIKTIF) â€” Koordinator Program', 'Koordinator program di Yayasan Cahaya Nusantara, lembaga fiktif yang dibuat khusus untuk simulasi Scholampia. Menjelaskan alur seleksi dari sisi penyelenggara.', 'Pengelolaan program beasiswa yayasan, seleksi berkas, dan pendampingan penerima', 'assets/img/mentor/mentor-laras.png', 'terverifikasi'),
(9, 'Ayu Lestari', 'alumni_pemenang', 'Universitas Diponegoro (UNDIP) â€” Sastra Jepang (S1)', 'Alumni penerima MEXT jalur S1 yang berbagi cara menyiapkan nilai, bahasa Jepang, dan berkas ke Kedutaan. Fokus pada pelajar SMA dan lulusan baru.', 'Persiapan beasiswa MEXT jalur S1, belajar bahasa Jepang dari nol, dan tes akademik', 'assets/img/mentor/mentor-ayu.png', 'terverifikasi'),
(10, 'Tari Maharani', 'alumni_pemenang', 'Universitas Diponegoro (UNDIP) â€” Teknik Komputer (S1)', 'Finalis dan pemenang kompetisi teknologi informasi tingkat nasional seperti COMPFEST UI dan Arkavidia ITB.', 'Hackathon, pembuatan prototipe aplikasi, dan kompetisi IT kampus COMPFEST & Arkavidia', 'assets/img/mentor/mentor-tari.png', 'terverifikasi'),
(11, 'Daffa Arya Pratama', 'alumni_pemenang', 'Telkom University â€” Informatika (data dummy)', 'Daffa merupakan mentor fiktif yang membantu peserta memahami pola ujian masuk perguruan tinggi, mempersiapkan kemampuan akademik, serta memaksimalkan peluang memperoleh beasiswa.', 'Persiapan tes skolastik, pemilihan program studi, dan administrasi pendaftaran.', 'assets/img/mentor/mentor-daffa.png', 'terverifikasi'),
(12, 'Salma Nur Aulia', 'alumni_pemenang', 'Universitas Andalas â€” Administrasi Publik (data dummy)', 'Salma merupakan mentor fiktif yang mendampingi mahasiswa dalam menyiapkan berkas beasiswa internal kampus dan membantu memahami kriteria penerimaan dari setiap jalur.', 'Penyusunan berkas beasiswa, persiapan dokumen akademik, dan administrasi kemahasiswaan.', 'assets/img/mentor/mentor-salma.png', 'terverifikasi'),
(13, 'Ahmad Fikri Ramadhan', 'lembaga_resmi', 'Universitas Islam Indonesia â€” Program Studi Pendidikan Agama Islam (data dummy)', 'Mentor fiktif untuk kebutuhan simulasi Scholampia yang membantu peserta memahami persiapan administrasi dan tahapan seleksi beasiswa tahfiz.', 'Persiapan verifikasi hafalan, pengelolaan waktu belajar, dan persiapan administrasi beasiswa tahfiz.', 'assets/img/mentor/mentor-ahmad.png', 'terverifikasi'),
(14, 'Naufal Hidayat', 'alumni_pemenang', 'Universitas Islam Indonesia â€” Program Studi Ekonomi Islam (data dummy)', 'Mentor fiktif untuk simulasi Scholampia yang membantu calon peserta menyiapkan berkas dan memahami proses pendaftaran beasiswa.', 'Persiapan dokumen pendaftaran, penyusunan esai motivasi, dan adaptasi kehidupan akademik bagi lulusan pesantren.', 'assets/img/mentor/mentor-naufal.png', 'terverifikasi'),
(15, 'Alya Safitri', 'alumni_pemenang', 'Universitas Islam Indonesia â€” Informatika (data dummy)', 'Mentor fiktif untuk kebutuhan simulasi Scholampia yang membantu mahasiswa menyusun portofolio dan mempersiapkan tahapan seleksi PILMAPRES.', 'Penyusunan gagasan kreatif, portofolio prestasi, presentasi, dan persiapan wawancara.', 'assets/img/mentor/mentor-alya.png', 'terverifikasi'),
(16, 'Raka Adinata', 'lembaga_resmi', 'Universitas Islam Indonesia â€” Teknik Lingkungan (data dummy)', 'Mentor fiktif untuk simulasi Scholampia yang membantu Ormawa merancang gagasan program berbasis kebutuhan masyarakat dan menyusun proposal kegiatan.', 'Perancangan program pemberdayaan masyarakat, penyusunan proposal, pemetaan masalah, dan indikator keberhasilan program.', 'assets/img/mentor/mentor-raka.png', 'terverifikasi');

-- --------------------------------------------------------

--
-- Struktur dari tabel `mentor_program`
--

CREATE TABLE `mentor_program` (
  `id_mentor` int NOT NULL,
  `id_program` int NOT NULL,
  `peran` enum('penerima','pemenang','lembaga') COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `mentor_program`
--

INSERT INTO `mentor_program` (`id_mentor`, `id_program`, `peran`) VALUES
(1, 1, 'penerima'),
(1, 17, 'penerima'),
(2, 9, 'penerima'),
(2, 24, 'pemenang'),
(3, 37, 'pemenang'),
(3, 38, 'pemenang'),
(4, 11, 'penerima'),
(4, 16, 'penerima'),
(5, 29, 'pemenang'),
(6, 25, 'pemenang'),
(7, 2, 'penerima'),
(8, 21, 'lembaga'),
(9, 19, 'penerima'),
(10, 26, 'pemenang'),
(10, 41, 'pemenang'),
(11, 5, 'penerima'),
(12, 6, 'penerima'),
(13, 3, 'lembaga'),
(14, 4, 'penerima'),
(15, 27, 'pemenang'),
(16, 28, 'lembaga');

-- --------------------------------------------------------

--
-- Struktur dari tabel `mentor_riwayat`
--

CREATE TABLE `mentor_riwayat` (
  `id` int NOT NULL,
  `id_mentor` int NOT NULL,
  `tahun` year DEFAULT NULL,
  `nama` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hasil` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tingkat` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `mentor_riwayat`
--

INSERT INTO `mentor_riwayat` (`id`, `id_mentor`, `tahun`, `nama`, `hasil`, `tingkat`) VALUES
(1, 1, '2023', 'Beasiswa LPDP Dalam Negeri S2', 'Penerima', 'Nasional'),
(2, 1, '2024', 'Chevening Scholarship (S2 di Inggris)', 'Penerima', 'Internasional'),
(3, 2, '2022', 'Djarum Beasiswa Plus', 'Penerima', 'Nasional'),
(4, 2, '2023', 'Gemastik Divisi UX', 'Juara 2', 'Nasional'),
(5, 3, '2023', 'NUDC (National University Debating Championship)', 'Finalis', 'Nasional'),
(6, 3, '2024', 'KDMI (Kompetisi Debat Mahasiswa Indonesia)', 'Juara 1', 'Nasional'),
(7, 4, '2022', 'Beasiswa Bank Indonesia (komunitas GenBI)', 'Penerima', 'Nasional'),
(8, 4, '2023', 'IISMA (Indonesian International Student Mobility Awards)', 'Awardee', 'Internasional'),
(9, 5, '2019', 'OSN SMA (Matematika)', 'Medali Perak', 'Nasional'),
(10, 6, '2024', 'PKM-PIMNAS', 'Medali Emas Presentasi', 'Nasional'),
(11, 7, '2022', 'Beasiswa Unggulan Kemendikdasmen', 'Penerima', 'Nasional'),
(12, 8, NULL, 'DATA DUMMY â€” simulasi koordinator program beasiswa yayasan fiktif', NULL, NULL),
(13, 9, '2021', 'MEXT (Beasiswa Pemerintah Jepang) jalur S1', 'Penerima', 'Internasional'),
(14, 10, '2024', 'COMPFEST Software Engineering Academy', 'Best Team', 'Nasional'),
(15, 10, '2025', 'Arkavidia Hackathon', 'Juara 2', 'Nasional'),
(16, 11, NULL, 'DATA DUMMY â€” simulasi penerima Beasiswa UTG Telkom University 2025.', NULL, NULL),
(17, 12, NULL, 'DATA DUMMY â€” simulasi penerima Beasiswa Dana Abadi UNAND 2025.', NULL, NULL),
(18, 13, NULL, 'DATA DUMMY â€” pengalaman pendampingan calon penerima beasiswa berbasis tahfiz.', NULL, NULL),
(19, 14, NULL, 'DATA DUMMY â€” simulasi pengalaman sebagai penerima Beasiswa Santri UII.', NULL, NULL),
(20, 15, NULL, 'DATA DUMMY â€” simulasi finalis PILMAPRES tingkat universitas.', NULL, NULL),
(21, 16, NULL, 'DATA DUMMY â€” simulasi pengalaman mendampingi proposal program pemberdayaan masyarakat tingkat universitas.', NULL, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `paket_langganan`
--

CREATE TABLE `paket_langganan` (
  `id_langganan` int NOT NULL,
  `id_user` int DEFAULT NULL,
  `id_paket` int NOT NULL,
  `nama_paket` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `harga` int NOT NULL DEFAULT '0',
  `metode_pembayaran` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `dibuat_pada` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `paket_langganan`
--

INSERT INTO `paket_langganan` (`id_langganan`, `id_user`, `id_paket`, `nama_paket`, `harga`, `metode_pembayaran`, `status`, `dibuat_pada`) VALUES
(1, NULL, 2, 'Paket Uji', 50000, 'qris', 'pending', '2026-12-22 06:18:47');

-- --------------------------------------------------------

--
-- Struktur dari tabel `penyelenggara`
--

CREATE TABLE `penyelenggara` (
  `id_penyelenggara` int NOT NULL,
  `nama` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis_penyelenggara` enum('lembaga_resmi','alumni_pemenang') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'lembaga_resmi',
  `deskripsi` text COLLATE utf8mb4_unicode_ci,
  `website` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_resmi` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telepon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `instagram` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alamat` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `logo` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status_verifikasi` enum('menunggu','terverifikasi','ditolak') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'menunggu'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `penyelenggara`
--

INSERT INTO `penyelenggara` (`id_penyelenggara`, `nama`, `jenis_penyelenggara`, `deskripsi`, `website`, `email_resmi`, `telepon`, `instagram`, `alamat`, `logo`, `status_verifikasi`) VALUES
(1, 'LPDP', 'lembaga_resmi', 'Lembaga Pengelola Dana Pendidikan di bawah Kementerian Keuangan RI yang mengelola beasiswa pendidikan tinggi.', 'lpdp.kemenkeu.go.id', 'bantuan.lpdp@kemenkeu.go.id', NULL, '@lpdp_ri', NULL, 'assets/img/logo/logo-lpdp.png', 'terverifikasi'),
(2, 'Puslapdik Kemendikdasmen', 'lembaga_resmi', 'Pusat Layanan Pembiayaan Pendidikan Kemendikdasmen RI, penyelenggara Beasiswa Unggulan.', 'beasiswaunggulan.kemendikdasmen.go.id', NULL, NULL, '@puslapdik_dikbud', NULL, 'assets/img/logo/logo-puslapdik-kemendikdasmen.png', 'terverifikasi'),
(3, 'Kemdiktisaintek (Belmawa)', 'lembaga_resmi', 'Direktorat Pembelajaran dan Kemahasiswaan (Belmawa) Kemdiktisaintek, penyelenggara Gemastik dan PKM.', 'simbelmawa.kemdiktisaintek.go.id', NULL, NULL, '@kemdiktisaintek', NULL, 'assets/img/logo/logo-kemdiktisaintek.png', 'terverifikasi'),
(4, 'Universitas Islam Indonesia (UII)', 'lembaga_resmi', 'Perguruan tinggi di Yogyakarta yang menyelenggarakan Beasiswa Hafizah dan Hafiz, Beasiswa Santri, PILMAPRES, dan EPIC.', 'https://pmb.uii.ac.id/', NULL, NULL, '@uiiyogyakarta', NULL, 'assets/img/logo/logo-universitas-islam-indonesia.png', 'terverifikasi'),
(5, 'Telkom University', 'lembaga_resmi', 'Perguruan tinggi penyelenggara jalur Ujian Tulis Gelombang 1 (UTG 1) dengan peluang beasiswa.', 'https://smb.telkomuniversity.ac.id/', NULL, 'WhatsApp: 0811 2233 9123; Customer Service: 0811 2025 200 / 0811 2025 300', NULL, NULL, 'assets/img/logo/logo-telkom-university.png', 'terverifikasi'),
(6, 'Universitas Andalas', 'lembaga_resmi', 'Perguruan tinggi di Padang, Sumatera Barat, penyelenggara Beasiswa Dana Abadi UNAND.', 'https://www.unand.ac.id/', 'kemahasiswaan@unand.ac.id', NULL, NULL, 'Kampus Limau Manis, Padang, Sumatera Barat, Indonesia.', 'assets/img/logo/logo-universitas-andalas.png', 'terverifikasi'),
(7, 'HMIF ITB', 'lembaga_resmi', 'Himpunan Mahasiswa Informatika Institut Teknologi Bandung, penyelenggara Arkavidia.', 'arkavidia.id', 'info@arkavidia.id', NULL, '@arkavidia', NULL, 'assets/img/logo/logo-hmif-itb.png', 'terverifikasi'),
(8, 'Kemdiktisaintek (PPAPT)', 'lembaga_resmi', 'Pusat Pembiayaan dan Asesmen Pendidikan Tinggi (PPAPT) di bawah Kementerian Pendidikan Tinggi, Sains, dan Teknologi yang mengelola pembiayaan pendidikan tinggi seperti KIP Kuliah. Nama ini dipakai karena KIP Kuliah dikelola PPAPT, bukan Belmawa.', 'https://kip-kuliah.kemdiktisaintek.go.id/', 'pengaduan@kemdiktisaintek.go.id', 'WhatsApp +62 851-8606-9126; Pusat Panggilan 126', '@ppapt_kemdiktisaintek', 'Gedung D, Jl. Jenderal Sudirman, Senayan, Jakarta Pusat 10270', 'assets/img/logo/logo-kemdiktisaintek.png', 'terverifikasi'),
(9, 'Djarum Foundation', 'lembaga_resmi', 'Yayasan yang menjalankan program Djarum Beasiswa Plus sejak 1984, memadukan bantuan pendidikan dengan pembinaan kepemimpinan bagi mahasiswa berprestasi.', 'https://www.djarumfoundation.org/', 'info@djarumbeasiswaplus.org', NULL, '@djarumbeasiswaplus', NULL, 'assets/img/logo/logo-djarum-foundation.png', 'terverifikasi'),
(10, 'Bank Indonesia', 'lembaga_resmi', 'Bank sentral Republik Indonesia. Lewat program beasiswanya, Bank Indonesia mendukung mahasiswa berprestasi yang tergabung dalam komunitas Generasi Baru Indonesia (GenBI).', 'https://www.bi.go.id/', 'bicara@bi.go.id', '131 (1500131 dari luar negeri); WhatsApp 081 131 131 131', NULL, 'Jl. M.H. Thamrin No. 2, Jakarta Pusat 10350', 'assets/img/logo/logo-bank-indonesia.png', 'terverifikasi'),
(11, 'Yayasan Karya Salemba Empat', 'lembaga_resmi', 'Yayasan nirlaba yang menjalankan program beasiswa reguler dan beasiswa berprestasi untuk mahasiswa, disertai pembinaan kepemimpinan dan jaringan alumni.', 'https://kse.or.id/', 'contact@kse.or.id', '021 7182191 / 021 7182192; WhatsApp Business 0815-9-951003', '@beasiswa_kse', 'Jl. Bank Raya II No. 14B, Pela Mampang, Mampang Prapatan, Jakarta Selatan 12720', 'assets/img/logo/logo-yayasan-karya-salemba-empat.png', 'terverifikasi'),
(12, 'BAZNAS', 'lembaga_resmi', 'Badan Amil Zakat Nasional (BAZNAS RI) adalah lembaga pengelola zakat nasional. Lewat Beasiswa Cendekia BAZNAS, lembaga ini membantu biaya kuliah mahasiswa di kampus mitra.', 'https://www.baznas.go.id', NULL, '+62813-8099-0456', '@beasiswabaznasri', 'Jl. Matraman Raya No.134, Kebon Manggis, Matraman, Jakarta Timur 13150', 'assets/img/logo/logo-baznas.png', 'terverifikasi'),
(13, 'Kemenag RI', 'lembaga_resmi', 'Kementerian Agama RI menjalankan Beasiswa Indonesia Bangkit bersama LPDP untuk memperkuat kualitas SDM pendidikan keagamaan lewat studi lanjut S1 sampai S3.', NULL, NULL, NULL, NULL, NULL, 'assets/img/logo/logo-kemenag-ri.png', 'terverifikasi'),
(14, 'Chevening (FCDO Inggris)', 'lembaga_resmi', 'Chevening adalah program beasiswa global pemerintah Inggris yang didanai FCDO dan mitra. Di Indonesia, informasinya dikelola lewat halaman Chevening Indonesia dan British Embassy Jakarta.', 'https://www.chevening.org', NULL, NULL, NULL, NULL, 'assets/img/logo/logo-chevening.png', 'terverifikasi'),
(15, 'Australia Awards (DFAT)', 'lembaga_resmi', 'Australia Awards adalah beasiswa pemerintah Australia lewat DFAT. Di Indonesia, program dijalankan bersama Kedutaan Besar Australia dan situs Australia Awards Indonesia.', 'https://www.australiaawardsindonesia.org', NULL, '+62 21 2550 5555 (Kedutaan Besar Australia, Jakarta)', NULL, 'Jalan Patra Kuningan Raya Kav. 1-4, Jakarta Selatan 12950', 'assets/img/logo/logo-australia-awards.png', 'terverifikasi'),
(16, 'Kedutaan Besar Jepang (MEXT)', 'lembaga_resmi', 'Kedutaan Besar Jepang di Indonesia menjalankan seleksi tahap awal beasiswa pemerintah Jepang (MEXT) untuk pelamar Indonesia, dan merekomendasikan kandidat ke MEXT.', 'https://www.id.emb-japan.go.jp', 'beasiswa@dj.mofa.go.jp', '(021) 3192-4308', NULL, 'Jl. M.H. Thamrin No. 24, Jakarta 10350', 'assets/img/logo/logo-kedutaan-besar-jepang.png', 'terverifikasi'),
(17, 'NIIED (Global Korea Scholarship)', 'lembaga_resmi', 'National Institute for International Education (NIIED) di bawah Kementerian Pendidikan Korea Selatan mengelola Global Korea Scholarship. Pelamar Indonesia mendaftar lewat Kedutaan Besar Korea di Jakarta.', 'https://www.studyinkorea.go.kr', NULL, NULL, NULL, NULL, 'assets/img/logo/logo-niied.png', 'terverifikasi'),
(18, 'Puspresnas Kemendikdasmen', 'lembaga_resmi', 'Unit Kemendikdasmen yang membina prestasi peserta didik tingkat nasional melalui ajang talenta seperti OSN, FLS3N, O2SN, OPSI, dan LKS. Pendaftaran ajang 2026 dilayani lewat portal Balai Pengembangan Talenta Indonesia (BPTI).', 'https://pusatprestasinasional.kemdikbud.go.id', NULL, NULL, NULL, NULL, 'assets/img/logo/logo-puspresnas-kemendikdasmen.png', 'terverifikasi'),
(19, 'Politeknik Negeri Ujung Pandang', 'lembaga_resmi', 'Perguruan tinggi vokasi negeri di Makassar yang menjadi tuan rumah KMIPN VIII 2026.', 'https://poliupg.ac.id/', NULL, NULL, NULL, NULL, 'assets/img/logo/logo-politeknik-negeri-ujung-pandang.png', 'terverifikasi'),
(20, 'Fasilkom UI', 'lembaga_resmi', 'Fakultas Ilmu Komputer Universitas Indonesia. Mahasiswanya menyelenggarakan COMPFEST, salah satu rangkaian acara teknologi informasi terbesar di Indonesia.', 'https://compfest.id', NULL, NULL, NULL, NULL, 'assets/img/logo/logo-fasilkom-ui.png', 'terverifikasi'),
(21, 'Fakultas Ilmu Komputer Universitas Brawijaya (FILKOM UB)', 'lembaga_resmi', 'Fakultas Ilmu Komputer di Universitas Brawijaya, Malang. Disebut dalam pemberitaan kampus lain sebagai penyelenggara kompetisi Hology.', 'https://filkom.ub.ac.id', NULL, NULL, NULL, 'Universitas Brawijaya, Malang', 'assets/img/logo/logo-fakultas-ilmu-komputer-universitas-brawijaya.png', 'terverifikasi'),
(22, 'NASA', 'lembaga_resmi', 'Badan antariksa Amerika Serikat. Menjalankan Space Apps Challenge, hackathon global tahunan yang terbuka untuk semua orang.', 'https://www.spaceappschallenge.org', NULL, NULL, NULL, NULL, 'assets/img/logo/logo-nasa.png', 'terverifikasi'),
(23, 'Tanoto Foundation', 'lembaga_resmi', 'Yayasan filantropi yang bergerak di bidang pendidikan dan pengembangan kepemimpinan. Menjalankan program beasiswa TELADAN bersama 10 universitas mitra.', 'https://www.tanotofoundation.org', NULL, NULL, NULL, NULL, 'assets/img/logo/logo-tanoto-foundation.png', 'terverifikasi'),
(24, 'Pertamina Foundation', 'lembaga_resmi', 'Yayasan sosial di bawah Pertamina yang mengelola beasiswa dan program pemberdayaan, termasuk Beasiswa Pertamina Sobat Bumi.', 'https://pertaminafoundation.org', 'beasiswa@pertaminafoundation.org', '0811-1441-211 (hanya WhatsApp)', NULL, NULL, 'assets/img/logo/logo-pertamina-foundation.png', 'terverifikasi'),
(25, 'Yayasan Cahaya Nusantara', 'lembaga_resmi', 'Yayasan fiktif untuk simulasi Scholampia. Tidak ada kaitannya dengan lembaga nyata mana pun.', 'https://cahayanusantara.example.com', 'info@cahayanusantara.example.com', NULL, NULL, NULL, 'assets/img/logo/logo-yayasan-cahaya-nusantara.png', 'terverifikasi'),
(26, 'Komunitas Pelajar Emas Nusantara', 'lembaga_resmi', 'Penyelenggara fiktif bergaya penipuan untuk demo halaman admin (ditolak).', 'https://pelajaremas-nusantara.blogspot.example', NULL, '0812-0000-0000 (WA pribadi, contoh)', '@pelajar.emas.nusantara.official', NULL, 'assets/img/logo/logo-komunitas-pelajar-emas-nusantara.png', 'ditolak'),
(27, 'Sinar Harapan Global Foundation', 'lembaga_resmi', 'Penyelenggara fiktif yang masih menunggu verifikasi admin (demo).', 'https://sinarharapan-global.example.com', 'admin@sinarharapan-global.example.com', NULL, '@sinarharapan.global', NULL, 'assets/img/logo/logo-sinar-harapan-global-foundation.png', 'menunggu'),
(28, 'Garuda Muda Creative Club', 'lembaga_resmi', 'Penyelenggara lomba fiktif bergaya penipuan untuk demo halaman admin (ditolak).', 'https://bit.ly.example/garudamuda', NULL, '0813-0000-0000 (WA pribadi, contoh)', '@garudamuda.creative', NULL, 'assets/img/logo/logo-garuda-muda-creative-club.png', 'ditolak'),
(29, 'Nusantara Inovasi Pelajar', 'lembaga_resmi', 'Penyelenggara lomba fiktif yang menunggu verifikasi admin (demo).', 'https://nusantarainovasi.example.com', 'panitia@nusantarainovasi.example.com', NULL, '@nusantara.inovasi', NULL, 'assets/img/logo/logo-nusantara-inovasi-pelajar.png', 'menunggu');

-- --------------------------------------------------------

--
-- Struktur dari tabel `program`
--

CREATE TABLE `program` (
  `id_program` int NOT NULL,
  `kode` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kategori` enum('beasiswa','lomba') COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_penyelenggara` int NOT NULL,
  `judul` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_resmi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `edisi` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sub_jenis` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lokasi` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `format_program` enum('dalam_negeri','luar_negeri','online','campuran') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'dalam_negeri',
  `biaya` decimal(12,0) DEFAULT NULL,
  `biaya_teks` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `jenis_bantuan` enum('dana','materi','kombinasi') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bidang` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tanggal_buka` date DEFAULT NULL,
  `tanggal_tutup` date DEFAULT NULL,
  `poster` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `thumb` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ringkasan` text COLLATE utf8mb4_unicode_ci,
  `manfaat` text COLLATE utf8mb4_unicode_ci,
  `cabang` text COLLATE utf8mb4_unicode_ci,
  `syarat` text COLLATE utf8mb4_unicode_ci,
  `ketentuan_tim` text COLLATE utf8mb4_unicode_ci,
  `ketentuan_biaya` text COLLATE utf8mb4_unicode_ci,
  `link_daftar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kontak_website` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kontak_email` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kontak_instagram` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kontak_telepon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kontak_alamat` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sumber` text COLLATE utf8mb4_unicode_ci,
  `tanggal_cek` date DEFAULT NULL,
  `status_verifikasi` enum('menunggu','terverifikasi','ditolak') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'menunggu'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `program`
--

INSERT INTO `program` (`id_program`, `kode`, `kategori`, `id_penyelenggara`, `judul`, `nama_resmi`, `edisi`, `sub_jenis`, `lokasi`, `format_program`, `biaya`, `biaya_teks`, `jenis_bantuan`, `bidang`, `tanggal_buka`, `tanggal_tutup`, `poster`, `thumb`, `ringkasan`, `manfaat`, `cabang`, `syarat`, `ketentuan_tim`, `ketentuan_biaya`, `link_daftar`, `kontak_website`, `kontak_email`, `kontak_instagram`, `kontak_telepon`, `kontak_alamat`, `sumber`, `tanggal_cek`, `status_verifikasi`) VALUES
(1, 'lpdp', 'beasiswa', 1, 'LPDP Dalam Negeri', 'Beasiswa Pendidikan Indonesia LPDP (Jalur Dalam Negeri)', '2027', 'Dalam Negeri | Penuh (Fully Funded) | Gelar S2/S3', 'Dalam Negeri (PTN/PTS Mitra Indonesia)', 'dalam_negeri', 0, 'Gratis', 'dana', NULL, '2027-01-15', '2027-02-17', 'assets/img/poster/lpdp-2027.jpg', 'assets/img/thumb/thumb-lpdp.jpg', 'Program beasiswa penuh dari Kementerian Keuangan RI bagi WNI untuk menempuh studi Magister dan Doktor di perguruan tinggi terbaik Indonesia.', 'Dana SPP/UKT penuh, dana pendaftaran, tunjangan buku, dana penelitian tesis/disertasi, dana seminar/publikasi internasional, serta dana pendukung (transportasi, asuransi kesehatan BPJS, biaya hidup bulanan, dan dana kedatangan).', NULL, 'Warga Negara Indonesia (WNI), lulusan D4/S1 (untuk S2) atau S2 (untuk S3), memenuhi batas usia maksimal dan IPK minimal sesuai jalur, serta memiliki sertifikat kemampuan bahasa Inggris resmi.', NULL, 'Gratis 100% dari pemerintah RI, tidak ada pungutan biaya pendaftaran maupun administrasi apa pun.', 'https://beasiswalpdp.kemenkeu.go.id', 'lpdp.kemenkeu.go.id', 'bantuan.lpdp@kemenkeu.go.id', '@lpdp_ri', NULL, NULL, 'https://lpdp.kemenkeu.go.id', '2026-12-12', 'terverifikasi'),
(2, 'unggulan', 'beasiswa', 2, 'Beasiswa Unggulan', 'Beasiswa Unggulan Kemendikdasmen (Masyarakat Berprestasi)', '2026/2027', 'Dalam Negeri | Penuh (Fully Funded) | Gelar D4/S1/S2/S3', 'Dalam Negeri (PTN/PTS Terakreditasi Minimal B)', 'dalam_negeri', 0, 'Gratis', 'dana', NULL, '2026-08-20', '2026-08-24', 'assets/img/poster/unggulan-2027.jpg', 'assets/img/thumb/thumb-unggulan.jpg', 'Beasiswa resmi Kementerian Pendidikan Dasar dan Menengah RI bagi putra-putri Indonesia berprestasi akademik maupun non-akademik yang berkuliah di dalam negeri.', 'Biaya pendidikan (UKT/SPP) penuh sesuai ketentuan maksimal 8 semester (S1/D4), tunjangan biaya hidup bulanan, dan tunjangan buku yang disalurkan resmi melalui rekening kampus dan penerima.', NULL, 'WNI, tidak berstatus guru/dosen/tenaga kependidikan, diterima atau aktif kuliah di PT dalam negeri terakreditasi minimal B/Baik, memiliki sertifikat prestasi nasional/internasional 3 tahun terakhir, serta sertifikat UKBI.', NULL, 'Gratis sepenuhnya dari Puslapdik Kemendikdasmen RI, bebas dari segala bentuk pungutan.', 'https://beasiswaunggulan.kemendikdasmen.go.id', 'beasiswaunggulan.kemendikdasmen.go.id', NULL, '@puslapdik_dikbud', NULL, NULL, 'https://beasiswaunggulan.kemendikdasmen.go.id', '2026-12-12', 'terverifikasi'),
(3, 'hafizah', 'beasiswa', 4, 'Beasiswa Hafizah dan Hafiz UII', 'Beasiswa Hafizah dan Hafiz UII', '2026', 'Dalam Negeri | Beasiswa internal perguruan tinggi | Dukungan pendidikan bagi calon/mahasiswa UII', 'Universitas Islam Indonesia, Yogyakarta', 'dalam_negeri', 200000, 'Rp200.000 untuk program studi non-Kedokteran; Rp400.000 untuk program studi Kedokteran', 'dana', NULL, '2026-01-16', '2026-01-30', 'assets/img/thumb/thumb-hafizah.jpg', 'assets/img/thumb/thumb-hafizah.jpg', 'Program beasiswa UII bagi calon mahasiswa yang memiliki kemampuan hafalan Al-Qur\'an. Informasi resmi UII memuat kategori hafalan 15 juz dan 30 juz.', 'Beasiswa 15 juz: pembebasan biaya Uang Kuliah Awal (UKA) dan Uang Kuliah Kuartal (UKK). Beasiswa 30 juz: pembebasan biaya UKA dan UKK serta bantuan biaya hidup sebesar Rp450.000 per bulan.', NULL, 'Memiliki hafalan Al-Qur\'an sesuai kategori yang dipilih (15 juz atau 30 juz) serta memenuhi persyaratan penerimaan mahasiswa baru UII. Rincian persyaratan dan proses pembuktian hafalan mengikuti pengumuman resmi UII.', NULL, 'Biaya pendaftaran sebesar Rp200.000 untuk program studi non-Kedokteran dan Rp400.000 untuk Kedokteran.', 'https://pmb.uii.ac.id/beasiswa/', 'https://pmb.uii.ac.id/beasiswa/', NULL, '@uiiyogyakarta', NULL, NULL, 'https://pmb.uii.ac.id/beasiswa/', '2026-12-20', 'terverifikasi'),
(4, 'santriuii', 'beasiswa', 4, 'Beasiswa Santri UII', 'Beasiswa Santri UII', '2026', 'Dalam Negeri | Beasiswa internal perguruan tinggi | Dukungan pendidikan bagi calon/mahasiswa UII berlatar belakang pesantren', 'Universitas Islam Indonesia, Yogyakarta', 'dalam_negeri', 200000, 'Rp200.000', 'dana', NULL, '2026-03-09', '2026-03-31', 'assets/img/thumb/thumb-santriuii.jpg', 'assets/img/thumb/thumb-santriuii.jpg', 'Program beasiswa UII yang ditujukan bagi calon mahasiswa berlatar belakang santri/pesantren. Informasi program dan ketentuan penerimaan perlu mengikuti pengumuman resmi UII pada tahun pendaftaran.', 'Pembebasan biaya Uang Kuliah Awal (UKA); pembebasan biaya Uang Kuliah Kuartal (UKK); fasilitas akomodasi tempat tinggal gratis di Pondok Pesantren UII; kesempatan mengikuti pendidikan dan pembinaan di Pondok Pesantren UII selama menjalani perkuliahan.', NULL, 'Calon mahasiswa dengan latar belakang pendidikan pesantren/santri yang memenuhi persyaratan penerimaan mahasiswa baru UII. Jalur ini dapat diikuti oleh lulusan 2026 yang melakukan pengabdian di pondok pesantren dan lulusan 2027. Peserta dapat memilih hingga tiga program studi, kecuali Program Studi Kedokteran.', NULL, 'Biaya pendaftaran sebesar Rp200.000.', 'https://pmb.uii.ac.id/beasiswa/', 'https://pmb.uii.ac.id/beasiswa/ ; https://pmb.uii.ac.id/jadwal/', NULL, '@uiiyogyakarta', NULL, NULL, 'https://pmb.uii.ac.id/beasiswa/ ; https://pmb.uii.ac.id/jadwal/', '2026-12-20', 'terverifikasi'),
(5, 'utg1tel', 'beasiswa', 5, 'Beasiswa UTG 1 Tel-U 2027', 'Ujian Tulis Gelombang 1 (UTG 1) Telkom University', '2027/2028', 'Dalam Negeri - Beasiswa Perguruan Tinggi - Potongan/Pembebasan Biaya Pendidikan', 'Indonesia, tes dilaksanakan online', 'dalam_negeri', 400000, 'Rp400.000 untuk pembelian PIN (maksimal 5 program studi)', 'dana', NULL, '2026-12-05', '2027-01-29', 'assets/img/poster/utg1tel-2027.jpg', 'assets/img/thumb/thumb-utg1tel.jpg', 'Beasiswa UTG 1 merupakan kesempatan mendapatkan bantuan pendidikan melalui jalur ujian tulis online penerimaan mahasiswa baru Telkom University. Peserta dengan hasil seleksi terbaik berkesempatan mendapatkan beasiswa hingga 100%.', 'Beasiswa hingga 100%: Beasiswa Unggulan (pembebasan 100% biaya pendidikan sampai lulus) dan Beasiswa Pintar (potongan sebagian biaya pendidikan). Penetapan kategori mengikuti keputusan kampus.', NULL, 'Siswa SMA/SMK/MA atau sederajat dari semua jurusan; usia maksimal 25 tahun pada Agustus 2027; mendaftar melalui website resmi Telkom University; mengikuti ujian online sesuai jadwal; memenuhi ketentuan administrasi dan seleksi kampus.', NULL, 'PIN pendaftaran Rp400.000; maksimal memilih lima program studi; informasi biaya lainnya mengikuti ketentuan penerimaan mahasiswa baru.', 'https://smb.telkomuniversity.ac.id/', 'https://smb.telkomuniversity.ac.id/', NULL, NULL, 'WhatsApp: 0811 2233 9123; Customer Service: 0811 2025 200 / 0811 2025 300', NULL, 'https://smb.telkomuniversity.ac.id/', '2026-12-20', 'terverifikasi'),
(6, 'danaabadi', 'beasiswa', 6, 'Beasiswa Dana Abadi UNAND', 'Beasiswa Dana Abadi Universitas Andalas Tahun 2027', '2027', 'Dalam Negeri - Beasiswa Internal Perguruan Tinggi', 'Universitas Andalas, Padang, Sumatera Barat', 'dalam_negeri', NULL, 'Belum dicantumkan di sumber resmi', 'dana', NULL, '2026-12-08', '2026-12-23', 'assets/img/thumb/thumb-danaabadi.jpg', 'assets/img/thumb/thumb-danaabadi.jpg', 'Beasiswa Dana Abadi merupakan bantuan pendidikan yang ditujukan bagi mahasiswa aktif Universitas Andalas melalui beberapa jalur penerimaan, seperti jalur prestasi, bina lingkungan, dan aktivis organisasi mahasiswa.', 'Belum dicantumkan di sumber resmi', NULL, 'Mahasiswa aktif Universitas Andalas; memenuhi kriteria salah satu jalur penerimaan; menyertakan dokumen sesuai kategori yang dipilih. Khusus jalur aktivis, kuotanya satu orang per fakultas untuk Ketua Ormawa fakultas.', NULL, 'Tidak terdapat nominal biaya pendaftaran dalam surat pengumuman resmi.', 'https://kemahasiswaan.unand.ac.id/index.php/layanan/informasi-beasiswa/122-universitas-andalas-resmi-buka-pendaftaran-beasiswa-dana-abadi-tahun-2027', 'https://www.unand.ac.id/ ; https://kemahasiswaan.unand.ac.id/', 'kemahasiswaan@unand.ac.id', NULL, NULL, 'Kampus Limau Manis, Padang, Sumatera Barat, Indonesia.', 'https://kemahasiswaan.unand.ac.id/index.php/layanan/informasi-beasiswa/122-universitas-andalas-resmi-buka-pendaftaran-beasiswa-dana-abadi-tahun-2027', '2026-12-20', 'terverifikasi'),
(7, 'kipk', 'beasiswa', 8, 'KIP Kuliah', 'Kartu Indonesia Pintar Kuliah (KIP Kuliah)', '2026', 'Dalam Negeri | Bantuan Biaya Pendidikan & Biaya Hidup | Diploma & Sarjana (S1)', 'Seluruh Indonesia (PTN dan PTS yang memenuhi syarat)', 'dalam_negeri', 0, 'Gratis', 'dana', NULL, '2026-02-03', '2026-11-01', 'assets/img/thumb/thumb-kipk.jpg', 'assets/img/thumb/thumb-kipk.jpg', 'Bantuan pemerintah untuk lulusan SMA/SMK/sederajat dari keluarga kurang mampu yang diterima di perguruan tinggi. Bantuan mencakup biaya pendidikan yang dibayarkan ke kampus dan biaya hidup bulanan.', 'Bebas biaya pendidikan yang dibayarkan langsung ke perguruan tinggi, ditambah biaya hidup Rp800.000 sampai Rp1.400.000 per bulan tergantung klaster wilayah (sumber: portal resmi). Pedoman 2025 menyebut batas biaya pendidikan per semester: prodi akreditasi Unggul/A maksimal Rp8.000.000 (Kedokteran Rp12.000.000), B maksimal Rp4.000.000, C maksimal Rp2.400.000.', NULL, 'Lulusan SMA/SMK/sederajat tahun berjalan atau maksimal dua tahun sebelumnya; diterima di PTN/PTS pada program studi terakreditasi A/Unggul atau B/Baik Sekali (C/Baik dengan pertimbangan tertentu). Berpotensi akademik baik dan berasal dari keluarga kurang mampu: pemegang KIP, terdata DTSEN desil maksimal 4, penghuni panti/rumah sosial, atau penghasilan gabungan orang tua di bawah UMP provinsi dengan SKTM. Mahasiswa aktif tidak dapat mendaftar.', NULL, 'Portal resmi menyatakan pendaftaran KIP Kuliah tidak dikenakan biaya, dan Kemdiktisaintek juga menyatakan tidak ada pungutan biaya kepada calon penerima. Jika ada pihak yang memungut biaya, laporkan ke helpdesk KIP Kuliah.', 'https://kip-kuliah.kemdiktisaintek.go.id/', 'https://kip-kuliah.kemdiktisaintek.go.id/', 'pengaduan@kemdiktisaintek.go.id', '@ppapt_kemdiktisaintek', 'WhatsApp +62 851-8606-9126; Pusat Panggilan 126', 'Pusat Pembiayaan dan Asesmen Pendidikan Tinggi, Gedung D, Jl. Jenderal Sudirman, Senayan, Jakarta Pusat 10270', 'https://kip-kuliah.kemdiktisaintek.go.id/ ; https://kip-kuliah.kemdiktisaintek.go.id/panduan ; https://kemdiktisaintek.go.id/news/article/hasil-snbp-2026-resmi-diumumkan-kemdiktisaintek-perkuat-jaminan-kip-kuliah ; https://kemahasiswaan.umpwr.ac.id/images/dokumen/31abe26c6bee12d98971eb845e7df8f4.pdf ; https://pkh.itera.ac.id/kip-kuliah-2026-ditutup-kapan-pendaftaran-2027-dibuka/', '2026-12-20', 'terverifikasi'),
(8, 'pip', 'beasiswa', 2, 'PIP', 'Program Indonesia Pintar (PIP) Pendidikan Dasar dan Menengah', '2026', 'Dalam Negeri | Bantuan Tunai Pendidikan | Pendidikan Dasar & Menengah (jalur sekolah/Dapodik)', 'Seluruh Indonesia', 'dalam_negeri', NULL, 'Belum dicantumkan di sumber resmi', 'kombinasi', NULL, '2026-02-01', '2026-10-31', 'assets/img/thumb/thumb-pip.jpg', 'assets/img/thumb/thumb-pip.jpg', 'Bantuan tunai pendidikan dari pemerintah untuk siswa SD, SMP, dan SMA/SMK dari keluarga miskin atau rentan miskin. Penerima ditetapkan lewat data sekolah (Dapodik), bukan lewat pendaftaran mandiri.', 'Bantuan tunai yang disalurkan ke rekening penerima. Nominal 2026 per tahun (Kepmendikdasmen No. 171/2026, menurut pusat informasi Kemendikdasmen): SD/Paket A Rp450.000; SMP/Paket B Rp750.000; SMA/SMK/Paket C Rp1.800.000. Siswa kelas awal dan kelas akhir pada suatu jenjang menerima satu semester, siswa kelas lainnya dua semester.', NULL, 'Warga negara Indonesia; siswa aktif yang tercatat di Dapodik; usia 5 sampai di bawah 22 tahun (kecuali penyandang disabilitas); berasal dari keluarga miskin atau rentan miskin berdasarkan data kesejahteraan sosial (DTSEN desil 1-4 menjadi prioritas). Pendaftaran mandiri tidak tersedia.', NULL, 'Sumber resmi yang terbaca tidak memuat pernyataan eksplisit \'pendaftaran PIP gratis\'. Yang tertulis di Permendikdasmen 11/2026 Pasal 22-23: sekolah, pemda, dan pemangku kepentingan wajib memastikan tidak ada pungutan biaya pendidikan kepada penerima, serta tidak boleh ada pemotongan atau pengambilan dana selain untuk biaya pribadi pendidikan tanpa persetujuan penerima. Pelanggaran dapat dikenai sanksi teguran tertulis, pengembalian dana, atau sanksi lain.', 'https://pip.kemendikdasmen.go.id/', 'https://pip.kemendikdasmen.go.id/', 'pengaduan@kemendikdasmen.go.id', '@sobatpip', '177', 'Gedung C Lantai 13, Jl. Jenderal Sudirman, Senayan, Jakarta Pusat 10270', 'https://peraturan.bpk.go.id/Download/413843/Permendikdasmen-no-11-Tahun-2026-Program%20Indonesia%20Pintar%20Pendidikan%20Dasar%20dan%20Menengah.pdf ; https://pusatinformasi.ult.kemendikdasmen.go.id/hc/id/articles/57675686263705-Mekanisme-Pendaftaran-Program-Indonesia-Pintar-PIP ; https://pusatinformasi.ult.kemendikdasmen.go.id/hc/id/articles/40655511593369-Mengenal-Program-Indonesia-Pintar-PIP-Dikdasmen ; https://pusatinformasi.ult.kemendikdasmen.go.id/hc/id/articles/40657605392409-Cara-Mengetahui-Penerimaan-Program-PIP ; https://puslapdik.kemendikdasmen.go.id/tanya-jawab-tentang-program-indonesia-pintar-1/', '2026-12-20', 'terverifikasi'),
(9, 'djarum', 'beasiswa', 9, 'Djarum Beasiswa Plus', 'Djarum Beasiswa Plus', '2026/2027', 'Dalam Negeri | Bantuan Pendidikan + Pengembangan Soft Skills | Gelar S1/D4', 'Seluruh Indonesia (kampus mitra Djarum Foundation); tes luring di kota yang ditentukan panitia', 'dalam_negeri', NULL, 'Belum dicantumkan di sumber resmi', 'dana', NULL, '2026-04-08', '2026-06-10', 'assets/img/poster/djarum-2027.jpg', 'assets/img/thumb/thumb-djarum.jpg', 'Beasiswa prestasi dari Djarum Foundation untuk mahasiswa S1/D4 semester 4 di perguruan tinggi mitra. Selain dana pendidikan, penerima mengikuti pelatihan soft skills dan bergabung dengan jaringan alumni.', 'Dana pendidikan dan pembinaan soft skills (character building, leadership, nation building, community empowerment) serta akses jaringan alumni. Nominal bantuan tidak dicantumkan di situs resmi; satu halaman kampus (UNY) menyebut Rp1.000.000 per bulan dan halaman kampus lain menyebut pendanaan satu tahun.', NULL, 'Mahasiswa aktif S1 atau D4 semester IV dari semua program studi di perguruan tinggi mitra Djarum Foundation; IPK minimal 3,00 sampai semester III dan dijaga hingga semester IV; aktif berorganisasi di dalam atau luar kampus; tidak sedang menerima beasiswa dari sumber lain.', NULL, 'Sumber resmi yang terbaca tidak menyebut biaya pendaftaran maupun pernyataan \'gratis\'. Cek langsung di situs resmi djarumbeasiswaplus.org dan jangan membayar kepada pihak mana pun yang mengatasnamakan program.', 'https://register.djarumbeasiswaplus.org/', 'https://djarumbeasiswaplus.org/', 'info@djarumbeasiswaplus.org', '@djarumbeasiswaplus', NULL, NULL, 'https://djarumbeasiswaplus.org/tentang_kami/persyaratan-untuk-menjadi-penerima-program-djarum-beasiswa-plus ; https://djarumbeasiswaplus.org/mobile/tentang_kami/tentang-djarum-beasiswa-plus ; https://itk.ac.id/en/berita/djarum-beasiswa-plus-20262027-dibuka-mahasiswa-itk-berkesempatan-bergabung-dalam-circle-berprestasi ; https://www.unas.ac.id/berita/djarum-beasiswa-plus-resmi-dibuka-mahasiswa-unas-berkesempatan-raih-dukungan-pendidikan-dan-pengembangan-diri/ ; https://dka.uny.ac.id/node/337', '2026-12-20', 'terverifikasi'),
(10, 'tanoto', 'beasiswa', 23, 'TELADAN Tanoto', 'Beasiswa TELADAN (Tanoto Scholars) Cohort 2027', 'Cohort 2027 (pendaftaran 2026)', 'Dalam Negeri | Penuh (Fully Funded) | Gelar S1', 'Indonesia (10 universitas mitra)', 'dalam_negeri', NULL, 'Belum dicantumkan di sumber resmi', 'kombinasi', NULL, '2026-07-01', '2026-09-07', 'assets/img/thumb/thumb-tanoto.jpg', 'assets/img/thumb/thumb-tanoto.jpg', 'Beasiswa penuh dan program pengembangan kepemimpinan dari Tanoto Foundation untuk mahasiswa S1 semester 1 di 10 universitas mitra. Pendaftaran cohort 2027 dibuka 1 Juli - 7 September 2026.', 'Pembebasan biaya kuliah penuh, uang saku bulanan, pelatihan kepemimpinan 3,5 tahun, dana untuk lomba/konferensi/sertifikasi, program belajar singkat di dalam dan luar negeri, magang di jaringan industri mitra, dana riset, serta keanggotaan Tanoto Scholars Association dan jaringan alumni.', NULL, 'WNI; mahasiswa S1 semester 1 di salah satu dari 10 universitas mitra; berkomitmen mengikuti program kepemimpinan semester 2-8; punya potensi kepemimpinan dan kepedulian sosial; nilai rapor kelas 12 minimal rata-rata 8 dari 10; aktif di organisasi atau kegiatan sosial; tidak menerima beasiswa/bantuan biaya lain (penerima KIP-K boleh mendaftar). Syarat rinci cohort 2027 mengikuti pemberitaan; rincian paling lengkap tertulis di situs resmi untuk cohort 2026.', NULL, 'Biaya pendaftaran tidak disebutkan di sumber yang dibuka. Pendaftaran dilakukan online melalui tautan resmi.', 'https://bit.ly/JadiTELADAN2027', 'https://www.tanotofoundation.org', NULL, NULL, NULL, NULL, 'https://tanotofoundation.org/id/teladan2022/ ; https://www.tanotofoundation.org/registration-for-the-teladan-scholarship-program-by-tanoto-foundation-is-now-open/ ; https://www.tanotofoundation.org/tag/scholarship/ ; https://disway.id/read/956293/disway.id', '2026-12-20', 'terverifikasi'),
(11, 'bi', 'beasiswa', 10, 'Beasiswa BI / GenBI', 'Beasiswa Bank Indonesia (Program Pendidikan Kebanksentralan) - Komunitas GenBI', '2026', 'Dalam Negeri | Bantuan Biaya Pendidikan + Komunitas GenBI | Gelar S1/Diploma', 'Seluruh Indonesia (kampus mitra dan kantor perwakilan Bank Indonesia)', 'dalam_negeri', NULL, 'Belum dicantumkan di sumber resmi', 'dana', NULL, '2026-04-13', '2026-04-28', 'assets/img/poster/bi-genbi-2027.jpg', 'assets/img/thumb/thumb-bi.jpg', 'Bantuan pendidikan dari Bank Indonesia untuk mahasiswa berprestasi di perguruan tinggi mitra, yang otomatis bergabung ke komunitas Generasi Baru Indonesia (GenBI). Seleksi dilakukan lewat kampus mitra dan kantor perwakilan BI setempat.', 'Bantuan Rp1.000.000 per bulan yang dibayarkan per semester, langsung ke mahasiswa atau lewat kampus mitra, untuk maksimal empat semester (sumber: halaman kerja sama perguruan tinggi bi.go.id). Penerima juga mendapat pembinaan dan kegiatan GenBI seperti capacity building (kepemimpinan, komunikasi publik, literasi keuangan digital).', NULL, 'Mahasiswa aktif perguruan tinggi mitra BI minimal semester 3; IPK minimal 3,00 (skala 4); usia maksimal 23 tahun (S1/D4) atau 22 tahun (D3); tidak sedang menerima beasiswa lain, tidak bekerja, dan tidak terikat ikatan dinas; tidak memiliki hubungan keluarga dengan pegawai Bank Indonesia; bersedia aktif di GenBI dan kegiatan literasi kebanksentralan; diutamakan dari keluarga kurang mampu. Kampus dan program studi harus termasuk yang ditunjuk; sebagian kampus menetapkan syarat tambahan.', NULL, 'Sumber resmi dan pengumuman kampus yang terbaca tidak menyebut biaya pendaftaran maupun pernyataan \'gratis\'. Daftar hanya lewat kemahasiswaan kampus atau kanal resmi Bank Indonesia.', 'https://www.bi.go.id/id/bi-institute/kerja-sama/default.aspx', 'https://www.bi.go.id/id/bi-institute/kerja-sama/default.aspx', 'bicara@bi.go.id', NULL, '131 (1500131 dari luar negeri); WhatsApp 081 131 131 131', 'Jl. M.H. Thamrin No. 2, Jakarta Pusat 10350', 'https://www.bi.go.id/id/bi-institute/kerja-sama/default.aspx ; https://www.bi.go.id/id/bi-institute/Perguruan-Tinggi.aspx ; https://www.bi.go.id/id/publikasi/ruang-media/cerita-bi/Pages/dari-beasiswa-menjadi-aksi-nyata.aspx ; https://www.bi.go.id/id/publikasi/ruang-media/news-release/Pages/sp_2727825.aspx ; https://cdn.undiksha.ac.id/wp-content/uploads/sites/7/2026/05/07100550/8-Seleksi-Beasiswa-Pendidikan-Kebanksentralan-Tahun-2026.pdf ; https://kemahasiswaan.umb.ac.id/?p=3423 ; https://unimal.ac.id/images/Beasiswa/Pengumuman_Beasiswa_BI_2026.pdf ; https://uinsatu.ac.id/pengumuman/pengumuman-pendaftaran-beasiswa-bank-indonesia-tahun-2026/', '2026-12-20', 'terverifikasi'),
(12, 'pertamina', 'beasiswa', 24, 'Pertamina Sobat Bumi', 'Beasiswa Pertamina Sobat Bumi 2026', '2026', 'Dalam Negeri | Bantuan UKT & biaya hidup | Gelar D3/D4/S1', 'Indonesia (perguruan tinggi mitra)', 'dalam_negeri', 0, 'Gratis', 'kombinasi', NULL, '2026-05-02', '2026-05-31', 'assets/img/thumb/thumb-pertamina.jpg', 'assets/img/thumb/thumb-pertamina.jpg', 'Beasiswa dari Pertamina Foundation untuk mahasiswa aktif D3, D4, dan S1 di perguruan tinggi mitra yang aktif di bidang sosial, lingkungan, atau energi. Pendaftaran edisi 2026 ditutup 31 Mei 2026.', 'Bantuan UKT/SPP, biaya hidup bulanan, keikutsertaan dalam program Green Initiative, pelatihan pengembangan kapasitas dan karakter, serta akses ke komunitas alumni Sobat Bumi. Nominal tidak dicantumkan di sumber yang dibuka.', NULL, 'WNI dan mahasiswa aktif di perguruan tinggi mitra Pertamina Foundation; jenjang S1/D4 semester 2-6 atau D3 semester 2-4; IPK minimal 3,00; tidak sedang menerima beasiswa lain; tidak pernah terlibat narkoba, tindak pidana, atau pelanggaran norma berat; aktif di organisasi atau kegiatan sosial, lingkungan, dan energi; sertifikat TOEFL/IELTS diutamakan; pelamar dari wilayah operasi Pertamina Group mendapat prioritas.', NULL, 'Situs ITS menyebut pendaftaran tidak dipungut biaya. Pernyataan ini bukan dari situs Pertamina Foundation langsung, jadi cek ulang.', 'https://pfseries.pertaminafoundation.org/', 'https://pertaminafoundation.org', 'beasiswa@pertaminafoundation.org', NULL, '0811-1441-211 (hanya WhatsApp)', NULL, 'https://style.kontan.co.id/news/beasiswa-pertamina-sobat-bumi-2026-dibuka-cek-syarat-lengkap-dan-cara-daftarnya ; https://itk.ac.id/en/berita/beasiswa-pertamina-sobat-bumi-afirmasi-2026-dibuka-mahasiswa-itk-angkatan-2023-2025-berkesempatan-mendaftar ; https://www.its.ac.id/instrumentasi/?p=6746 ; https://katadata.co.id/lifestyle/edukasi/6b136062d4909/680-mahasiswa-terima-beasiswa-pertamina-2026-jangkau-23-provinsi ; https://feb.unair.ac.id/en/announcement/2026-pertamina-earth-friend-scholarship-socialization/', '2026-12-20', 'terverifikasi'),
(13, 'kse', 'beasiswa', 11, 'Beasiswa KSE', 'Beasiswa Karya Salemba Empat (KSE) Reguler', '2026/2027', 'Dalam Negeri | Bantuan Biaya Hidup + Pembinaan | Gelar S1', 'Seluruh Indonesia (perguruan tinggi negeri yang ditunjuk KSE)', 'dalam_negeri', NULL, 'Belum dicantumkan di sumber resmi', 'kombinasi', NULL, '2026-02-16', '2026-04-19', 'assets/img/thumb/thumb-kse.jpg', 'assets/img/thumb/thumb-kse.jpg', 'Beasiswa dari Yayasan Karya Salemba Empat untuk mahasiswa S1 (menurut pengumuman kampus juga D4) yang telah menempuh minimal semester 2 dan membutuhkan bantuan finansial. Penerima mendapat bantuan biaya hidup bulanan dan pembinaan kepemimpinan.', 'Bantuan biaya hidup Rp750.000 per bulan selama dua semester, dapat diperpanjang sampai lulus, tanpa ikatan dinas (menurut pengumuman KSE edisi 2025/2026 dan pengumuman kampus edisi 2026/2027). Pembinaan: pelatihan, kamp kepemimpinan, workshop, serta jaringan alumni dan mitra; mahasiswa berprestasi tertentu dapat memperoleh bantuan SPP/BOP dan dukungan skripsi.', NULL, 'Mahasiswa aktif S1 (menurut pengumuman kampus: S1/D4) minimal semester 2; IPK minimal 3,00; belum menikah; tidak sedang menerima beasiswa dari fakultas, universitas, lembaga, atau pihak ketiga lain; studi di perguruan tinggi negeri yang ditunjuk KSE; diutamakan yang secara finansial membutuhkan. Gelombang tambahan November 2026 mensyaratkan IPK minimal 3,25, semester 7, dan program studi tertentu.', NULL, 'Sumber resmi yang terbaca tidak menyebut biaya pendaftaran maupun pernyataan \'gratis\'. Daftar hanya lewat situs resmi KSE dan jangan membayar kepada pihak mana pun.', 'https://kse.or.id/', 'https://kse.or.id/', 'contact@kse.or.id', '@beasiswa_kse', '021 7182191 / 021 7182192; WhatsApp Business 0815-9-951003', 'Jl. Bank Raya II No. 14B, Pela Mampang, Mampang Prapatan, Jakarta Selatan 12720', 'https://kse.or.id/en/scholarship/ ; https://kse.or.id/ind/kontak ; https://kse.or.id/en/pembukaan-beasiswa-kse-baru-tahun-akademik-2025-2026/ ; https://ditmawa.ugm.ac.id/2026/03/beasiswa-karya-salemba-empat-tahun-akademik-2026-2027/ ; https://epa.faperta.ugm.ac.id/id/2026/03/04/informasi-beasiswa-karya-salemba-empat-kse-tahun-akademik-2026-2027/ ; https://kemahasiswaan.unand.ac.id/index.php/layanan/informasi-beasiswa/90-paguyuban-kse-unand-sosialisasikan-beasiswa-karya-salemba-empat-kse ; https://forestry.unhas.ac.id/2026/02/27/mahasiswa-kehutanan-unhas-saatnya-upgrade-skill-cuan-bareng-kse/ ; https://feb.usu.ac.id/id/pengumuman/beasiswa-karya-salemba-empat-kse-buka-pendaftaran-tambahan-tahun-akademik-20262027-mahasiswa-usu-berkesempatan-mendaftar', '2026-12-20', 'terverifikasi'),
(14, 'baznas', 'beasiswa', 12, 'Beasiswa Cendekia BAZNAS', 'Beasiswa Cendekia BAZNAS (BCB) Dalam Negeri dan Mahad Aly 2026', '2026', 'Dalam Negeri | Bantuan UKT & Pembinaan | Gelar S1/D4', 'Indonesia (kampus mitra BAZNAS)', 'dalam_negeri', NULL, 'Belum dicantumkan di sumber resmi', 'dana', NULL, '2026-09-09', '2026-09-27', 'assets/img/thumb/thumb-baznas.jpg', 'assets/img/thumb/thumb-baznas.jpg', 'Beasiswa dari BAZNAS RI untuk mahasiswa S1/D4 yang memasuki semester 5 di kampus mitra. Isinya bantuan UKT per semester, dana penelitian, dan pembinaan bulanan.', 'Subsidi UKT yang dibayarkan langsung ke kampus tiap semester: maksimal Rp7.000.000 untuk 8 Kampus Khusus, maksimal Rp4.000.000 untuk Kampus Umum dan Mahad Aly. Subsidi penelitian Rp3.000.000 (Kampus Umum dan 8 Kampus Khusus, untuk mahasiswa tingkat akhir; tidak disebut untuk Mahad Aly). Pembinaan bulanan kepemimpinan dan nilai keislaman, serta dukungan biaya (pendaftaran, transportasi, akomodasi) untuk mengikuti kompetisi nasional/internasional.', NULL, 'WNI (punya KTP dan KK). Mahasiswa S1/D4 yang memasuki semester 5 di kampus mitra. IPK minimal 3,00 dari 4,00 (dibuktikan KHS semester 4 atau transkrip terbaru). Memenuhi salah satu kategori khusus: Prestasi (juara tingkat nasional/internasional dalam 2 tahun terakhir), Aktivis (pengurus organisasi minimal tingkat jurusan, atau organisasi kepemudaan/kemasyarakatan, selama 2 tahun), atau Disabilitas. Prioritas bidang STEM dan SHARE. Batas usia tidak dicantumkan.', NULL, 'Petunjuk teknis tidak menyebut biaya pendaftaran dan tidak memuat pernyataan eksplisit soal pungutan lain. Tanyakan ke kanal resmi BAZNAS atau tim seleksi kampus bila ada pihak yang meminta bayaran.', 'http://beasiswa.baznas.go.id', 'https://www.baznas.go.id', NULL, '@beasiswabaznasri', '+62813-8099-0456', 'Jl. Matraman Raya No.134, Kebon Manggis, Matraman, Jakarta Timur 13150', 'https://uinsu.ac.id/wp-content/uploads/2026/09/0.0-PETUNJUK-TEKNIS-BCB-Dalam-Negeri-2026.pdf.pdf ; https://beasiswa.baznas.go.id ; https://bazn.as/Panduanbcbdn26', '2026-12-20', 'terverifikasi'),
(15, 'bangkit', 'beasiswa', 13, 'BIB Kemenag', 'Beasiswa Indonesia Bangkit (BIB) 2026', '2026', 'Dalam & Luar Negeri | Penuh (Fully Funded) | Gelar S1, S2, S3', 'Indonesia dan luar negeri (tergantung jalur; jalur S1 PJJ dilakukan daring)', 'campuran', NULL, 'Belum dicantumkan di sumber resmi', 'dana', NULL, '2026-04-01', '2026-05-31', 'assets/img/thumb/thumb-bangkit.jpg', 'assets/img/thumb/thumb-bangkit.jpg', 'Beasiswa pendidikan tinggi keagamaan dari Kemenag bekerja sama dengan LPDP, dengan beberapa jalur untuk S1, S2, dan S3 di dalam dan luar negeri. Tiap jalur punya syarat sendiri.', 'Pendanaan penuh. Jalur Unggulan Keagamaan: biaya pendaftaran, kuliah, tunjangan buku, dana penelitian tesis/disertasi, dana seminar internasional dan publikasi jurnal, transportasi, tunjangan hidup bulanan, asuransi kesehatan, tunjangan kedatangan, biaya visa (luar negeri), dan tunjangan keluarga (khusus Doktor). Jalur S1 PJJ: biaya pendaftaran, SPP/UKT, tunjangan buku, dana penelitian skripsi, asuransi kesehatan, dan dana hidup bulanan. Nominal tidak tercantum di buku panduan yang dibuka.', NULL, 'WNI. Jalur S1 PJJ: usia maksimal 48 tahun per 31 Desember tahun pendaftaran; lulusan MA/SMA/SMK; belum pernah lulus S1 dan tidak sedang kuliah S1; berprofesi ustadz/ustadzah atau guru (min. 2 tahun, ada NUPTK/NPK atau SK) atau guru RA/MI/MTs/MA dan guru agama di sekolah umum. Jalur Unggulan Keagamaan: usia maksimal 40 tahun (Magister) atau 48 tahun (Doktor) per 31 Desember tahun pendaftaran; IPK S1 minimal 3,00 (Magister), IPK S2 minimal 3,25 (Doktor); jalur afirmasi (daerah afirmasi/disabilitas) minimal 2,50 dan 3,00; Magister untuk guru, ASN Kemenag, tenaga kependidikan, atau alumni pendidikan keagamaan; Doktor untuk dosen, ASN Kemenag, atau dosen Ma\'had Aly (luar negeri). Berstatus CPNS/PPPK tidak memenuhi syarat. Kuliah di luar negeri wajib punya Unconditional LoA; sertifikat bahasa Inggris dengan skor minimum berbeda tiap jenjang dan tujuan.', NULL, 'Buku panduan tidak menyebut biaya pendaftaran dan tidak memuat pernyataan soal pungutan lain. Pendaftaran hanya lewat platform resmi LPDP terintegrasi.', 'https://beasiswalpdp-terintegrasi.kemenkeu.go.id/', 'https://beasiswalpdp-terintegrasi.kemenkeu.go.id/', NULL, NULL, NULL, NULL, 'https://beasiswalpdp-terintegrasi.kemenkeu.go.id/api/file/cms/master-details/booklet/program-bib-kemenag-s1-pjj_1776754672_XhbPm67w.pdf ; https://beasiswalpdp-terintegrasi.kemenkeu.go.id/api/file/cms/master-details/booklet/program-bib-kemenag-s2-s3-unggulan-keagamaan_1776754628_z7km7SmI.pdf ; https://www.goodnewsfromindonesia.id/short/yang-mau-kuliah-siap-siap-pendaftaran-beasiswa-indonesia-bangkit-2026-buka-1-april ; https://www.jawapos.com/pendidikan/2605250253/kemenag-perluas-beasiswa-bib-2026-sekali-seleksi-bisa-lanjut-magister-hingga-doktor-ini-syaratnya', '2026-12-20', 'terverifikasi'),
(16, 'iisma', 'beasiswa', 3, 'IISMA', 'Indonesian International Student Mobility Awards (IISMA)', '2024', 'Luar Negeri | Pendanaan Pemerintah (edisi 2024) | Pertukaran', 'Universitas mitra di luar negeri (satu semester)', 'luar_negeri', NULL, 'Belum dicantumkan di sumber resmi', 'dana', NULL, '2024-01-23', '2024-02-19', 'assets/img/thumb/thumb-iisma.jpg', 'assets/img/thumb/thumb-iisma.jpg', 'Program pertukaran mahasiswa S1 dan vokasi untuk belajar satu semester di universitas mitra luar negeri. Edisi terbaru yang bisa diverifikasi ke situs resmi adalah IISMA 2024, dan skema pendanaannya berubah sejak 2025.', 'Pendanaan studi satu semester (sekitar 16 minggu) di universitas mitra luar negeri. Rincian komponen biaya edisi 2024 tidak tercantum di halaman yang dicek. Skema IISMA Co-funding 2023 menanggung biaya pendaftaran, tuition fee, dan tiket pesawat (sebagian dibiayai pemerintah lewat LPDP, sebagian mandiri). Cek ke portal resmi untuk komponen terbaru.', NULL, 'Edisi 2024: mahasiswa aktif terdaftar di PDDIKTI. S1 semester 4 atau 6 di PTN; D3 semester 4; D4 semester 4 atau 6 di perguruan tinggi vokasi. WNI yang berdomisili di Indonesia tanpa kewarganegaraan ganda. Usia maksimal 24 tahun per 1 Juli 2024. IPK minimal 3,0 dari 4,0. Dinominasikan kepala program studi/jurusan. Belum pernah cuti akademik. Maksimal satu program unggulan Kampus Merdeka sebelumnya. Tidak pernah melanggar aturan, norma, atau hukum. Bahasa Inggris (S1): TOEFL iBT 78, IELTS 6.0, atau Duolingo 100; vokasi: TOEFL iBT 60, IELTS 6.0, Duolingo 95, atau TOEIC L&R 605. Universitas tujuan dapat menetapkan syarat lebih tinggi.', NULL, 'Halaman resmi yang dicek tidak menyebut biaya pendaftaran dan tidak memuat pernyataan soal pungutan lain. Pendaftaran resmi hanya lewat portal IISMA dan kampus asal.', 'https://iisma.kemdikbud.go.id', 'https://iisma.kemdikbud.go.id', NULL, '@iisma.ri', NULL, NULL, 'https://iisma.kemdikbud.go.id/info/?p=3617 ; https://iisma.kemdikbud.go.id/info/?p=297 ; https://oia.ugm.ac.id/2024/01/24/iisma-2024-application-guidelines-for-the-indonesian-international-student-mobility-awards-iisma-2024/ ; https://kemdiktisaintek.go.id/news/article/pendaftaran-iisma-co-funding-resmi-dibuka ; https://tirto.id/apa-iisma-2025-akan-dilaksanakan-ini-penjelasan-kemendikti-hbdr ; https://www.medcom.id/pendidikan/news-pendidikan/RkjrwOgk-era-kampus-berdampak-msib-dan-iisma-tak-lagi-dibiayai-pemerintah', '2026-12-20', 'terverifikasi'),
(17, 'chevening', 'beasiswa', 14, 'Chevening', 'Chevening Scholarships 2027/28', '2027/2028', 'Luar Negeri | Penuh (Fully Funded) | Gelar S2 (Master 1 tahun)', 'Inggris Raya (UK)', 'luar_negeri', NULL, 'Belum dicantumkan di sumber resmi', 'dana', NULL, '2026-08-04', '2026-10-06', 'assets/img/thumb/thumb-chevening.jpg', 'assets/img/thumb/thumb-chevening.jpg', 'Beasiswa pemerintah Inggris untuk studi master satu tahun di universitas di UK. Pelamar wajib punya minimal 2.800 jam pengalaman kerja setelah lulus S1, jadi fresh graduate belum bisa mendaftar.', 'Biaya kuliah (tuition fee), tiket ekonomi pulang-pergi, tunjangan kedatangan, biaya aplikasi visa, tunjangan kepulangan, kontribusi tes TBC hingga Â£75 bila diperlukan, travel top-up allowance, dan tunjangan hidup bulanan (besarnya berbeda untuk di dalam dan di luar London).', NULL, 'Warga negara dari negara yang memenuhi syarat Chevening, dan bersedia kembali ke negara asal minimal 2 tahun setelah beasiswa. Minimal 2.800 jam pengalaman kerja setelah lulus S1 dengan rentang minimal dua tahun. S1 sudah selesai minimal dua tahun sebelum tenggat dan memenuhi syarat masuk master di UK. Mendaftar ke tiga program master UK yang memenuhi syarat dan perlu minimal satu unconditional offer. Tidak memenuhi syarat bila berkewarganegaraan Inggris, tinggal di UK saat mendaftar, pernah kuliah di UK dengan beasiswa pemerintah UK, atau sedang atau baru (dalam 2 tahun) bekerja di instansi pemerintah UK, British Council, atau universitas mitra.', NULL, 'Halaman Chevening yang dicek tidak menyebut biaya pendaftaran dan tidak memuat pernyataan soal pungutan lain. Pendaftaran hanya lewat sistem online resmi Chevening.', 'https://www.chevening.org/scholarship/indonesia/', 'https://www.chevening.org/scholarship/indonesia/', NULL, NULL, NULL, NULL, 'https://www.chevening.org/scholarship/indonesia/ ; https://www.chevening.org/scholarships/application-timeline/ ; https://www.chevening.org/resource-hub/guidance/eligibility/ ; https://www.chevening.org/scholarships/who-can-apply/work-experience/ ; https://www.chevening.org/resource-hub/guidance/online-application-system/ ; https://www.chevening.org/faqs/what-does-a-chevening-scholarship-cover/ ; https://www.gov.uk/government/news/applications-open-for-2027-to-2028-chevening-scholarships-to-study-in-the-uk ; https://www.chevening.org/about/contact-us/', '2026-12-20', 'terverifikasi'),
(18, 'ausaward', 'beasiswa', 15, 'Australia Awards', 'Australia Awards Scholarships - Indonesia (intake 2027)', '2027', 'Luar Negeri | Penuh (Fully Funded) | Gelar S2/S3', 'Australia', 'luar_negeri', NULL, 'Belum dicantumkan di sumber resmi', 'dana', NULL, '2026-02-01', '2026-04-30', 'assets/img/thumb/thumb-ausaward.jpg', 'assets/img/thumb/thumb-ausaward.jpg', 'Beasiswa pemerintah Australia untuk WNI yang ingin menempuh master atau PhD di universitas Australia, dengan studi mulai 2027. Ada jalur terpisah LPDP-Australia Awards untuk master.', 'Menurut Study Australia (ketentuan umum Australia Awards Scholarships): biaya kuliah penuh, tiket pesawat pulang-pergi, establishment allowance (kontribusi akomodasi, buku, bahan belajar), Overseas Student Health Cover (OSHC), kontribusi biaya hidup dua mingguan, dan layanan pendukung seperti bahasa dan akademik. Untuk Indonesia: persiapan akademik dan bahasa Inggris sebelum keberangkatan, serta pengembangan profesional dan keanggotaan jaringan alumni. Nominal tidak tercantum.', NULL, 'WNI yang akan menempuh program master atau PhD di universitas Australia (studi mulai 2027). Menunjukkan potensi kepemimpinan dan komitmen pada pembangunan Indonesia. Kelompok sasaran kesetaraan didorong mendaftar. Penerima menandatangani kontrak dan wajib meninggalkan Australia minimal dua tahun setelah selesai. Batas IPK, skor bahasa Inggris, dan syarat pengalaman kerja edisi 2027 tidak tercantum di halaman yang dicek.', NULL, 'Halaman resmi yang dicek tidak menyebut biaya pendaftaran dan tidak memuat pernyataan soal pungutan lain.', 'https://www.australiaawardsindonesia.org', 'https://www.australiaawardsindonesia.org', NULL, NULL, '+62 21 2550 5555 (Kedutaan Besar Australia, Jakarta)', 'Kedutaan Besar Australia, Jalan Patra Kuningan Raya Kav. 1-4, Jakarta Selatan 12950', 'https://indonesia.embassy.gov.au/jakt/MR26_006.html ; https://www.australiaawardsindonesia.org/news/detail/244000814/apply-now-for-an-australia-awards-scholarship?lang=id ; https://www.studyaustralia.gov.au/en/tools-and-resources/news/australia-awards-scholarships-applications-2027 ; https://indonesia.embassy.gov.au/jakt/MR26_018.html', '2026-12-20', 'terverifikasi'),
(19, 'mext', 'beasiswa', 16, 'MEXT S1', 'Beasiswa Pemerintah Jepang (MEXT) Program Undergraduate (Gakubu) 2027', '2027', 'Luar Negeri | Penuh (Fully Funded) | Gelar S1', 'Jepang (seleksi tahap awal di Kedutaan Besar Jepang, Jakarta)', 'luar_negeri', 0, 'Gratis', 'dana', NULL, '2026-04-01', '2026-04-19', 'assets/img/thumb/thumb-mext.jpg', 'assets/img/thumb/thumb-mext.jpg', 'Beasiswa penuh pemerintah Jepang untuk lulusan SMA/SMK Indonesia yang ingin kuliah S1 di Jepang, termasuk satu tahun sekolah persiapan. Keberangkatan April 2027; seleksi final masih berjalan.', 'Biaya kuliah ditanggung penuh (termasuk sekolah persiapan), tunjangan hidup sekitar 117.000 yen per bulan (bisa berubah mengikuti anggaran Jepang FY2027), tiket pesawat pulang-pergi Indonesia-Jepang, bebas biaya visa pelajar, dan tanpa ikatan dinas. Periode beasiswa April 2027 - Maret 2032 (kedokteran sampai Maret 2034).', NULL, 'WNI lulusan SMA/SMK/MA atau sederajat (siswa kelas XII belum lulus tidak bisa mendaftar). Lahir pada atau setelah 2 April 2002 (maksimal 24 tahun per 1 April 2027). Nilai rapor kelas XI semester 1 sampai XII semester 1 minimal 85 per mata pelajaran di setiap semester: IPA-A (Matematika, Bahasa Inggris, Fisika), IPA-B dan IPA-C (Matematika, Bahasa Inggris, dan Fisika atau Biologi, nilai tertinggi), IPS (Matematika dan Bahasa Inggris). Pelamar IPS bernilai di bawah 85 tetap bisa mendaftar dengan JLPT N3, J-Test D-E (500 poin), NAT-Test level 3, atau EJU Bahasa Jepang 240. Pelamar IPA tidak bisa mendaftar bila ada nilai di bawah 85 meski punya JLPT. Tidak berkewarganegaraan Jepang, belum pernah menerima beasiswa MEXT, dan tidak mendaftar program MEXT lain di waktu yang sama.', NULL, 'Berdasarkan dokumen resmi Kedutaan Besar Jepang, pendaftaran tanpa biaya (no application fee) dan tidak perlu paspor untuk mendaftar. Visa pelajar gratis. Semua berkas harus dalam satu amplop dan tidak ada pengiriman susulan.', 'https://daftar.beasiswamext.com/', 'https://www.id.emb-japan.go.jp/itpr_id/sch_gakubu.html', 'beasiswa@dj.mofa.go.jp', NULL, '(021) 3192-4308; WhatsApp +62 811-153-744 (chat saja)', 'Bagian Informasi dan Kebudayaan (Pendidikan), Kedutaan Besar Jepang, Jl. M.H. Thamrin No. 24, Jakarta 10350', 'https://www.id.emb-japan.go.jp/itpr_id/sch_gakubu.html ; https://www.id.emb-japan.go.jp/itpr_id/news26_14.html ; https://www.id.emb-japan.go.jp/files/101005377.pdf ; https://www.id.emb-japan.go.jp/files/101005468.pdf', '2026-12-20', 'terverifikasi'),
(20, 'gks', 'beasiswa', 17, 'GKS-U', 'Global Korea Scholarship for Undergraduate Degrees (GKS-U) 2027', '2027', 'Luar Negeri | Penuh (Fully Funded) | Gelar S1', 'Korea Selatan', 'luar_negeri', NULL, 'Belum dicantumkan di sumber resmi', 'kombinasi', NULL, '2026-09-15', '2026-09-30', 'assets/img/thumb/thumb-gks.jpg', 'assets/img/thumb/thumb-gks.jpg', 'Beasiswa pemerintah Korea Selatan (NIIED) untuk kuliah S1 atau associate degree di Korea, termasuk satu tahun kursus bahasa Korea. Jalur kedutaan dibuka September 2026 dan pengumuman final 7 Januari 2027.', 'Biaya kuliah dan biaya program bahasa, tiket pesawat pulang-pergi, tunjangan bulanan (sekitar 13,56 juta won per tahun saat kursus bahasa dan 14,4 juta won per tahun saat kuliah), tunjangan penempatan (settlement), asuransi kesehatan, dan biaya ujian TOPIK. Ada juga bantuan untuk pencapaian TOPIK level 5/6 dan penyelesaian studi.', NULL, 'WNI (negara yang ditetapkan NIIED); pelamar dan kedua orang tua bukan warga negara Korea (tidak ada kewarganegaraan ganda yang melibatkan Korea). Lahir setelah 1 Maret 2002 (usia di bawah 25). Lulusan atau calon lulusan SMA, atau lulusan D3 (untuk jalur S1); lulusan S1 umumnya tidak memenuhi syarat. IPK kumulatif minimal 80 dari 100 atau 20% teratas di kelas. Sehat jasmani dan rohani. Tidak memenuhi syarat bila lulusan SMA/associate di Korea atau pernah menerima GKS/beasiswa gelar pemerintah Korea. Batas IPK dan tes bahasa Inggris mengikuti pedoman NIIED edisi 2027.', NULL, 'Sumber yang dicek tidak menyebut biaya pendaftaran dan tidak memuat pernyataan soal pungutan lain. Dokumen harus berbahasa Inggris atau Korea (disertai terjemahan bila perlu).', 'https://www.studyinkorea.go.kr', 'https://www.studyinkorea.go.kr', NULL, NULL, '021-2967-2555 (Kedutaan Besar Korea Selatan, Jakarta)', 'Kedutaan Besar Republik Korea, Jl. Gatot Subroto Kav. 57, Jakarta 12950', 'https://www.koreajoongangdaily.com/korea/gksu-2027-what-international-students-need-to-know-before-applying/12878569 ; https://katadata.co.id/lifestyle/varia/6aa5c6cff1b88/kuliah-gratis-di-korea-ini-syarat-dan-cara-daftar-beasiswa-gks-u-2027 ; https://overseas.mofa.go.kr/id-id/brd/m_2707/view.do?seq=761619 ; https://id.mofa.go.kr/id-id/brd/m_2707/view.do?seq=761620', '2026-12-20', 'terverifikasi'),
(21, 'cahaya', 'beasiswa', 25, 'Beasiswa Cahaya Nusantara', 'Beasiswa Prestasi Cahaya Nusantara 2027 (FIKTIF)', '2027', 'Dalam Negeri | Parsial | Dukungan biaya studi S1', 'Dalam Negeri (Online & Offline)', 'dalam_negeri', 0, 'Gratis', 'dana', NULL, '2027-01-21', '2027-02-25', 'assets/img/thumb/thumb-cahaya.jpg', 'assets/img/thumb/thumb-cahaya.jpg', 'Beasiswa fiktif dari yayasan fiktif untuk simulasi: bantuan biaya kuliah bagi mahasiswa S1 berprestasi yang membutuhkan dukungan.', 'Bantuan biaya kuliah per semester (nominal contoh) dan pembinaan karakter selama satu tahun.', NULL, 'Mahasiswa aktif S1 semester 3â€“6, IPK minimal 3,25, WNI.', NULL, 'Gratis. Tidak ada pungutan pendaftaran maupun biaya lain.', 'https://cahayanusantara.example.com/daftar', 'https://cahayanusantara.example.com', 'info@cahayanusantara.example.com', NULL, NULL, NULL, '(program fiktif â€” tidak ada sumber nyata)', '2026-12-20', 'terverifikasi'),
(22, 'pelajaremas', 'beasiswa', 26, 'Pelajar Emas Nusantara', 'Beasiswa Pelajar Emas Nusantara 2027 (FIKTIF â€” CONTOH SCAM)', '2027', 'Dalam Negeri | Penuh (klaim) | Semua jenjang', 'Online', 'online', 150000, 'Rp150.000 (biaya administrasi, transfer ke rekening pribadi â€” CONTOH TANDA BAHAYA)', 'dana', NULL, '2027-01-06', '2027-01-14', 'assets/img/thumb/thumb-pelajaremas.jpg', 'assets/img/thumb/thumb-pelajaremas.jpg', 'Contoh program bergaya penipuan: mengklaim beasiswa penuh untuk 5.000 penerima, namun meminta biaya administrasi dan transfer ke rekening pribadi.', 'Klaim: dana Rp10.000.000 untuk setiap penerima (tidak ada bukti pendanaan).', NULL, 'Semua pelajar dan mahasiswa. \'Dijamin lolos\' bagi yang membayar tepat waktu.', NULL, 'Biaya administrasi Rp150.000 ke rekening pribadi atas nama perorangan; \'tidak dapat dikembalikan\'.', 'https://pelajaremas-nusantara.blogspot.example', 'https://pelajaremas-nusantara.blogspot.example', NULL, '@pelajar.emas.nusantara.official', '0812-0000-0000 (contoh)', NULL, '(program fiktif)', '2026-12-20', 'ditolak'),
(23, 'sinarharapan', 'beasiswa', 27, 'Sinar Harapan Global Grant', 'Sinar Harapan Global Grant 2027 (FIKTIF)', '2027', 'Luar Negeri | Parsial | Pertukaran', 'Luar Negeri (negara tujuan belum jelas)', 'luar_negeri', NULL, 'Belum dicantumkan', 'dana', NULL, '2027-01-31', '2027-03-12', 'assets/img/thumb/thumb-sinarharapan.jpg', 'assets/img/thumb/thumb-sinarharapan.jpg', 'Program fiktif berstatus menunggu verifikasi: hibah pertukaran pelajar luar negeri dengan informasi yang belum bisa dicek ke sumber lain.', 'Klaim: dukungan tiket dan biaya hidup selama satu semester (belum terverifikasi).', NULL, 'Mahasiswa S1 atau lulusan baru, IPK minimal 3,0.', NULL, 'Belum dicantumkan pada pengumuman.', 'https://sinarharapan-global.example.com/apply', 'https://sinarharapan-global.example.com', 'admin@sinarharapan-global.example.com', '@sinarharapan.global', NULL, NULL, '(program fiktif)', '2026-12-20', 'menunggu'),
(24, 'gemastik', 'lomba', 3, 'Gemastik', 'Pagelaran Mahasiswa Nasional Bidang Teknologi Informasi dan Komunikasi (Gemastik)', '2027', 'Bidang IT & Digital (11 Divisi) | Tim (Maks. 3 Orang)', 'Online & Offline (PTN Tuan Rumah Indonesia)', 'campuran', 0, 'Gratis', NULL, 'sains-teknologi', '2027-06-01', '2027-07-15', 'assets/img/poster/gemastik-2027.jpg', 'assets/img/thumb/thumb-gemastik.jpg', 'Kompetisi TIK nasional paling bergengsi bagi mahasiswa perguruan tinggi Indonesia yang diselenggarakan oleh Belmawa Kemdiktisaintek.', 'Medali Emas, Perak, dan Perunggu per divisi, piala bergilir Juara Umum, uang pembinaan dari Kemdiktisaintek, dan e-sertifikat resmi gratis untuk seluruh peserta.', 'Pemrograman, Keamanan Siber, Penambangan Data, Desain Pengalaman Pengguna (UX), Animasi, Kota Cerdas, Karya Tulis Ilmiah TIK, Pengembangan Perangkat Lunak, Piranti Cerdas, Bisnis TIK, Pengembangan Aplikasi Permainan.', 'Mahasiswa aktif D3/D4/S1 warga negara Indonesia yang terdaftar resmi di PDDikti pada perguruan tinggi yang sama dalam satu tim.', 'Tim beranggotakan maksimal 3 mahasiswa dari perguruan tinggi yang sama (boleh lintas program studi) dan wajib didampingi 1 dosen pembimbing.', 'Gratis sepenuhnya dari Kemdiktisaintek, tidak ada pungutan biaya pendaftaran atau sertifikat.', 'https://gemastik.kemdiktisaintek.go.id', 'gemastik.kemdiktisaintek.go.id', NULL, '@kemdiktisaintek', NULL, NULL, 'https://gemastik.kemdiktisaintek.go.id', '2026-12-12', 'terverifikasi'),
(25, 'pkm', 'lomba', 3, 'PKM - PIMNAS', 'Program Kreativitas Mahasiswa (PKM) menuju PIMNAS ke-40', '2027', 'Bidang Riset, Karsa Cipta, Kewirausahaan, Pengabdian & Gagasan | Tim (3-5 Orang)', 'Online & Offline (Tuan Rumah PIMNAS)', 'campuran', 0, 'Gratis', NULL, 'umum', '2027-02-01', '2027-03-10', 'assets/img/poster/pkm-2027.jpg', 'assets/img/thumb/thumb-pkm.jpg', 'Ajang kompetisi ilmiah mahasiswa tingkat nasional paling prestisius di Indonesia yang berpuncak pada Pekan Ilmiah Mahasiswa Nasional (PIMNAS).', 'Dana pelaksanaan program PKM dari pemerintah, medali presentasi dan poster di PIMNAS, piala bergilir nasional, serta sertifikat resmi Kemdiktisaintek (gratis).', 'PKM-RE, PKM-RSH, PKM-K, PKM-PM, PKM-PI, PKM-KC, PKM-KI, PKM-VGK, PKM-GFT, PKM-AI.', 'Mahasiswa aktif D3/D4/S1 terdaftar di PDDikti di perguruan tinggi Indonesia.', 'Tim beranggotakan 3-5 mahasiswa dari perguruan tinggi yang sama (dianjurkan lintas angkatan/prodi) dengan 1 dosen pendamping.', 'Gratis sepenuhnya, bahkan tim lolos seleksi memperoleh dana hibah pelaksanaan riset/karya dari pemerintah.', 'https://simbelmawa.kemdiktisaintek.go.id', 'simbelmawa.kemdiktisaintek.go.id', NULL, '@kemdiktisaintek', NULL, NULL, 'https://simbelmawa.kemdiktisaintek.go.id', '2026-12-12', 'terverifikasi'),
(26, 'arkavidia', 'lomba', 7, 'Arkavidia ITB', 'Arkavidia HMIF Institut Teknologi Bandung', '2027', 'Bidang IT (Competitive Programming, Datavidia, Hackavidia, Arkalogica) | Tim (2-3 Orang)', 'Online & Offline (Kampus ITB Bandung)', 'campuran', 60000, 'Rp60.000 - Rp120.000 per tim', NULL, 'sains-teknologi', '2026-12-15', '2027-01-31', 'assets/img/poster/arkavidia-2027.jpg', 'assets/img/thumb/thumb-arkavidia.jpg', 'Kompetisi teknologi informasi dan data science tingkat nasional yang diselenggarakan oleh Himpunan Mahasiswa Informatika (HMIF) ITB.', 'Uang tunai jutaan rupiah per cabang lomba, piala juara, kesempatan jejaring dengan sponsor teknologi, dan e-sertifikat resmi panitia HMIF ITB.', 'Competitive Programming, Datavidia (Data Science), Hackavidia (Hackathon), Arkalogica (Logika SMA/SMK).', 'Siswa aktif SMA/SMK sederajat (khusus Arkalogica & CP) atau mahasiswa aktif D3/D4/S1 di Indonesia.', 'Tim terdiri dari 2-3 anggota dari institusi yang sama.', 'Biaya pendaftaran resmi Rp60.000-Rp120.000 per tim melalui kanal resmi Arkavidia ITB tanpa biaya tersembunyi.', 'https://arkavidia.id', 'arkavidia.id', 'info@arkavidia.id', '@arkavidia', NULL, NULL, 'https://arkavidia.id', '2026-12-12', 'terverifikasi');
INSERT INTO `program` (`id_program`, `kode`, `kategori`, `id_penyelenggara`, `judul`, `nama_resmi`, `edisi`, `sub_jenis`, `lokasi`, `format_program`, `biaya`, `biaya_teks`, `jenis_bantuan`, `bidang`, `tanggal_buka`, `tanggal_tutup`, `poster`, `thumb`, `ringkasan`, `manfaat`, `cabang`, `syarat`, `ketentuan_tim`, `ketentuan_biaya`, `link_daftar`, `kontak_website`, `kontak_email`, `kontak_instagram`, `kontak_telepon`, `kontak_alamat`, `sumber`, `tanggal_cek`, `status_verifikasi`) VALUES
(27, 'pilmapres', 'lomba', 4, 'PILMAPRES UII 2027', 'Pemilihan Mahasiswa Berprestasi (PILMAPRES) UII 2027', '2027', 'Kompetisi akademik dan non-akademik | Individu', 'Universitas Islam Indonesia, Yogyakarta; tahapan administrasi dan evaluasi dapat dilakukan secara daring sesuai ketentuan.', 'campuran', NULL, 'Belum dicantumkan di sumber resmi', NULL, 'umum', '2026-11-04', '2026-12-22', 'assets/img/poster/pilmapres-2027.jpg', 'assets/img/thumb/thumb-pilmapres.jpg', 'Pemilihan mahasiswa berprestasi di lingkungan UII untuk menjaring mahasiswa dengan capaian unggul, gagasan kreatif, dan kemampuan komunikasi/presentasi.', 'Pengumuman mencantumkan penghargaan: Juara 1 Rp3.000.000, Juara 2 Rp2.500.000, Juara 3 Rp1.750.000, dan finalis Rp500.000. Ketentuan hadiah mengikuti pengumuman resmi.', 'Mengikuti komponen dan instrumen PILMAPRES yang ditetapkan panitia UII, termasuk PILMAPRES Challenges, evaluasi dokumen, wawancara, dan presentasi.', 'Mahasiswa aktif UII jenjang D3/D4/S1; maksimal semester V untuk D3 dan semester VII untuk D4/S1; IPK minimal 3,50; serta bukan finalis PILMAPRES nasional sebelumnya, sesuai pengumuman.', NULL, 'Tidak ada biaya pendaftaran yang disebutkan pada pengumuman resmi yang dirujuk.', 'https://kemahasiswaan.uii.ac.id/penyelenggaraan-pemilihan-mahasiswa-berprestasi-pilmapres-di-lingkungan-uii-tahun-2027/', 'https://kemahasiswaan.uii.ac.id/penyelenggaraan-pemilihan-mahasiswa-berprestasi-pilmapres-di-lingkungan-uii-tahun-2027/', 'kemahasiswaan@uii.ac.id', NULL, '0898 4441 212', NULL, 'https://kemahasiswaan.uii.ac.id/penyelenggaraan-pemilihan-mahasiswa-berprestasi-pilmapres-di-lingkungan-uii-tahun-2027/', '2026-12-20', 'terverifikasi'),
(28, 'epicuii', 'lomba', 4, 'EPIC UII 2027', 'Excellent PPK Ormawa Idea Competition (EPIC) UII 2027', '2027', 'Kompetisi gagasan/program pengabdian berbasis organisasi mahasiswa | Tim/Ormawa', 'Online (portal SIMPRESTASI UII); pelaksanaan lanjutan mengikuti ketentuan program', 'online', NULL, 'Belum dicantumkan di sumber resmi', NULL, 'umum', '2026-11-25', '2026-12-26', 'assets/img/poster/epicuii-2027.jpg', 'assets/img/thumb/thumb-epicuii.jpg', 'Excellent PPK Ormawa Idea Competition (EPIC) merupakan kompetisi gagasan PPK Ormawa untuk mendorong organisasi mahasiswa menyusun ide program pemberdayaan masyarakat.', 'Belum dicantumkan di sumber resmi', 'Desa/Kelurahan, Wirausaha, Smart Farming, Sekolah Perempuan, Sanggar Tani Muda, Kampung Konservasi TOGA, Rumah Sampah Digital, Desa/Kelurahan Sehat, Desa/Kelurahan Cerdas, Kampung Iklim, Desa Maritim, Desa Hutan, Desa/Kelurahan Budaya, Desa/Kelurahan Wisata, serta topik bebas.', 'Peserta merupakan organisasi mahasiswa (Ormawa) di lingkungan UII. Kompetisi ini bukan pendaftaran individu umum.', 'Pengusulan dilakukan melalui Ormawa. Susunan tim, dosen pendamping, dan ketentuan teknis mengikuti panduan resmi PPK Ormawa/EPIC UII.', 'Tidak ada informasi biaya pendaftaran pada portal yang dirujuk.', 'https://simprestasi.uii.ac.id/ppk-ormawa/', 'https://simprestasi.uii.ac.id/ppk-ormawa/', NULL, '@pkmcorneruii dan @samc.uii', NULL, NULL, 'https://simprestasi.uii.ac.id/ppk-ormawa/', '2026-12-20', 'terverifikasi'),
(29, 'osn', 'lomba', 18, 'OSN', 'Olimpiade Sains Nasional (OSN) 2026', '2026', 'Bidang Sains (Matematika, IPA, Informatika, dll.) | Individu', 'Online & Offline (seleksi bertingkat; final nasional jenjang menengah di Universitas Muhammadiyah Malang, Jawa Timur)', 'campuran', NULL, 'Belum dicantumkan di sumber resmi', NULL, 'sains-teknologi', '2026-02-01', '2026-02-28', 'assets/img/thumb/thumb-osn.jpg', 'assets/img/thumb/thumb-osn.jpg', 'Olimpiade sains tahunan Kemendikdasmen untuk siswa SD, SMP, dan SMA yang dijalankan bertingkat dari sekolah sampai nasional. Edisi ke-25 (2026) sudah selesai; babak final jenjang menengah digelar di Malang.', 'Peraih medali jenjang menengah 2026 mendapat uang pembinaan: emas Rp25 juta, perak Rp20 juta, perunggu Rp15 juta (45 emas, 90 perak, 135 perunggu). Peraih medali berpeluang masuk pembinaan lanjutan, seleksi ajang sains internasional, dan jalur masuk kuliah berbasis prestasi. Informasi soal sertifikat gratis tidak tercantum di sumber yang ditemukan.', 'Jenjang SMA/MA/SMK/MAK (9 bidang): Matematika, Fisika, Kimia, Informatika, Biologi, Astronomi, Ekonomi, Kebumian, Geografi (+ eksibisi EKKA). Daftar bidang jenjang SD dan SMP tidak ditemukan di sumber yang dibuka.', 'Siswa aktif jenjang SMA/MA/SMK/MAK (kelas X dan XI menurut ringkasan panduan; satu sumber pihak ketiga juga menyebut SMP kelas IX), hanya boleh mendaftar satu bidang. Peraih emas OSN tahun sebelumnya boleh ikut bidang yang berbeda. Peserta harus bisa mengikuti seluruh tes secara mandiri; bidang astronomi, kimia, geografi, dan kebumian mensyaratkan tidak buta warna, dan bidang geografi, kebumian, astronomi mensyaratkan mampu mengikuti praktik lapangan. Sekolah memilih maksimal 5 siswa terbaik per bidang.', NULL, 'Belum dicantumkan di sumber resmi', 'https://daftar-bpti.kemendikdasmen.go.id/', 'https://pusatprestasinasional.kemdikbud.go.id', NULL, NULL, NULL, NULL, 'https://www.jpnn.com/news/kemendikdasmen-gelar-olimpiade-sains-nasional-2026-suharti-jadi-juara-dengan-jujur ; https://tirto.id/link-unduh-panduan-osn-sma-2026-jadwal-dan-tahapan-hqwW ; https://tirto.id/portal-registrasi-osn-2026-dan-petunjuknya-pakai-akun-apa-huVh ; https://www.gebrak.id/2026/09/osn-2026-ditutup-270-pelajar-raih-medali-dan-berpeluang-tembus-ajang-internasional.html ; https://rri.co.id/en/education/2746286/osn-2026-serves-as-platform-for-developing-young-science-talent ; https://www.komunitasbelajar.id/2026/02/juknis-panduan-osn-sma-smk-tahun-2026.html', '2026-12-20', 'terverifikasi'),
(30, 'fls3n', 'lomba', 18, 'FLS3N', 'Festival Lomba Seni dan Sastra Siswa Nasional (FLS3N) 2026', '2026', 'Bidang Seni & Sastra | Individu dan kelompok (sesuai cabang)', 'Online & Offline (seleksi bertingkat; final nasional offline, lokasi tidak ditemukan)', 'campuran', NULL, 'Belum dicantumkan di sumber resmi', NULL, 'seni-desain', '2026-02-16', '2026-03-31', 'assets/img/thumb/thumb-fls3n.jpg', 'assets/img/thumb/thumb-fls3n.jpg', 'Festival dan lomba seni-sastra siswa tingkat nasional untuk jenjang SD, SMP, dan SMA/SMK. Nama terbaru memakai \'FLS3N\' (sebelumnya FLS2N, Festival dan Lomba Seni Siswa Nasional); edisi 2026 sudah selesai.', 'Hadiah/medali edisi 2026 tidak ditemukan di sumber yang dibuka. Informasi sertifikat gratis juga belum dicantumkan.', 'SD (7): Gambar Bercerita, Menyanyi Solo, Kriya, Mendongeng, Menulis Cerita, Pantomim, Tari. SMP (8): Ilustrasi, Menyanyi Solo, Mendongeng, Menulis Cerita, Pantomim, Ansambel Campuran 3 Alat Musik, Tari Kreasi, Kreativitas Musik Tradisional. SMA/SMK (16): Baca Puisi, Cipta Lagu, Cipta Puisi, Desain Poster, Fotografi, Instrumen Solo Gitar, Menyanyi Solo Putra, Menyanyi Solo Putri, Jurnalistik, Kriya, Komik Digital, Menulis Cerita Pendek, Monolog, Tari Kreasi, Film Pendek, Kreativitas Musik Tradisional.', 'Siswa aktif jenjang SD, SMP, atau SMA/SMK. Untuk SD, sekolah boleh mendaftarkan siswa kelas 3, 4, dan 5, maksimal 2 peserta/tim per cabang. Persyaratan kelas untuk SMP dan SMA tidak ditemukan di sumber yang dibuka. Peserta harus lebih dulu menjadi pemenang di tingkat kab/kota (surat pernyataan tidak ada penunjukan langsung wajib diunggah).', 'Sebagian besar cabang individu. Cabang berkelompok: Pantomim (2 orang), Tari SD (3 orang), Ansambel Campuran SMP (3 orang), Tari Kreasi SMP (5 orang), Kreativitas Musik Tradisional (5 orang), Tari Kreasi SMA (2 orang), Film Pendek SMA (3 orang). Ketentuan pembimbing tidak ditemukan.', 'Belum dicantumkan di sumber resmi', 'https://pusatprestasinasional.kemdikbud.go.id', 'https://pusatprestasinasional.kemdikbud.go.id', NULL, NULL, NULL, NULL, 'https://tirto.id/link-juknis-fls3n-2026-sd-smp-dan-sma-jadwal-dan-jenis-lomba-huQB ; https://pusatprestasinasional.kemdikbud.go.id/uploads/lampiran/Panduan Teknis Pelaksanaan FLS3N SD 2025.pdf', '2026-12-20', 'terverifikasi'),
(31, 'o2sn', 'lomba', 18, 'O2SN', 'Olimpiade Olahraga Siswa Nasional (O2SN) 2026', '2026', 'Bidang Olahraga | Individu', 'Offline (final nasional SD/SMP di DKI Jakarta; lokasi final SMA dan pendidikan khusus tidak ditemukan)', 'dalam_negeri', NULL, 'Belum dicantumkan di sumber resmi', NULL, 'olahraga', '2026-03-13', NULL, 'assets/img/thumb/thumb-o2sn.jpg', 'assets/img/thumb/thumb-o2sn.jpg', 'Olimpiade olahraga siswa tahunan Kemendikdasmen untuk jenjang SD/MI, SMP/MTs, SMA/MA/SMK, dan pendidikan khusus. Edisi ke-19 (2026) sudah selesai dengan 234.803 peserta terdaftar.', 'Hadiah/medali O2SN 2026 tidak disebut di sumber yang dibuka. Informasi sertifikat gratis juga belum dicantumkan.', 'SD/MI: atletik anak, senam, bulu tangkis, pencak silat, renang. SMP/MTs: atletik, panjat tebing, bulu tangkis, pencak silat, renang. Daftar cabang SMA dan pendidikan khusus tidak ditemukan di sumber resmi yang dibuka (sumber pihak ketiga menyebut 5 cabang, antara lain bulu tangkis, renang, pencak silat, atletik).', 'Menurut artikel pihak ketiga yang merangkum juknis: WNI, punya NISN aktif terdaftar di Verval PD, siswa aktif tahun ajaran 2025/2026, surat keterangan sehat dokter (maksimal 7 hari sebelum lomba), punya BPJS Kesehatan/asuransi kesehatan aktif, nilai rata-rata Bahasa Indonesia dan Matematika minimal 65, bukan juara 1-3 O2SN nasional tahun sebelumnya di cabang yang sama, dan membawa surat tugas/rekomendasi kepala sekolah.', NULL, 'Belum dicantumkan di sumber resmi', 'https://pusatprestasinasional.kemdikbud.go.id', 'https://pusatprestasinasional.kemdikbud.go.id', NULL, NULL, NULL, NULL, 'https://www.kemendikdasmen.go.id/siaran-pers/16052-o2sn-2026-merayakan-talenta-dan-semangat-sportivitas-murid ; https://www.goodnewsfromindonesia.id/2026/03/13/syarat-o2sn-2026-resmi-rilis-pendaftaran-dibuka-mulai-hari-ini', '2026-12-20', 'terverifikasi'),
(32, 'opsi', 'lomba', 18, 'OPSI', 'Olimpiade Penelitian Siswa Indonesia (OPSI) 2026', '2026', 'Bidang Penelitian/Riset | Individu atau Tim', 'Online & Offline (proposal dan laporan online; final nasional di Tangerang Selatan, Banten)', 'campuran', NULL, 'Belum dicantumkan di sumber resmi', NULL, 'sains-teknologi', NULL, '2026-03-07', 'assets/img/thumb/thumb-opsi.jpg', 'assets/img/thumb/thumb-opsi.jpg', 'Olimpiade riset untuk siswa SMP/MTs dan SMA/MA/SMK yang diselenggarakan Kemendikdasmen lewat Puspresnas. Edisi 2026 selesai dengan final di Tangerang Selatan pada 24â€“30 September 2026.', 'Uang pembinaan: SMP/MTs emas Rp15 juta, perak Rp10 juta, perunggu Rp5 juta; SMA/MA/SMK/MAK emas Rp25 juta, perak Rp20 juta, perunggu Rp15 juta. Peraih medali berpeluang ikut pembinaan ajang internasional, program Bina Talenta Indonesia, mendaftar Beasiswa Talenta Indonesia (S1 dalam/luar negeri), dan jalur masuk kuliah berbasis prestasi. Informasi sertifikat gratis belum dicantumkan.', 'SMP/MTs: IPA, Ilmu Pengetahuan Terapan, IPS. SMA/MA/SMK/MAK: Fisika Terapan dan Rekayasa (FTR), Ilmu Sosial dan Humaniora (ISH), Matematika Sains dan Teknologi (MST).', 'Siswa jenjang SMP/MTs atau SMA/MA/SMK/MAK/sederajat; memilih satu bidang. Proposal maksimal 8 halaman (di luar sampul dan lampiran), berformat PDF di bawah 5 MB, belum pernah diikutkan di lomba sejenis, bebas plagiarisme, dan memerlukan kelayakan etik bila melibatkan manusia, hewan, atau bahan berbahaya. Penggunaan AI untuk menulis proposal dan laporan tidak diperbolehkan, kecuali sebatas mencari ide awal.', 'Jumlah anggota tim dan peran guru pembimbing tidak ditemukan di sumber yang dibuka; cek juknis resmi.', 'Belum dicantumkan di sumber resmi', 'https://pusatprestasinasional.kemdikbud.go.id', 'https://pusatprestasinasional.kemdikbud.go.id', NULL, NULL, NULL, NULL, 'https://www.kemendikdasmen.go.id/siaran-pers/16236-dari-opsi-2026-kemendikdasmen-tumbuhkan-budaya-riset-dan-inovasi-berkelanjutan ; https://pojoksatu.id/edugov/opsi-2026-sma-sederajat-ini-bidang-lomba-syarat-khusus-hingga-mekanisme-penilaian', '2026-12-20', 'terverifikasi'),
(33, 'lkssmk', 'lomba', 18, 'LKS SMK', 'Lomba Kompetensi Siswa (LKS) Pendidikan Menengah 2026', '2026', 'Bidang Kompetensi Vokasi | Individu (sebagian bidang berkelompok)', 'Online & Offline (hybrid; pembukaan di Depok, Jawa Barat)', 'campuran', NULL, 'Belum dicantumkan di sumber resmi', NULL, 'sains-teknologi', NULL, NULL, 'assets/img/thumb/thumb-lkssmk.jpg', 'assets/img/thumb/thumb-lkssmk.jpg', 'Lomba kompetensi vokasi nasional Kemendikdasmen yang kini bernama LKS Pendidikan Menengah (LKS Dikmen) dan terbuka untuk SMK serta SMA. Edisi 2026 berlangsung 27 Juliâ€“1 Agustus 2026 dan sudah selesai.', 'Hadiah/medali LKS 2026 tidak dicantumkan di sumber yang dibuka. Sumber pihak ketiga menyebut pemenang berpeluang lanjut ke WorldSkills Asia dan WorldSkills Competition. Informasi sertifikat gratis belum dicantumkan.', '37 bidang lomba (mengacu kategori WorldSkills dan kebutuhan industri) ditambah 1 eksibisi kecerdasan artifisial. Daftar lengkap bidang tidak ditemukan di sumber yang dibuka.', 'Menurut ringkasan juknis dari blog pihak ketiga: siswa aktif SMK atau SMA kelas XI, XII, atau XIII (XIII untuk SMK 4 tahun); sudah menjuarai LKS tingkat provinsi (bukti sertifikat dan SK penetapan); belum pernah ikut LKS nasional sebelumnya; punya NISN dan terdaftar di Dapodik. Tiap bidang bisa punya syarat tambahan di deskripsi teknisnya.', 'Sebagian besar bidang individu; ketentuan tim per bidang tidak ditemukan di sumber yang dibuka (lihat deskripsi teknis tiap bidang).', 'Belum dicantumkan di sumber resmi', 'https://smk.pusatprestasinasional.kemdikbud.go.id/lks', 'https://smk.pusatprestasinasional.kemdikbud.go.id/lks', NULL, NULL, NULL, NULL, 'https://www.kemendikdasmen.go.id/siaran-pers/15868-perjuangan-mewujudkan-mimpi-kisah-finalis-lks-tahun-2026 ; https://www.komunitasbelajar.id/2026/03/juknis-lomba-kompetensi-siswa-lks-sma.html', '2026-12-20', 'terverifikasi'),
(34, 'ksm', 'lomba', 13, 'KSM / OMI', 'Olimpiade Madrasah Indonesia (OMI) 2026 â€” Bidang Sains dan Riset (penerus Kompetisi Sains Madrasah)', '2026', 'Bidang Sains dan Riset | Individu (sains); individu atau kelompok maks. 3 orang (riset)', 'Online & Offline (seleksi berbasis komputer; final nasional di Asrama Haji Pondok Gede, Jakarta Timur)', 'campuran', NULL, 'Belum dicantumkan di sumber resmi', NULL, 'sains-teknologi', '2026-08-27', '2026-09-02', 'assets/img/thumb/thumb-ksm.jpg', 'assets/img/thumb/thumb-ksm.jpg', 'Sejak 2025 Kompetisi Sains Madrasah (KSM) digabung dengan Madrasah Young Researcher Supercamp (MYRES) menjadi Olimpiade Madrasah Indonesia (OMI) milik Kemenag. Edisi 2026 sudah selesai, final nasional di Asrama Haji Pondok Gede, Jakarta.', 'Medali OMI Sains 2026: 55 emas, 110 perak, dan 165 perunggu untuk 330 pelajar dari 34 provinsi. Hadiah uang tidak disebut di sumber yang dibuka. Dirjen Pendis menyebut juara OMI berpeluang diterima di perguruan tinggi bereputasi. Informasi sertifikat gratis belum dicantumkan.', 'Sains: MI/SD (Matematika, IPAS); MTs/SMP (Matematika, IPA, IPS); MA/SMA (Matematika, Biologi, Fisika, Kimia, Ekonomi, Geografi), semuanya terintegrasi. Riset (MTs/MA): Ekoteologi, SDGs, Transformasi Digital untuk Pembangunan Nasional.', 'Menurut ringkasan Tirto atas juknis: siswa SD/MI kelas Vâ€“VI, SMP/MTs kelas VIIâ€“VIII (tertulis juga \'XI\', kemungkinan salah ketik), dan SMA/MA kelas Xâ€“XII tahun pelajaran 2026/2027; satu peserta hanya boleh satu bidang. Jalur riset untuk MTs kelas VIIâ€“VIII dan MA kelas Xâ€“XI.', 'Jalur sains individu. Jalur riset: mendaftar sendiri atau berkelompok maksimal 3 orang; peran pembimbing tidak ditemukan.', 'Belum dicantumkan di sumber resmi', 'https://omi.kemenag.go.id', 'https://omi.kemenag.go.id', NULL, NULL, NULL, NULL, 'https://rm.id/baca-berita/nasional/323979/omi-kemenag-2026-ini-daftar-bidang-lomba-dan-jadwal-lengkap-seleksi ; https://tirto.id/bentuk-tes-omi-kemenag-2026-bidang-sains-jumlah-soal-hBY2 ; https://tirto.id/link-unduh-juknis-omi-riset-2026-dan-3-tema-besar-hBX8 ; https://www.inews.id/news/nasional/15474-siswa-berebut-484-tiket-ke-olimpiade-madrasah-indonesia ; https://pojoksatu.id/edugov/juara-omi-2026-berpeluang-masuk-kampus-bereputasi-ini-daftarnya ; https://disway.id/read/980859/disway.id ; https://rm.id/baca-berita/government-action/336338/menag-tutup-omi-2026-apresiasi-prestasi-dan-pemerataan-madrasah ; https://ambon.antaranews.com/berita/229003/kompetisi-sains-madrasah-2024-dipusatkan-di-ternate-ditutup', '2026-12-20', 'terverifikasi'),
(35, 'kmipn', 'lomba', 19, 'KMIPN', 'Kompetisi Mahasiswa Informatika Politeknik Nasional (KMIPN) VIII 2026', '2026 (KMIPN VIII)', 'Bidang Informatika/TIK Vokasi | Tim (2-3 orang)', 'Online & Offline (final hybrid, Makassar)', 'campuran', 100008, 'Rp100.008', NULL, 'sains-teknologi', '2026-06-06', '2026-07-11', 'assets/img/thumb/thumb-kmipn.jpg', 'assets/img/thumb/thumb-kmipn.jpg', 'Kompetisi karya TIK tingkat nasional khusus mahasiswa politeknik, dengan delapan kategori mulai dari hackathon sampai keamanan siber. Edisi VIII 2026 dipegang Politeknik Negeri Ujung Pandang sebagai tuan rumah.', 'Hadiah, medali, dan status sertifikat belum dicantumkan di sumber yang dibaca. Hasil edisi 2026 menunjukkan ada gelar juara 1-3 per kategori dan Juara Utama per bidang, tetapi nilai hadiahnya tidak disebut.', 'Delapan kategori: Hackathon; Keamanan Siber; E-Government; Perencanaan Bisnis Bidang TIK; Animasi; Internet of Things (IoT); Cipta Inovasi di Bidang TIK; Pengembangan Aplikasi Permainan.', 'Mahasiswa aktif politeknik di Indonesia, dibuktikan dengan KTM yang masih berlaku atau surat keterangan aktif kuliah. Karya orisinal, belum pernah diikutkan lomba lain, bebas plagiarisme, dan tidak memuat unsur SARA, pornografi, atau kriminal.', 'Tim berisi 2-3 mahasiswa dengan satu ketua. Semua anggota berasal dari politeknik yang sama dan tiap orang hanya boleh ikut satu kategori. Data dosen pembimbing diisi saat melengkapi data tim.', 'Panduan mencantumkan biaya pendaftaran Rp100.008 yang dibayar lewat transfer ke rekening resmi panitia (nomor rekening ada di panduan resmi; cocokkan dulu dengan situs kmipn.poliupg.ac.id sebelum transfer). Sumber tidak menyatakan ada atau tidaknya pungutan lain.', 'https://kmipn.poliupg.ac.id/', 'https://kmipn.poliupg.ac.id/', 'kmipn@poliupg.ac.id', '@kmipn2026_pnup', NULL, NULL, 'https://kmipn.poliupg.ac.id/storage/dokumen/djM2XEQphH9S2Qqkjh35Md7WhYyYGnRQKOWNwVCx.pdf ; https://kmipn.poliupg.ac.id/ ; https://poliupg.ac.id/berita/read/2026/06/07/1884/pnup-tuan-rumah-kmipn-viii-2026-ajang-bergengsi-informatika-politeknik-nasional-resmi-dibuka?topik=academic ; https://teknikkomputer.polsri.ac.id/politeknik-negeri-ujung-pandang-resmi-buka-pendaftaran-kmipn-viii-2026-wadah-inovasi-mahasiswa-informatika-se-indonesia/ ; https://masuk-ptn.com/artikel/detail/polban-juara-umum-deretan-politeknik-peraih-rank-30-besar-dalam-kmipn-viii-2026', '2026-12-20', 'terverifikasi'),
(36, 'onmipa', 'lomba', 3, 'ON MIPA-PT', 'Olimpiade Nasional Matematika dan Ilmu Pengetahuan Alam Perguruan Tinggi (ONMIPA-PT)', '2026', 'Bidang MIPA (Matematika, Fisika, Kimia, Biologi) | Individu', 'Online & Offline (wilayah daring; nasional di Universitas Airlangga, Surabaya)', 'campuran', 0, 'Gratis', NULL, 'sains-teknologi', '2026-03-10', '2026-04-17', 'assets/img/thumb/thumb-onmipa.jpg', 'assets/img/thumb/thumb-onmipa.jpg', 'Olimpiade tingkat nasional untuk mahasiswa S1/D4 bidang MIPA yang berjenjang dari seleksi kampus, wilayah (daring), hingga final nasional di Universitas Airlangga, Surabaya. Edisi 2026 sudah selesai.', 'Per bidang disediakan 3 medali emas, 5 perak, 7 perunggu, 5 honorable mention, dan penghargaan honorable mention afirmasi. Peserta tingkat nasional mendapat sertifikat. Hadiah uang tidak disebut di sumber. Status sertifikat gratis/berbayar tidak dinyatakan.', 'Empat bidang: Matematika, Fisika, Kimia, Biologi. Tiap PT dapat mengirim maksimal 5 mahasiswa per bidang ke seleksi wilayah; tingkat nasional mengundang hingga 65 peserta per bidang.', 'Mahasiswa aktif S1/D4 terdaftar di PDDikti, maksimal semester 8, dari program studi MIPA atau yang relevan. Mendapat persetujuan pimpinan perguruan tinggi.', 'Individu (bukan tim). Pendaftaran dilakukan melalui panitia/operator kampus.', 'Tidak ada biaya pendaftaran. Biaya tahap nasional (akomodasi, penginapan, transportasi) ditanggung perguruan tinggi pengirim. Sumber tidak menyatakan frasa \'tidak ada pungutan lain\'.', 'https://kompetisicerdas.kemdiktisaintek.go.id/', 'https://kompetisicerdas.kemdiktisaintek.go.id/', 'belmawa.dikti@kemdiktisaintek.go.id', NULL, '126 (Pusat Panggilan Kemdiktisaintek)', 'Jalan Jenderal Sudirman, Gedung D, Lantai 7, Senayan, Jakarta 10270', 'https://kemdiktisaintek.go.id/announcement/article/penawaran-onmipa-pt-2026 ; https://lldikti16.kemdiktisaintek.go.id/wp-content/uploads/2026/03/Panduan_ONMIPA_2026-1.pdf ; https://www.medcom.id/pendidikan/news-pendidikan/akWmXVBN-final-onmipa-2026-adu-otak-mahasiswa-sains-rebut-tiket-olimpiade-ke-bulgaria ; https://simbelmawa.kemdiktisaintek.go.id/portal/', '2026-12-20', 'terverifikasi'),
(37, 'nudc', 'lomba', 3, 'NUDC', 'National University Debating Championship (NUDC)', '2025', 'Bidang Debat Bahasa Inggris (British Parliamentary) | Tim (2 debater + 1 N1 adjudicator)', 'Online & Offline (wilayah daring; nasional di Universitas Jenderal Soedirman, Purwokerto)', 'campuran', NULL, 'Belum dicantumkan di sumber resmi', NULL, 'umum', '2025-08-09', '2025-08-31', 'assets/img/thumb/thumb-nudc.jpg', 'assets/img/thumb/thumb-nudc.jpg', 'Kompetisi debat bahasa Inggris tingkat nasional format British Parliamentary untuk mahasiswa. Seleksi wilayah dilakukan daring, lalu babak nasional luring; edisi 2025 berlangsung di Universitas Jenderal Soedirman, Purwokerto.', 'Tingkat wilayah: sertifikat untuk debater, medali emas/perak/perunggu untuk 15 tim terbaik, dan penghargaan untuk 15 pembicara terbaik. Tingkat nasional: sertifikat peserta, medali, piala, dan bantuan dana pembinaan untuk juara tim, medali dan piala untuk 15 pembicara terbaik, serta penghargaan untuk 10 N1 adjudicator terbaik. Nominal dana pembinaan tidak disebut.', 'Debat bahasa Inggris format British Parliamentary (satu cabang).', 'Debater: WNI, mahasiswa aktif terdaftar di PDDikti (S1 maksimal semester 10, D3 maksimal semester 6, D4 maksimal semester 8), belum bergelar sarjana/diploma, dan wajib mengikuti Seminar on Debating. N1 adjudicator: WNI, mahasiswa aktif atau dosen dengan surat tugas dari pimpinan PT, mengikuti seminar dan akreditasi juri di tingkat nasional.', 'Per tim: 2 debater dan 1 N1 adjudicator. Satu PT maksimal 1 tim NUDC. Peserta tidak boleh mendaftar di NUDC dan KDMI sekaligus, dan anggota tim tidak boleh diganti setelah pendaftaran. N1 adjudicator tidak mengikuti seleksi wilayah.', 'Biaya pendaftaran tidak dicantumkan di bagian panduan yang terbaca.', 'https://simbelmawa.kemdikbud.go.id/nudc-kdmi', 'https://simbelmawa.kemdiktisaintek.go.id/portal/', 'belmawa.dikti@kemdiktisaintek.go.id', NULL, '126 (Pusat Panggilan Kemdiktisaintek)', 'Jalan Jenderal Sudirman, Gedung D, Lantai 7, Senayan, Jakarta 10270', 'https://simbelmawa.kemdiktisaintek.go.id/portal/panduan-nudc-dan-kdmi-2025/ ; https://lp2m.umubuton.ac.id/wp-content/uploads/2025/07/Panduan-NUDC-KDMI-2025-PUBLISH.pdf ; https://www.itera.ac.id/en/selamat-tim-mahasiswa-itera-melaju-ke-kompetisi-debat-tingkat-nasional/ ; https://pusatprestasinasional.kemdikbud.go.id/uploads/lampiran/Pedoman%20NUDC%202024%20Rilis.pdf', '2026-12-20', 'terverifikasi'),
(38, 'kdmi', 'lomba', 3, 'KDMI', 'Kompetisi Debat Mahasiswa Indonesia (KDMI)', '2025', 'Bidang Debat Bahasa Indonesia (British Parliamentary) | Tim (2 debater + 1 N1 adjudicator)', 'Online & Offline (wilayah daring; nasional di Universitas Jenderal Soedirman, Purwokerto)', 'campuran', NULL, 'Belum dicantumkan di sumber resmi', NULL, 'umum', '2025-08-09', '2025-08-31', 'assets/img/thumb/thumb-kdmi.jpg', 'assets/img/thumb/thumb-kdmi.jpg', 'Kompetisi debat mahasiswa berbahasa Indonesia format British Parliamentary tingkat nasional. Seleksi wilayah daring, lalu babak nasional luring; edisi 2025 bertuan rumah Universitas Jenderal Soedirman, Purwokerto.', 'Tingkat wilayah: sertifikat, medali emas/perak/perunggu untuk 15 tim terbaik, dan penghargaan 15 pembicara terbaik. Tingkat nasional: sertifikat peserta, medali, piala, dan bantuan dana pembinaan untuk juara tim; medali dan piala untuk 15 pembicara terbaik; penghargaan untuk 10 N1 adjudicator terbaik. Nominal tidak disebut.', 'Debat bahasa Indonesia format British Parliamentary (satu cabang).', 'Debater: WNI, mahasiswa aktif terdaftar di PDDikti (S1 maksimal semester 10, D3 maksimal semester 6, D4 maksimal semester 8), belum bergelar sarjana/diploma, dan wajib ikut Seminar on Debating. N1 adjudicator: WNI, mahasiswa aktif atau dosen dengan surat tugas pimpinan PT.', 'Per tim: 2 debater dan 1 N1 adjudicator. Satu PT maksimal 1 tim KDMI. Peserta tidak boleh terdaftar di NUDC dan KDMI sekaligus, dan anggota tim tidak boleh diganti setelah pendaftaran.', 'Biaya pendaftaran tidak dicantumkan di bagian panduan yang terbaca.', 'https://simbelmawa.kemdikbud.go.id/nudc-kdmi', 'https://simbelmawa.kemdiktisaintek.go.id/portal/', 'belmawa.dikti@kemdiktisaintek.go.id', NULL, '126 (Pusat Panggilan Kemdiktisaintek)', 'Jalan Jenderal Sudirman, Gedung D, Lantai 7, Senayan, Jakarta 10270', 'https://simbelmawa.kemdiktisaintek.go.id/portal/panduan-nudc-dan-kdmi-2025/ ; https://lp2m.umubuton.ac.id/wp-content/uploads/2025/07/Panduan-NUDC-KDMI-2025-PUBLISH.pdf ; https://www.itera.ac.id/en/selamat-tim-mahasiswa-itera-melaju-ke-kompetisi-debat-tingkat-nasional/ ; https://pusatprestasinasional.kemdikbud.go.id/uploads/lampiran/Pedoman%20NUDC%202024%20Rilis.pdf ; https://pusatprestasinasional.kemdikbud.go.id/uploads/lampiran/Pedoman%20KDMI%202024%20Rilis.pdf', '2026-12-20', 'terverifikasi'),
(39, 'kri', 'lomba', 3, 'KRI', 'Kontes Robot Indonesia (KRI)', '2026', 'Bidang Robotika (Divisi KRAI 2026) | Tim (maks. 6 mahasiswa + 1 dosen pembimbing)', 'Online & Offline (seleksi daring; nasional di Universitas Jember, Jawa Timur)', 'campuran', NULL, 'Belum dicantumkan di sumber resmi', NULL, 'sains-teknologi', '2026-04-24', '2026-06-05', 'assets/img/thumb/thumb-kri.jpg', 'assets/img/thumb/thumb-kri.jpg', 'Kontes robot tingkat nasional dari Belmawa. Pada edisi 2026 yang dibuka hanya divisi Kontes Robot ABU Indonesia (KRAI), dan juaranya mewakili Indonesia di ABU Robocon 2026 di Hong Kong.', 'Panduan menyebut penghargaan untuk tim pemenang dan penghargaan khusus yang ditentukan panitia; peserta KRAI Tingkat Nasional mendapat sertifikat peserta. Nominal hadiah dan jenis medali tidak disebut. Biaya pembuatan robot, konsumsi, transportasi, dan akomodasi tidak ditanggung panitia.', 'Edisi 2026 hanya satu divisi: Kontes Robot ABU Indonesia (KRAI).', 'Mahasiswa aktif terdaftar di PDDikti dengan KTM berlaku. Perguruan tinggi terdaftar di PDDikti dan menyertakan surat pengantar persetujuan pimpinan PT. Satu PT hanya boleh mengirim 1 tim.', 'Maksimal 6 mahasiswa (pit crew sudah termasuk) dan 1 dosen pembimbing. 1 tim per perguruan tinggi, nama tim maksimal 15 huruf, membawa 2 robot (R1 dan R2).', 'Biaya pendaftaran tidak disebut di panduan. Panduan menyatakan panitia tidak menyediakan konsumsi, transportasi, akomodasi, maupun bantuan biaya pembuatan robot; pembiayaan berasal dari DIPA Direktorat Pembelajaran dan Kemahasiswaan, anggaran PT, sponsor, dan sumber lain.', 'https://kontesrobotindonesia.id', 'https://kontesrobotindonesia.id', 'belmawa.dikti@kemdiktisaintek.go.id', NULL, '126 (Pusat Panggilan Kemdiktisaintek)', 'Jl. Jenderal Sudirman, Gedung D, Senayan, Jakarta 10270', 'https://kemahasiswaan.unand.ac.id/images/documents/Buku%20Panduan%20KRI%202026.pdf ; https://kemahasiswaan.unand.ac.id/index.php/layanan/informasi-ajang-talenta/107-informasi-kontes-robot-indonesia-kri-2026 ; https://simbelmawa.kemdiktisaintek.go.id/portal/kontes-robot-abu-indonesia-krai-tingkat-nasional-tahun-2026-siap-digelar-di-universitas-jember/ ; https://simbelmawa.kemdiktisaintek.go.id/portal/its-juara-krai-tingkat-nasional-2026-wakili-indonesia-pada-abu-robocon-2026-di-hong-kong/', '2026-12-20', 'terverifikasi'),
(40, 'lidm', 'lomba', 3, 'LIDM', 'Lomba Inovasi Digital Mahasiswa (LIDM)', '2026 (LIDM VII)', 'Bidang Inovasi Digital Pendidikan | Tim (3-4 mahasiswa + 1 dosen pembimbing)', 'Online & Offline (seleksi daring; final luring di Universitas Katolik Parahyangan, Bandung)', 'campuran', NULL, 'Belum dicantumkan di sumber resmi', NULL, 'sains-teknologi', '2026-05-19', '2026-07-19', 'assets/img/thumb/thumb-lidm.jpg', 'assets/img/thumb/thumb-lidm.jpg', 'Lomba inovasi digital untuk pendidikan dengan lima divisi (teknologi, pembelajaran, video, poster, dan microteaching digital). Edisi VII 2026 sudah selesai, final di Bandung.', 'Juara I medali emas, Juara II medali perak, Juara III medali perunggu, Juara Harapan sertifikat, serta penghargaan Tim Inspiratif. Tidak ada dana pembinaan yang disebut; status sertifikat gratis tidak dinyatakan.', 'Lima divisi: Inovasi Teknologi Digital Pendidikan (ITDP); Inovasi Pembelajaran Digital Pendidikan (IPDP); Video Digital Pendidikan (VDP); Poster Digital Pendidikan (PDP); Microteaching Digital Pendidikan (MDP).', 'Mahasiswa aktif program sarjana, sarjana terapan, atau D3 yang terdaftar di PDDikti, dari PT yang terdaftar di PDDikti. Hasil uji similaritas maksimal 25% dan wajib ada pernyataan transparansi penggunaan AI. Finalis wajib melampirkan minimal satu Surat Pencatatan Ciptaan (HKI).', 'Tim 3-4 mahasiswa dengan satu dosen pembimbing aktif ber-NUPTK di PDDikti. Satu dosen maksimal membimbing 5 tim; satu mahasiswa maksimal ikut 2 tim dan hanya boleh menjadi ketua di 1 tim. Kuota PT mengikuti klaster (Lampiran 9).', 'Biaya pendaftaran tidak dicantumkan di bagian panduan yang terbaca.', 'https://kompetisicerdas.kemdiktisaintek.go.id/', 'https://kompetisicerdas.kemdiktisaintek.go.id/', 'belmawa.dikti@kemdiktisaintek.go.id', NULL, '126 (Pusat Panggilan Kemdiktisaintek)', 'Jalan Jenderal Sudirman, Gedung D, Lantai 7, Senayan, Jakarta', 'https://kemahasiswaan.unand.ac.id/images/documents/Panduan-LIDM-VII-2026.pdf ; https://masuk-ptn.com/artikel/detail/uny-juara-umum-deretan-kampus-ini-berhasil-raih-juara-di-lomba-inovasi-digital-mahasiswa-2026 ; https://simbelmawa.kemdiktisaintek.go.id/portal/', '2026-12-20', 'terverifikasi'),
(41, 'compfest', 'lomba', 20, 'COMPFEST 18', 'COMPFEST 18 Competition', '2026 (COMPFEST 18)', 'Bidang Teknologi Informasi (pemrograman, data, AI, keamanan siber, game) | Tim', 'Online & Offline (penyisihan terjadwal daring; babak final/hackathon 26-27 September 2026, lokasi belum terverifikasi)', 'campuran', NULL, 'Belum dicantumkan di sumber resmi', NULL, 'sains-teknologi', '2026-06-17', '2026-07-18', 'assets/img/thumb/thumb-compfest.jpg', 'assets/img/thumb/thumb-compfest.jpg', 'Rangkaian kompetisi IT tahunan yang dijalankan mahasiswa Fakultas Ilmu Komputer Universitas Indonesia, sebagai bagian dari COMPFEST. Edisi 2026 memuat beberapa cabang, antara lain AI, data, pemrograman kompetitif, CTF, dan game.', 'Hadiah uang per cabang (tertulis di situs resmi). AI Innovation Challenge dan Data Analytics Dash: Champion Rp7.000.000, Runner Up 1 Rp4.500.000, Runner Up 2 Rp2.500.000; AIC juga punya Student Award Rp1.000.000 dan DAD punya 2 Honorable Mention masing-masing Rp800.000. Capture the Flag: Rp7.000.000 / Rp4.500.000 / Rp2.500.000 plus 2 Honorable Mention masing-masing Rp1.000.000. Indie Game Ignite: Indie Game of the Year Rp7.000.000, Audience Favourite Rp1.250.000, kategori Best Artistic, Best Narrative, Best Game Design, dan Student Award masing-masing Rp1.000.000; IGI Game Jam: Rp500.000 / Rp350.000 / Rp150.000. Informasi sertifikat dan hadiah cabang lain belum terverifikasi.', 'AI Innovation Challenge (AIC); Data Analytics Dash (DAD); Senior Competitive Programming Contest (CPC); Capture the Flag (CTF); Indie Game Ignite (IGI) beserta IGI Game Jam. Software Engineering Academy adalah program Academy COMPFEST, bukan cabang Competition, dan detail edisi 2026-nya tidak ditemukan.', 'Rincian syarat per cabang (usia, jenjang, peserta lintas institusi, penggunaan LLM) ada di FAQ dan guidebook tiap cabang, tetapi jawabannya tidak tampil pada halaman yang bisa dibaca. Indie Game Ignite disebut terbuka untuk pemula maupun profesional, dan IGI Game Jam terbuka dari pelajar hingga developer profesional.', 'Belum dicantumkan di halaman cabang yang bisa dibaca. Cek guidebook tiap cabang (mis. compfest.link/GuidebookCTFCF18, compfest.link/GuidebookDADCF18, compfest.link/GuidebookIGICF18).', 'Halaman cabang memuat pertanyaan FAQ tentang biaya pendaftaran, tetapi jawabannya tidak terbaca. Nominal biaya belum dapat dipastikan; periksa guidebook atau tanyakan ke panitia.', 'https://compfest.id/competition', 'https://compfest.id', NULL, NULL, NULL, NULL, 'https://compfest.id/competition/aic ; https://compfest.id/competition/dad ; https://compfest.id/competition/ctf ; https://compfest.id/competition/igi', '2026-12-20', 'terverifikasi'),
(42, 'hology', 'lomba', 21, 'Hology 9.0', 'HOLOGY 9.0 (House of Technology)', '2026 (Hology 9.0)', 'Bidang Teknologi Informasi (pengembangan aplikasi, game, CTF, riset IoT, bisnis TI) | Individu/Tim', 'Malang (final di Fakultas Ilmu Komputer, Universitas Brawijaya)', 'dalam_negeri', NULL, 'Belum dicantumkan di sumber resmi', NULL, 'sains-teknologi', '2026-08-04', '2026-09-07', 'assets/img/thumb/thumb-hology.jpg', 'assets/img/thumb/thumb-hology.jpg', 'Kompetisi teknologi tahunan dari Fakultas Ilmu Komputer Universitas Brawijaya dengan beberapa cabang: Holopaper, Holobiz, Holohack, Hologame, Holox, dan Holodev. Edisi 9.0 sudah selesai pada Oktober 2026.', 'Hadiah Holopaper: Juara 1 Rp1.500.000, Juara 2 Rp1.000.000, Juara 3 Rp750.000. Hadiah cabang lain dan kepastian sertifikat belum dicantumkan di sumber yang bisa dibuka.', 'Holopaper (karya tulis ilmiah / proposal inovasi berbasis IoT); Holobiz; Holohack; Hologame; Holox; Holodev.', 'Belum dicantumkan di sumber resmi yang bisa dibaca. Syarat per cabang perlu dicek di guidebook di hology.ub.ac.id.', 'Belum dicantumkan di sumber resmi yang bisa dibaca; ketentuan berbeda tiap cabang.', 'Biaya pendaftaran tidak tercantum pada halaman yang bisa dibaca. Halaman Holopaper hanya menyebut jadwal Early Bird dan Reguler Batch 1 dan 2, yang mengisyaratkan ada tahapan pendaftaran bertingkat.', 'https://hology.ub.ac.id/competitions', 'https://hology.ub.ac.id', NULL, NULL, NULL, 'Fakultas Ilmu Komputer, Universitas Brawijaya, Malang', 'https://hology.ub.ac.id/competitions/holopaper ; https://www.unsulbarnews.com/mahasiswa-informatika-unsulbar-raih-juara-harapan-ii-di-hology-9-0 ; https://www.its.ac.id/it/?p=4818 ; https://cs.upi.edu/v2/news/perolehan-dua-tim-final-dari-departemen-pendidikan-ilmu-komputer-pada-lomba-hology', '2026-12-20', 'terverifikasi'),
(43, 'nasaspace', 'lomba', 22, 'NASA Space Apps 2026', 'NASA International Space Apps Challenge 2026', '2026', 'Bidang Sains Antariksa & Teknologi (hackathon global) | Individu/Tim (maks. 6 orang)', 'Online (Universal Event virtual) & Local Event tatap muka/virtual di berbagai kota', 'online', 0, 'Gratis', NULL, 'sains-teknologi', '2026-08-26', '2026-11-15', 'assets/img/thumb/thumb-nasaspace.jpg', 'assets/img/thumb/thumb-nasaspace.jpg', 'Hackathon global NASA selama dua hari yang mengajak peserta memecahkan tantangan berbasis data sains NASA. Edisi 2026 berlangsung 14-15 November 2026 dan terbuka untuk semua usia.', 'Peserta yang mengirim proyek mendapat sertifikat partisipasi di profil akun. Proyek terbaik dinilai untuk Honorable Mention, Global Finalist, dan Global Winner; Global Winner diundang ke showcase virtual awal 2027. Nilai hadiah uang tidak disebutkan di sumber resmi.', 'Tantangan berbasis data NASA; peserta memilih satu tantangan per tim (daftar tantangan ada di situs resmi).', 'Terbuka untuk semua usia dan tingkat pengalaman. Peserta di bawah 18 tahun harus didaftarkan orang tua atau wali dan didampingi selama acara. Acara lokal dapat memiliki syarat tambahan.', 'Maksimal 6 anggota; satu orang hanya di satu tim, dan satu tim hanya mengerjakan satu tantangan. Agar memenuhi syarat penilaian global, minimal 1 orang untuk Local Event dan minimal 2 orang untuk Universal Event.', 'Gratis. Situs resmi menyatakan bahwa jika ada pihak yang meminta bayaran untuk ikut serta, jangan dibayar dan laporkan ke alamat yang tercantum di halaman FAQ.', 'https://www.spaceappschallenge.org/2026/', 'https://www.spaceappschallenge.org/2026/', NULL, NULL, NULL, NULL, 'https://www.spaceappschallenge.org/2026/ ; https://www.spaceappschallenge.org/resources/participant-faqs/', '2026-12-20', 'terverifikasi'),
(44, 'garudamuda', 'lomba', 28, 'Garuda Muda Poster', 'Lomba Desain Poster Nasional Garuda Muda 2027 (FIKTIF â€” CONTOH SCAM)', '2027', 'Bidang Seni & Desain | Individu', 'Online', 'online', 75000, 'Rp75.000 + biaya sertifikat cetak Rp50.000 (tidak disebut di awal â€” CONTOH TANDA BAHAYA)', NULL, 'seni-desain', '2027-01-01', '2027-01-16', 'assets/img/thumb/thumb-garudamuda.jpg', 'assets/img/thumb/thumb-garudamuda.jpg', 'Contoh lomba bergaya penipuan: hadiah sangat besar, biaya sertifikat tersembunyi, dan jumlah pemenang tidak rasional.', 'Klaim: total hadiah Rp100.000.000 dan 300 pemenang (tidak masuk akal).', 'Desain poster bertema \'Indonesia Emas\'', 'Pelajar dan mahasiswa, wajib follow 10 akun media sosial dan membagikan poster lomba ke 20 grup.', NULL, 'Pendaftaran Rp75.000; sertifikat cetak Rp50.000 diumumkan setelah pemenang ditentukan.', 'https://bit.ly.example/garudamuda', 'https://bit.ly.example/garudamuda', NULL, '@garudamuda.creative', '0813-0000-0000 (contoh)', NULL, '(program fiktif)', '2026-12-20', 'ditolak'),
(45, 'nusantarainovasi', 'lomba', 29, 'Nusantara Cup', 'Kompetisi Inovasi Pelajar Nusantara Cup 2027 (FIKTIF)', '2027', 'Bidang Sains & Inovasi | Tim (2-4 orang)', 'Online', 'online', 50000, 'Rp50.000 per tim', NULL, 'sains-teknologi', '2027-01-26', '2027-03-02', 'assets/img/thumb/thumb-nusantarainovasi.jpg', 'assets/img/thumb/thumb-nusantarainovasi.jpg', 'Lomba inovasi fiktif berstatus menunggu verifikasi: informasi lengkap tetapi belum ada konfirmasi independen.', 'Uang pembinaan juara 1â€“3 (nominal contoh) dan e-sertifikat.', 'Inovasi teknologi tepat guna', 'Pelajar SMP/SMA, tim 2â€“4 orang dari sekolah yang sama.', '2â€“4 anggota, satu sekolah, wajib 1 guru pendamping.', 'Rp50.000 per tim melalui rekening atas nama panitia (rekening lembaga belum diverifikasi).', 'https://nusantarainovasi.example.com/daftar', 'https://nusantarainovasi.example.com', 'panitia@nusantarainovasi.example.com', '@nusantara.inovasi', NULL, NULL, '(program fiktif)', '2026-12-20', 'menunggu');

-- --------------------------------------------------------

--
-- Struktur dari tabel `program_deskripsi`
--

CREATE TABLE `program_deskripsi` (
  `id` int NOT NULL,
  `id_program` int NOT NULL,
  `urutan` tinyint NOT NULL,
  `teks` text COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `program_deskripsi`
--

INSERT INTO `program_deskripsi` (`id`, `id_program`, `urutan`, `teks`) VALUES
(1, 1, 1, 'Beasiswa LPDP merupakan program pendanaan pendidikan tinggi resmi yang dikelola oleh Lembaga Pengelola Dana Pendidikan (LPDP) di bawah Kementerian Keuangan Republik Indonesia. Program ini bertujuan menyiapkan pemimpin dan profesional Indonesia masa depan melalui studi lanjut pada bidang-bidang strategis nasional.'),
(2, 1, 2, 'Melalui jalur Dalam Negeri, putra-putri Indonesia dapat melanjutkan pendidikan jenjang S2 maupun S3 di berbagai perguruan tinggi unggulan di tanah air dengan cakupan pembiayaan pendidikan dan biaya hidup yang menyeluruh.'),
(3, 2, 1, 'Beasiswa Unggulan Masyarakat Berprestasi diselenggarakan oleh Pusat Layanan Pembiayaan Pendidikan (Puslapdik) Kemendikdasmen RI. Program ini ditujukan bagi mahasiswa baru maupun mahasiswa aktif (on-going) di perguruan tinggi dalam negeri yang memiliki rekam jejak prestasi tingkat nasional atau internasional.'),
(4, 2, 2, 'Beasiswa ini mendukung peningkatan kualitas sumber daya manusia Indonesia agar mampu berkontribusi aktif dalam pembangunan nasional setelah menyelesaikan studi.'),
(5, 3, 1, 'Beasiswa Hafizah dan Hafiz merupakan salah satu program beasiswa yang diselenggarakan oleh Universitas Islam Indonesia bagi calon mahasiswa yang memiliki kemampuan menghafal Al-Qur\'an. Program ini bertujuan memberikan kesempatan kepada para penghafal Al-Qur\'an untuk melanjutkan pendidikan tinggi di UII sekaligus mengembangkan potensi akademik dan spiritual.'),
(6, 3, 2, 'Program ini memiliki dua kategori penerima, yaitu penghafal Al-Qur\'an 15 juz dan 30 juz. Seleksi dilakukan melalui pemeriksaan dokumen, ujian hafalan Al-Qur\'an, dan wawancara.'),
(7, 4, 1, 'Beasiswa Santri merupakan program beasiswa yang diselenggarakan oleh Universitas Islam Indonesia untuk memberikan kesempatan kepada calon mahasiswa berlatar belakang pendidikan pesantren agar dapat melanjutkan pendidikan tinggi. Program ini menggabungkan pendidikan akademik di perguruan tinggi dengan pembinaan keagamaan melalui Pondok Pesantren UII.'),
(8, 4, 2, 'Seleksi beasiswa dilakukan melalui pemeriksaan dokumen dan ujian kompetensi yang meliputi tes potensi akademik, penguasaan Bahasa Arab, Bahasa Inggris, serta wawancara.'),
(9, 5, 1, 'Beasiswa UTG 1 Telkom University merupakan program penerimaan mahasiswa baru melalui jalur Ujian Tulis Gelombang. Program ini ditujukan bagi lulusan SMA, SMK, dan MA yang ingin melanjutkan pendidikan tinggi di Telkom University tahun akademik 2027/2028.'),
(10, 5, 2, 'Seleksi dilakukan melalui ujian online yang mengukur kemampuan akademik peserta. Peserta dengan hasil terbaik memiliki kesempatan memperoleh beasiswa hingga 100% sesuai ketentuan yang berlaku.'),
(11, 5, 3, 'Bentuk bantuan pendidikan yang disediakan Telkom University secara umum mencakup Beasiswa Unggulan berupa pembebasan 100% biaya pendidikan sampai lulus dan Beasiswa Pintar berupa potongan sebagian biaya pendidikan. Penetapan kategori mengikuti keputusan kampus.'),
(12, 6, 1, 'Beasiswa Dana Abadi Universitas Andalas merupakan program bantuan pendidikan yang disediakan untuk mahasiswa di lingkungan Universitas Andalas pada Semester Genap Tahun Akademik 2026/2027.'),
(13, 6, 2, 'Program ini memiliki lima jalur penerimaan, yaitu KIP-K Tidak Eligible, Bina Lingkungan Dosen/Tendik, Bina Lingkungan Anak Nagari, Jalur Prestasi, dan Jalur Aktivis. Masing-masing jalur memiliki kriteria dan dokumen persyaratan yang berbeda.'),
(14, 7, 1, 'KIP Kuliah adalah program bantuan pembiayaan pendidikan tinggi dari pemerintah melalui Kemdiktisaintek. Sasarannya calon mahasiswa yang punya potensi akademik baik tetapi terkendala ekonomi, agar tetap bisa kuliah di perguruan tinggi negeri maupun swasta.'),
(15, 7, 2, 'Pendaftar umumnya lulusan SMA/SMK/sederajat tahun berjalan atau maksimal dua tahun sebelumnya, dan mahasiswa yang sedang aktif kuliah tidak bisa mendaftar. Kelayakan ekonomi dibuktikan lewat kepemilikan KIP, data DTSEN desil 1 sampai 4, tinggal di panti/rumah sosial, atau surat keterangan tidak mampu (SKTM) bagi keluarga dengan penghasilan di bawah UMP provinsi.'),
(16, 7, 3, 'Pendaftaran dilakukan lewat portal resmi dengan membuat akun siswa, lalu memilih jalur seleksi (SNBP, UTBK-SNBT, atau seleksi mandiri PTN/PTS). Setelah diterima di kampus dan data diverifikasi, penetapan penerima dilakukan oleh pemerintah.'),
(17, 8, 1, 'PIP adalah bantuan pendidikan berupa uang tunai untuk siswa dari keluarga miskin atau rentan miskin. Tujuannya meringankan biaya pribadi pendidikan, memperluas akses wajib belajar 13 tahun, dan mencegah siswa putus sekolah karena kesulitan ekonomi. Dasar aturannya adalah Permendikdasmen Nomor 11 Tahun 2026.'),
(18, 8, 2, 'Sifat uniknya: PIP bukan beasiswa yang dilamar sendiri. Orang tua atau siswa tidak perlu mendaftar lewat formulir umum. Sekolah mendata siswa di Dapodik, data itu dicocokkan dengan data kesejahteraan sosial, sekolah dan dinas memverifikasi calon, lalu mengusulkannya lewat aplikasi SIPINTAR. Penerima akhir ditetapkan oleh pusat untuk satu tahun anggaran, dan penerima tahun lalu tidak otomatis diperpanjang.'),
(19, 8, 3, 'Yang berhak adalah warga negara Indonesia yang tercatat sebagai siswa aktif di Dapodik, berusia 5 sampai di bawah 22 tahun (batas usia tidak berlaku bagi penyandang disabilitas), dari keluarga miskin atau rentan miskin. Kelompok prioritas antara lain keluarga DTSEN desil 1-4, anak yatim/piatu, penghuni panti, siswa disabilitas, dan siswa yang berisiko putus sekolah, namun prioritas tidak menjamin terpilih. Siswa atau orang tua cukup memastikan data di sekolah akurat dan dapat mengecek status di pip.kemendikdasmen.go.id dengan NIK dan NISN.'),
(20, 9, 1, 'Djarum Beasiswa Plus adalah program beasiswa berbasis prestasi yang dijalankan Djarum Foundation sejak 1984. Program ini memadukan bantuan dana pendidikan dengan pembinaan soft skills agar penerimanya tumbuh menjadi pemimpin muda yang aktif dan kompetitif.'),
(21, 9, 2, 'Pembinaan mencakup antara lain Character Building, Leadership Development, Nation Building, dan Community Empowerment, serta kegiatan seperti Essay Contest dan International Exposure. Penerima juga masuk ke jaringan Ikatan Alumni Djarum Beasiswa Plus.'),
(22, 9, 3, 'Program dibuka setahun sekali untuk mahasiswa S1/D4 semester 4 dari semua jurusan di perguruan tinggi mitra. Seleksi berjalan bertahap mulai dari pendaftaran online, seleksi administrasi, tes tertulis online, hingga tes tertulis dan wawancara tatap muka.'),
(23, 10, 1, 'TELADAN adalah program beasiswa dan pengembangan kepemimpinan Tanoto Foundation (penerimanya disebut Tanoto Scholars) bagi mahasiswa S1 berprestasi yang peduli pada masyarakat. Program ini berjalan sekitar 3,5 tahun, dari semester 2 sampai semester 8.'),
(24, 10, 2, 'Pesertanya berasal dari 10 universitas mitra: IPB University, ITB, Universitas Brawijaya, Universitas Diponegoro, UGM, Universitas Hasanuddin, Universitas Indonesia, Universitas Mulawarman, Universitas Riau, dan Universitas Sumatera Utara.'),
(25, 10, 3, 'Selain pembiayaan, penerima mendapat pelatihan kepemimpinan, mentoring, magang, dukungan lomba dan riset, serta jaringan alumni. Cohort sebelumnya (2026) dilantik 14 Januari 2026 dengan 176 penerima dari 9.283 pendaftar.'),
(26, 11, 1, 'Beasiswa Bank Indonesia adalah bantuan pendidikan dari bank sentral untuk mahasiswa berprestasi akademik maupun non-akademik dari berbagai daerah dan latar belakang. Penerimanya tergabung dalam komunitas Generasi Baru Indonesia (GenBI) yang mengembangkan kepemimpinan, empati, dan kemampuan komunikasi.'),
(27, 11, 2, 'Berbeda dari beasiswa dengan satu jadwal nasional, penerima diusulkan oleh perguruan tinggi mitra, lalu diwawancarai kantor perwakilan Bank Indonesia setempat, hingga dua kali setahun. Karena itu tanggal, program studi prioritas, dan dokumen dapat berbeda di tiap kampus; ikuti pengumuman kemahasiswaan kampus masing-masing.'),
(28, 11, 3, 'Menurut halaman kerja sama BI, calon penerima adalah mahasiswa aktif minimal semester 3 dengan IPK minimal 3,00, usia maksimal 23 tahun untuk S1/D4 dan 22 tahun untuk D3, bersedia aktif di GenBI, dan diutamakan dari keluarga kurang mampu (SKTM). Bantuan dapat diterima sampai empat semester.'),
(29, 12, 1, 'Beasiswa Pertamina Sobat Bumi adalah program Pertamina Foundation yang mendukung mahasiswa berprestasi dengan kepedulian pada isu sosial, lingkungan, dan energi berkelanjutan. Selain bantuan biaya, penerima mengikuti pembinaan karakter dan kapasitas.'),
(30, 12, 2, 'Pada tahun 2026, program ini menyalurkan beasiswa kepada 680 mahasiswa dari 47 perguruan tinggi di 23 provinsi, terdiri atas skema Sobat Bumi (390), Afirmasi (220), dan Vokasi (70). Pemberitaan juga menyebut Pertamina Foundation menyatukan beasiswanya di bawah nama Beasiswa Pertamina.'),
(31, 12, 3, 'Pelamar mengunggah dokumen dan karya tulis bertema \'Aksi Nyataku Sebarkan Energi Baik untuk Bumi Lestari\' lewat portal pendaftaran online.'),
(32, 13, 1, 'Karya Salemba Empat (KSE) adalah yayasan yang menjalankan beasiswa reguler untuk mahasiswa yang membutuhkan dukungan finansial. Selain bantuan biaya hidup bulanan, penerima mendapat pembinaan seperti pelatihan, kamp kepemimpinan, dan kegiatan sosial, serta jaringan alumni dan mitra.'),
(33, 13, 2, 'Situs resmi KSE menyebut beasiswa reguler untuk mahasiswa S1 minimal semester 2 yang belum menikah, direkomendasikan kampus, dan bersedia mengikuti program KSE; D3, S2, dan S3 tidak termasuk. Pengumuman beberapa kampus untuk edisi 2026/2027 juga menyebut mahasiswa D4, jadi cek ulang jenjang di pengumuman kampus kamu.'),
(34, 13, 3, 'Pendaftaran dilakukan online di situs beasiswa KSE, lalu melewati seleksi administrasi, wawancara, validasi kampus, dan pengumuman akhir. Jadwal pendaftaran pada edisi 2026/2027 berbeda-beda per universitas; ada juga gelombang tambahan November 2026 khusus kelompok tertentu (mahasiswa teknik semester 7 di sepuluh PTN).'),
(35, 14, 1, 'Beasiswa Cendekia BAZNAS (BCB) adalah program BAZNAS RI bersama kampus mitra untuk memperluas akses pendidikan tinggi yang inklusif dan bermutu, terutama bagi mustahik. Dukungannya mencakup biaya kuliah, penelitian, dan pengembangan soft skill. Bidang STEM dan SHARE menjadi prioritas.'),
(36, 14, 2, 'Edisi 2026 untuk jalur Dalam Negeri dan Mahad Aly dibuka di 246 kampus mitra, terdiri dari 8 Kampus Khusus, 183 Kampus Umum, dan 55 Mahad Aly. Penerima mendapat bantuan untuk semester 5 sampai 8.'),
(37, 14, 3, 'Pendaftar harus masuk salah satu kategori khusus: Prestasi, Aktivis, atau Disabilitas. Setelah lolos, penerima mengikuti pembinaan bulanan tentang kepemimpinan dan nilai-nilai keislaman.'),
(38, 15, 1, 'Beasiswa Indonesia Bangkit (BIB) adalah program kolaborasi Kementerian Agama dan LPDP untuk meningkatkan kualitas SDM pendidikan keagamaan lewat studi lanjut S1, S2, dan S3, di dalam maupun luar negeri.'),
(39, 15, 2, 'Edisi 2026 memiliki beberapa jalur. Yang sudah dicek ke buku panduan resmi ada dua: Beasiswa Unggulan Keagamaan (Magister dan Doktor, dalam dan luar negeri) dan Beasiswa PJJ Keagamaan (S1 jarak jauh, kampus UIN Siber Syekh Nurjati Cirebon). Pemberitaan juga menyebut jalur Pesantren (S1-S3), Double Degree, Akselerasi, Targeted, dan Program Magister Lanjut Doktor.'),
(40, 15, 3, 'Seleksi dilakukan lewat platform LPDP terintegrasi dalam tiga tahap: administrasi, asesmen kapasitas akademik dan psikologis, lalu wawancara substansi.'),
(41, 16, 1, 'IISMA adalah program unggulan Ditjen Pendidikan Tinggi (Kemdiktisaintek, sebelumnya Kemendikbudristek) yang membiayai mahasiswa S1 Indonesia belajar selama satu semester (sekitar 16 minggu) di universitas mitra luar negeri. Selain mengambil mata kuliah di luar jurusan, peserta membangun keterampilan lintas budaya dan kepemimpinan.'),
(42, 16, 2, 'Syarat edisi 2024 mencakup mahasiswa aktif di semester 4 atau 6 (S1) atau semester 4 (D3) dan semester 4 atau 6 (D4), IPK minimal 3,0, usia maksimal 24 tahun per 1 Juli 2024, serta skor bahasa Inggris minimum. Calon harus dinominasikan oleh kepala program studi atau jurusan.'),
(43, 16, 3, 'Perhatian untuk pendaftar: pada Mei 2025 pejabat Kemdiktisaintek menyatakan IISMA tidak lagi dibiayai pemerintah, dan Belmawa menyebut program tetap berjalan dengan kampus yang mengelola bersama mitra. Skema dan jadwal edisi 2025 dan 2026 belum bisa dipastikan dari sumber resmi. Karena itu data di sini dipakai sebagai acuan edisi 2024, bukan jadwal yang sedang berjalan.'),
(44, 17, 1, 'Chevening adalah program beasiswa global pemerintah Inggris (FCDO) untuk calon pemimpin masa depan. Penerima belajar satu tahun di program master di universitas UK. Di Indonesia, jaringan alumninya disebut sekitar 2.000 orang.'),
(45, 17, 2, 'Syarat utamanya: WNI, minimal 2.800 jam pengalaman kerja (setidaknya dua tahun) yang diperoleh setelah menyelesaikan S1, dan S1 sudah selesai minimal dua tahun sebelum tenggat. Magang dan kerja sukarela ikut dihitung. Karena itu fresh graduate belum memenuhi syarat.'),
(46, 17, 3, 'Pelamar memilih tiga program master di UK, menulis empat esai (kepemimpinan, membangun relasi, pilihan kuliah, dan rencana karier), dan mengisi dua referee. Penerima wajib kembali ke Indonesia minimal dua tahun setelah studi.'),
(47, 18, 1, 'Australia Awards adalah beasiswa pemerintah Australia (DFAT) untuk calon pemimpin dari negara berkembang, termasuk Indonesia. Untuk intake 2027, WNI dapat melamar studi master (S2) atau PhD (S3) di universitas Australia.'),
(48, 18, 2, 'Edisi ini memprioritaskan pelamar yang berpotensi menjadi agen perubahan bagi pembangunan berkelanjutan Indonesia, terutama bidang ekonomi berkelanjutan, ketahanan iklim, dan institusi yang kuat. Pelamar dari kelompok sasaran kesetaraan (penyandang disabilitas, perempuan dari latar belakang kurang mampu, dan warga provinsi sasaran) didorong mendaftar.'),
(49, 18, 3, 'Penilaian mencakup kemampuan profesional, atribut pribadi, kompetensi akademik, dan potensi memimpin serta berkontribusi. Penerima juga mendapat persiapan akademik dan bahasa Inggris sebelum berangkat.'),
(50, 19, 1, 'Beasiswa MEXT program Undergraduate (Gakubu) adalah beasiswa Pemerintah Jepang untuk lulusan SMA/SMK atau sederajat yang ingin kuliah S1 di Jepang. Edisi 2027 menyiapkan keberangkatan April 2027.'),
(51, 19, 2, 'Penerima menjalani satu tahun sekolah persiapan (bahasa Jepang dan mata pelajaran dasar), lalu kuliah S1 empat tahun; kedokteran lebih lama. Pilihan bidang dibagi menjadi IPS-A, IPS-B, IPA-A, IPA-B, dan IPA-C (kedokteran dan kedokteran gigi).'),
(52, 19, 3, 'Seleksi berupa sistem gugur di Kedutaan Besar Jepang: dokumen, ujian tulis, lalu wawancara. Kandidat yang lolos direkomendasikan ke MEXT untuk seleksi tahap kedua dan pengumuman final.'),
(53, 20, 1, 'Global Korea Scholarship (GKS) adalah beasiswa pemerintah Korea Selatan yang dikelola NIIED. Jalur GKS-U untuk jenjang sarjana mencakup program S1 (1 tahun bahasa Korea + 4-6 tahun kuliah) dan associate degree (1 tahun bahasa + 2-3 tahun). Peserta dengan TOPIK 5 atau 6 dapat dibebaskan dari kursus bahasa.'),
(54, 20, 2, 'Edisi 2027 punya dua jalur: Embassy Track (daftar lewat kedutaan negara masing-masing, seleksi tiga tahap oleh kedutaan, NIIED, dan universitas) dan University Track (daftar langsung ke universitas). Untuk pelamar Indonesia, yang relevan adalah jalur kedutaan.'),
(55, 20, 3, 'Syarat umumnya: pelamar dan kedua orang tua tidak berkewarganegaraan Korea, lahir setelah 1 Maret 2002, dan lulus atau sedang di tahap akhir SMA (atau lulusan D3). Lulusan S1 pada umumnya tidak memenuhi syarat.'),
(56, 21, 1, 'Beasiswa Prestasi Cahaya Nusantara adalah program FIKTIF yang dibuat untuk mensimulasikan program dari yayasan swasta. Program ini tidak ada di dunia nyata.'),
(57, 21, 2, 'Tujuannya memberi contoh alur yang sehat: biaya jelas, penyelenggara jelas, dan seluruh seleksi tanpa pungutan. Dipakai untuk menunjukkan mentor berperan sebagai perwakilan lembaga.'),
(58, 22, 1, 'Program FIKTIF untuk demo halaman admin. Ia sengaja memuat ciri penipuan agar admin bisa menolaknya.'),
(59, 22, 2, 'Ciri yang dimunculkan: kuota pemenang tidak rasional (5.000 penerima), blog gratisan sebagai situs resmi, pendaftaran lewat chat pribadi, janji \'dijamin lolos\', dan tekanan waktu.'),
(60, 23, 1, 'Program FIKTIF untuk demo: statusnya \'menunggu\' karena admin belum menemukan sumber independen yang menguatkan klaim penyelenggara.'),
(61, 23, 2, 'Admin perlu memeriksa domain, rekam jejak yayasan, dan kejelasan biaya sebelum menayangkan.'),
(62, 24, 1, 'Gemastik merupakan ajang talenta nasional tahunan di bidang Teknologi Informasi dan Komunikasi bagi mahasiswa aktif perguruan tinggi di Indonesia. Kompetisi ini mendorong lahirnya solusi digital inovatif untuk permasalahan bangsa.'),
(63, 24, 2, 'Babak penyisihan dilaksanakan secara daring untuk seluruh tim terdaftar, kemudian tim terbaik diundang ke babak final luring untuk mempresentasikan karya dan mendemonstrasikan sistem di hadapan dewan juri nasional.'),
(64, 25, 1, 'Program Kreativitas Mahasiswa (PKM) diselenggarakan oleh Direktorat Pembelajaran dan Kemahasiswaan (Belmawa) Kemdiktisaintek untuk melatih mahasiswa Indonesia meneliti, berinovasi, dan menerapkan ilmu pengetahuan secara langsung di masyarakat.'),
(65, 25, 2, 'Tim yang lolos pendanaan melaksanakan program selama beberapa bulan, mengikuti Penilaian Kemajuan Pelaksanaan PKM (PKP2), dan tim terbaik melaju ke PIMNAS untuk memperebutkan Piala Adhikarta Kertawidya.'),
(66, 26, 1, 'Arkavidia merupakan ajang kompetisi IT tahunan yang diselenggarakan oleh Himpunan Mahasiswa Informatika Institut Teknologi Bandung (HMIF ITB). Kompetisi ini terbuka bagi siswa SMA/SMK dan mahasiswa di seluruh Indonesia.'),
(67, 26, 2, 'Melalui cabang seperti Datavidia (Data Science), Hackavidia (Hackathon), dan Competitive Programming, peserta ditantang memecahkan persoalan berbasis data dan rekayasa perangkat lunak.'),
(68, 27, 1, 'PILMAPRES UII merupakan kegiatan pemilihan mahasiswa berprestasi di lingkungan Universitas Islam Indonesia. Kegiatan ini menjadi wadah seleksi mahasiswa yang memiliki prestasi, gagasan, dan kemampuan menyampaikan ide serta kontribusi.'),
(69, 27, 2, 'Komponen penilaian mengikuti komponen dan instrumen PILMAPRES yang ditetapkan panitia UII, termasuk tahapan PILMAPRES Challenges, evaluasi dokumen, wawancara, dan presentasi.'),
(70, 28, 1, 'EPIC UII merupakan kompetisi gagasan yang berkaitan dengan Program Penguatan Kapasitas Organisasi Kemahasiswaan (PPK Ormawa). Kompetisi ini mendorong Ormawa mengembangkan gagasan pemberdayaan masyarakat yang terarah dan berdampak.'),
(71, 28, 2, 'Tema yang tercantum meliputi Desa/Kelurahan, Wirausaha, Smart Farming, Sekolah Perempuan, Sanggar Tani Muda, Kampung Konservasi TOGA, Rumah Sampah Digital, Desa/Kelurahan Sehat, Desa/Kelurahan Cerdas, Kampung Iklim, Desa Maritim, Desa Hutan, Desa/Kelurahan Budaya, Desa/Kelurahan Wisata, serta topik bebas.'),
(72, 29, 1, 'OSN adalah ajang olimpiade sains tingkat nasional yang diselenggarakan Kemendikdasmen melalui Puspresnas untuk menjaring siswa berbakat di bidang sains. Edisi 2026 merupakan penyelenggaraan ke-25 dan mencakup jenjang SD, SMP, dan SMA/sederajat.'),
(73, 29, 2, 'Pendaftaran tahun 2026 tercatat 941.692 peserta (SD 418.918, SMP 224.819, SMA 297.955), naik sekitar 17% dari tahun sebelumnya. Seleksi berjalan bertingkat: seleksi sekolah (OSN-S), kabupaten/kota (OSN-K), provinsi (OSN-P), lalu nasional.'),
(74, 29, 3, 'Untuk jenjang SMA/MA/SMK/MAK, bidang yang dilombakan ada sembilan: Matematika, Fisika, Kimia, Informatika, Biologi, Astronomi, Ekonomi, Kebumian, dan Geografi, ditambah eksibisi kompetisi kecerdasan artifisial (EKKA). Final nasional jenjang menengah ditutup pada 19 September 2026 di Universitas Muhammadiyah Malang dengan 566 finalis.'),
(75, 30, 1, 'FLS3N adalah ajang seni dan sastra siswa yang dikelola Kemendikdasmen melalui Puspresnas. Namanya kini ditulis Festival dan Lomba Seni dan Sastra Siswa Nasional (FLS3N); dokumen lama dan sebagian tabel jadwal masih memakai singkatan FLS2N.'),
(76, 30, 2, 'Seleksi berjalan bertingkat dari sekolah, kab/kota, provinsi, hingga nasional. Untuk SD dan SMP ada babak penyisihan nasional sebelum final; jenjang SMA/SMK punya jalur terpisah dengan jadwal sendiri.'),
(77, 30, 3, 'Cabang lomba berbeda tiap jenjang: SD 7 cabang, SMP 8 cabang, dan SMA/SMK 16 cabang, dari menyanyi, tari, dan musik tradisional sampai fotografi, film pendek, dan komik digital.'),
(78, 31, 1, 'O2SN adalah ajang olahraga pelajar tingkat nasional yang diselenggarakan Kemendikdasmen melalui Puspresnas. Edisi 2026 adalah penyelenggaraan ke-19, diikuti 234.803 siswa dari 33 provinsi serta sekolah Indonesia di Arab Saudi, Thailand, dan Malaysia.'),
(79, 31, 2, 'Seleksi berjalan bertingkat dari kab/kota, provinsi, lalu nasional. Final nasional dibagi per jenjang: SD/MI dan SMP/MTs 17â€“23 Agustus 2026 di DKI Jakarta, pendidikan khusus 7â€“12 September 2026, dan SMA/MA/SMK/MAK 9â€“15 November 2026.'),
(80, 31, 3, 'Cabang untuk SD antara lain atletik anak, senam, bulu tangkis, pencak silat, dan renang; SMP antara lain atletik, panjat tebing, bulu tangkis, pencak silat, dan renang.'),
(81, 32, 1, 'OPSI adalah ajang riset tingkat nasional untuk siswa jenjang menengah pertama dan atas. Pelaksananya Kemendikdasmen melalui Puspresnas, dengan BRIN berkolaborasi dalam pelatihan riset.'),
(82, 32, 2, 'Edisi 2026 menerima 39.300 pendaftar (naik sekitar 47% dari 26.723 pada 2025) dan menetapkan 250 finalis. Bidang SMP/MTs: Ilmu Pengetahuan Alam, Ilmu Pengetahuan Terapan, dan Ilmu Pengetahuan Sosial; bidang SMA/MA/SMK/MAK: Fisika Terapan dan Rekayasa (FTR), Ilmu Sosial dan Humaniora (ISH), serta Matematika, Sains, dan Teknologi (MST).'),
(83, 32, 3, 'Peserta mengirim proposal penelitian, menjalankan riset sekitar Aprilâ€“Juli, mengunggah laporan akhir, lalu finalis presentasi dan wawancara di final nasional.'),
(84, 33, 1, 'LKS adalah kompetisi keterampilan siswa jenjang menengah yang diselenggarakan Kemendikdasmen. Edisi 2026 resmi bernama Lomba Kompetensi Siswa (LKS) Pendidikan Menengah atau LKS Dikmen, sehingga tidak hanya untuk SMK.'),
(85, 33, 2, 'Seleksi berjenjang dari sekolah, kabupaten/kota, provinsi, lalu nasional. Tahun 2026 diikuti 9.942 peserta dalam seleksi berjenjang, dan 1.121 peserta lolos ke tingkat nasional.'),
(86, 33, 3, 'Ada 37 cabang lomba dan satu eksibisi kecerdasan artifisial. Pembukaan nasional digelar Senin, 27 Juli 2026 di Depok, dan kegiatan berlangsung sampai 1 Agustus 2026 secara hybrid.'),
(87, 34, 1, 'KSM adalah kompetisi sains tahunan Kemenag untuk siswa madrasah (edisi ke-13 pada 2024 di Ternate). Mulai 2025, KSM diintegrasikan bersama MYRES ke dalam Olimpiade Madrasah Indonesia (OMI), sehingga edisi terbaru yang tersedia memakai nama OMI.'),
(88, 34, 2, 'OMI 2026 punya dua jalur. Sains mencakup 11 bidang: MI/SD (Matematika, IPAS), MTs/SMP (Matematika, IPA, IPS), dan MA/SMA (Matematika, Biologi, Fisika, Kimia, Ekonomi, Geografi), semuanya \'terintegrasi\'. Riset untuk MTs dan MA dengan tiga tema: Ekoteologi, SDGs, dan Transformasi Digital untuk Pembangunan Nasional.'),
(89, 34, 3, 'Seleksi bertingkat: kab/kota, provinsi, lalu nasional, memakai tes berbasis komputer. Satuan pendidikan boleh mengirim tiga siswa terbaik per bidang. Peserta sekolah umum binaan Kemendikdasmen juga ikut serta.'),
(90, 35, 1, 'KMIPN adalah ajang tahunan bagi mahasiswa politeknik di Indonesia untuk mengadu karya di bidang informatika dan teknologi informasi dan komunikasi (TIK). Edisi VIII tahun 2026 diselenggarakan dengan tuan rumah Politeknik Negeri Ujung Pandang (PNUP), Makassar.'),
(91, 35, 2, 'Tema edisi ini adalah inovasi informatika vokasional untuk transformasi digital berkelanjutan. Peserta mengirim proposal karya, lalu mengikuti dua tahap penyisihan sebelum finalis dipilih untuk babak final.'),
(92, 35, 3, 'Setiap tim hanya boleh mengirim satu karya per kategori, dan karya harus orisinal serta belum pernah diikutkan di lomba lain.'),
(93, 36, 1, 'ONMIPA-PT adalah olimpiade sains bagi mahasiswa perguruan tinggi untuk mendorong kemampuan, kreativitas, dan inovasi di bidang matematika dan ilmu pengetahuan alam. Programnya dijalankan Direktorat Pembelajaran dan Kemahasiswaan, Ditjen Dikti, Kemdiktisaintek.'),
(94, 36, 2, 'Seleksi dimulai dari tingkat perguruan tinggi, lalu seleksi wilayah secara daring, dan ditutup dengan seleksi nasional tatap muka. Soal berbentuk pilihan ganda, isian singkat, dan esai.'),
(95, 36, 3, 'Pada edisi 2026, final nasional diikuti 260 finalis yang lolos dari 3.712 peserta wilayah dari 1.168 kampus. Untuk bidang matematika, pemenang akan diseleksi lagi untuk mewakili Indonesia di International Mathematics Competition di Bulgaria.'),
(96, 37, 1, 'NUDC adalah ajang debat mahasiswa berbahasa Inggris yang dikelola Direktorat Pembelajaran dan Kemahasiswaan, Ditjen Dikti, Kemdiktisaintek. Pertandingan memakai format British Parliamentary dengan empat tim dalam satu ruangan.'),
(97, 37, 2, 'Setiap perguruan tinggi boleh mengirim satu tim NUDC. Tim terdiri dari dua debater dan satu N1 adjudicator (mahasiswa atau dosen) yang ikut bertugas sebagai juri di tingkat nasional.'),
(98, 37, 3, 'Seleksi wilayah dilaksanakan daring, lalu tim terbaik maju ke babak nasional secara luring. Pada edisi 2025 nasional digelar 20-26 Oktober 2025 dengan tuan rumah Universitas Jenderal Soedirman.'),
(99, 38, 1, 'KDMI adalah kompetisi debat bahasa Indonesia untuk mahasiswa dan menjadi pasangan NUDC (versi bahasa Inggris) dalam satu panduan. Penyelenggaranya Direktorat Pembelajaran dan Kemahasiswaan, Ditjen Dikti, Kemdiktisaintek.'),
(100, 38, 2, 'Format debat British Parliamentary dengan empat tim per ruangan. Setiap PT boleh mengirim satu tim KDMI yang terdiri dari dua debater dan satu N1 adjudicator.'),
(101, 38, 3, 'Seleksi wilayah dilaksanakan daring pada 27-28 September 2025, kemudian babak nasional luring di Universitas Jenderal Soedirman pada 20-26 Oktober 2025.'),
(102, 39, 1, 'Kontes Robot Indonesia (KRI) adalah ajang tahunan Direktorat Pembelajaran dan Kemahasiswaan, Ditjen Dikti, Kemdiktisaintek untuk mendorong inovasi robotika mahasiswa. Pada tahun 2026 yang diselenggarakan adalah divisi Kontes Robot ABU Indonesia (KRAI), yang menjadi seleksi tim Indonesia untuk ABU Robocon 2026 di Hong Kong.'),
(103, 39, 2, 'Tahap seleksi berupa evaluasi proposal dan video demonstrasi, dilanjutkan visitasi daring lewat Zoom. Tim terpilih tampil di KRAI Tingkat Nasional di Universitas Jember; setiap tim membawa dua robot (R1 dan R2).'),
(104, 39, 3, 'Pada edisi 2026, 28 tim terbaik dari 40 tim seleksi berlaga di tingkat nasional. Institut Teknologi Sepuluh Nopember (tim Richie) menjadi juara I.'),
(105, 40, 1, 'LIDM adalah lomba yang diselenggarakan Direktorat Pembelajaran dan Kemahasiswaan, Kemdiktisaintek, untuk mendorong mahasiswa menghasilkan inovasi digital di bidang pendidikan. Edisi 2026 adalah penyelenggaraan ke-7.'),
(106, 40, 2, 'Peserta bersaing di lima divisi: ITDP, IPDP, VDP, PDP, dan MDP. Perguruan tinggi lebih dulu menjalankan seleksi internal, lalu mengunggah tim terbaik ke seleksi nasional.'),
(107, 40, 3, 'Nilai akhir tahap final dihitung 30% dari seleksi nasional dan 70% dari tahap final. Klasemen medali perguruan tinggi memakai sistem olimpiade.'),
(108, 41, 1, 'COMPFEST adalah rangkaian acara teknologi informasi tahunan yang diselenggarakan oleh mahasiswa Fakultas Ilmu Komputer Universitas Indonesia. Bagian Competition menjadi wadah bagi pelajar dan mahasiswa untuk menguji kemampuan di berbagai bidang IT melalui lomba bertahap.'),
(109, 41, 2, 'Pada edisi COMPFEST 18 (2026), cabang yang terkonfirmasi di situs resmi adalah AI Innovation Challenge, Data Analytics Dash, Senior Competitive Programming Contest, Capture the Flag, dan Indie Game Ignite (termasuk IGI Game Jam). Setiap cabang punya jadwal dan panduan (guidebook) sendiri.'),
(110, 41, 3, 'Pendaftaran dibuka dalam dua batch pada Juni-Juli 2026. Sebagian cabang menyediakan sesi pengenalan, kelas persiapan, dan sesi mentoring bagi finalis sebelum babak final pada akhir September 2026.'),
(111, 42, 1, 'Hology (House of Technology) adalah ajang kompetisi bidang teknologi informasi yang digelar di lingkungan Fakultas Ilmu Komputer Universitas Brawijaya. Pemberitaan kampus lain dari beberapa tahun menyebut FILKOM UB sebagai penyelenggara.'),
(112, 42, 2, 'Edisi 9.0 tahun 2026 memuat cabang Holopaper (proposal inovasi berbasis IoT), Holobiz, Holohack, Hologame, Holox, dan Holodev. Pesertanya datang dari berbagai kampus di Indonesia.'),
(113, 42, 3, 'Untuk Holopaper, jadwal resmi mencakup pendaftaran Early Bird dan dua batch reguler, pengumpulan karya, pengumuman finalis, lalu hari final dan penganugerahan pada 3 Oktober 2026.'),
(114, 43, 1, 'NASA International Space Apps Challenge adalah hackathon tahunan NASA yang terbuka untuk publik di seluruh dunia. Peserta memilih satu tantangan, membentuk tim, lalu membangun solusi dalam waktu dua hari.'),
(115, 43, 2, 'Edisi 2026 digelar pada 14-15 November 2026. Peserta bisa mengikuti Local Event (tatap muka atau virtual) atau Universal Event yang sepenuhnya virtual dan asinkron bagi yang tidak punya acara lokal di dekatnya.'),
(116, 43, 3, 'Pendaftaran dilakukan hanya lewat situs resmi spaceappschallenge.org dengan membuat akun, mendaftar ke hackathon, memilih acara, lalu bergabung atau membentuk tim.'),
(117, 44, 1, 'Lomba FIKTIF untuk demo halaman admin yang sengaja memuat tanda penipuan.'),
(118, 44, 2, 'Contoh tanda: link pendaftaran berupa tautan singkat, pengumuman 300 pemenang dari 400 peserta, biaya sertifikat baru diumumkan setelah menang, dan syarat follow banyak akun.'),
(119, 45, 1, 'Lomba FIKTIF untuk demo halaman admin dengan status menunggu.'),
(120, 45, 2, 'Admin diminta mengecek apakah penyelenggara punya rekam jejak dan apakah biaya Rp50.000 disebut jelas di semua kanal.');

-- --------------------------------------------------------

--
-- Struktur dari tabel `program_dokumen`
--

CREATE TABLE `program_dokumen` (
  `id` int NOT NULL,
  `id_program` int NOT NULL,
  `urutan` tinyint NOT NULL,
  `teks` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `program_dokumen`
--

INSERT INTO `program_dokumen` (`id`, `id_program`, `urutan`, `teks`) VALUES
(1, 1, 1, 'KTP'),
(2, 1, 2, 'Ijazah & Transkrip Nilai legalisir'),
(3, 1, 3, 'Sertifikat TOEFL ITP/iBT/IELTS'),
(4, 1, 4, 'Esai komitmen kembali & kontribusi untuk Indonesia'),
(5, 1, 5, 'Rencana Studi'),
(6, 1, 6, 'Surat Rekomendasi'),
(7, 2, 1, 'KTP'),
(8, 2, 2, 'KTM/LoA Unconditional'),
(9, 2, 3, 'KHS/Transkrip nilai'),
(10, 2, 4, 'Sertifikat UKBI'),
(11, 2, 5, 'Sertifikat prestasi nasional/internasional'),
(12, 2, 6, 'Esai karya tulis'),
(13, 2, 7, 'Surat rekomendasi institusi'),
(14, 2, 8, 'Surat pernyataan resmi'),
(15, 3, 1, 'Rapor semester 1-5'),
(16, 3, 2, 'Sertifikat, syahadah, atau surat keterangan hafalan Al-Qur\'an minimal 15 juz'),
(17, 3, 3, 'Asesmen Diri Beasiswa Hafizah dan Hafiz'),
(18, 3, 4, 'Surat keterangan pengabdian di pondok pesantren/sekolah bagi pendaftar lulusan 2026'),
(19, 3, 5, 'Karya gambar atau sketsa sebanyak tiga buah khusus pendaftar Program Studi Arsitektur'),
(20, 4, 1, 'Sertifikat TOEFL/TOAFL atau yang setara dengan skor minimal 450'),
(21, 4, 2, 'Rapor semester 1-5'),
(22, 4, 3, 'Asesmen Diri Beasiswa Santri'),
(23, 4, 4, 'Esai atau artikel bertema \"Peran Cendekiawan Muslim untuk Umat\" minimal 1.500 kata'),
(24, 4, 5, 'Esai atau artikel bertema \"Capaian Prestasi Inspiratif dalam Hidupku\" minimal 1.500 kata'),
(25, 4, 6, 'Sertifikat prestasi bidang ilmu keagamaan dan/atau akademik tingkat provinsi, nasional, atau internasional'),
(26, 4, 7, 'Surat keterangan pengabdian di pondok pesantren/sekolah bagi pendaftar lulusan 2026'),
(27, 4, 8, 'Karya gambar atau sketsa sebanyak tiga buah khusus pendaftar Program Studi Arsitektur'),
(28, 5, 1, 'Data identitas pendaftar'),
(29, 5, 2, 'Data pendidikan terakhir'),
(30, 5, 3, 'PIN pendaftaran'),
(31, 5, 4, 'Kartu peserta ujian yang dicetak melalui sistem pendaftaran'),
(32, 6, 1, 'KIP-K Tidak Eligible: penetapan status tidak eligible oleh operator KIP-K'),
(33, 6, 2, 'Bina Lingkungan Dosen/Tendik: SK pensiun orang tua atau akta kematian (PNS), SK pengangkatan orang tua (Non-PNS), surat tidak menerima beasiswa lain, KK, KRS terakhir, KTP mahasiswa'),
(34, 6, 3, 'Bina Lingkungan Anak Nagari: surat tidak menerima beasiswa lain, KK, KRS terakhir, KTP mahasiswa'),
(35, 6, 4, 'Prestasi: sertifikat juara, surat tidak mengklaim insentif prestasi, surat tidak menerima beasiswa lain, KHS dengan IPK di atas 3,5, KRS terakhir'),
(36, 6, 5, 'Aktivis: surat rekomendasi Dekan, surat tidak menerima beasiswa lain, SK Ketua Ormawa'),
(37, 7, 1, 'NIK, NISN, dan NPSN sekolah yang valid (terhubung data Dapodik) serta email aktif'),
(38, 7, 2, 'Bukti status ekonomi: KIP, data DTSEN/DTKS (mis. PKH), atau keterangan tinggal di panti/rumah sosial'),
(39, 7, 3, 'SKTM yang dilegalisir minimal tingkat desa/kelurahan beserta bukti pendukung (jalur penghasilan di bawah UMP)'),
(40, 7, 4, 'Bukti diterima di perguruan tinggi (sesuai jalur SNBP, UTBK-SNBT, atau mandiri)'),
(41, 8, 1, 'Tidak ada berkas pendaftaran mandiri; data siswa (NIK, NISN, data orang tua/wali) diinput sekolah ke Dapodik'),
(42, 8, 2, 'Untuk pengecekan status: NIK dan NISN siswa'),
(43, 8, 3, 'Rekening bank penyalur untuk aktivasi setelah siswa ditetapkan (sesuai SK Nominasi)'),
(44, 9, 1, 'Pas foto berwarna 4x6 memakai jaket almamater (JPG/PNG, maksimal 500 KB)'),
(45, 9, 2, 'Scan Kartu Tanda Mahasiswa (JPG/PNG, maksimal 500 KB)'),
(46, 9, 3, 'Scan KTP (JPG/PNG, maksimal 500 KB)'),
(47, 9, 4, 'Transkrip nilai sampai semester III dengan IPK yang dilegalisir kampus (PDF, maksimal 1 MB)'),
(48, 9, 5, 'Sertifikat/keterangan keaktifan organisasi, kepanitiaan, atau prestasi (PDF, maksimal 1 MB)'),
(49, 9, 6, 'Surat dari kampus yang menyatakan tidak menerima beasiswa lain (PDF, maksimal 500 KB)'),
(50, 10, 1, 'Belum dicantumkan di sumber resmi (unggah dokumen sesuai formulir pendaftaran online)'),
(51, 11, 1, 'Formulir biodata Bank Indonesia (Form A1)'),
(52, 11, 2, 'Fotokopi KTP dan KTM'),
(53, 11, 3, 'Kartu Hasil Studi/transkrip nilai'),
(54, 11, 4, 'CV dan surat motivasi berbahasa Indonesia'),
(55, 11, 5, 'Surat rekomendasi dari tokoh akademik atau non-akademik'),
(56, 11, 6, 'Surat pernyataan tidak menerima beasiswa lain dan bersedia aktif di GenBI'),
(57, 11, 7, 'SKTM bagi yang berhak mendapat prioritas'),
(58, 11, 8, 'Salinan sertifikat prestasi/kegiatan sosial (jika ada)'),
(59, 12, 1, 'Surat pernyataan atau slip penghasilan orang tua/wali'),
(60, 12, 2, 'Motivation letter'),
(61, 12, 3, 'Kartu Hasil Studi/transkrip tiap semester'),
(62, 12, 4, 'Bukti keaktifan organisasi atau kegiatan sosial'),
(63, 12, 5, 'Bukti prestasi lomba'),
(64, 12, 6, 'Sertifikat bahasa asing yang masih berlaku (jika ada)'),
(65, 12, 7, 'Karya tulis orisinal bertema \'Aksi Nyataku Sebarkan Energi Baik untuk Bumi Lestari\''),
(66, 13, 1, 'Foto close-up dan seluruh badan berjaket almamater dengan latar putih'),
(67, 13, 2, 'KTP dan SIM'),
(68, 13, 3, 'Kartu Keluarga'),
(69, 13, 4, 'Transkrip nilai terbaru (IPK minimal 3,00)'),
(70, 13, 5, 'Surat keterangan penghasilan orang tua'),
(71, 13, 6, 'Tagihan listrik terbaru (dan tagihan PDAM jika ada)'),
(72, 13, 7, 'Surat rekomendasi dan surat pernyataan tidak menerima beasiswa lain'),
(73, 13, 8, 'Halaman depan buku tabungan yang memuat nama dan nomor rekening'),
(74, 13, 9, 'Esai untuk sembilan topik yang ditentukan KSE'),
(75, 13, 10, 'Video vlog perkenalan 1-2 menit (tautan Google Drive)'),
(76, 14, 1, 'Formulir pendaftaran online'),
(77, 14, 2, 'Pas foto berwarna terbaru'),
(78, 14, 3, 'KTP dan KK'),
(79, 14, 4, 'Transkrip nilai terbaru (KHS/KRS)'),
(80, 14, 5, 'Sertifikat/bukti kategori khusus (Prestasi, Aktivis, atau Disabilitas)'),
(81, 14, 6, 'Surat rekomendasi dari tokoh masyarakat atau BAZNAS Kabupaten/Kota (pilih salah satu)'),
(82, 14, 7, 'Surat pernyataan'),
(83, 14, 8, 'Akad beasiswa'),
(84, 14, 9, 'Esai 1-2 halaman A4 (Calibri 12, spasi 1,15) tentang kekuatan diri dan rencana setelah lulus'),
(85, 15, 1, 'Profil diri'),
(86, 15, 2, 'Personal statement'),
(87, 15, 3, 'Surat komitmen kembali ke Indonesia, rencana pasca studi, dan kontribusi'),
(88, 15, 4, 'Pernyataan komitmen dan integritas (disetujui di platform)'),
(89, 15, 5, 'KTP dan KK'),
(90, 15, 6, 'Dokumen status profesi (NUPTK/NPK/NIDN atau SK pengangkatan)'),
(91, 15, 7, 'Surat izin pimpinan instansi/lembaga (berlaku maksimal 3 bulan)'),
(92, 15, 8, 'Surat rekomendasi (jalur Unggulan Keagamaan)'),
(93, 15, 9, 'Proposal penelitian (khusus Doktor)'),
(94, 15, 10, 'Ijazah dan transkrip'),
(95, 15, 11, 'Sertifikat bahasa (jalur Unggulan Keagamaan)'),
(96, 15, 12, 'Surat keterangan sehat (berlaku maksimal 3 bulan)'),
(97, 15, 13, 'Surat keterangan afirmasi bila berlaku'),
(98, 15, 14, 'Dokumen prestasi (opsional)'),
(99, 16, 1, 'Surat pernyataan pelamar dan orang tua/wali (bertanda tangan dan bermeterai)'),
(100, 16, 2, 'Surat pernyataan Kepala Program Studi/Jurusan (bertanda tangan dan bermeterai)'),
(101, 16, 3, 'Surat pernyataan penerima beasiswa dari Kementerian (templat di situs IISMA)'),
(102, 16, 4, 'Sertifikat kemampuan bahasa Inggris (skor dikirim ke kode institusi resmi IISMA)'),
(103, 16, 5, 'Transkrip akademik berbahasa Inggris'),
(104, 16, 6, 'Salinan berwarna KTP'),
(105, 16, 7, 'Surat rekomendasi dan pernyataan dari Kantor Urusan Internasional kampus asal, ditandatangani Wakil Rektor (bila berlaku)'),
(106, 17, 1, 'Formulir aplikasi online (data pribadi, imigrasi, pendidikan, riwayat kerja)'),
(107, 17, 2, 'Empat esai berbahasa Inggris (kepemimpinan, membangun relasi, pilihan kuliah, rencana karier)'),
(108, 17, 3, 'Data dua referee (nama dan kontak)'),
(109, 17, 4, 'Tiga pilihan program master UK'),
(110, 17, 5, 'Surat dari kedua referee (diunggah paling lambat 7 hari kerja sebelum wawancara, hanya bila diundang)'),
(111, 17, 6, 'Sertifikat gelar S1 (harus tersedia saat wawancara)'),
(112, 17, 7, 'Unconditional offer dari minimal satu universitas UK (batas 8 Juli 2027)'),
(113, 18, 1, 'Formulir pendaftaran online beserta seluruh dokumen pendukung wajib yang diunggah (daftar rinci dokumen edisi 2027 tidak tercantum di halaman yang dicek)'),
(114, 19, 1, 'Cetak email konfirmasi registrasi yang memuat nomor ujian (asli)'),
(115, 19, 2, 'Application Form 2027 (bahasa Inggris atau Jepang) dengan tanda tangan basah'),
(116, 19, 3, 'Pas foto yang dicetak di kertas foto dan ditempel di formulir'),
(117, 19, 4, 'Transkrip nilai kelas X semester 1 sampai XII semester 2 (SMK 4 tahun sampai XIII semester 2), dilegalisasi sekolah'),
(118, 19, 5, 'Ijazah atau SKL yang menyatakan lulus, dilegalisasi sekolah'),
(119, 19, 6, 'Surat rekomendasi guru atau kepala sekolah (bahasa Inggris atau Jepang)'),
(120, 19, 7, 'Fotokopi akreditasi sekolah (hanya untuk kurikulum Indonesia)'),
(121, 19, 8, 'Fotokopi nilai TKA/UTBK/SAT/EJU (bila ada)'),
(122, 19, 9, 'Fotokopi sertifikat bahasa asing (opsional)'),
(123, 19, 10, 'Formulir penghargaan dan pengalaman terkait Jepang (opsional)'),
(124, 20, 1, 'Formulir aplikasi'),
(125, 20, 2, 'Personal statement'),
(126, 20, 3, 'Rencana studi (study plan)'),
(127, 20, 4, 'Surat rekomendasi'),
(128, 20, 5, 'Surat keterangan sehat'),
(129, 20, 6, 'Pernyataan persetujuan data pribadi'),
(130, 20, 7, 'Akta kelahiran atau kartu keluarga'),
(131, 20, 8, 'Ijazah dan transkrip yang telah dilegalisasi'),
(132, 20, 9, 'Salinan paspor'),
(133, 20, 10, 'Sertifikat bahasa (TOPIK, TOEFL, IELTS) dan penghargaan (opsional)'),
(134, 21, 1, 'KTM aktif'),
(135, 21, 2, 'Transkrip nilai terbaru'),
(136, 21, 3, 'Esai motivasi (maks. 800 kata)'),
(137, 21, 4, 'Surat rekomendasi dosen'),
(138, 22, 1, 'Foto KTP'),
(139, 22, 2, 'Foto selfie memegang KTP'),
(140, 22, 3, 'Nomor rekening'),
(141, 23, 1, 'CV'),
(142, 23, 2, 'Esai'),
(143, 23, 3, 'Transkrip'),
(144, 24, 1, 'KTM aktif'),
(145, 24, 2, 'Surat Pengesahan Pimpinan Perguruan Tinggi bidang Kemahasiswaan'),
(146, 24, 3, 'Proposal/Laporan karya sesuai panduan divisi'),
(147, 25, 1, 'Proposal PKM sesuai pedoman terbaru'),
(148, 25, 2, 'Biodata ketua, anggota, dan dosen pendamping'),
(149, 25, 3, 'Surat pengesahan pimpinan perguruan tinggi'),
(150, 26, 1, 'Kartu Pelajar/KTM'),
(151, 26, 2, 'Bukti pendaftaran & pembayaran resmi melalui dashboard arkavidia.id'),
(152, 27, 1, 'Dokumen persyaratan dan berkas prestasi/gagasan sesuai petunjuk teknis dan pengumuman resmi PILMAPRES UII 2027'),
(153, 28, 1, 'Proposal/gagasan PPK Ormawa'),
(154, 28, 2, 'Dokumen pendukung sesuai ketentuan pada portal SIMPRESTASI UII (rincian mengikuti panduan resmi)'),
(155, 29, 1, 'Surat keterangan dari kepala satuan pendidikan yang menyatakan siswa pemenang seleksi OSN-S (format ada di lampiran panduan)'),
(156, 29, 2, 'Pakta integritas tiap peserta (diunggah sekolah di portal)'),
(157, 29, 3, 'Data peserta dan sekolah yang valid di PDData/Verval PD (NPSN sekolah)'),
(158, 30, 1, 'Surat pernyataan tidak ada penunjukan langsung'),
(159, 30, 2, 'Berita acara hasil lomba dan penetapan pemenang'),
(160, 30, 3, 'SK penetapan pemenang tingkat kab/kota'),
(161, 31, 1, 'Surat keterangan sehat dari dokter (maksimal 7 hari sebelum kompetisi)'),
(162, 31, 2, 'Bukti BPJS Kesehatan atau asuransi kesehatan aktif'),
(163, 31, 3, 'Surat tugas/rekomendasi kepala sekolah'),
(164, 31, 4, 'Data NISN aktif di Verval PD'),
(165, 32, 1, 'Proposal penelitian (PDF, maksimal 8 halaman, di bawah 5 MB)'),
(166, 32, 2, 'Laporan akhir penelitian (20 halaman untuk MST/FTR, 40 halaman untuk ISH, maksimal 8 MB)'),
(167, 32, 3, 'Kelayakan etik bila penelitian melibatkan manusia, hewan, atau bahan berbahaya'),
(168, 33, 1, 'Sertifikat/piagam juara LKS tingkat provinsi (scan)'),
(169, 33, 2, 'SK penetapan peserta'),
(170, 33, 3, 'Data NISN dan bukti terdaftar di Dapodik'),
(171, 34, 1, 'Data peserta pada akun satuan pendidikan di portal OMI'),
(172, 34, 2, 'Proposal penelitian (khusus jalur riset)'),
(173, 34, 3, 'Dokumen lain sesuai Juknis OMI 2026 (rincian tidak ditemukan)'),
(174, 35, 1, 'Proposal dalam format PDF (maksimal 30 MB, penamaan file mengikuti aturan tiap kategori)'),
(175, 35, 2, 'Poster karya (diunggah di situs lomba)'),
(176, 35, 3, 'Video YouTube (untuk kategori tertentu)'),
(177, 35, 4, 'KTM atau surat keterangan aktif tiap anggota (JPG/PNG/PDF, maksimal 2 MB)'),
(178, 35, 5, 'Surat pernyataan bermeterai Rp10.000'),
(179, 36, 1, 'Kartu Tanda Mahasiswa (KTM) yang berlaku'),
(180, 36, 2, 'Bukti terdaftar di PDDikti'),
(181, 36, 3, 'Persetujuan pimpinan perguruan tinggi'),
(182, 36, 4, 'Surat delegasi (Lampiran 1) ditandatangani wakil rektor bidang kemahasiswaan'),
(183, 36, 5, 'Surat pernyataan masih terdaftar di semester 8 (Lampiran 2) bagi peserta semester 8 yang lolos ke nasional'),
(184, 37, 1, 'Surat rekomendasi bertanda tangan pimpinan perguruan tinggi (format ada di panduan)'),
(185, 37, 2, 'KTM tiap debater'),
(186, 37, 3, 'Surat tugas pimpinan PT untuk N1 adjudicator (jika dosen)'),
(187, 38, 1, 'Surat rekomendasi bertanda tangan pimpinan perguruan tinggi'),
(188, 38, 2, 'KTM tiap debater'),
(189, 38, 3, 'Surat tugas pimpinan PT untuk N1 adjudicator (jika dosen)'),
(190, 39, 1, 'Proposal PDF maksimal 30 halaman (termasuk surat pengantar PT yang dipindai), nama file \'KRAI <Nama PT> <Nama Tim>.pdf\''),
(191, 39, 2, 'Borang pendaftaran'),
(192, 39, 3, 'Video demonstrasi maksimal 8 menit (diunggah ke YouTube tim)'),
(193, 39, 4, 'KTM yang masih berlaku'),
(194, 40, 1, 'Berita acara seleksi internal PT (Lampiran 6)'),
(195, 40, 2, 'Surat pernyataan keaslian karya (Lampiran 5)'),
(196, 40, 3, 'KTM'),
(197, 40, 4, 'Proposal PDF maksimal 8 MB (tanpa ZIP/RAR, format nama file sesuai divisi)'),
(198, 40, 5, 'Video karya sesuai divisi (mis. ITDP: MP4 720p, maksimal 3 menit, diunggah ke YouTube)'),
(199, 40, 6, 'Surat pengantar pimpinan PT bidang kemahasiswaan'),
(200, 40, 7, 'Surat Pencatatan Ciptaan (khusus finalis)'),
(201, 41, 1, 'Belum dicantumkan di sumber resmi (lihat guidebook tiap cabang)'),
(202, 42, 1, 'Belum dicantumkan di sumber resmi'),
(203, 43, 1, 'Akun di situs Space Apps (verifikasi email)'),
(204, 43, 2, 'Persetujuan/pendaftaran oleh orang tua atau wali bagi peserta di bawah 18 tahun'),
(205, 44, 1, 'Karya poster'),
(206, 44, 2, 'Bukti follow dan share'),
(207, 45, 1, 'Kartu pelajar'),
(208, 45, 2, 'Proposal inovasi');

-- --------------------------------------------------------

--
-- Struktur dari tabel `program_jenjang`
--

CREATE TABLE `program_jenjang` (
  `id_program` int NOT NULL,
  `jenjang` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `program_jenjang`
--

INSERT INTO `program_jenjang` (`id_program`, `jenjang`) VALUES
(1, 'S2'),
(1, 'S3'),
(2, 'D2/D3'),
(2, 'S1'),
(2, 'S2'),
(2, 'S3'),
(3, 'D2/D3'),
(3, 'S1'),
(4, 'D2/D3'),
(4, 'S1'),
(5, 'SMA/SMK'),
(7, 'D2/D3'),
(7, 'S1'),
(8, 'SD'),
(8, 'SMA/SMK'),
(8, 'SMP'),
(9, 'S1'),
(10, 'S1'),
(11, 'D2/D3'),
(11, 'S1'),
(12, 'D2/D3'),
(12, 'S1'),
(13, 'S1'),
(14, 'S1'),
(15, 'S1'),
(15, 'S2'),
(15, 'S3'),
(16, 'D2/D3'),
(16, 'S1'),
(17, 'S2'),
(18, 'S2'),
(18, 'S3'),
(19, 'S1'),
(19, 'SMA/SMK'),
(20, 'D2/D3'),
(20, 'S1'),
(20, 'SMA/SMK'),
(21, 'S1'),
(22, 'S1'),
(22, 'SMA/SMK'),
(23, 'Fresh Graduate'),
(23, 'S1'),
(24, 'D2/D3'),
(24, 'S1'),
(25, 'D2/D3'),
(25, 'S1'),
(26, 'D2/D3'),
(26, 'S1'),
(26, 'SMA/SMK'),
(27, 'D2/D3'),
(27, 'S1'),
(29, 'SD'),
(29, 'SMA/SMK'),
(29, 'SMP'),
(30, 'SD'),
(30, 'SMA/SMK'),
(30, 'SMP'),
(31, 'SD'),
(31, 'SMA/SMK'),
(31, 'SMP'),
(32, 'SMA/SMK'),
(32, 'SMP'),
(33, 'SMA/SMK'),
(34, 'SD'),
(34, 'SMA/SMK'),
(34, 'SMP'),
(35, 'D2/D3'),
(35, 'S1'),
(36, 'S1'),
(37, 'D2/D3'),
(37, 'S1'),
(38, 'D2/D3'),
(38, 'S1'),
(39, 'D2/D3'),
(39, 'S1'),
(40, 'D2/D3'),
(40, 'S1'),
(41, 'D2/D3'),
(41, 'S1'),
(42, 'D2/D3'),
(42, 'S1'),
(42, 'SMA/SMK'),
(43, 'D2/D3'),
(43, 'Fresh Graduate'),
(43, 'S1'),
(43, 'S2'),
(43, 'S3'),
(43, 'SD'),
(43, 'SMA/SMK'),
(43, 'SMP'),
(44, 'D2/D3'),
(44, 'S1'),
(44, 'SMA/SMK'),
(45, 'SMA/SMK'),
(45, 'SMP');

-- --------------------------------------------------------

--
-- Struktur dari tabel `program_langkah`
--

CREATE TABLE `program_langkah` (
  `id` int NOT NULL,
  `id_program` int NOT NULL,
  `urutan` tinyint NOT NULL,
  `teks` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `program_langkah`
--

INSERT INTO `program_langkah` (`id`, `id_program`, `urutan`, `teks`) VALUES
(1, 1, 1, 'Buat akun di portal resmi beasiswalpdp.kemenkeu.go.id'),
(2, 1, 2, 'Lengkapi data diri & pilih jalur beasiswa Dalam Negeri'),
(3, 1, 3, 'Unggah dokumen persyaratan'),
(4, 1, 4, 'Submit aplikasi'),
(5, 1, 5, 'Ikuti seleksi administrasi, Tes Bakat Skolastik, dan wawancara substansi'),
(6, 2, 1, 'Akses laman resmi beasiswaunggulan.kemendikdasmen.go.id'),
(7, 2, 2, 'Registrasi akun menggunakan NIK'),
(8, 2, 3, 'Isi formulir & unggah berkas persyaratan'),
(9, 2, 4, 'Finalisasi pendaftaran'),
(10, 2, 5, 'Ikuti seleksi administrasi dan wawancara daring'),
(11, 3, 1, 'Mengakses laman resmi PMB UII'),
(12, 3, 2, 'Memilih jalur Beasiswa Hafizah dan Hafiz'),
(13, 3, 3, 'Melakukan pendaftaran melalui sistem PMB UII'),
(14, 3, 4, 'Mengisi data diri dan memilih program studi yang tersedia'),
(15, 3, 5, 'Mengunggah dokumen persyaratan'),
(16, 3, 6, 'Mengikuti seleksi administrasi'),
(17, 3, 7, 'Mengikuti ujian hafalan Al-Qur\'an dan wawancara sesuai jadwal'),
(18, 3, 8, 'Menunggu pengumuman hasil seleksi'),
(19, 4, 1, 'Mengakses laman resmi PMB UII'),
(20, 4, 2, 'Memilih jalur Beasiswa Santri'),
(21, 4, 3, 'Melakukan pendaftaran melalui sistem PMB UII'),
(22, 4, 4, 'Mengisi data diri dan memilih program studi yang tersedia'),
(23, 4, 5, 'Mengunggah dokumen persyaratan'),
(24, 4, 6, 'Mengikuti seleksi administrasi'),
(25, 4, 7, 'Mengikuti tes tulis yang meliputi potensi akademik, Bahasa Arab, dan Bahasa Inggris'),
(26, 4, 8, 'Mengikuti wawancara sesuai jadwal'),
(27, 4, 9, 'Menunggu pengumuman hasil seleksi'),
(28, 5, 1, 'Buka website resmi SMB Telkom University'),
(29, 5, 2, 'Pilih jalur UTG 1 tahun akademik 2027/2028'),
(30, 5, 3, 'Buat akun pendaftaran'),
(31, 5, 4, 'Beli PIN pendaftaran sebesar Rp400.000'),
(32, 5, 5, 'Pilih maksimal lima program studi'),
(33, 5, 6, 'Lengkapi data diri dan persyaratan'),
(34, 5, 7, 'Cetak kartu peserta'),
(35, 5, 8, 'Ikuti tes online pada tanggal yang ditentukan'),
(36, 5, 9, 'Tunggu pengumuman hasil seleksi dan informasi beasiswa'),
(37, 6, 1, 'Mahasiswa mengakses informasi Beasiswa Dana Abadi melalui website Kemahasiswaan UNAND'),
(38, 6, 2, 'Memilih jalur beasiswa yang sesuai dengan kondisi dan persyaratan'),
(39, 6, 3, 'Menyiapkan dokumen sesuai kategori'),
(40, 6, 4, 'Menghubungi Dekanat fakultas masing-masing'),
(41, 6, 5, 'Menyerahkan dokumen persyaratan kepada pihak fakultas'),
(42, 6, 6, 'Fakultas melakukan pemeriksaan administrasi'),
(43, 6, 7, 'Fakultas mengirimkan usulan penerima kepada Direktorat Kemahasiswaan UNAND'),
(44, 7, 1, 'Buka portal resmi kip-kuliah.kemdiktisaintek.go.id dan buat akun siswa; sistem memvalidasi NIK/NISN/NPSN lalu mengirim nomor pendaftaran dan kode akses ke email.'),
(45, 7, 2, 'Login, pilih jalur seleksi (SNBP, UTBK-SNBT, atau mandiri), lengkapi formulir, dan unggah dokumen pendukung.'),
(46, 7, 3, 'Ikuti seleksi masuk perguruan tinggi sesuai jadwal masing-masing jalur.'),
(47, 7, 4, 'Jika diterima, lakukan daftar ulang di kampus; kampus memverifikasi data dan mengusulkan calon penerima.'),
(48, 7, 5, 'Pemerintah menetapkan penerima, lalu biaya pendidikan dibayarkan ke kampus dan biaya hidup ditransfer ke rekening mahasiswa.'),
(49, 8, 1, 'Pastikan data siswa (NIK, NISN, data orang tua/wali dan kondisi ekonomi) sudah benar dan terbarui di sekolah, karena sekolah yang menginput ke Dapodik.'),
(50, 8, 2, 'Tanyakan ke operator sekolah apakah siswa sudah berstatus \'Layak PIP\' dan masuk usulan.'),
(51, 8, 3, 'Cek status penerima di pip.kemendikdasmen.go.id lewat menu \'Cari Penerima PIP\' dengan NISN dan NIK.'),
(52, 8, 4, 'Jika berstatus SK Nominasi, aktifkan rekening bank sesuai arahan sekolah; jika SK Pemberian, dana sudah masuk rekening.'),
(53, 8, 5, 'Jika nama belum muncul atau data tidak cocok, hubungi operator sekolah atau ajukan pertanyaan lewat pusat informasi resmi Kemendikdasmen.'),
(54, 9, 1, 'Pastikan kampus kamu termasuk daftar perguruan tinggi mitra di situs resmi djarumbeasiswaplus.org.'),
(55, 9, 2, 'Siapkan seluruh dokumen sesuai format dan ukuran file yang ditentukan.'),
(56, 9, 3, 'Daftar online lewat situs resmi, isi formulir hingga selesai; email konfirmasi akan dikirim.'),
(57, 9, 4, 'Ikuti seleksi administrasi; pendaftar yang lolos mendapat undangan tes tertulis lewat email.'),
(58, 9, 5, 'Ikuti tes tertulis online, lalu tes tertulis tatap muka dan wawancara bagi yang lolos.'),
(59, 9, 6, 'Pantau pengumuman akhir di djarumbeasiswaplus.org dan kemahasiswaan kampus.'),
(60, 10, 1, 'Pastikan terdaftar sebagai mahasiswa S1 semester 1 di salah satu universitas mitra.'),
(61, 10, 2, 'Siapkan dokumen yang diminta formulir.'),
(62, 10, 3, 'Daftar online lewat tautan bit.ly/JadiTELADAN2027 sebelum 7 September 2026.'),
(63, 10, 4, 'Ikuti tahapan seleksi yang diumumkan Tanoto Foundation.'),
(64, 11, 1, 'Cek apakah kampus dan program studi kamu termasuk mitra Bank Indonesia di pengumuman kemahasiswaan kampus.'),
(65, 11, 2, 'Siapkan dokumen (Form A1, KTP/KTM, KHS, CV, surat motivasi, rekomendasi, surat pernyataan, SKTM bila ada).'),
(66, 11, 3, 'Kirim dokumen secara online dan/atau fisik ke kemahasiswaan kampus sesuai pengumuman kampus.'),
(67, 11, 4, 'Ikuti seleksi administrasi di kampus, lalu wawancara oleh kampus dan/atau Bank Indonesia.'),
(68, 11, 5, 'Pantau pengumuman penerima dari kampus; penerima wajib aktif di GenBI.'),
(69, 12, 1, 'Buka portal pendaftaran Pertamina Foundation (pertaminafoundation.org / pfseries.pertaminafoundation.org).'),
(70, 12, 2, 'Buat akun dan isi formulir data diri.'),
(71, 12, 3, 'Unggah dokumen sesuai format sistem, termasuk motivation letter dan karya tulis.'),
(72, 12, 4, 'Kirim data paling lambat 31 Mei 2026.'),
(73, 12, 5, 'Ikuti tahapan seleksi lanjutan sesuai pengumuman resmi.'),
(74, 13, 1, 'Buat akun dan daftar di situs beasiswa KSE (beasiswa.or.id), sesuai jadwal gelombang universitasmu.'),
(75, 13, 2, 'Unggah semua dokumen dan lengkapi seluruh isian data; pendaftar dengan data tidak lengkap sampai batas waktu dapat gugur otomatis.'),
(76, 13, 3, 'Tulis esai sesuai sembilan topik dan unggah tautan vlog 1-2 menit yang berisi perkenalan, latar belakang keluarga, dan alasan membutuhkan KSE.'),
(77, 13, 4, 'Ikuti seleksi administrasi, lalu wawancara dan seleksi.'),
(78, 13, 5, 'Ikuti validasi kampus, lalu pantau pengumuman akhir di situs resmi.'),
(79, 14, 1, 'Unduh panduan pendaftaran di https://bazn.as/Panduanbcbdn26.'),
(80, 14, 2, 'Siapkan semua dokumen dan gabungkan menjadi satu file PDF dengan urutan sesuai tabel di petunjuk teknis.'),
(81, 14, 3, 'Daftar melalui tim seleksi kampus masing-masing (info pendaftaran di http://beasiswa.baznas.go.id).'),
(82, 14, 4, 'Ikuti seleksi administrasi, lalu wawancara.'),
(83, 14, 5, 'Gunakan masa sanggah bila ada keberatan.'),
(84, 14, 6, 'Cek pengumuman akhir.'),
(85, 15, 1, 'Pilih jalur BIB yang sesuai jenjang dan status profesi, lalu baca buku panduan jalur tersebut.'),
(86, 15, 2, 'Daftar dan lengkapi data serta dokumen di https://beasiswalpdp-terintegrasi.kemenkeu.go.id/.'),
(87, 15, 3, 'Ikuti seleksi administrasi, lalu masa sanggah bila perlu.'),
(88, 15, 4, 'Ikuti asesmen kapasitas akademik dan psikologis (seleksi bakat skolastik).'),
(89, 15, 5, 'Ikuti wawancara substansi.'),
(90, 15, 6, 'Cek pengumuman kelulusan.'),
(91, 16, 1, 'Cek apakah kampus dan program studi Anda memenuhi syarat dan ikut sebagai peserta.'),
(92, 16, 2, 'Minta nominasi dari kepala program studi/jurusan dan siapkan tes bahasa Inggris.'),
(93, 16, 3, 'Siapkan dokumen dan kumpulkan ke kantor urusan internasional kampus sesuai tenggat internal (contoh UGM edisi 2024: 14 Februari 2024).'),
(94, 16, 4, 'Daftar di portal IISMA (edisi 2024 dibuka 23 Januari - 19 Februari 2024).'),
(95, 16, 5, 'Ikuti seleksi berkas dan wawancara, lalu tunggu keputusan akhir dari Kementerian.'),
(96, 17, 1, 'Cek kelayakan lewat eligibility checker di sistem online Chevening.'),
(97, 17, 2, 'Daftarkan email dan nomor ponsel, lalu simpan access code unik yang muncul.'),
(98, 17, 3, 'Isi formulir: pendidikan, riwayat kerja (sistem menghitung 2.800 jam), tiga pilihan program, dua referee, dan empat esai.'),
(99, 17, 4, 'Setujui syarat beasiswa lalu kirim aplikasi. Setelah dikirim, aplikasi tidak bisa diedit.'),
(100, 17, 5, 'Bila diundang wawancara, unggah surat referee paling lambat 7 hari kerja sebelumnya.'),
(101, 17, 6, 'Setelah ada hasil, amankan unconditional offer dari universitas UK sebelum 8 Juli 2027.'),
(102, 18, 1, 'Baca panduan dan syarat di australiaawardsindonesia.org.'),
(103, 18, 2, 'Isi formulir pendaftaran online dan unggah semua dokumen pendukung wajib sesuai ketentuan khusus Indonesia.'),
(104, 18, 3, 'Kirim jauh sebelum tenggat karena sistem biasanya padat mendekati penutupan.'),
(105, 18, 4, 'Tunggu proses seleksi dan pemberitahuan hasil.'),
(106, 19, 1, 'Registrasi online di https://daftar.beasiswamext.com/ dan simpan email konfirmasi berisi nomor ujian.'),
(107, 19, 2, 'Siapkan dokumen sesuai nomor urut (dijepit, jangan distapler atau dijilid).'),
(108, 19, 3, 'Masukkan ke satu amplop besar bertuliskan \'Gakubu 2027_[nomor ujian]\'.'),
(109, 19, 4, 'Kirim ke Bagian Informasi dan Kebudayaan (Pendidikan), Kedutaan Besar Jepang, Jl. M.H. Thamrin No. 24, Jakarta 10350. Berkas harus tiba paling lambat 19 April 2026 pukul 23.59 WIB; simpan nomor resi karena kedutaan tidak mengonfirmasi penerimaan.'),
(110, 19, 5, 'Ikuti ujian tulis (Bahasa Inggris, Matematika, IPA atau IPS, dan Bahasa Jepang), lalu wawancara di Kedutaan Besar Jepang, Jakarta.'),
(111, 19, 6, 'Tunggu pengumuman final dari MEXT.'),
(112, 20, 1, 'Baca pedoman GKS-U 2027 di studyinkorea.go.kr (menu Scholarship > GKS Notice) dan pengumuman Kedutaan Besar Korea di Jakarta.'),
(113, 20, 2, 'Pilih sampai tiga universitas dan program dari konsorsium GKS.'),
(114, 20, 3, 'Siapkan dokumen lengkap dan kirim lewat saluran yang ditetapkan kedutaan (edisi 2026 memakai Google Form kedutaan karena sistem Study in Korea sempat dihentikan).'),
(115, 20, 4, 'Ikuti wawancara kedutaan, lalu seleksi NIIED dan universitas.'),
(116, 20, 5, 'Kandidat terpilih menyerahkan dokumen asli yang dilegalisasi konsuler atau apostille.'),
(117, 20, 6, 'Pastikan pilihan universitas final terkirim di Study in Korea sebelum 29 Desember 2026 pukul 18.00.'),
(118, 21, 1, 'Buka laman pendaftaran contoh'),
(119, 21, 2, 'Isi formulir'),
(120, 21, 3, 'Unggah dokumen'),
(121, 21, 4, 'Ikuti wawancara daring'),
(122, 21, 5, 'Tunggu pengumuman'),
(123, 22, 1, 'Hubungi WhatsApp panitia'),
(124, 22, 2, 'Kirim foto KTP dan selfie'),
(125, 22, 3, 'Transfer biaya administrasi'),
(126, 22, 4, 'Kirim bukti transfer'),
(127, 23, 1, 'Isi formulir daring'),
(128, 23, 2, 'Unggah dokumen'),
(129, 23, 3, 'Tunggu surel balasan'),
(130, 24, 1, 'Operator perguruan tinggi mendaftarkan akun tim'),
(131, 24, 2, 'Mahasiswa melengkapi data anggota & unggah proposal di portal Gemastik'),
(132, 24, 3, 'Ikuti babak penyisihan daring'),
(133, 24, 4, 'Lolos dan bertanding di babak final nasional'),
(134, 25, 1, 'Seleksi internal perguruan tinggi'),
(135, 25, 2, 'Operator kampus mengunggah akun pengusul di Simbelmawa'),
(136, 25, 3, 'Mahasiswa mengunggah proposal PKM'),
(137, 25, 4, 'Penilaian & pengumuman pendanaan'),
(138, 25, 5, 'Pelaksanaan, PKP2, dan PIMNAS'),
(139, 26, 1, 'Registrasi akun di arkavidia.id'),
(140, 26, 2, 'Daftarkan tim & unggah kartu identitas'),
(141, 26, 3, 'Lakukan pembayaran sesuai invoice resmi'),
(142, 26, 4, 'Ikuti penyisihan daring'),
(143, 26, 5, 'Babak final di ITB Bandung'),
(144, 27, 1, 'Mengikuti seleksi mahasiswa berprestasi di tingkat fakultas'),
(145, 27, 2, 'Fakultas mengirimkan delegasi sesuai tenggat'),
(146, 27, 3, 'Peserta mengikuti PILMAPRES Challenges'),
(147, 27, 4, 'Peserta mengirimkan dokumen sesuai jadwal'),
(148, 27, 5, 'Mengikuti evaluasi dokumen, wawancara, dan presentasi sesuai undangan panitia'),
(149, 28, 1, 'Buka portal SIMPRESTASI UII'),
(150, 28, 2, 'Pelajari informasi EPIC/PPK Ormawa'),
(151, 28, 3, 'Ormawa menyiapkan gagasan dan dokumen sesuai panduan'),
(152, 28, 4, 'Lakukan pengajuan melalui mekanisme portal selama masa pendaftaran'),
(153, 28, 5, 'Pantau pengumuman dan instruksi lanjutan dari pengelola'),
(154, 29, 1, 'Siswa tidak mendaftar sendiri: pendaftaran dilakukan oleh operator satuan pendidikan (sekolah) setelah ada seleksi OSN-S di sekolah.'),
(155, 29, 2, 'Sekolah memilih maksimal 5 siswa terbaik per bidang, lalu operator login ke portal pendaftaran daftar-bpti.kemendikdasmen.go.id lewat SSO PDData (akun operator dikdasmen) dan memasukkan data peserta.'),
(156, 29, 3, 'Operator mengunggah surat keterangan kepala sekolah dan pakta integritas tiap siswa pada portal yang sama, serta melengkapi data sekolah di laman komunikasi OSN-K (anbk.kemendikdasmen.go.id/osnk) memakai NPSN dan kode registrasi.'),
(157, 29, 4, 'Peserta mengikuti seleksi bertingkat: OSN-K (kab/kota), OSN-P (provinsi), semifinal nasional, lalu final nasional. Dinas pendidikan kab/kota ikut memantau peserta OSN-K.'),
(158, 29, 5, 'Siswa yang berminat sebaiknya menghubungi guru pembina atau operator sekolah dan dinas pendidikan setempat untuk jadwal seleksi sekolah.'),
(159, 30, 1, 'Pendaftaran dilakukan lewat sekolah/dinas pendidikan, bukan perorangan: sekolah menyinkronkan data peserta pada portal registrasi Puspresnas.'),
(160, 30, 2, 'Seleksi dimulai di tingkat kab/kota; setelah ada pemenang, dokumen (surat pernyataan, berita acara, SK pemenang) diunggah oleh operator/dinas.'),
(161, 30, 3, 'Pemenang lanjut ke seleksi provinsi, kemudian babak penyisihan nasional (SD/SMP) dan finalis tampil di tingkat nasional.'),
(162, 30, 4, 'Untuk cabang karya (mis. Gambar Bercerita/Ilustrasi), finalis mengirim karya fisik sesuai batas waktu panitia.'),
(163, 30, 5, 'Tanyakan jadwal seleksi tingkat kab/kota ke guru pembina atau dinas pendidikan setempat.'),
(164, 31, 1, 'Pendaftaran dilakukan lewat sekolah/dinas pendidikan; pada 2026 pendaftaran dibuka oleh BPTI Kemendikdasmen mulai 13 Maret 2026.'),
(165, 31, 2, 'Sekolah mengikuti seleksi tingkat kab/kota, lalu pemenang lanjut ke provinsi dan nasional.'),
(166, 31, 3, 'Dokumen dan data peserta diunggah sesuai juknis O2SN 2026 pada laman Pusat Prestasi Nasional.'),
(167, 31, 4, 'Konfirmasikan jadwal seleksi dan syarat kesehatan ke guru olahraga atau dinas pendidikan setempat.'),
(168, 32, 1, 'Pendaftaran dan unggah proposal dilakukan lewat sekolah (operator/guru pembimbing) pada portal Puspresnas sebelum batas 7 Maret 2026 (jenjang SMA).'),
(169, 32, 2, 'Panitia menyeleksi proposal dan memeriksa kemiripan (similarity) serta kelayakan etik.'),
(170, 32, 3, 'Peserta yang lolos menjalankan penelitian sekitar Aprilâ€“Juli dan mengunggah laporan akhir pada Agustus.'),
(171, 32, 4, 'Finalis tampil di final nasional: presentasi dan wawancara, ekspo, dan Research Idea Challenge.'),
(172, 32, 5, 'Tanyakan jadwal dan tautan pendaftaran edisi berikutnya ke guru pembina atau dinas pendidikan.'),
(173, 33, 1, 'Siswa tidak mendaftar sendiri ke nasional: peserta ditentukan lewat seleksi berjenjang mulai dari sekolah dan kab/kota, lalu provinsi.'),
(174, 33, 2, 'Pemenang LKS provinsi diusulkan oleh dinas pendidikan provinsi, yang mengirim daftar peserta dan bidangnya lewat portal LKS nasional.'),
(175, 33, 3, 'Peserta nasional melengkapi dokumen (sertifikat provinsi, SK penetapan, data NISN/Dapodik).'),
(176, 33, 4, 'Tanyakan jadwal LKS tingkat sekolah dan kab/kota ke guru pembina atau dinas pendidikan setempat.'),
(177, 34, 1, 'Pendaftaran dilakukan lewat satuan pendidikan (madrasah/sekolah), bukan perorangan: sekolah membuat akun lembaga di portal OMI Kemenag.'),
(178, 34, 2, 'Operator mengisi formulir data siswa dan mengunggah dokumen; untuk jalur riset ditambah unggah proposal sebelum batas waktu.'),
(179, 34, 3, 'Siswa mengikuti tes berbasis komputer tingkat kab/kota, kemudian provinsi.'),
(180, 34, 4, 'Peserta terbaik maju ke final nasional (tes dan eksperimen untuk sains; presentasi untuk riset).'),
(181, 34, 5, 'Tanyakan jadwal dan kuota ke guru pembina atau Kantor Kemenag setempat.'),
(182, 35, 1, 'Ketua tim membuat akun di situs pendaftaran KMIPN dan memverifikasi lewat tautan yang dikirim ke email.'),
(183, 35, 2, 'Lengkapi data tim (nama tim, kategori, politeknik, dosen pembimbing) dan data anggota beserta unggahan KTM.'),
(184, 35, 3, 'Bayar biaya pendaftaran dan unggah bukti bayar.'),
(185, 35, 4, 'Tunggu verifikasi panitia (1-5 hari kerja); hasilnya dikirim ke email ketua tim.'),
(186, 35, 5, 'Unggah proposal, poster, dan dokumen lain sesuai kategori, lalu ikuti penyisihan dan final jika lolos.'),
(187, 36, 1, 'Perguruan tinggi menyelenggarakan seleksi internal dan menunjuk panitia/operator kampus.'),
(188, 36, 2, 'Operator kampus mendaftarkan peserta lewat sistem daring Kemdiktisaintek (kompetisicerdas.kemdiktisaintek.go.id).'),
(189, 36, 3, 'Ikuti uji sistem, technical meeting, dan try-out daring sebelum seleksi wilayah.'),
(190, 36, 4, 'Ikuti seleksi wilayah secara daring; peserta terbaik diumumkan sebagai peserta nasional.'),
(191, 36, 5, 'Peserta nasional mengikuti seleksi tatap muka di Universitas Airlangga, Surabaya.'),
(192, 37, 1, 'Perguruan tinggi mendaftarkan akun operator di portal Simbelmawa (periode pendaftaran akun PT).'),
(193, 37, 2, 'Operator kampus mendaftarkan tim (2 debater + N1 adjudicator) lewat portal NUDC-KDMI; sistem first come first serve.'),
(194, 37, 3, 'Lengkapi surat rekomendasi pimpinan PT dan KTM, lalu tunggu verifikasi berkas.'),
(195, 37, 4, 'Ikuti seminar dan pengarahan, lalu seleksi wilayah daring.'),
(196, 37, 5, 'Tim yang lolos registrasi ulang dan mengikuti babak nasional luring.'),
(197, 38, 1, 'Perguruan tinggi mendaftarkan akun operator di portal Simbelmawa.'),
(198, 38, 2, 'Operator kampus mendaftarkan tim KDMI lewat portal NUDC-KDMI (first come first serve).'),
(199, 38, 3, 'Unggah surat rekomendasi pimpinan PT dan KTM, lalu tunggu verifikasi.'),
(200, 38, 4, 'Ikuti seminar, pengarahan, dan seleksi wilayah daring.'),
(201, 38, 5, 'Tim yang lolos registrasi ulang dan bertanding di babak nasional luring.'),
(202, 39, 1, 'Siapkan tim, proposal PDF, borang, dan video demonstrasi; minta surat pengantar pimpinan PT.'),
(203, 39, 2, 'Kirim proposal dan video secara daring lewat situs kontesrobotindonesia.id sebelum batas waktu.'),
(204, 39, 3, 'Ikuti penilaian proposal dan visitasi daring (Zoom, 10-15 menit).'),
(205, 39, 4, 'Tunggu pengumuman hasil seleksi.'),
(206, 39, 5, 'Tim yang lolos mengikuti KRAI Tingkat Nasional.'),
(207, 40, 1, 'Perguruan tinggi membuat akun di kompetisicerdas.kemdiktisaintek.go.id.'),
(208, 40, 2, 'Pimpinan PT bidang kemahasiswaan menandatangani surat pengantar.'),
(209, 40, 3, 'PT menjalankan seleksi internal, lalu mengunggah daftar tim, profil, dan proposal.'),
(210, 40, 4, 'Tim lolos seleksi nasional didaftarkan ulang untuk tahap final.'),
(211, 40, 5, 'Finalis menyelesaikan karya final dan tampil di final luring.'),
(212, 41, 1, 'Pilih cabang yang diminati di situs compfest.id/competition.'),
(213, 41, 2, 'Baca guidebook cabang tersebut (syarat, ukuran tim, aturan).'),
(214, 41, 3, 'Daftar pada batch 1 (17 Juni - 9 Juli 2026) atau batch 2 (10 - 18 Juli 2026) lewat tautan pendaftaran di halaman cabang.'),
(215, 41, 4, 'Ikuti sesi pengenalan, technical meeting, dan babak penyisihan sesuai jadwal cabang.'),
(216, 41, 5, 'Finalis diumumkan 11 September 2026, lalu mengikuti technical meeting, mentoring, dan babak final pada 26-27 September 2026.'),
(217, 42, 1, 'Buka hology.ub.ac.id dan pilih cabang di halaman Competitions.'),
(218, 42, 2, 'Baca ketentuan cabang (syarat, tim, format karya).'),
(219, 42, 3, 'Daftar pada periode Early Bird atau Reguler Batch 1/2 sesuai jadwal cabang.'),
(220, 42, 4, 'Kirim karya sebelum batas final submission (Holopaper: 7 September 2026).'),
(221, 42, 5, 'Finalis mengikuti technical meeting dan final day di FILKOM UB.'),
(222, 43, 1, 'Buat akun atau masuk di spaceappschallenge.org, lalu verifikasi email.'),
(223, 43, 2, 'Daftar ke Hackathon 2026 (dibuka mulai 26 Agustus 2026, paling lambat 15 November).'),
(224, 43, 3, 'Pilih Local Event terdekat atau Universal Event.'),
(225, 43, 4, 'Bentuk atau gabung tim (pembentukan tim dibuka 17 September 2026) dan pilih satu tantangan.'),
(226, 43, 5, 'Ikuti acara 14-15 November 2026 dan kirim proyek sebelum Local Event Anda berakhir.'),
(227, 44, 1, 'Klik tautan singkat'),
(228, 44, 2, 'Bayar biaya pendaftaran ke e-wallet pribadi'),
(229, 44, 3, 'Unggah karya'),
(230, 44, 4, 'Tunggu \'pengumuman kemenangan\''),
(231, 45, 1, 'Daftar di situs'),
(232, 45, 2, 'Bayar'),
(233, 45, 3, 'Unggah proposal');

-- --------------------------------------------------------

--
-- Struktur dari tabel `program_timeline`
--

CREATE TABLE `program_timeline` (
  `id` int NOT NULL,
  `id_program` int NOT NULL,
  `urutan` tinyint NOT NULL,
  `tahap` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `waktu` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `program_timeline`
--

INSERT INTO `program_timeline` (`id`, `id_program`, `urutan`, `tahap`, `waktu`) VALUES
(1, 1, 1, 'Pendaftaran dibuka', '15 Jan 2027'),
(2, 1, 2, 'Pendaftaran ditutup', '17 Feb 2027'),
(3, 1, 3, 'Seleksi Administrasi', 'Feb-Mar 2027'),
(4, 1, 4, 'Tes Bakat Skolastik', 'Apr 2027'),
(5, 1, 5, 'Wawancara Substansi', 'Mei-Jun 2027'),
(6, 1, 6, 'Pengumuman', 'Jul 2027'),
(7, 2, 1, 'Pendaftaran', 'Agustus (20-24 Agustus 2026 menurut tanggal buka/tutup di PDF)'),
(8, 2, 2, 'Seleksi Administrasi', 'September'),
(9, 2, 3, 'Pengumuman Administrasi', 'September'),
(10, 2, 4, 'Seleksi Wawancara', 'Oktober'),
(11, 2, 5, 'Pengumuman Final', 'Oktober'),
(12, 3, 1, 'Periode 1 - Pendaftaran', '16-30 Januari 2026'),
(13, 3, 2, 'Periode 1 - Pengumuman seleksi dokumen', '10 Februari 2026'),
(14, 3, 3, 'Periode 1 - Ujian hafalan', '23-24 Februari 2026'),
(15, 3, 4, 'Periode 1 - Pengumuman seleksi hafalan', '26 Februari 2026'),
(16, 3, 5, 'Periode 1 - Wawancara', '6 Maret 2026'),
(17, 3, 6, 'Periode 1 - Pengumuman ujian tahap 1', '9 Maret 2026'),
(18, 3, 7, 'Periode 1 - Ujian tahap 2 (khusus Kedokteran)', '4 April 2026'),
(19, 3, 8, 'Periode 1 - Hasil kelulusan', '10 April 2026'),
(20, 3, 9, 'Periode 2 - Pendaftaran', '23 Maret-5 April 2026'),
(21, 3, 10, 'Periode 2 - Pengumuman seleksi dokumen', '20 April 2026'),
(22, 3, 11, 'Periode 2 - Ujian hafalan', '23 April 2026'),
(23, 3, 12, 'Periode 2 - Pengumuman seleksi hafalan', '24 April 2026'),
(24, 3, 13, 'Periode 2 - Wawancara', '28 April 2026'),
(25, 3, 14, 'Periode 2 - Pengumuman hasil', '4 Mei 2026'),
(26, 4, 1, 'Periode 1 - Pendaftaran', '9-31 Maret 2026'),
(27, 4, 2, 'Periode 1 - Pengumuman seleksi dokumen', '8 April 2026'),
(28, 4, 3, 'Periode 1 - Technical meeting', '13 April 2026'),
(29, 4, 4, 'Periode 1 - Tes tulis', '16 April 2026'),
(30, 4, 5, 'Periode 1 - Wawancara', '20 April 2026'),
(31, 4, 6, 'Periode 1 - Hasil kelulusan', '30 April 2026'),
(32, 4, 7, 'Periode 2 - Pendaftaran', '11-29 Mei 2026 (di header PDF tertulis 1-29 Mei 2026)'),
(33, 4, 8, 'Periode 2 - Pengumuman seleksi dokumen', '10 Juni 2026'),
(34, 4, 9, 'Periode 2 - Technical meeting', '15 Juni 2026'),
(35, 4, 10, 'Periode 2 - Tes tulis', '18 Juni 2026'),
(36, 4, 11, 'Periode 2 - Wawancara', '20 Juni 2026'),
(37, 4, 12, 'Periode 2 - Hasil kelulusan', '30 Juni 2026'),
(38, 5, 1, 'Pembukaan pendaftaran', '5 Desember 2026'),
(39, 5, 2, 'Penutupan pendaftaran', '29 Januari 2027'),
(40, 5, 3, 'Tes online', '31 Januari 2027'),
(41, 5, 4, 'Pengumuman hasil', 'Belum dicantumkan'),
(42, 5, 5, 'Penetapan beasiswa', 'Mengikuti informasi resmi kampus'),
(43, 6, 1, 'Pembukaan pendaftaran mahasiswa', '8 Desember 2026'),
(44, 6, 2, 'Penutupan pendaftaran mahasiswa', '23 Desember 2026'),
(45, 6, 3, 'Verifikasi awal fakultas', 'Setelah pendaftaran mahasiswa'),
(46, 6, 4, 'Batas pengiriman usulan dan berkas fakultas', '28 Desember 2026'),
(47, 6, 5, 'Pengumuman hasil', 'Belum dicantumkan'),
(48, 7, 1, 'Pendaftaran akun siswa', '3 Februari 2026 - 1 November 2026'),
(49, 7, 2, 'Jalur SNBP', '10 - 18 Februari 2026'),
(50, 7, 3, 'Pengumuman SNBP', '31 Maret 2026'),
(51, 7, 4, 'Jalur UTBK-SNBT', '25 Maret - 7 April 2026'),
(52, 7, 5, 'Seleksi mandiri PTN dan PTS', '15 Juni - 1 November 2026'),
(53, 7, 6, 'Jadwal 2027', 'Belum diumumkan'),
(54, 8, 1, 'Pendataan dan usulan calon penerima oleh sekolah (periode pertama)', 'Februari - April 2026'),
(55, 8, 2, 'Pendataan dan usulan calon penerima oleh sekolah (periode kedua)', 'September - Oktober 2026'),
(56, 8, 3, 'Penetapan penerima oleh pusat', 'Untuk satu tahun anggaran; tanggal pasti belum dicantumkan'),
(57, 8, 4, 'Pengecekan status dan penyaluran dana', 'Sepanjang tahun sesuai SK penetapan; tanggal pasti belum dicantumkan'),
(58, 9, 1, 'Pendaftaran online dibuka', '8 April 2026'),
(59, 9, 2, 'Pendaftaran online ditutup', '10 Juni 2026'),
(60, 9, 3, 'Seleksi administrasi', '11 - 29 Juni 2026'),
(61, 9, 4, 'Tes tertulis online', '1 - 14 Juli 2026'),
(62, 9, 5, 'Tes tertulis luring dan wawancara', '20 Juli - 26 September 2026'),
(63, 9, 6, 'Pengumuman akhir', '1 Oktober 2026'),
(64, 9, 7, 'Edisi berikutnya (2027/2028)', 'Belum diumumkan'),
(65, 10, 1, 'Pendaftaran dibuka', '1 Juli 2026'),
(66, 10, 2, 'Pendaftaran ditutup', '7 September 2026'),
(67, 10, 3, 'Tahapan seleksi', 'Belum dicantumkan di sumber resmi (cohort 2026 berlangsung Juli - November 2025)'),
(68, 10, 4, 'Pelantikan penerima', 'Belum diumumkan (cohort 2026 dilantik 14 Januari 2026)'),
(69, 11, 1, 'Pendaftaran di kampus mitra (contoh edisi 2026)', 'Sekitar 13 - 28 April 2026 (berbeda tiap kampus)'),
(70, 11, 2, 'Seleksi administrasi di kampus', 'April 2026 (contoh: 15 - 21 April atau 27 April di beberapa kampus)'),
(71, 11, 3, 'Wawancara', 'April - Mei 2026 (berbeda tiap kampus)'),
(72, 11, 4, 'Pengumuman penerima', 'April - Mei 2026 (contoh: 22 April atau 13 Mei di beberapa kampus)'),
(73, 11, 5, 'Batch 2 program vokasi BI Jawa Tengah (contoh)', 'Pendaftaran online sampai 11 Mei 2026'),
(74, 11, 6, 'Edisi 2027', 'Belum diumumkan'),
(75, 12, 1, 'Sosialisasi beasiswa (contoh sesi di FEB UNAIR)', '2 Mei 2026'),
(76, 12, 2, 'Pendaftaran online dibuka', '2 Mei 2026 (menurut pengumuman ITK)'),
(77, 12, 3, 'Pendaftaran ditutup', '31 Mei 2026'),
(78, 12, 4, 'Seleksi dan pengumuman', 'Belum dicantumkan di sumber yang dibuka'),
(79, 12, 5, 'Peluncuran penerima 2026', 'Jumat, 4 Desember (tahun mengikuti artikel Katadata, belum dipastikan 2026)'),
(80, 13, 1, 'Sosialisasi dan pembukaan pendaftaran online (contoh Universitas Andalas)', '16 Februari 2026'),
(81, 13, 2, 'Pendaftaran online (contoh Universitas Hasanuddin)', '26 Februari - 7 Maret 2026'),
(82, 13, 3, 'Batas pendaftaran (contoh UGM, setelah diperpanjang dari 7 Maret)', '19 April 2026'),
(83, 13, 4, 'Seleksi dokumen, wawancara, validasi kampus, pengumuman akhir', 'Tanggal pasti belum dicantumkan di sumber resmi'),
(84, 13, 5, 'Pendaftaran tambahan (S1 teknik semester 7 di 10 PTN tertentu)', '12 - 22 November 2026'),
(85, 13, 6, 'Edisi 2027/2028', 'Belum diumumkan'),
(86, 14, 1, 'Pendaftaran', '9 - 27 September 2026'),
(87, 14, 2, 'Seleksi administrasi', '28 September - 4 Oktober 2026'),
(88, 14, 3, 'Pengumuman lulus administrasi', '4 Oktober 2026'),
(89, 14, 4, 'Wawancara', '5 - 18 Oktober 2026'),
(90, 14, 5, 'Masa sanggah', '19 - 25 Oktober 2026'),
(91, 14, 6, 'Pengumuman akhir', '28 Oktober 2026'),
(92, 15, 1, 'Pendaftaran online', '1 April - 31 Mei 2026'),
(93, 15, 2, 'Seleksi administrasi', '1 - 15 Juni 2026 (pengumuman 16 Juni)'),
(94, 15, 3, 'Masa sanggah', '17 - 18 Juni 2026 (hasil 22 Juni)'),
(95, 15, 4, 'Asesmen akademik dan psikologis', '25 - 29 Juni 2026 (pengumuman 1 Juli)'),
(96, 15, 5, 'Wawancara', '3 - 20 Juli 2026'),
(97, 15, 6, 'Pengumuman kelulusan', '27 Juli 2026'),
(98, 15, 7, 'Perkuliahan dimulai', 'Agustus 2026'),
(99, 16, 1, 'Portal pendaftaran IISMA 2024 dibuka', '23 Januari 2024'),
(100, 16, 2, 'Batas pengajuan berkas ke kampus (contoh UGM)', '14 Februari 2024 (berbeda tiap kampus)'),
(101, 16, 3, 'Portal pendaftaran ditutup', '19 Februari 2024'),
(102, 16, 4, 'Seleksi berkas lalu wawancara', 'Tanggal tidak tercantum (tahapan menurut skema IISMA Co-funding 2023)'),
(103, 16, 5, 'Pengumuman penerima', 'Belum dicantumkan di sumber resmi'),
(104, 16, 6, 'Edisi 2025/2026', 'Belum ada pengumuman resmi yang bisa diverifikasi'),
(105, 17, 1, 'Pendaftaran dibuka', '4 Agustus 2026'),
(106, 17, 2, 'Pendaftaran ditutup', '6 Oktober 2026 (11:00 UTC)'),
(107, 17, 3, 'Pemeriksaan kelayakan dan penilaian reading committee', 'Oktober 2026 - Januari 2027'),
(108, 17, 4, 'Pengumuman shortlist wawancara', 'Pertengahan Februari 2027'),
(109, 17, 5, 'Wawancara di kedutaan/komisi tinggi Inggris', 'Maret - April 2027'),
(110, 17, 6, 'Hasil seleksi', 'Mulai pertengahan Juni 2027'),
(111, 17, 7, 'Batas unconditional offer universitas UK', '8 Juli 2027, 17:00 BST'),
(112, 17, 8, 'Mulai studi', 'September/Oktober 2027'),
(113, 18, 1, 'Pendaftaran dibuka', '1 Februari 2026'),
(114, 18, 2, 'Sesi informasi online', 'Februari - Maret 2026'),
(115, 18, 3, 'Pendaftaran ditutup', '30 April 2026, pukul 11:00 WIB'),
(116, 18, 4, 'Seleksi dan pengumuman hasil', 'Belum dicantumkan di sumber resmi untuk edisi 2027'),
(117, 18, 5, 'Mulai studi di Australia', '2027'),
(118, 19, 1, 'Pendaftaran online dan pengiriman berkas', '1 - 19 April 2026 (berkas tiba paling lambat 19 April, 23.59 WIB)'),
(119, 19, 2, 'Pengumuman seleksi dokumen', '12 Juni 2026'),
(120, 19, 3, 'Ujian tulis', 'Juni/Juli 2026'),
(121, 19, 4, 'Pengumuman hasil ujian tulis', '10 Juli 2026'),
(122, 19, 5, 'Wawancara di Kedubes Jepang, Jakarta', 'Juli/Agustus 2026'),
(123, 19, 6, 'Pengumuman hasil wawancara', 'Juli/Agustus 2026'),
(124, 19, 7, 'Pengumuman final MEXT', 'Februari 2027'),
(125, 19, 8, 'Keberangkatan ke Jepang', 'April 2027'),
(126, 20, 1, 'Jalur kedutaan dibuka', '15 September 2026'),
(127, 20, 2, 'Pendaftaran jalur kedutaan ditutup', '30 September 2026 (tanggal spesifik Indonesia belum terverifikasi)'),
(128, 20, 3, 'Seleksi tahap 1 oleh kedutaan (wawancara)', 'Belum dicantumkan di sumber resmi untuk edisi 2027'),
(129, 20, 4, 'Seleksi tahap 2 oleh NIIED', 'Belum dicantumkan di sumber resmi'),
(130, 20, 5, 'Batas pilihan universitas final (tahap 3)', '29 Desember 2026, 18.00'),
(131, 20, 6, 'Pengumuman final', '7 Januari 2027'),
(132, 20, 7, 'Tahun akademik dimulai', 'Maret 2027'),
(133, 21, 1, 'Pendaftaran', '2027-01-21 â€“ 2027-02-25'),
(134, 21, 2, 'Seleksi berkas', 'Setelah penutupan'),
(135, 21, 3, 'Wawancara daring', 'Dua minggu setelah penutupan'),
(136, 21, 4, 'Pengumuman', 'Satu bulan setelah penutupan'),
(137, 22, 1, 'Pendaftaran', '2027-01-06 â€“ 2027-01-14 (kuota terbatas, segera transfer)'),
(138, 22, 2, 'Pengumuman', 'Langsung setelah transfer'),
(139, 23, 1, 'Pendaftaran', '2027-01-31 â€“ 2027-03-12'),
(140, 24, 1, 'Pendaftaran', 'Jun-Jul 2027'),
(141, 24, 2, 'Penyisihan Daring', 'Agu 2027'),
(142, 24, 3, 'Pengumuman Finalis', 'Sep 2027'),
(143, 24, 4, 'Babak Final Nasional', 'Okt 2027'),
(144, 25, 1, 'Unggah Proposal', 'Feb-Mar 2027'),
(145, 25, 2, 'Pengumuman Pendanaan', 'Mei 2027'),
(146, 25, 3, 'Pelaksanaan & PKP2', 'Jun-Sep 2027'),
(147, 25, 4, 'PIMNAS ke-40', 'Okt/Nov 2027'),
(148, 26, 1, 'Pendaftaran', 'Des 2026 - Jan 2027'),
(149, 26, 2, 'Penyisihan', 'Feb 2027'),
(150, 26, 3, 'Babak Final & Seminar', 'Mar 2027'),
(151, 27, 1, 'Seleksi fakultas', '4 November-18 Desember 2026'),
(152, 27, 2, 'Pengiriman delegasi', 'Paling lambat 22 Desember 2026'),
(153, 27, 3, 'PILMAPRES Challenges', '1-28 Januari 2027'),
(154, 27, 4, 'Batas pengumpulan dokumen universitas', '29 Januari 2027'),
(155, 27, 5, 'Evaluasi dokumen', '30 Januari-3 Februari 2027'),
(156, 27, 6, 'Wawancara', '4 Februari 2027'),
(157, 27, 7, 'Presentasi', '8 Februari 2027'),
(158, 27, 8, 'Pengumuman pemenang', '15 Februari 2027'),
(159, 28, 1, 'Pendaftaran/pengajuan', '25 November-26 Desember 2026'),
(160, 28, 2, 'Seleksi dan pengumuman lanjutan', 'Belum dirinci; menunggu informasi resmi penyelenggara'),
(161, 29, 1, 'Seleksi sekolah (OSN-S)', 'Januariâ€“Februari 2026'),
(162, 29, 2, 'Pendaftaran & finalisasi peserta (portal)', '1â€“28 Februari 2026'),
(163, 29, 3, 'Seleksi kab/kota (OSN-K)', '18â€“19 Juni 2026 (uji coba 6â€“7 Mei; hasil 3 Juli 2026)'),
(164, 29, 4, 'Seleksi provinsi (OSN-P)', '27â€“29 Juli 2026 (hasil 5 Agustus 2026)'),
(165, 29, 5, 'Semifinal nasional', '12 Agustus 2026 (hasil 18 Agustus 2026)'),
(166, 29, 6, 'Final nasional SMA', '14â€“20 September 2026; penutupan 19 September 2026 di Malang'),
(167, 30, 1, 'Sosialisasi', '13 Februari 2026 (SD/SMP); 14 Februari 2026 (SMA)'),
(168, 30, 2, 'Pendaftaran & sinkronisasi data', '16 Februariâ€“31 Maret 2026'),
(169, 30, 3, 'Tingkat kab/kota', '6 Aprilâ€“22 Mei 2026 (SD/SMP); 6 Aprilâ€“2 Mei 2026 (SMA)'),
(170, 30, 4, 'Seleksi provinsi/babak penyisihan', 'SD/SMP: 8â€“29 Juni 2026 (mandiri provinsi) dan 6â€“10 Juli 2026 (penyisihan nasional); SMA: 13 Juliâ€“6 September 2026'),
(171, 30, 5, 'Pengumuman finalis', '20 Juli 2026 (SD/SMP); 14 September 2026 (SMA)'),
(172, 30, 6, 'Final nasional', '28 Septemberâ€“3 Oktober 2026 (SD/SMP); 6â€“12 Oktober 2026 (SMA)'),
(173, 31, 1, 'Pendaftaran dibuka', '13 Maret 2026'),
(174, 31, 2, 'Seleksi kab/kota dan provinsi', 'Tanggal tidak ditemukan'),
(175, 31, 3, 'Final nasional SD/MI & SMP/MTs', '17â€“23 Agustus 2026 (DKI Jakarta)'),
(176, 31, 4, 'Final nasional pendidikan khusus', '7â€“12 September 2026'),
(177, 31, 5, 'Final nasional SMA/MA/SMK/MAK', '9â€“15 November 2026'),
(178, 32, 1, 'Unggah proposal (SMA)', 'Ditutup 7 Maret 2026 (tanggal buka tidak ditemukan)'),
(179, 32, 2, 'Pelaksanaan penelitian', 'Aprilâ€“Juli 2026'),
(180, 32, 3, 'Unggah laporan akhir', 'Agustus 2026'),
(181, 32, 4, 'Final nasional', '24â€“30 September 2026, Tangerang Selatan (penutupan dilaporkan 29 Septemberâ€“1 Oktober 2026)'),
(182, 33, 1, 'Seleksi sekolah, kab/kota, provinsi', 'Tanggal tidak ditemukan'),
(183, 33, 2, 'Pembukaan LKS nasional (Depok)', '27 Juli 2026'),
(184, 33, 3, 'Pelaksanaan nasional (hybrid)', '27 Juliâ€“1 Agustus 2026'),
(185, 34, 1, 'Pendaftaran Riset & unggah proposal', '22 Agustusâ€“2 September 2026'),
(186, 34, 2, 'Pendaftaran Sains', '27 Agustusâ€“2 September 2026'),
(187, 34, 3, 'Seleksi kab/kota (CBT)', '7â€“8 September 2026 (uji coba 4â€“5 September; pengumuman 12 September 2026)'),
(188, 34, 4, 'Seleksi provinsi', '5â€“6 Oktober 2026 (pengumuman 10 Oktober 2026)'),
(189, 34, 5, 'Final nasional Sains', 'Dilaporkan berbeda antarsumber: 10â€“11 November 2026 (jadwal juknis versi Tirto) vs final 23 November 2026 (Disway); penganugerahan 26 November 2026 di Asrama Haji Pondok Gede'),
(190, 35, 1, 'Peluncuran dan sosialisasi (daring)', '6 Juni 2026'),
(191, 35, 2, 'Pendaftaran dan pengumpulan proposal', '6 Juni - 11 Juli 2026'),
(192, 35, 3, 'Penyisihan Tahap 1', 'mulai 20 Juli 2026 (tanggal beda per kategori; satu sumber menyebut 20-25 Juli)'),
(193, 35, 4, 'Penyisihan Tahap 2', '27 Juli - 1 Agustus 2026 (menurut satu sumber)'),
(194, 35, 5, 'Pengumuman finalis', '8 Agustus 2026'),
(195, 35, 6, 'Final (hybrid, Makassar)', '9-11 September 2026'),
(196, 36, 1, 'Panduan dipublikasikan', '9 Maret 2026'),
(197, 36, 2, 'Sosialisasi daring', '10 Maret 2026'),
(198, 36, 3, 'Pendaftaran', '10 Maret - 17 April 2026'),
(199, 36, 4, 'Uji sistem, technical meeting, try-out (daring)', 'awal April 2026'),
(200, 36, 5, 'Seleksi wilayah (daring)', 'awal Mei 2026'),
(201, 36, 6, 'Pengumuman peserta nasional', 'awal Mei 2026'),
(202, 36, 7, 'Seleksi nasional (luring, Unair Surabaya)', '8-12 Juni 2026'),
(203, 37, 1, 'Sosialisasi', '24 Juli 2025'),
(204, 37, 2, 'Pendaftaran akun perguruan tinggi', '1-8 Agustus 2025'),
(205, 37, 3, 'Pendaftaran peserta', '9-31 Agustus 2025'),
(206, 37, 4, 'Verifikasi berkas / pengumuman', '1-7 September / 8 September 2025'),
(207, 37, 5, 'Seleksi wilayah NUDC (daring)', 'pengarahan 19 September, lomba 20-21 September 2025'),
(208, 37, 6, 'Pengumuman hasil seleksi wilayah', '2 Oktober 2025'),
(209, 37, 7, 'Registrasi ulang peserta nasional', '2-9 Oktober 2025'),
(210, 37, 8, 'NUDC nasional (luring, Unsoed)', '20-26 Oktober 2025'),
(211, 38, 1, 'Sosialisasi', '24 Juli 2025'),
(212, 38, 2, 'Pendaftaran akun perguruan tinggi', '1-8 Agustus 2025'),
(213, 38, 3, 'Pendaftaran peserta', '9-31 Agustus 2025'),
(214, 38, 4, 'Verifikasi berkas / pengumuman', '1-7 September / 8 September 2025'),
(215, 38, 5, 'Seleksi wilayah KDMI (daring)', 'pengarahan 26 September, lomba 27-28 September 2025'),
(216, 38, 6, 'Pengumuman hasil seleksi wilayah', '2 Oktober 2025'),
(217, 38, 7, 'Registrasi ulang peserta nasional', '2-9 Oktober 2025'),
(218, 38, 8, 'KDMI nasional (luring, Unsoed)', '20-26 Oktober 2025'),
(219, 39, 1, 'Sosialisasi', '24 April 2026'),
(220, 39, 2, 'Batas kirim proposal dan video', '5 Juni 2026'),
(221, 39, 3, 'Penilaian proposal', '8-9 Juni 2026'),
(222, 39, 4, 'Visitasi daring', '10-13 Juni 2026'),
(223, 39, 5, 'Pengumuman hasil seleksi', '16 Juni 2026'),
(224, 39, 6, 'KRAI Tingkat Nasional (Universitas Jember)', '9-12 Juli 2026'),
(225, 40, 1, 'Peluncuran dan sosialisasi', '19 Mei 2026'),
(226, 40, 2, 'Seleksi internal PT dan pendaftaran seleksi nasional', '19 Mei - 19 Juli 2026'),
(227, 40, 3, 'Penjurian seleksi nasional', '20 Juli - 13 Agustus 2026'),
(228, 40, 4, 'Pengumuman finalis', '18 Agustus 2026'),
(229, 40, 5, 'Pendaftaran final', '19-23 Oktober 2026'),
(230, 40, 6, 'Babak final (luring, Bandung)', '17-19 November 2026 (panduan menjadwalkan 2-4 November 2026)'),
(231, 41, 1, 'Pendaftaran batch 1', '17 Juni - 9 Juli 2026'),
(232, 41, 2, 'Pendaftaran batch 2', '10 - 18 Juli 2026'),
(233, 41, 3, 'Babak penyisihan', 'Bervariasi per cabang: CTF 29 Agustus 2026; DAD 30 Agustus 2026; AIC 17 Juni - 25 Agustus 2026; IGI submission 24 - 31 Agustus 2026'),
(234, 41, 4, 'Pengumuman finalis', '11 September 2026'),
(235, 41, 5, 'Babak final / showcase', '26 - 27 September 2026'),
(236, 42, 1, 'Pendaftaran Early Bird (Holopaper)', '4 - 10 Agustus 2026'),
(237, 42, 2, 'Pendaftaran Reguler Batch 1 (Holopaper)', '11 - 24 Agustus 2026'),
(238, 42, 3, 'IT Exhibition', '26 - 27 Agustus 2026'),
(239, 42, 4, 'Pendaftaran Reguler Batch 2 (Holopaper)', '25 Agustus - 7 September 2026'),
(240, 42, 5, 'Final submission (Holopaper)', '7 September 2026'),
(241, 42, 6, 'Pengumuman finalis (Holopaper)', '22 September 2026'),
(242, 42, 7, 'Technical meeting finalis (Holopaper)', '27 September 2026'),
(243, 42, 8, 'Final day dan awarding', '3 Oktober 2026'),
(244, 43, 1, 'Pembuatan akun, pendaftaran, dan pemilihan Local Event dibuka', '26 Agustus 2026'),
(245, 43, 2, 'Pembentukan tim dibuka', '17 September 2026'),
(246, 43, 3, 'Hackathon dan pengiriman proyek', '14 - 15 November 2026'),
(247, 43, 4, 'Survei peserta dibuka', '30 November 2026'),
(248, 43, 5, 'Pengumuman Global Nominees/Finalists', 'Belum dijadwalkan (diundur dari rencana Desember 2026)'),
(249, 43, 6, 'Showcase Global Winner', 'Awal 2027 (virtual)'),
(250, 44, 1, 'Pendaftaran', '2027-01-01 â€“ 2027-01-16'),
(251, 44, 2, 'Pengumuman pemenang', 'Dua hari setelah penutupan'),
(252, 45, 1, 'Pendaftaran', '2027-01-26 â€“ 2027-03-02');

-- --------------------------------------------------------

--
-- Struktur dari tabel `risk_checks`
--

CREATE TABLE `risk_checks` (
  `id_check` int NOT NULL,
  `judul` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `penyelenggara` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `url` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `biaya` int NOT NULL DEFAULT '0',
  `deskripsi` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_original_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_stored_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_mime` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_size_bytes` int UNSIGNED DEFAULT NULL,
  `extracted_text` mediumtext COLLATE utf8mb4_unicode_ci,
  `risk_score` int NOT NULL DEFAULT '0',
  `risk_level` enum('rendah','sedang','tinggi') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'rendah',
  `indicators_json` longtext COLLATE utf8mb4_unicode_ci,
  `recommendation` text COLLATE utf8mb4_unicode_ci,
  `source` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'heuristic',
  `dibuat_pada` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `risk_checks`
--

INSERT INTO `risk_checks` (`id_check`, `judul`, `penyelenggara`, `url`, `biaya`, `deskripsi`, `risk_score`, `risk_level`, `indicators_json`, `recommendation`, `source`, `dibuat_pada`) VALUES
(1, 'https://beassiwajaya.com', NULL, 'https://beassiwajaya.com', 0, 'melakukan pembayaran dahulu untuk mendapatkan beasiswa dan percaya 100% langsung dapet beasiswa.', 0, 'rendah', '[]', 'Indikator risiko rendah, tetap pastikan sumber informasi berasal dari kanal resmi.', 'web-client', '2026-12-22 06:04:34'),
(2, 'Beasiswa Kilat Jaya', 'Anon', 'https://beassiwajaya.com', 50000, 'Melakukan pembayaran dahulu untuk mendapatkan beasiswa dan percaya 100% langsung dapet beasiswa.', 25, 'rendah', '[\"Biaya terdeteksi lebih dari 0\"]', 'Indikator risiko rendah, tetap pastikan sumber informasi berasal dari kanal resmi.', 'heuristic', '2026-12-22 06:08:50');

-- --------------------------------------------------------

--
-- Struktur dari tabel `transaksi_langganan`
--

CREATE TABLE `transaksi_langganan` (
  `id_transaksi` int NOT NULL,
  `id_user` int DEFAULT NULL,
  `id_paket` int NOT NULL,
  `nama_paket` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `harga` int NOT NULL DEFAULT '0',
  `total_bayar` int NOT NULL DEFAULT '0',
  `metode_pembayaran` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status_pembayaran` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `status` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `dibuat_pada` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `transaksi_langganan`
--

INSERT INTO `transaksi_langganan` (`id_transaksi`, `id_user`, `id_paket`, `nama_paket`, `harga`, `total_bayar`, `metode_pembayaran`, `status_pembayaran`, `status`, `dibuat_pada`) VALUES
(1, NULL, 2, '', 0, 50000, 'qris', 'lunas', 'pending', '2026-12-22 06:21:07');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int UNSIGNED NOT NULL,
  `nama` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('user','admin') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user',
  `peran_aplikasi` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT 'Pengguna Gratis',
  `jenjang` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `asal_instansi` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tanggal_daftar` date DEFAULT NULL,
  `status_langganan` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT 'Gratis',
  `berakhir_langganan` date DEFAULT NULL,
  `foto` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `catatan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `nama`, `email`, `password`, `role`, `peran_aplikasi`, `jenjang`, `asal_instansi`, `tanggal_daftar`, `status_langganan`, `berakhir_langganan`, `foto`, `catatan`, `created_at`) VALUES
(1, 'Admin Utama Scholampia', 'admin.utama@example.com', '$2y$10$NqvjnFD.AjenEj3UTQ1tN.ajn5vqz/VjWHrbanjYnLxoolOard8Ta', 'admin', 'Admin', NULL, NULL, '2026-11-20', NULL, NULL, 'avatar-admin-01.png', NULL, '2026-12-20 17:36:41'),
(2, 'Admin Verifikator Satu', 'admin.verif1@example.com', '$2y$10$bIlWeDDUwyNL1emowbezEuq8rgJnlbj4vNyx2Mip0beLTg8IvSGfW', 'admin', 'Admin', NULL, NULL, '2026-11-22', NULL, NULL, 'avatar-admin-02.png', NULL, '2026-12-20 17:36:41'),
(3, 'Admin Verifikator Dua', 'admin.verif2@example.com', '$2y$10$UzX1r770JCEAeOBim91Jg.Q5tg89xNSyo.ST8z.o2ORASeM.iHGe6', 'admin', 'Admin', NULL, NULL, '2026-12-01', NULL, NULL, NULL, NULL, '2026-12-20 17:36:41'),
(4, 'Putri Maharani', 'putri.maharani@example.com', '$2y$10$tDIlbdVlSyuDrDVw0YdXYeg/bgL9Jpbmbm.CwAkj2zSerkfWYQahe', 'user', 'Pengguna Gratis', 'SMA/SMK', 'SMA Negeri 1 Contoh', '2026-12-12', 'Gratis', NULL, 'avatar-user-01.png', NULL, '2026-12-20 17:36:41'),
(5, 'Rangga Prasetyo', 'rangga.prasetyo@example.com', '$2y$10$fSXB8FRITXrA0J9d/XNh7urkPJIPgkvoBuHuDTk2DftYB8XwnxonW', 'user', 'Pengguna Gratis', 'S1', 'Universitas Islam Indonesia', '2026-12-09', 'Gratis', NULL, NULL, NULL, '2026-12-20 17:36:41'),
(6, 'Citra Dewanti', 'citra.dewanti@example.com', '$2y$10$Ys1cDyVoiw.Y7ZBROAWQ3e6t6OQ5FvIIDKXlSBwMn2u21dcUgJaOK', 'user', 'Pengguna Gratis', 'D2/D3', 'Politeknik Negeri Contoh', '2026-12-13', 'Gratis', NULL, 'avatar-user-03.png', NULL, '2026-12-20 17:36:41'),
(7, 'Bagas Setiawan', 'bagas.setiawan@example.com', '$2y$10$xfYgQe2bDjIkfBIxSZY1beOsofMvURes1CQLdq9V0mVG.pK.DpICq', 'user', 'Pengguna Gratis', 'S1', 'Universitas Gadjah Mada', '2026-12-16', 'Gratis', NULL, NULL, NULL, '2026-12-20 17:36:41'),
(8, 'Nabila Azzahra', 'nabila.azzahra@example.com', '$2y$10$aHORgjnD3ZjbbXq4pc0itOpf.By7TMgLtU0Bh6ffFrdWsjm8g9jHG', 'user', 'Pengguna Gratis', 'SMA/SMK', 'SMK Negeri 2 Contoh', '2026-12-18', 'Gratis', NULL, 'avatar-user-05.png', NULL, '2026-12-20 17:36:41'),
(9, 'Yoga Firmansyah', 'yoga.firmansyah@example.com', '$2y$10$wVgdO16Q4W2bf/qIZTsl8uZ780W8J/I0ns/fpEZdaHdQc1FuV2C4a', 'user', 'Pengguna Gratis', 'S2', 'Universitas Indonesia', '2026-10-23', 'Premium berakhir', '2026-12-02', NULL, 'pernah premium (langganan sudah berakhir)', '2026-12-20 17:36:41'),
(10, 'Intan Permatasari', 'intan.permatasari@example.com', '$2y$10$V0COF.bhN.hBjnIbRSfGAeUnh4Y5i8VMo3H.sSrf/SQVUSiJgbXbi', 'user', 'Pengguna Gratis', 'Fresh Graduate', 'Universitas Negeri Yogyakarta', '2026-12-21', 'Gratis', NULL, 'avatar-user-07.png', NULL, '2026-12-20 17:36:41'),
(11, 'Fadhil Ramadhan', 'fadhil.ramadhan@example.com', '$2y$10$8cMr38t5rmq2qh62zgEU9el5Au0KQyGR19nbWP1l9gLRZ2cCba2A2', 'user', 'Pengguna Gratis', 'S1', 'Telkom University', '2026-12-23', 'Gratis', NULL, NULL, NULL, '2026-12-20 17:36:41'),
(12, 'Melati Kusumawati', 'melati.kusumawati@example.com', '$2y$10$sDBu4KxUghPVvmS1pjr8buBf94c52xlbJWmtxMGJdjqNnJ/XkeDWi', 'user', 'Pengguna Gratis', 'SMP', 'SMP Negeri 3 Contoh', '2026-12-25', 'Gratis', NULL, 'avatar-user-09.png', NULL, '2026-12-20 17:36:41'),
(13, 'Dimas Anggoro', 'dimas.anggoro@example.com', '$2y$10$ZtFZ9shvv7JdgRCDDZiESeZ1dpaO397IyloGsTyHQAqU1TdXwj0Ja', 'user', 'Pengguna Gratis', 'S1', 'Universitas Andalas', '2026-10-13', 'Premium berakhir', '2026-11-22', NULL, 'pernah premium (langganan sudah berakhir)', '2026-12-20 17:36:41'),
(14, 'Aisyah Zahra', 'aisyah.zahra@example.com', '$2y$10$VaUS7S7IHCtjQ9nQVmbHwuvtRpC8ZwLTGgZ.ICuRJkeaeShli0tV.', 'user', 'Pengguna Premium', 'S1', 'Universitas Islam Indonesia', '2026-11-27', 'Premium aktif', '2027-05-26', 'avatar-user-10.png', NULL, '2026-12-20 17:36:41'),
(15, 'Rafi Maulana', 'rafi.maulana@example.com', '$2y$10$opuZiJeupLyuPpZwLAqlbu4m9VrqPA/gqI.wJeT.71f3ZUECwzXjy', 'user', 'Pengguna Premium', 'S1', 'Universitas Gadjah Mada', '2026-11-26', 'Premium aktif', '2027-01-29', 'avatar-user-11.png', NULL, '2026-12-20 17:36:41'),
(16, 'Tiara Anindya', 'tiara.anindya@example.com', '$2y$10$RnfmMM.BCoMlUOD5aOmaAeaFBGhtN/QZUh5/A0RA/BJ5fxnp7AoJS', 'user', 'Pengguna Premium', 'SMA/SMK', 'SMA Negeri 5 Contoh', '2026-11-16', 'Premium aktif', '2027-01-21', NULL, NULL, '2026-12-20 17:36:41'),
(17, 'Kenzo Alfarizi', 'kenzo.alfarizi@example.com', '$2y$10$Zpv5gzchq9Jkn/.U9MnJf.M4rMdvQoJsz1rqdCPyaASa8gvWxHT3K', 'user', 'Pengguna Premium', 'S1', 'Telkom University', '2026-11-12', 'Premium aktif', '2027-11-12', 'avatar-user-13.png', NULL, '2026-12-20 17:36:41'),
(18, 'Maharani Sekar', 'maharani.sekar@example.com', '$2y$10$37dh7Um7MehBYFRgvviNJu3H04kMUqdj8GkpyF77ZvT1xgbvRG0pm', 'user', 'Pengguna Premium', 'D2/D3', 'Politeknik Negeri Contoh', '2026-12-11', 'Premium aktif', '2027-06-10', 'avatar-user-14.png', NULL, '2026-12-20 17:36:41'),
(19, 'Galih Pangestu', 'galih.pangestu@example.com', '$2y$10$8p.QfbW85wnjJg/QJ9oPm.x9Iogiqr00QQFTd5U1XQURvFK0dyPG.', 'user', 'Pengguna Premium', 'S2', 'Institut Teknologi Bandung', '2026-12-26', 'Premium aktif', '2027-12-27', NULL, NULL, '2026-12-20 17:36:41'),
(20, 'Zahwa Khairunnisa', 'zahwa.khairunnisa@example.com', '$2y$10$2dEbqYYQr.aSQe.5E9ABPejOaaX/6FYIWtjMBxVPYbxfmxnaCXMOK', 'user', 'Pengguna Premium', 'Fresh Graduate', 'Universitas Brawijaya', '2027-01-04', 'Premium aktif', '2027-02-04', 'avatar-user-16.png', NULL, '2026-12-20 17:36:41'),
(21, 'Bayu Nugroho', 'bayu.nugroho@example.com', '$2y$10$dV0O6mbiJvnRELyjc15CbeOodhCaZolCPQyDmVR3sMSOQFF9pQ4Am', 'user', 'Pengguna Premium', 'S1', 'Universitas Diponegoro', '2026-10-12', 'Premium aktif', '2027-04-11', 'avatar-user-17.png', NULL, '2026-12-20 17:36:41'),
(22, 'Cantika Ayuningtyas', 'cantika.ayuningtyas@example.com', '$2y$10$w1nAyn.OvRAfMJZbsdMxhukduMzx300.jE/vwwl1MsH4mhh0PyQee', 'user', 'Pengguna Premium', 'S1', 'Universitas Airlangga', '2026-12-01', 'Premium aktif', '2027-02-01', NULL, NULL, '2026-12-20 17:36:41'),
(23, 'Raditya Pradana', 'raditya.pradana@example.com', '$2y$10$70eZ97mDnTg1nFf2WpPeA.WZ6TcONMyxuVitsXsqY/6yPJDGqGbla', 'user', 'Pengguna Premium', 'S1', 'Universitas Andalas', '2026-10-02', 'Premium aktif', '2027-10-03', 'avatar-user-19.png', NULL, '2026-12-20 17:36:41'),
(24, 'Nadia Rahmawati', 'nadia.mentor@example.com', '$2y$10$gISJuFFuEq8W70XJo6cSce6ACfVuQA5dH3l1Gpbafno8H8qxRMDNi', 'user', 'Mentor (MNT-01)', 'S2', 'Universitas Indonesia', '2026-11-14', NULL, NULL, 'mentor-nadia.png', 'akun login mentor; di DB role tetap user', '2026-12-20 17:36:41'),
(25, 'Fajar Pratama', 'fajar.mentor@example.com', '$2y$10$K101mZ8Nq.P5mGCmJuKkC.AW3BTVLnxI/O2O0J9E4iUyrCISWmyCK', 'user', 'Mentor (MNT-02)', 'S1', 'Institut Teknologi Sepuluh Nopember', '2026-11-14', NULL, NULL, 'mentor-fajar.png', 'akun login mentor; di DB role tetap user', '2026-12-20 17:36:41'),
(26, 'Bima Saputra', 'bima.mentor@example.com', '$2y$10$GOV8mnr.1H8I4ShcJ7z.neuVdeO6FavFdONud6wnrQC/fQ/waQXte', 'user', 'Mentor (MNT-06)', 'S1', 'Universitas Brawijaya', '2026-11-15', NULL, NULL, 'mentor-bima.png', 'akun login mentor; di DB role tetap user', '2026-12-20 17:36:41'),
(27, 'Perwakilan Yayasan Cahaya Nusantara', 'panitia.cahaya@example.com', '$2y$10$AveA3zLQIti1fn0G2J60jeLFuAlRP2ocbbrbVnDM4BdTGwY29CB6e', 'user', 'Penyelenggara (fiktif)', NULL, 'Yayasan Cahaya Nusantara (FIKTIF)', '2026-11-24', NULL, NULL, NULL, 'akun penyelenggara fiktif; di DB role tetap user', '2026-12-20 17:36:41'),
(28, 'Panitia Nusantara Inovasi', 'panitia.nusantara@example.com', '$2y$10$wqrgAPiINYZ0eRaI4gt.0OyRaX91wsOtxQ5NnOk7DHJ79kD1z1Fe2', 'user', 'Penyelenggara (fiktif)', NULL, 'Nusantara Inovasi Pelajar (FIKTIF)', '2026-12-27', NULL, NULL, NULL, 'akun penyelenggara fiktif (status menunggu verifikasi)', '2026-12-20 17:36:41'),
(29, 'Budi Santoso', 'budi.test@example.com', '$2y$10$QAZHCLqhYC8oQUbIVVyjP.qfQtLyEA7xa0w8fKq/d8peWPLaL4pJy', 'user', 'Pengguna Gratis', 'S2', NULL, NULL, 'Gratis', NULL, NULL, NULL, '2026-12-20 18:36:26'),
(30, 'FIRSTLY JAVIERRAZEL HERMAWAN', 'firstly.udniez@gmail.com', '$2y$10$Dsy67eSm/bD2xqDfbBf.vuIaRo/VxpGlVlcwxL7Wvd8EpsPrbAINS', 'user', 'Pengguna Gratis', 'D4/S1', NULL, NULL, 'Gratis', NULL, NULL, NULL, '2026-12-22 06:03:29');

--
-- Indeks untuk tabel yang dibuang
--

--
-- Indeks untuk tabel `jadwal_sesi`
--
ALTER TABLE `jadwal_sesi`
  ADD PRIMARY KEY (`id_jadwal`),
  ADD KEY `id_mentor` (`id_mentor`),
  ADD KEY `id_program` (`id_program`);

--
-- Indeks untuk tabel `materi_kelas`
--
ALTER TABLE `materi_kelas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_program` (`id_program`);

--
-- Indeks untuk tabel `mentor`
--
ALTER TABLE `mentor`
  ADD PRIMARY KEY (`id_mentor`);

--
-- Indeks untuk tabel `mentor_program`
--
ALTER TABLE `mentor_program`
  ADD PRIMARY KEY (`id_mentor`,`id_program`),
  ADD KEY `id_program` (`id_program`);

--
-- Indeks untuk tabel `mentor_riwayat`
--
ALTER TABLE `mentor_riwayat`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_mentor` (`id_mentor`);

--
-- Indeks untuk tabel `paket_langganan`
--
ALTER TABLE `paket_langganan`
  ADD PRIMARY KEY (`id_langganan`);

--
-- Indeks untuk tabel `penyelenggara`
--
ALTER TABLE `penyelenggara`
  ADD PRIMARY KEY (`id_penyelenggara`);

--
-- Indeks untuk tabel `program`
--
ALTER TABLE `program`
  ADD PRIMARY KEY (`id_program`),
  ADD UNIQUE KEY `kode` (`kode`),
  ADD KEY `id_penyelenggara` (`id_penyelenggara`);

--
-- Indeks untuk tabel `program_deskripsi`
--
ALTER TABLE `program_deskripsi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_program` (`id_program`);

--
-- Indeks untuk tabel `program_dokumen`
--
ALTER TABLE `program_dokumen`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_program` (`id_program`);

--
-- Indeks untuk tabel `program_jenjang`
--
ALTER TABLE `program_jenjang`
  ADD PRIMARY KEY (`id_program`,`jenjang`);

--
-- Indeks untuk tabel `program_langkah`
--
ALTER TABLE `program_langkah`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_program` (`id_program`);

--
-- Indeks untuk tabel `program_timeline`
--
ALTER TABLE `program_timeline`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_program` (`id_program`);

--
-- Indeks untuk tabel `risk_checks`
--
ALTER TABLE `risk_checks`
  ADD PRIMARY KEY (`id_check`);

--
-- Indeks untuk tabel `transaksi_langganan`
--
ALTER TABLE `transaksi_langganan`
  ADD PRIMARY KEY (`id_transaksi`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_users_email` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `jadwal_sesi`
--
ALTER TABLE `jadwal_sesi`
  MODIFY `id_jadwal` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT untuk tabel `materi_kelas`
--
ALTER TABLE `materi_kelas`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=127;

--
-- AUTO_INCREMENT untuk tabel `mentor`
--
ALTER TABLE `mentor`
  MODIFY `id_mentor` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT untuk tabel `mentor_riwayat`
--
ALTER TABLE `mentor_riwayat`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT untuk tabel `paket_langganan`
--
ALTER TABLE `paket_langganan`
  MODIFY `id_langganan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `penyelenggara`
--
ALTER TABLE `penyelenggara`
  MODIFY `id_penyelenggara` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT untuk tabel `program`
--
ALTER TABLE `program`
  MODIFY `id_program` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT untuk tabel `program_deskripsi`
--
ALTER TABLE `program_deskripsi`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=121;

--
-- AUTO_INCREMENT untuk tabel `program_dokumen`
--
ALTER TABLE `program_dokumen`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=209;

--
-- AUTO_INCREMENT untuk tabel `program_langkah`
--
ALTER TABLE `program_langkah`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=234;

--
-- AUTO_INCREMENT untuk tabel `program_timeline`
--
ALTER TABLE `program_timeline`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=253;

--
-- AUTO_INCREMENT untuk tabel `risk_checks`
--
ALTER TABLE `risk_checks`
  MODIFY `id_check` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `transaksi_langganan`
--
ALTER TABLE `transaksi_langganan`
  MODIFY `id_transaksi` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `jadwal_sesi`
--
ALTER TABLE `jadwal_sesi`
  ADD CONSTRAINT `jadwal_sesi_ibfk_1` FOREIGN KEY (`id_mentor`) REFERENCES `mentor` (`id_mentor`) ON DELETE CASCADE,
  ADD CONSTRAINT `jadwal_sesi_ibfk_2` FOREIGN KEY (`id_program`) REFERENCES `program` (`id_program`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `materi_kelas`
--
ALTER TABLE `materi_kelas`
  ADD CONSTRAINT `materi_kelas_ibfk_1` FOREIGN KEY (`id_program`) REFERENCES `program` (`id_program`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `mentor_program`
--
ALTER TABLE `mentor_program`
  ADD CONSTRAINT `mentor_program_ibfk_1` FOREIGN KEY (`id_mentor`) REFERENCES `mentor` (`id_mentor`) ON DELETE CASCADE,
  ADD CONSTRAINT `mentor_program_ibfk_2` FOREIGN KEY (`id_program`) REFERENCES `program` (`id_program`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `mentor_riwayat`
--
ALTER TABLE `mentor_riwayat`
  ADD CONSTRAINT `mentor_riwayat_ibfk_1` FOREIGN KEY (`id_mentor`) REFERENCES `mentor` (`id_mentor`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `program`
--
ALTER TABLE `program`
  ADD CONSTRAINT `program_ibfk_1` FOREIGN KEY (`id_penyelenggara`) REFERENCES `penyelenggara` (`id_penyelenggara`);

--
-- Ketidakleluasaan untuk tabel `program_deskripsi`
--
ALTER TABLE `program_deskripsi`
  ADD CONSTRAINT `program_deskripsi_ibfk_1` FOREIGN KEY (`id_program`) REFERENCES `program` (`id_program`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `program_dokumen`
--
ALTER TABLE `program_dokumen`
  ADD CONSTRAINT `program_dokumen_ibfk_1` FOREIGN KEY (`id_program`) REFERENCES `program` (`id_program`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `program_jenjang`
--
ALTER TABLE `program_jenjang`
  ADD CONSTRAINT `program_jenjang_ibfk_1` FOREIGN KEY (`id_program`) REFERENCES `program` (`id_program`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `program_langkah`
--
ALTER TABLE `program_langkah`
  ADD CONSTRAINT `program_langkah_ibfk_1` FOREIGN KEY (`id_program`) REFERENCES `program` (`id_program`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `program_timeline`
--
ALTER TABLE `program_timeline`
  ADD CONSTRAINT `program_timeline_ibfk_1` FOREIGN KEY (`id_program`) REFERENCES `program` (`id_program`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
