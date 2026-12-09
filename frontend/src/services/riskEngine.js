// mesin skor risiko buat halaman "Cek Keaslian".
// ini rule-based (aturan kata kunci + cek domain), BUKAN API AI. kriterianya diambil dari dokumen
// "Analisis Kriteria Penipuan/Scam Beasiswa dan Lomba" (10 kriteria), disederhanakan jadi 7 indikator.
//
// fungsi utamanya: analisisRisiko({ tautan, deskripsi, adaPoster }, daftarPenyelenggara)
// balikannya: { skor 0-100, level, indikator[], keyakinan, rekomendasi[], catatan[] }
//
// prinsip dari dokumen analisis (jangan dilanggar kalau nambah aturan):
//  - informasi yang nggak ada BUKAN bukti aman dan BUKAN bukti scam -> status 'belum', nggak nambah skor
//  - biaya / sertifikat berbayar / pemenang banyak nggak otomatis scam, makanya paling tinggi 'waspada'
//    kecuali ada tanda yang jelas (minta transfer ke rekening pribadi, minta OTP, dst)
//  - hasilnya cuma rekomendasi awal, bukan keputusan hukum

// ---- daftar kata kunci (gampang ditambah, tinggal isi array-nya) ----
const SHORTENER = ['bit.ly', 'tinyurl.com', 's.id', 'cutt.ly', 't.ly', 'rebrand.ly', 'is.gd', 'shorturl.at']
const BLOG_GRATIS = ['blogspot.', 'wordpress.com', 'wixsite.com', 'weebly.com', 'sites.google.com', 'github.io']
const CHAT_PRIBADI = ['wa.me', 'api.whatsapp.com', 't.me', 'linktr.ee']
const AKHIRAN_RESMI = ['.go.id', '.ac.id', '.sch.id']
const NAMA_LEMBAGA_TERKENAL = ['lpdp', 'djarum', 'kemdik', 'genbi', 'pilmapres', 'gemastik']

const BIAYA_BERAT = ['biaya administrasi', 'biaya pencairan', 'uang jaminan', 'biaya jaminan', 'rekening pribadi', 'tebus', 'pajak pemenang', 'biaya pengiriman hadiah', 'wajib transfer', 'wajib bayar', 'transfer dulu']
const BIAYA_RINGAN = ['biaya sertifikat', 'sertifikat cetak', 'tiket', 'pembayaran', 'transfer', 'bayar', /\brp\.?\s?\d/, 'rupiah']
const BIAYA_DAFTAR = ['biaya pendaftaran', 'biaya registrasi'] // dihitung cuma kalau nggak ada kata "gratis"
const KATA_GRATIS = ['gratis', 'tanpa biaya', 'tidak dipungut biaya', 'tidak memungut biaya', 'bebas biaya']

const JANJI_BERAT = ['dijamin lolos', 'pasti lolos', '100% lolos', '100% dijamin', 'tanpa seleksi', 'pasti menang', 'dijamin menang', 'pasti diterima', 'anda terpilih', 'selamat anda lolos', 'selamat anda menang']
const TEKANAN_WAKTU = ['segera transfer', 'segera bayar', 'segera lakukan pembayaran', 'batas waktu', 'hari ini terakhir', '24 jam', 'kuota terbatas', 'sebelum kuota habis', 'jangan sampai terlewat']

const DATA_SENSITIF_BERAT = [/\botp\b/, /\bpin\b/, 'kata sandi', 'password', 'kode verifikasi', 'cvv']
const DATA_SENSITIF_SEDANG = ['ktp', 'kartu keluarga', /\bkk\b/, 'swafoto', 'selfie', 'nomor rekening']

const CHAT_PRIBADI_TEKS = /whatsapp|\bwa\b|telegram|\bdm\b|chat pribadi|inbox/
const INTERAKSI_SOSMED =/follow|ikuti akun|share|bagikan|repost|\btag\b|undang|invite/g

// bobot tiap indikator (total 100). 'mencurigakan' dapat bobot penuh, 'waspada' separuh.
const BOBOT = { domain: 20, penyelenggara: 15, biaya: 20, janji: 15, pemenang: 10, data: 12, sosmed: 8 }

