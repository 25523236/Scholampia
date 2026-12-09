// logika filter katalog. nggak peduli ini beasiswa atau lomba, semuanya dikendalikan oleh
// config grup filter (lihat config/filter.js). dipakai bareng komponen FilterSidebar.
import { computed, reactive } from 'vue'

export function useProgramFilter(daftar, grup) {
  // pilihan = { jenjang: ['sma'], status: [], ... } -> tiap grup punya array nilai yang dicentang
  const pilihan = reactive(Object.fromEntries(grup.map((g) => [g.key, []])))

  const hasil = computed(() =>
    daftar.value.filter((program) =>
      // lolos kalau SEMUA grup lolos; grup yang nggak dicentang apa-apa dianggap lolos
      grup.every((g) => {
        const dipilih = pilihan[g.key]
        if (dipilih.length === 0) return true
        // dalam satu grup, cukup cocok dengan salah satu opsi yang dicentang
        return g.opsi.filter((o) => dipilih.includes(o.value)).some((o) => o.cocok(program))
      }),
    ),
  )

  const adaFilter = computed(() => grup.some((g) => pilihan[g.key].length > 0))

  function toggle(key, nilai) {
    const arr = pilihan[key]
    const idx = arr.indexOf(nilai)
    if (idx === -1) arr.push(nilai)
    else arr.splice(idx, 1)
  }

  function reset() {
    grup.forEach((g) => (pilihan[g.key] = []))
  }

  return { pilihan, hasil, adaFilter, toggle, reset }
}
