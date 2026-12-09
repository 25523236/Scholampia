// kamus label: kode di data (JSON/database) -> tulisan yang tampil di layar.
// kalau mau ganti tulisan di UI, cukup ubah di sini.

export const LABEL_KATEGORI = { beasiswa: 'Beasiswa', lomba: 'Lomba' }

export const LABEL_BANTUAN = {
  dana: 'Bantuan dana',
  materi: 'Materi dan kursus edukasi',
  kombinasi: 'Kombinasi dana dan materi',
}

export const LABEL_BIDANG = {
  'sains-teknologi': 'Sains dan teknologi',
  'seni-desain': 'Seni dan desain',
  bisnis: 'Bisnis',
  olahraga: 'Olahraga',
  umum: 'Umum / multibidang',
}

// peran mentor (dipakai di chip filter, badge kartu, dan halaman detail)
export const LABEL_PERAN = {
  'alumni-beasiswa': 'Alumni Penerima Beasiswa',
  'pemenang-lomba': 'Pemenang Lomba',
  'penyelenggara-beasiswa': 'Penyelenggara Beasiswa',
  'penyelenggara-lomba': 'Penyelenggara Lomba',
}

// 6 materi kelas mentoring (sama buat semua mentor, sesuai prototipe)
export const MATERI_KELAS = [
  'Overview beasiswa',
  'Tahapan dan timeline seleksi',
  'Panduan pendaftaran',
  'Sesi bimbingan',
  'Q&A',
  'Penutup',
]

// pilihan jenjang di form daftar dan profil (nilainya sama dengan tabel jenjang di database)
export const JENJANG_PENGGUNA = ['SMA/SMK', 'D3', 'D4/S1', 'S2', 'S3', 'Fresh Graduate']

export const LABEL_STATUS_SESI = {
  terjadwal: 'Terjadwal',
  menunggu: 'Menunggu konfirmasi',
  selesai: 'Selesai',
  dibatalkan: 'Dibatalkan',
}
