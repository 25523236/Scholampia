// isi halaman edukasi anti-scam (hero, 5 ciri, banding poster, artikel, ajakan cek).
// dipisah ke JSON biar kalau kontennya diganti tinggal edit public/data/edukasi.json.
import { ambilJson } from './api'

export function ambilEdukasi() {
  return ambilJson('edukasi')
}

// satu artikel buat halaman /edukasi/:id. balikin null kalau id nggak ada
export async function ambilArtikelById(id) {
  const data = await ambilJson('edukasi')
  return data.artikel.find((a) => a.id === id) ?? null
}
