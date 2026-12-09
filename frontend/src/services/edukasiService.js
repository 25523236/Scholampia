// isi halaman edukasi anti-scam (kartu ciri, checklist, perbandingan poster).
// dipisah ke JSON biar kalau kontennya diganti tinggal edit public/data/edukasi.json.
import { ambilJson } from './api'

export function ambilEdukasi() {
  return ambilJson('edukasi')
}
