// satu-satunya tempat yang tau "datanya diambil dari mana".
// sekarang dari file JSON di public/data/. nanti kalau backend PHP udah jadi (P26),
// cukup ganti isi fungsi ini jadi fetch ke endpoint API; komponen & view nggak perlu diubah.

// simpan hasil fetch biar file yang sama nggak diunduh berulang-ulang
const cache = new Map()

export function ambilJson(nama) {
  if (!cache.has(nama)) {
    const janji = fetch(`${import.meta.env.BASE_URL}data/${nama}.json`)
      .then((res) => {
        if (!res.ok) throw new Error(`Gagal memuat ${nama}.json (status ${res.status})`)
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
