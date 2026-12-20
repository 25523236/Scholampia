// satu-satunya tempat yang tau "datanya diambil dari mana".
//  - kalau .env berisi VITE_API_URL  -> ambil dari backend PHP (MAMP + MySQL lewat phpMyAdmin)
//  - kalau nggak ada                 -> ambil dari file JSON di public/data/ (mode dummy, nggak butuh MAMP)
// komponen & view nggak perlu tau bedanya, mereka cuma manggil ambilJson('program') dst.

// nama data -> file endpoint PHP-nya (folder backend/api). data yang nggak ada di sini selalu dari JSON.
const ENDPOINT = {
  program: 'program.php',
  penyelenggara: 'penyelenggara.php',
  mentor: 'mentor.php',
}

const API_URL = (import.meta.env.VITE_API_URL || '').replace(/\/$/, '')

// simpan hasil fetch biar data yang sama nggak diunduh berulang-ulang
const cache = new Map()

function alamat(nama) {
  if (API_URL && ENDPOINT[nama]) return `${API_URL}/${ENDPOINT[nama]}`
  return `${import.meta.env.BASE_URL}data/${nama}.json`
}

export function ambilJson(nama) {
  if (!cache.has(nama)) {
    const janji = fetch(alamat(nama))
      .then((res) => {
        if (!res.ok) throw new Error(`Gagal memuat ${nama} (status ${res.status})`)
        return res.json()
      })
      .catch((err) => {
        cache.delete(nama) // kalau gagal, jangan disimpan, biar bisa dicoba lagi
        throw err
      })
    cache.set(nama, janji)
  }
  return cache.get(nama)
}
