// riwayat hasil "Cek Keaslian" yang ditampilin di halaman profil.
// disimpan di localStorage (sementara). nanti padanannya tabel analisis_risiko di database.
import { ref } from 'vue'

const KUNCI = 'scholampia_riwayat_cek'

function baca() {
  try {
    return JSON.parse(localStorage.getItem(KUNCI)) ?? []
  } catch {
    return []
  }
}

// dibuat di level modul supaya profil dan halaman cek melihat daftar yang sama
const riwayat = ref(baca())

export function useRiwayatCek() {
  function tambah({ judul, skor, level }) {
    // simpan 10 terakhir aja
    riwayat.value = [{ judul, skor, level, tanggal: new Date().toISOString().slice(0, 10) }, ...riwayat.value].slice(0, 10)
    try {
      localStorage.setItem(KUNCI, JSON.stringify(riwayat.value))
    } catch {
      /* abaikan */
    }
  }
  return { riwayat, tambah }
}
