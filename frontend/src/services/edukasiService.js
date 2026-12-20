const API_BASE = (
  import.meta.env.VITE_API_BASE_URL || 'http://localhost/Scholampia/backend/api'
).replace(/\/+$/, '')

const EDUKASI_FALLBACK = [
  {
    id: 1,
    judul: 'Ciri Beasiswa Palsu yang Meminta Biaya Administrasi',
    kategori: 'Beasiswa',
    ringkasan:
      'Kenali pola penipuan seleksi beasiswa yang meminta transfer dana pendaftaran, pemberkasan, atau biaya visa di awal.',
    konten:
      'Penyelenggara beasiswa resmi tidak memungut biaya seleksi atau pencairan dana. Selalu cek domain email panitia, bandingkan tautan formulir dengan situs resmi kampus atau lembaga, dan hindari mengunggah KTP atau data rekening ke formulir tak terverifikasi.',
    sumber: 'Tim Anti-Scam Scholampia',
    durasiBaca: '4 menit',
    tanggalTerbit: '2026-11-10',
  },
  {
    id: 2,
    judul: 'Waspada Grup Lomba Berkedok Proposal Berbayar',
    kategori: 'Lomba',
    ringkasan:
      'Cara membedakan kompetisi akademik asli dengan akun kloningan yang meminta uang jaminan atau biaya juri.',
    konten:
      'Periksa rekam jejak penyelenggara sebelumnya, pastikan rekening tujuan atas nama organisasi atau institusi (bukan rekening pribadi mendadak), dan minta surat edaran resmi sebelum mengirim berkas.',
    sumber: 'Panduan Kompetisi',
    durasiBaca: '3 menit',
    tanggalTerbit: '2026-11-18',
  },
  {
    id: 3,
    judul: 'Amankan Akun & Dokumen Sebelum Mengisi Form Pendaftaran',
    kategori: 'Keamanan Akun',
    ringkasan:
      'Langkah cepat mencegah phishing tautan pendek, bot WhatsApp, dan kebocoran transkrip nilai.',
    konten:
      'Gunakan autentikasi dua faktor pada email kampus, jangan pernah membagikan kode OTP atau kata sandi, dan simpan salinan PDF dokumen dengan watermark keperluan pendaftaran.',
    sumber: 'Keamanan Digital',
    durasiBaca: '5 menit',
    tanggalTerbit: '2026-12-01',
  },
]

function normalisasiArtikel(item, index = 0) {
  const row = item && typeof item === 'object' ? item : {}
  return {
    id: Number(row.id ?? row.id_edukasi ?? index + 1),
    judul: String(row.judul || 'Panduan Anti-Scam'),
    kategori: String(row.kategori || 'Umum'),
    ringkasan: String(row.ringkasan || ''),
    konten: String(row.konten || row.ringkasan || ''),
    sumber: String(row.sumber || 'Scholampia'),
    durasiBaca: String(row.durasiBaca || row.durasi_baca || '3 menit'),
    tanggalTerbit: String(row.tanggalTerbit || row.tanggal_terbit || ''),
  }
}

export async function ambilDaftarEdukasi({ kategori = '', q = '' } = {}) {
  const params = new URLSearchParams()
  if (kategori && kategori !== 'Semua') params.set('kategori', kategori)
  if (q && q.trim()) params.set('q', q.trim())

  const qs = params.toString() ? `?${params.toString()}` : ''

  try {
    const res = await fetch(`${API_BASE}/edukasi.php${qs}`, {
      headers: { Accept: 'application/json' },
    })
    if (!res.ok) throw new Error(`HTTP ${res.status}`)

    const json = await res.json()
    const rawList = Array.isArray(json)
      ? json
      : Array.isArray(json?.data)
        ? json.data
        : []

    if (rawList.length > 0) {
      return rawList.map(normalisasiArtikel)
    }
  } catch {
    // Fallback lokal bila backend belum aktif atau tabel kosong
  }

  return EDUKASI_FALLBACK.filter((item) => {
    const cocokKategori =
      !kategori || kategori === 'Semua' || item.kategori.toLowerCase() === kategori.toLowerCase()
    const needle = q.trim().toLowerCase()
    const cocokQ =
      !needle ||
      item.judul.toLowerCase().includes(needle) ||
      item.ringkasan.toLowerCase().includes(needle) ||
      item.konten.toLowerCase().includes(needle)
    return cocokKategori && cocokQ
  })
}