// ---- fungsi bantu ----
const cocokSalah = (teks, daftar) =>
  daftar.filter((k) => (k instanceof RegExp ? k.test(teks) : teks.includes(k)))

function ambilHost(tautan) {
  try {
    const url = new URL(/^https?:\/\//i.test(tautan) ? tautan : 'https://' + tautan)
    const host = url.hostname.replace(/^www\./, '').toLowerCase()
    return host.includes('.') ? host : null
  } catch {
    return null
  }
}

const buat = (kode, nama, status, catatan) => ({ kode, nama, status, catatan, bobot: BOBOT[kode] })

// ---- tiap indikator = satu fungsi kecil ----
function cekDomain(tautan, resmi) {
  if (!tautan.trim()) return buat('domain', 'Domain tautan', 'belum', 'Tautan belum diisi.')
  const host = ambilHost(tautan.trim())
  if (!host) return buat('domain', 'Domain tautan', 'waspada', 'Format tautan tidak dikenali.')

  const hostResmi = resmi.map((o) => (o.website ? ambilHost(o.website) : null)).filter(Boolean)
  if (hostResmi.some((h) => host === h || host.endsWith('.' + h))) {
    return buat('domain', 'Domain tautan', 'aman', 'Cocok dengan situs resmi penyelenggara terverifikasi.')
  }
  if (AKHIRAN_RESMI.some((a) => host.endsWith(a))) {
    return buat('domain', 'Domain tautan', 'aman', `Domain lembaga pemerintah/pendidikan (${host}).`)
  }
  if (SHORTENER.includes(host)) return buat('domain', 'Domain tautan', 'mencurigakan', 'Tautan singkat menyembunyikan tujuan aslinya.')
  if (BLOG_GRATIS.some((b) => host.includes(b))) return buat('domain', 'Domain tautan', 'mencurigakan', 'Memakai blog/situs gratisan, bukan situs resmi lembaga.')
  if (NAMA_LEMBAGA_TERKENAL.some((n) => host.includes(n))) {
    return buat('domain', 'Domain tautan', 'mencurigakan', 'Mengandung nama lembaga terkenal, tapi bukan domain resminya.')
  }
  if (CHAT_PRIBADI.includes(host)) return buat('domain', 'Domain tautan', 'waspada', 'Pendaftaran diarahkan ke chat pribadi.')
  return buat('domain', 'Domain tautan', 'waspada', 'Domain tidak dikenal, belum bisa dikaitkan ke penyelenggara.')
}

function cekPenyelenggara(teks, tautan, resmi, statusDomain) {
  if (teks.length < 20 && !tautan.trim()) return buat('penyelenggara', 'Rekam jejak penyelenggara', 'belum', 'Belum ada informasi penyelenggara.')

  // cari nama lembaga terverifikasi yang disebut di teks
  const lembaga = resmi.filter((o) => o.jenis === 'lembaga_resmi')
  const disebut = lembaga.find((o) => {
    const kurung = o.nama.match(/\(([^)]+)\)/)
    const alias = kurung ? kurung[1] : o.nama.split(' ').slice(0, 2).join(' ')
    return [o.nama, alias].some((a) => teks.includes(a.toLowerCase()))
  })

  if (disebut) {
    // klaim nama lembaga + domain yang nggak cocok = ciri khas peniruan
    if (statusDomain === 'mencurigakan' || statusDomain === 'waspada') {
      return buat('penyelenggara', 'Rekam jejak penyelenggara', 'mencurigakan', `Mengaku dari ${disebut.nama}, tapi tautannya tidak cocok dengan situs resminya.`)
    }
    return buat('penyelenggara', 'Rekam jejak penyelenggara', 'aman', `${disebut.nama} ada di daftar terverifikasi. Nama dan logo bisa ditiru, tetap cek kanal resminya.`)
  }
  return buat('penyelenggara', 'Rekam jejak penyelenggara', 'waspada', 'Penyelenggara tidak disebut atau belum ada di daftar terverifikasi Scholampia.')
}

