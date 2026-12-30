// satu-satunya tempat yang tau "datanya diambil dari mana".
//  - kalau .env berisi VITE_API_URL  -> ambil dari backend PHP (XAMPP + MySQL lewat phpMyAdmin)
//  - kalau nggak ada                 -> ambil dari file JSON di public/data/ (mode dummy)

const ENDPOINT = {
  program: 'program.php',
  penyelenggara: 'penyelenggara.php',
  mentor: 'mentor.php',
}

const DEFAULT_API_BASE = 'http://localhost/Scholampia/backend/api'
const API_URL = (import.meta.env.VITE_API_URL || '').replace(/\/$/, '')

const cache = new Map()

function alamat(nama) {
  if (API_URL && ENDPOINT[nama]) return `${API_URL}/${ENDPOINT[nama]}`
  return `${import.meta.env.BASE_URL}data/${nama}.json`
}

function getBackendBase() {
  return API_URL || DEFAULT_API_BASE
}

// ambil satu alamat, kalau statusnya bukan 2xx dianggap gagal
async function ambilDari(url, nama) {
  const res = await fetch(url)
  if (!res.ok) throw new Error(`Gagal memuat ${nama} (status ${res.status})`)
  return res.json()
}

export function ambilJson(nama) {
  if (!cache.has(nama)) {
    const utama = alamat(nama)
    const cadangan = `${import.meta.env.BASE_URL}data/${nama}.json`
    const janji = ambilDari(utama, nama).catch((err) => {
      // jangan disimpan di cache, biar nanti nyoba ke database lagi
      cache.delete(nama)
      if (utama === cadangan) throw err
      // database lagi mati / volumenya kehapus -> pakai data bawaan dulu, jadi halaman nggak error
      console.warn(`${err.message}, pakai data cadangan`)
      return ambilDari(cadangan, nama)
    })
    cache.set(nama, janji)
  }
  return cache.get(nama)
}

export async function getApi(path) {
  const cleanPath = String(path || '').replace(/^\/+/, '')
  const res = await fetch(`${getBackendBase()}/${cleanPath}`)
  const data = await res.json().catch(() => ({}))
  if (!res.ok || data.ok === false) {
    throw new Error(data.message || data.error || `Gagal memuat ${cleanPath} (${res.status})`)
  }
  return data
}

export async function postApi(path, payload) {
  const cleanPath = String(path || '').replace(/^\/+/, '')
  const res = await fetch(`${getBackendBase()}/${cleanPath}`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(payload),
  })
  const data = await res.json().catch(() => ({}))
  if (!res.ok || data.ok === false) {
    throw new Error(data.message || data.error || `Gagal mengirim ke ${cleanPath} (${res.status})`)
  }
  return data
}

export function ambilSesiMentoring() {
  return getApi('mentoring_sessions.php')
}

export function buatSesiMentoring(payload) {
  return postApi('mentoring_sessions.php', payload)
}