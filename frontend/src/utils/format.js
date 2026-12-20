// fungsi kecil buat nampilin tanggal, rupiah, dan alamat file gambar.
// dipisah dari komponen biar bisa dipakai ulang dan gampang dites sendiri.

// 'YYYY-MM-DD' -> '15 Jan 2027'. kalau kosong balikin '-'
export function formatTanggal(iso) {
  if (!iso) return '-'
  const d = new Date(iso + 'T00:00:00')
  return new Intl.DateTimeFormat('id-ID', { day: 'numeric', month: 'short', year: 'numeric' }).format(d)
}

// 'YYYY-MM-DD HH:MM:SS' (format DATETIME dari MySQL) -> '15 Des 2026, 19.30'
export function formatTanggalJam(waktu) {
  if (!waktu) return '-'
  const d = new Date(waktu.replace(' ', 'T'))
  const tgl = new Intl.DateTimeFormat('id-ID', { day: 'numeric', month: 'short', year: 'numeric' }).format(d)
  const jam = new Intl.DateTimeFormat('id-ID', { hour: '2-digit', minute: '2-digit' }).format(d)
  return `${tgl}, ${jam} WIB`
}

// 20000 -> 'Rp20.000'
export function formatRupiah(angka) {
  return 'Rp' + new Intl.NumberFormat('id-ID').format(angka)
}

// tambah n hari ke tanggal hari ini, hasilnya 'YYYY-MM-DD' (dipakai buat masa berlaku premium)
export function tanggalSetelahHari(n, dari = new Date()) {
  const d = new Date(dari)
  d.setDate(d.getDate() + n)
  return d.toISOString().slice(0, 10)
}

// path gambar di data (misal 'assets/img/poster/a.jpg') -> alamat yang benar,
// termasuk kalau nanti situs di-deploy di subfolder (GitHub Pages)
export function assetUrl(path) {
  return import.meta.env.BASE_URL + String(path).replace(/^\//, '')
}

// 'HH:MM' -> '19.30 WIB' (semua jam di aplikasi ini WIB, jadi selalu ditulis)
export function jamWib(hhmm) {
  return hhmm ? hhmm.replace(':', '.') + ' WIB' : '-'
}

// jadwal sesi: '2026-12-15 19:00:00' + '20:30' -> '15 Des 2026, 19.00 – 20.30 WIB'
export function formatRentangJam(waktu, selesai) {
  if (!waktu) return '-'
  const d = new Date(waktu.replace(' ', 'T'))
  const tgl = new Intl.DateTimeFormat('id-ID', { day: 'numeric', month: 'short', year: 'numeric' }).format(d)
  const mulai = waktu.slice(11, 16).replace(':', '.')
  return selesai ? `${tgl}, ${mulai} – ${selesai.replace(':', '.')} WIB` : `${tgl}, ${mulai} WIB`
}
