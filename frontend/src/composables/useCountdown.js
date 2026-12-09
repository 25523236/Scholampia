// hitung mundur buat batas waktu pembayaran (30 menit). interval otomatis dibersihkan
// pas komponen dibuang, supaya nggak ada timer yang jalan terus di belakang.
import { computed, onUnmounted, ref } from 'vue'

export function useCountdown(detikAwal) {
  const sisa = ref(detikAwal)
  let timer = null

  const habis = computed(() => sisa.value <= 0)

  // 1789 detik -> '29:49'
  const tampil = computed(() => {
    const m = String(Math.floor(sisa.value / 60)).padStart(2, '0')
    const d = String(sisa.value % 60).padStart(2, '0')
    return `${m}:${d}`
  })

  function berhenti() {
    clearInterval(timer)
    timer = null
  }

  function mulai() {
    berhenti()
    timer = setInterval(() => {
      sisa.value -= 1
      if (sisa.value <= 0) berhenti()
    }, 1000)
  }

  function ulang() {
    sisa.value = detikAwal
    mulai()
  }

  mulai()
  onUnmounted(berhenti)

  return { sisa, tampil, habis, berhenti, ulang }
}
