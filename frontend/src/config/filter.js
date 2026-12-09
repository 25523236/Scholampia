// konfigurasi filter katalog. isi filter beasiswa dan lomba beda (sesuai prototipe),
// jadi dibuat sebagai data: komponen FilterSidebar tinggal merender apa pun yang ada di sini.
//
// satu grup = { key, label, opsi: [{ value, label, cocok }] }
// `cocok(program)` itu fungsi yang bilang "program ini lolos opsi ini atau nggak".
// aturannya: antar-opsi dalam satu grup = ATAU, antar-grup = DAN.
import { statusProgram } from '../utils/program'

const punyaJenjang = (daftar) => (p) => p.jenjang.some((j) => daftar.includes(j))
const status = (...yangBoleh) => (p) => yangBoleh.includes(statusProgram(p))

const GRUP_JENJANG_BEASISWA = {
  key: 'jenjang',
  label: 'Jenjang',
  opsi: [
    { value: 'sma', label: 'SMA/SMK', cocok: punyaJenjang(['SMA/SMK']) },
    { value: 's1', label: 'Diploma / S1', cocok: punyaJenjang(['D3', 'D4/S1']) },
    { value: 's2s3', label: 'S2/S3', cocok: punyaJenjang(['S2', 'S3']) },
  ],
}

export const FILTER_BEASISWA = [
  {
    key: 'jenisBantuan',
    label: 'Jenis bantuan',
    opsi: [
      { value: 'dana', label: 'Bantuan dana', cocok: (p) => p.jenisBantuan === 'dana' },
      { value: 'materi', label: 'Materi dan kursus edukasi', cocok: (p) => p.jenisBantuan === 'materi' },
      { value: 'kombinasi', label: 'Kombinasi dana dan materi', cocok: (p) => p.jenisBantuan === 'kombinasi' },
    ],
  },
  GRUP_JENJANG_BEASISWA,
  {
    key: 'status',
    label: 'Status',
    opsi: [
      // "akan dibuka" tidak ada di prototipe, ditambah supaya program yang belum mulai tetap bisa dicari
      { value: 'akan', label: 'Akan dibuka', cocok: status('akan-dibuka') },
      { value: 'dibuka', label: 'Pendaftaran dibuka', cocok: status('dibuka', 'segera-tutup') },
      { value: 'segera', label: 'Segera ditutup', cocok: status('segera-tutup') },
    ],
  },
]

export const FILTER_LOMBA = [
  {
    key: 'bidang',
    label: 'Kategori',
    opsi: [
      { value: 'sains-teknologi', label: 'Sains dan teknologi', cocok: (p) => p.bidang === 'sains-teknologi' },
      { value: 'seni-desain', label: 'Seni dan desain', cocok: (p) => p.bidang === 'seni-desain' },
      { value: 'bisnis', label: 'Bisnis', cocok: (p) => p.bidang === 'bisnis' },
      { value: 'olahraga', label: 'Olahraga', cocok: (p) => p.bidang === 'olahraga' },
      { value: 'umum', label: 'Umum / multibidang', cocok: (p) => p.bidang === 'umum' },
    ],
  },
  {
    key: 'jenjang',
    label: 'Jenjang',
    opsi: [
      { value: 'sma', label: 'SMA/SMK', cocok: punyaJenjang(['SMA/SMK']) },
      { value: 'mahasiswa', label: 'Mahasiswa', cocok: punyaJenjang(['D3', 'D4/S1', 'S2', 'S3']) },
      { value: 'umum', label: 'Umum', cocok: punyaJenjang(['Fresh Graduate']) },
    ],
  },
  {
    key: 'biaya',
    label: 'Biaya pendaftaran',
    opsi: [
      { value: 'gratis', label: 'Gratis', cocok: (p) => p.biaya === 0 },
      { value: 'berbayar', label: 'Berbayar', cocok: (p) => p.biaya > 0 },
    ],
  },
]

export const FILTER_PER_KATEGORI = { beasiswa: FILTER_BEASISWA, lomba: FILTER_LOMBA }
