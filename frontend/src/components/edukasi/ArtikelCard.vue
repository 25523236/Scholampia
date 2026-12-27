<script setup>
// kartu satu artikel edukasi. artikelnya ada di situs lain, jadi judul/gambar = link luar (tab baru),
// bukan halaman di dalam Scholampia. dua tampilan:
//  - 'biasa'    : kartu kecil di grid "Artikel edukasi terbaru"
//  - 'unggulan' : kartu lebar di atas grid (artikel pilihan)
// kalau artikel punya `sumberLain` (sumber tambahan), linknya muncul kecil di bawah kartu.
// gambar sampul diambil dari artikel aslinya. urutan yang dicoba:
//  1. `gambar`     : salinan di folder aset kita sendiri (cepat dan nggak tergantung situs lain)
//  2. `gambarLuar` : alamat gambar di situs sumber (cadangan kalau salinan lokal belum ditaruh)
//  3. kotak abu polos bertuliskan nama situs sumbernya, jadi kartu nggak pernah kelihatan rusak
import { computed, ref, watch } from 'vue'
import { WARNA_ARTIKEL } from '../../config/label'
import { assetUrl } from '../../utils/format'

const props = defineProps({
  artikel: { type: Object, required: true },
  variant: { type: String, default: 'biasa' }, // 'biasa' | 'unggulan'
})

const warna = computed(() => WARNA_ARTIKEL[props.artikel.kategori] ?? 'badge-blue')

// daftar gambar yang boleh dicoba, urut dari yang paling diutamakan
const kandidat = computed(() => {
  const daftar = []
  if (props.artikel.gambar) daftar.push(assetUrl(props.artikel.gambar))
  if (props.artikel.gambarLuar) daftar.push(props.artikel.gambarLuar)
  return daftar
})
// nomor kandidat yang lagi dipakai; tiap gambar gagal dimuat, geser ke kandidat berikutnya
const urutan = ref(0)
watch(() => props.artikel.url, () => (urutan.value = 0))
const srcAktif = computed(() => kandidat.value[urutan.value] ?? null)
</script>

<template>
  <article class="card kartu" :class="'kartu--' + variant">
    <!-- seluruh bagian atas kartu = satu link, jadi mau klik gambar atau judul sama aja -->
    <a :href="artikel.url" target="_blank" rel="noopener noreferrer" class="kartu__link">
      <div class="kartu__cover">
        <!-- referrerpolicy no-referrer: sebagian situs nolak gambarnya dipakai di situs lain kalau tahu asal permintaannya -->
        <img
          v-if="srcAktif"
          :key="srcAktif"
          :src="srcAktif"
          :alt="''"
          loading="lazy"
          decoding="async"
          referrerpolicy="no-referrer"
          @error="urutan++"
        />
        <span v-else class="kartu__sumber" aria-hidden="true">{{ artikel.sumber }}</span>
      </div>
      <div class="kartu__isi">
        <span class="badge" :class="warna">{{ artikel.kategori }}</span>
        <h3 class="kartu__judul">{{ artikel.judul }}</h3>
        <p class="kartu__ringkas">{{ artikel.ringkasan }}</p>
        <small class="kartu__menit">{{ artikel.menitBaca }} menit baca · {{ artikel.sumber }} ↗</small>
        <span v-if="variant === 'unggulan'" class="btn btn-primary kartu__tombol">Baca artikel</span>
      </div>
    </a>

    <p v-if="artikel.sumberLain?.length" class="kartu__lain">
      Baca juga:
      <a v-for="s in artikel.sumberLain" :key="s.url" :href="s.url" target="_blank" rel="noopener noreferrer" class="link">{{ s.label }} ↗</a>
    </p>
  </article>
</template>

<style scoped>
.kartu { display: grid; align-content: start; padding: 0; overflow: hidden; box-shadow: var(--shadow-card); }
.kartu__link { display: grid; gap: var(--space-3); align-content: start; color: inherit; text-decoration: none; }
.kartu:hover { box-shadow: 0 4px 14px rgba(0, 0, 0, 0.18); }

/* tinggi cover dikunci pakai rasio, jadi nggak ada geseran layout */
.kartu__cover { position: relative; display: grid; place-items: center; aspect-ratio: 16 / 7; overflow: hidden; background: #eef1f5; }
.kartu__cover img { position: absolute; inset: 0; width: 100%; height: 100%; object-fit: cover; }
.kartu__sumber { font-size: 0.85rem; color: var(--c-muted); }

.kartu__isi { display: grid; gap: var(--space-2); padding: 0 var(--space-4) var(--space-4); justify-items: start; }
.kartu__judul { margin: 0; font-size: 1rem; line-height: 1.3; }
.kartu__ringkas { margin: 0; color: var(--c-muted); font-size: 0.85rem; }
.kartu__menit { color: var(--c-muted); font-size: 0.7rem; }
.kartu__tombol { margin-top: var(--space-2); padding: 0.35rem 1.1rem; font-size: 0.8rem; }

.kartu__lain { display: flex; flex-wrap: wrap; gap: var(--space-2); margin: 0; padding: 0 var(--space-4) var(--space-4); font-size: 0.75rem; color: var(--c-muted); }

@media (min-width: 760px) {
  .kartu--unggulan .kartu__link { grid-template-columns: 1fr 1.6fr; gap: 0; align-items: stretch; }
  .kartu--unggulan .kartu__cover { aspect-ratio: auto; min-height: 180px; }
  .kartu--unggulan .kartu__isi { align-content: center; padding: var(--space-5); }
  .kartu--unggulan .kartu__judul { font-size: 1.3rem; }
  .kartu--unggulan .kartu__lain { padding: 0 var(--space-5) var(--space-4); }
}
</style>
