-- 03_query.sql  |  query buat halaman-halaman Scholampia (tugas kelompok P21)
-- Kelompok 3, kelas E
-- jalanin setelah 01_skema.sql sama 02_data.sql
-- nilai yang diketik langsung (id user, tanggal, jenjang) nanti diganti variabel di PHP

USE scholampia;


-- Q1
-- pertanyaan : program terverifikasi apa aja yang bisa diikuti mahasiswa D4/S1?
-- halaman    : katalog beasiswa & lomba (filter jenjang)
-- teknik     : JOIN 4 tabel. ini juga uji jalur penyelenggara -> program -> program_jenjang -> jenjang
-- hasil      : 5 baris
SELECT p.judul_program, p.kategori, py.nama_penyelenggara,
       p.tanggal_mulai, p.tanggal_tutup, p.biaya_pendaftaran
FROM program p
JOIN penyelenggara py  ON p.id_penyelenggara = py.id_penyelenggara
JOIN program_jenjang pj ON p.id_program = pj.id_program
JOIN jenjang j          ON pj.id_jenjang = j.id_jenjang
WHERE j.nama_jenjang = 'D4/S1'
  AND p.status_verifikasi = 'terverifikasi'
ORDER BY p.tanggal_tutup ASC;


-- Q2
-- pertanyaan : user ini (id 5) udah pesan mentoring sama siapa aja?
-- halaman    : profil pengguna, riwayat mentoring
-- teknik     : JOIN 3 tabel. uji jalur user -> sesi_mentoring -> penyelenggara
-- hasil      : 3 baris
SELECT u.nama, py.nama_penyelenggara AS mentor, s.topik_mentoring,
       s.jadwal_sesi, s.tautan_meeting, s.status_sesi
FROM `user` u
JOIN sesi_mentoring s ON u.id_user = s.id_user
JOIN penyelenggara py ON s.id_penyelenggara = py.id_penyelenggara
WHERE u.id_user = 5
ORDER BY s.jadwal_sesi ASC;


-- Q3
-- pertanyaan : mentor/penyelenggara mana yang belum punya sesi mentoring sama sekali?
-- halaman    : dashboard admin, kelola mentorship
-- teknik     : LEFT JOIN + IS NULL
-- hasil      : 3 baris
SELECT py.id_penyelenggara, py.nama_penyelenggara,
       py.jenis_penyelenggara, py.status_verifikasi
FROM penyelenggara py
LEFT JOIN sesi_mentoring s ON py.id_penyelenggara = s.id_penyelenggara
WHERE s.id_mentoring IS NULL
ORDER BY py.id_penyelenggara;


-- Q4
-- pertanyaan : jenjang mana yang punya minimal 3 program terverifikasi?
-- halaman    : halaman utama / katalog, pilihan filter jenjang yang lagi rame
-- teknik     : JOIN, GROUP BY, HAVING
-- hasil      : 2 baris
SELECT j.nama_jenjang, COUNT(*) AS jumlah_program
FROM jenjang j
JOIN program_jenjang pj ON j.id_jenjang = pj.id_jenjang
JOIN program p          ON pj.id_program = p.id_program
WHERE p.status_verifikasi = 'terverifikasi'
GROUP BY j.id_jenjang, j.nama_jenjang
HAVING COUNT(*) >= 3
ORDER BY jumlah_program DESC;


-- Q5
-- pertanyaan : siapa aja user yang premiumnya masih aktif per 15 Des 2026?
-- halaman    : profil (status Gratis/Premium) + cek akses fitur premium
-- teknik     : subquery pakai IN
-- hasil      : 2 baris
-- tanggalnya sengaja diketik biar hasilnya tetap, di PHP nanti pakai CURDATE()
SELECT id_user, nama, email
FROM `user`
WHERE id_user IN (
    SELECT id_user
    FROM transaksi_langganan
    WHERE status_pembayaran = 'berhasil'
      AND tanggal_berakhir >= '2026-12-15'
)
ORDER BY nama;


-- Q6
-- pertanyaan : detail program GEMASTIK (id 4): syarat, kontak resmi, dan jenjangnya apa?
-- halaman    : detail informasi beasiswa & lomba
-- teknik     : JOIN 4 tabel
-- hasil      : 2 baris (satu baris per jenjang)
SELECT p.judul_program, p.deskripsi, p.syarat_ketentuan,
       p.tanggal_mulai, p.tanggal_tutup, p.poster_url,
       py.nama_penyelenggara, py.email_resmi, py.kontak_resmi,
       j.nama_jenjang
FROM program p
JOIN penyelenggara py   ON p.id_penyelenggara = py.id_penyelenggara
JOIN program_jenjang pj ON p.id_program = pj.id_program
JOIN jenjang j          ON pj.id_jenjang = j.id_jenjang
WHERE p.id_program = 4
ORDER BY j.id_jenjang;