function cekBiaya(teks) {
  if (teks.length < 20) return buat('biaya', 'Pemungutan biaya', 'belum', 'Belum ada informasi biaya.')
  if (cocokSalah(teks, BIAYA_BERAT).length) {
    return buat('biaya', 'Pemungutan biaya', 'mencurigakan', 'Ada permintaan biaya/transfer yang tidak wajar (administrasi, jaminan, atau rekening pribadi).')
  }
  const gratis = cocokSalah(teks, KATA_GRATIS).length > 0
  const kataBiaya = [...cocokSalah(teks, BIAYA_RINGAN), ...(gratis ? [] : cocokSalah(teks, BIAYA_DAFTAR))]
  if (kataBiaya.length) return buat('biaya', 'Pemungutan biaya', 'waspada', 'Ada biaya yang perlu dicek: pastikan sudah dijelaskan sejak awal dan rekening atas nama lembaga.')
  if (gratis) return buat('biaya', 'Pemungutan biaya', 'aman', 'Dinyatakan gratis dan tidak terdeteksi permintaan biaya.')
  return buat('biaya', 'Pemungutan biaya', 'belum', 'Biaya tidak disebut. Konfirmasi ke penyelenggara.')
}

function cekJanji(teks) {
  if (teks.length < 20) return buat('janji', 'Janji dan tekanan waktu', 'belum', 'Belum cukup teks untuk dinilai.')
  if (cocokSalah(teks, JANJI_BERAT).length) return buat('janji', 'Janji dan tekanan waktu', 'mencurigakan', 'Menjanjikan lolos/menang tanpa proses seleksi yang jelas.')
  if (cocokSalah(teks, TEKANAN_WAKTU).length) return buat('janji', 'Janji dan tekanan waktu', 'waspada', 'Ada tekanan waktu agar cepat membayar atau mendaftar.')
  return buat('janji', 'Janji dan tekanan waktu', 'aman', 'Tidak terdeteksi janji berlebihan atau tekanan waktu.')
}

function cekPemenang(teks) {
  const bahasPemenang = /pemenang|juara|medali|finalis|sertifikat/.test(teks)
  const adaKriteria = /kriteria|juri|penilaian|rubrik|seleksi|skor/.test(teks)
  const bayarSertifikat = /sertifikat[^.]{0,60}(wajib|tebus|bayar|biaya)|(wajib|tebus|bayar|biaya)[^.]{0,60}sertifikat/.test(teks)

  if (bayarSertifikat) {
    const setelahMenang = /setelah|usai|diumumkan|menang|juara/.test(teks)
    return buat('pemenang', 'Transparansi pemenang', setelahMenang ? 'mencurigakan' : 'waspada',
      setelahMenang ? 'Sertifikat/hadiah harus ditebus setelah pengumuman pemenang.' : 'Sertifikat berbayar: pastikan biayanya diumumkan sejak awal dan tidak wajib.')
  }
  if (bahasPemenang && !adaKriteria) return buat('pemenang', 'Transparansi pemenang', 'waspada', 'Pemenang/penghargaan disebut, tapi kriteria penilaiannya tidak dijelaskan.')
  if (bahasPemenang) return buat('pemenang', 'Transparansi pemenang', 'aman', 'Kriteria penilaian atau seleksi disebutkan.')
  return buat('pemenang', 'Transparansi pemenang', 'belum', 'Mekanisme pemenang tidak disebut.')
}

function cekDataPribadi(teks) {
  if (cocokSalah(teks, DATA_SENSITIF_BERAT).length) return buat('data', 'Keamanan data pribadi', 'mencurigakan', 'Meminta PIN, kata sandi, atau kode OTP. Pendaftaran resmi tidak pernah meminta ini.')
  if (cocokSalah(teks, DATA_SENSITIF_SEDANG).length) {
    // dokumen identitas yang dikirim lewat chat pribadi = tanda yang jauh lebih serius
    if (CHAT_PRIBADI_TEKS.test(teks)) return buat('data', 'Keamanan data pribadi', 'mencurigakan', 'Dokumen identitas/rekening diminta lewat chat pribadi, bukan kanal resmi.')
    return buat('data', 'Keamanan data pribadi', 'waspada', 'Meminta dokumen identitas/rekening. Pastikan lewat kanal resmi dan tujuannya jelas.')
  }
  if (teks.length >= 40) return buat('data', 'Keamanan data pribadi', 'aman', 'Tidak terdeteksi permintaan data sensitif.')
  return buat('data', 'Keamanan data pribadi', 'belum', 'Belum cukup teks untuk dinilai.')
}

