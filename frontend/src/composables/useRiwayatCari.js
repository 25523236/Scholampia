// riwayat kata kunci pencarian, disimpan di localStorage (per browser).
import { ref } from 'vue'

const KUNCI = 'scholampia_riwayat_cari'
const MAKS = 5

function baca() {
  try {
    return JSON.parse(localStorage.getItem(KUNCI)) ?? []
  } catch {
    return []
  }
}

// di level modul supaya nanti halaman katalog lihat daftar yang sama
const riwayat = ref(baca())

export function useRiwayatCari() {
  function ganti(daftar) {
    riwayat.value = daftar
    try {
      localStorage.setItem(KUNCI, JSON.stringify(daftar))
    } catch {
      /* abaikan */
    }
  }

  // yang terbaru di depan, nggak dobel (huruf besar/kecil dianggap sama)
  function simpan(kata) {
    const k = kata.trim()
    if (k.length < 2) return
    const lain = riwayat.value.filter((r) => r.toLowerCase() !== k.toLowerCase())
    ganti([k, ...lain].slice(0, MAKS))
  }

  const hapus = (kata) => ganti(riwayat.value.filter((r) => r !== kata))
  const hapusSemua = () => ganti([])

  return { riwayat, simpan, hapus, hapusSemua }
}