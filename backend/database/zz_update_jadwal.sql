-- Rapikan jadwal mentoring. Aman dijalankan lebih dari sekali.
USE scholampia;

-- 1) hapus sesi yang lebih dari 60 hari setelah pendaftaran ditutup
DELETE j FROM jadwal_sesi j
JOIN program p ON p.id_program = j.id_program
WHERE DATEDIFF(j.mulai, p.tanggal_tutup) > 60;

-- 2) seragamkan nama sesi jadi 4 jenis
UPDATE jadwal_sesi j
JOIN program p ON p.id_program = j.id_program
SET j.topik = CASE
  WHEN j.topik IN ('Q&A', 'Tanya Jawab') THEN 'Tanya Jawab'
  WHEN DATE(j.mulai) > p.tanggal_tutup THEN 'Persiapan Seleksi'
  WHEN j.topik IN ('Sesi bimbingan', 'Penutup', 'Review Berkas') THEN 'Review Berkas'
  ELSE 'Panduan Pendaftaran'
END;

UPDATE jadwal_sesi SET topik = 'Persiapan Seleksi' WHERE id_jadwal = 30;