function cekSosmed(teks) {
  const jumlah = (teks.match(INTERAKSI_SOSMED) || []).length
  const angkaAkun = Number((teks.match(/(\d+)\s*akun/) || [])[1] || 0)
  if (angkaAkun >= 5 || jumlah >= 6) return buat('sosmed', 'Interaksi media sosial', 'mencurigakan', 'Syarat follow/share terlalu banyak (engagement farming).')
  if (jumlah >= 3) return buat('sosmed', 'Interaksi media sosial', 'waspada', 'Syarat interaksi media sosial cukup banyak.')
  if (teks.length >= 40) return buat('sosmed', 'Interaksi media sosial', 'aman', 'Tidak ada syarat interaksi berlebihan.')
  return buat('sosmed', 'Interaksi media sosial', 'belum', 'Belum cukup teks untuk dinilai.')
}

// ---- fungsi utama ----
export function analisisRisiko({ tautan = '', deskripsi = '', adaPoster = false }, daftarPenyelenggara = []) {
  const teks = deskripsi.toLowerCase().trim()
  const domain = cekDomain(tautan, daftarPenyelenggara)
  const indikator = [
    domain,
    cekPenyelenggara(teks, tautan, daftarPenyelenggara, domain.status),
    cekBiaya(teks),
    cekJanji(teks),
    cekPemenang(teks),
    cekDataPribadi(teks),
    cekSosmed(teks),
  ]

  // hitung skor: mencurigakan = bobot penuh, waspada = setengah
  let skor = indikator.reduce((total, i) => {
    const faktor = i.status === 'mencurigakan' ? 1 : i.status === 'waspada' ? 0.5 : 0
    return total + i.bobot * faktor
  }, 0)

  // satu tanda yang serius cukup bikin kita harus waspada tinggi (sesuai dokumen analisis)
  const status = Object.fromEntries(indikator.map((i) => [i.kode, i.status]))
  if (status.data === 'mencurigakan') skor = Math.max(skor, 70)
  if (status.biaya === 'mencurigakan') skor = Math.max(skor, 55)
  // tanda bahaya yang menumpuk: 1 = minimal "perlu diwaspadai", 2 = tinggi, 3+ = tinggi banget
  const jumlahBahaya = indikator.filter((i) => i.status === 'mencurigakan').length
  if (jumlahBahaya >= 1) skor = Math.max(skor, 35)
  if (jumlahBahaya >= 2) skor = Math.max(skor, 70)
  if (jumlahBahaya >= 3) skor = Math.max(skor, 80)
  skor = Math.min(100, Math.round(skor))

  // batas level sama dengan 3 warna di gauge: 0-34 hijau, 35-69 kuning, 70-100 merah
  const level = skor >= 70 ? 'tinggi' : skor >= 35 ? 'sedang' : 'rendah'
  const labelLevel = { rendah: 'Risiko rendah', sedang: 'Perlu diwaspadai', tinggi: 'Risiko tinggi' }[level]

  const terisi = indikator.filter((i) => i.status !== 'belum').length
  const keyakinan = terisi >= 6 ? 'tinggi' : terisi >= 4 ? 'sedang' : 'rendah'

  const rekomendasi = [
    {
      tinggi: 'Tunda pembayaran dan jangan kirim data pribadi sampai identitas penyelenggara terverifikasi.',
      sedang: 'Konfirmasi biaya dan mekanisme penilaian lewat kontak resmi sebelum mendaftar.',
      rendah: 'Tidak ada indikasi kuat, tapi tetap cek situs atau akun resmi penyelenggara.',
    }[level],
  ]
  indikator.filter((i) => i.status === 'belum').forEach((i) => rekomendasi.push(`Lengkapi/verifikasi: ${i.nama.toLowerCase()}.`))

  const catatan = []
  if (adaPoster) catatan.push('Poster belum dibaca otomatis (belum ada OCR). Salin teks poster ke kolom deskripsi supaya ikut dianalisis.')

  return { skor, level, labelLevel, keyakinan, indikator, rekomendasi, catatan }
}
