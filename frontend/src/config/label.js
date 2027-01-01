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

// warna badge kategori: beasiswa emas, lomba oranye (sesuai prototipe).
// nama kelasnya ada di styles/komponen.css
export const WARNA_KATEGORI = { beasiswa: 'badge-gold', lomba: 'badge-orange' }

// peran mentor itu nempel ke PROGRAM, bukan ke orangnya. satu mentor bisa jadi "alumni penerima"
// di program A tapi "pemenang" di program B. makanya kunci perannya: penerima | pemenang | lembaga,
// dan tulisannya beda-beda tergantung dipakai di mana:
//  - profil : badge di profil mentor dan kartu dashboard
//  - baris  : tulisan kecil di daftar "Program yang dibimbing"
//  - kartu  : keterangan di kartu mentor pada halaman per program
//  - chip   : tombol filter peran
export const PERAN = {
  penerima: { profil: 'Alumni penerima beasiswa', baris: 'Alumni penerima', kartu: 'Alumni penerima program ini', chip: 'Alumni penerima' },
  pemenang: { profil: 'Pemenang lomba', baris: 'Pemenang', kartu: 'Pemenang program ini', chip: 'Pemenang lomba' },
  lembaga: { profil: 'Perwakilan lembaga penyelenggara', baris: 'Perwakilan lembaga', kartu: 'Perwakilan lembaga penyelenggara', chip: 'Perwakilan lembaga' },
}

// 6 materi kelas mentoring (sama buat semua mentor dan semua program, sesuai prototipe)
export const MATERI_KELAS = [
  'Overview program',
  'Tahapan dan timeline seleksi',
  'Panduan pendaftaran',
  'Sesi bimbingan',
  'Q&A',
  'Penutup',
]

// pilihan jenjang di form daftar dan profil (nilainya sama dengan tabel jenjang di database)
export const JENJANG_PENGGUNA = ['SMA/SMK', 'D3', 'D4/S1', 'S2', 'S3', 'Fresh Graduate']

// status pendaftaran program (dihitung di utils/program.js) -> tulisan dan warna badge
export const LABEL_STATUS_PROGRAM = {
  'akan-dibuka': 'Akan dibuka',
  dibuka: 'Pendaftaran dibuka',
  'segera-tutup': 'Segera ditutup',
  selesai: 'Sudah ditutup',
  'perlu-dicek': 'Tanggal perlu dicek',
}
export const WARNA_STATUS_PROGRAM = {
  'akan-dibuka': 'badge-blue',
  dibuka: 'badge-green',
  'segera-tutup': 'badge-orange',
  selesai: 'badge-red',
  'perlu-dicek': 'badge-navy',
}

export const LABEL_STATUS_SESI = {
  tersedia: 'Tersedia',
  penuh: 'Kuota penuh',
  terjadwal: 'Terjadwal',
  menunggu: 'Menunggu konfirmasi',
  selesai: 'Selesai',
  dibatalkan: 'Dibatalkan',
}

// penjelasan singkat tiap jenis sesi (kuncinya sama dengan kolom topik di jadwal_sesi)
export const DESKRIPSI_SESI = {
  'Panduan Pendaftaran': 'Alur, syarat, dan jadwal seleksi',
  'Review Berkas': 'Cek esai, CV, proposal, atau portofolio',
  'Persiapan Seleksi': 'Latihan tes, wawancara, atau presentasi',
  'Tanya Jawab': 'Bahas kendala masing-masing peserta',
}

// warna badge kategori artikel edukasi
export const FORMAT_PROGRAM = { dalam_negeri: 'Dalam negeri', luar_negeri: 'Luar negeri', online: 'Online', campuran: 'Campuran' }

export const WARNA_ARTIKEL = { Keamanan: 'badge-red', Beasiswa: 'badge-gold', Lomba: 'badge-orange', 'Tips Daftar': 'badge-blue' }
