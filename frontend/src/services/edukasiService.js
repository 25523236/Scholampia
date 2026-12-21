// isi halaman edukasi anti-scam (hero, 5 ciri, banding poster, artikel, ajakan cek).
// dipisah ke JSON biar kalau kontennya diganti tinggal edit public/data/edukasi.json.
// artikelnya link ke situs luar (lihat field `url` di JSON), jadi nggak ada halaman detail di dalam app.
import { ambilJson } from './api'

export function ambilEdukasi() {
  return ambilJson('edukasi')
}
