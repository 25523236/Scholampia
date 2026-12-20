const API_BASE = (
  import.meta.env.VITE_API_BASE_URL || 'http://localhost/Scholampia/backend/api'
).replace(/\/+$/, '')

const PAKET_DEFAULT = [
  {
    id: 1,
    nama: 'Gratis',
    harga: 0,
    durasiLabel: 'Selamanya',
    fitur: [
      'Info lomba dan beasiswa terverifikasi',
      'Edukasi anti-scam',
      'Simpan peluang',
    ],
  },
  {
    id: 2,
    nama: '1 bulan',
    harga: 20000,
    durasiLabel: 'per bulan',
    fitur: [
      'Katalog dan filter',
      'Edukasi anti-scam',
      'Cek Risiko AI',
      'Mentoring dan jadwal Zoom',
    ],
  },
  {
    id: 3,
    nama: '6 bulan',
    harga: 100000,
    durasiLabel: 'per 6 bulan',
    fitur: [
      'Katalog dan filter',
      'Edukasi anti-scam',
      'Cek Risiko AI',
      'Mentoring dan jadwal Zoom',
    ],
  },
  {
    id: 4,
    nama: '1 tahun',
    harga: 150000,
    durasiLabel: 'per tahun',
    fitur: [
      'Katalog dan filter',
      'Edukasi anti-scam',
      'Cek Risiko AI',
      'Mentoring dan jadwal Zoom',
    ],
  },
]

function ekstrakList(res) {
  if (Array.isArray(res)) return res
  if (Array.isArray(res?.data)) return res.data
  if (Array.isArray(res?.paket)) return res.paket
  if (Array.isArray(res?.riwayat)) return res.riwayat
  return []
}

function normalisasiPaket(item, idx) {
  const p = item && typeof item === 'object' ? item : {}
  const fallback = PAKET_DEFAULT[idx] || PAKET_DEFAULT[0]
  const id = Number(p.id ?? p.id_paket ?? fallback.id)
  const hargaMentah = p.harga ?? p.total_bayar ?? p.nominal ?? fallback.harga
  const harga = Number.isFinite(Number(hargaMentah)) ? Number(hargaMentah) : 0
  const fitur = Array.isArray(p.fitur) && p.fitur.length > 0 ? p.fitur : fallback.fitur

  return {
    ...fallback,
    ...p,
    id,
    nama: p.nama || p.nama_paket || fallback.nama,
    harga,
    fitur,
  }
}

async function fetchJsonAman(url, options = {}) {
  const res = await fetch(url, {
    headers: {
      Accept: 'application/json',
      ...(options.body ? { 'Content-Type': 'application/json' } : {}),
      ...(options.headers || {}),
    },
    ...options,
  })

  let data = null
  try {
    data = await res.json()
  } catch {
    data = null
  }

  if (!res.ok || data?.ok === false) {
    throw new Error(data?.message || data?.error || `Request gagal (HTTP ${res.status}).`)
  }

  return data
}

export async function ambilPaket() {
  try {
    const res = await fetch(`${import.meta.env.BASE_URL}data/paket.json`)
    if (res.ok) {
      const list = ekstrakList(await res.json())
      const master = list.filter((item) => item && ('harga' in item || 'fitur' in item || 'nama' in item))
      if (master.length > 0) {
        return master.slice(0, 4).map(normalisasiPaket)
      }
    }
  } catch {
    // lanjut ke fallback 4 paket Figma
  }

  return PAKET_DEFAULT
}

export async function ambilPaketById(id) {
  const daftar = await ambilPaket()
  return daftar.find((p) => Number(p.id ?? p.id_paket) === Number(id)) || null
}

export async function ambilRiwayatCheckout(email = '') {
  const qs = email ? `?email=${encodeURIComponent(String(email).trim())}` : ''
  const res = await fetchJsonAman(`${API_BASE}/checkout_paket.php${qs}`).catch(() => ({ data: [] }))
  return ekstrakList(res)
}

export async function kirimCheckoutPaket({
  idPaket,
  namaLengkap,
  email,
  metodePembayaran = 'qris',
  statusPembayaran = 'lunas',
  catatan = '',
}) {
  const payload = {
    id_paket: Number(idPaket),
    nama_lengkap: String(namaLengkap || '').trim(),
    email: String(email || '').trim(),
    metode_pembayaran: String(metodePembayaran || 'qris').trim(),
    status_pembayaran: String(statusPembayaran || 'lunas').trim(),
    catatan: String(catatan || '').trim(),
  }

  if (!payload.id_paket || !payload.nama_lengkap || !payload.email) {
    throw new Error('Data paket, nama, atau email belum lengkap.')
  }

  return fetchJsonAman(`${API_BASE}/checkout_paket.php`, {
    method: 'POST',
    body: JSON.stringify(payload),
  })
}