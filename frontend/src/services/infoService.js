// isi halaman statis (tentang kami, kontak, privacy policy, syarat dan ketentuan).
// semua tulisannya ada di public/data/*.json, jadi ganti isi cukup edit JSON-nya.
import { ambilJson } from './api'

export const ambilTentang = () => ambilJson('tentang')
export const ambilKontak = () => ambilJson('kontak')

// legal.json isinya dua halaman sekaligus: { privacy, syarat }
export async function ambilLegal(halaman) {
  const data = await ambilJson('legal')
  return data[halaman] ?? null
}
