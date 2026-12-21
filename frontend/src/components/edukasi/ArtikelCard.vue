<script setup>
// kartu satu artikel edukasi. artikelnya ada di situs lain, jadi judul/gambar = link luar (tab baru),
// bukan halaman di dalam Scholampia. dua tampilan:
//  - 'biasa'    : kartu kecil di grid "Artikel edukasi terbaru"
//  - 'unggulan' : kartu lebar di atas grid (artikel pilihan)
// kalau artikel punya `sumberLain` (sumber tambahan), linknya muncul kecil di bawah kartu.
// artikel belum punya gambar sampul, jadi dipakai kotak biru bertuliskan "S" (logo scholampia).
import { computed } from 'vue'
import { WARNA_ARTIKEL } from '../../config/label'
import SafeImage from '../ui/SafeImage.vue'

const props = defineProps({
  artikel: { type: Object, required: true },
  variant: { type: String, default: 'biasa' }, // 'biasa' | 'unggulan'
})

const warna = computed(() => WARNA_ARTIKEL[props.artikel.kategori] ?? 'badge-blue')
</script>

<template>
  <article class="card kartu" :class="'kartu--' + variant">
    <!-- seluruh bagian atas kartu = satu link, jadi mau klik gambar atau judul sama aja -->
    <a :href="artikel.url" target="_blank" rel="noopener noreferrer" class="kartu__link">
      <div class="kartu__cover">
        <SafeImage v-if="artikel.gambar" :src="artikel.gambar" :alt="artikel.judul" />
        <span v-else class="kartu__huruf" aria-hidden="true">S</span>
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
.kartu__cover { display: grid; place-items: center; aspect-ratio: 16 / 7; background: #8fb9de; }
.kartu__cover img { width: 100%; height: 100%; object-fit: cover; }
.kartu__huruf { display: grid; place-items: center; width: 2rem; height: 2rem; font-size: 1rem; font-weight: 800; color: #fff; background: var(--c-navy); border-radius: 6px; }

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
  .kartu--unggulan .kartu__huruf { width: 2.5rem; height: 2.5rem; font-size: 1.2rem; }
  .kartu--unggulan .kartu__lain { padding: 0 var(--space-5) var(--space-4); }
}
</style>
