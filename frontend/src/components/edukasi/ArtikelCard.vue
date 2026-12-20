<script setup>
// kartu satu artikel edukasi. artikelnya ada di situs lain, jadi kartu ini link luar (tab baru),
// bukan halaman di dalam Scholampia. dua tampilan:
//  - 'biasa'    : kartu kecil di grid "Artikel edukasi terbaru"
//  - 'unggulan' : kartu lebar di atas grid (artikel pilihan)
// artikel belum punya gambar sampul, jadi dipakai kotak placeholder bertuliskan "S".
import { computed } from 'vue'
import { WARNA_ARTIKEL } from '../../config/label'
import SafeImage from '../ui/SafeImage.vue'

const props = defineProps({
  artikel: { type: Object, required: true },
  variant: { type: String, default: 'biasa' }, // 'biasa' | 'unggulan'
})

const warna = computed(() => WARNA_ARTIKEL[props.artikel.kategori] ?? 'badge-blue')
// versi unggulan pakai ringkasan yang lebih panjang kalau ada
const ringkas = computed(() => (props.variant === 'unggulan' && props.artikel.ringkasanPanjang) || props.artikel.ringkasan)
</script>

<template>
  <a :href="artikel.url" target="_blank" rel="noopener noreferrer" class="card kartu" :class="'kartu--' + variant">
    <div class="kartu__cover">
      <SafeImage v-if="artikel.gambar" :src="artikel.gambar" :alt="artikel.judul" />
      <span v-else class="kartu__huruf" aria-hidden="true">{{ artikel.kategori }}</span>
    </div>
    <div class="kartu__isi">
      <span class="badge" :class="warna">{{ artikel.kategori }}</span>
      <h3 class="kartu__judul">{{ artikel.judul }}</h3>
      <p class="kartu__ringkas">{{ ringkas }}</p>
      <small class="kartu__menit">{{ artikel.menitBaca }} menit baca · {{ artikel.sumber }} ↗</small>
    </div>
  </a>
</template>

<style scoped>
.kartu { display: grid; gap: var(--space-3); padding: 0; overflow: hidden; color: inherit; text-decoration: none; }
.kartu:hover { box-shadow: var(--shadow-md, 0 4px 14px rgba(0, 0, 0, 0.12)); }
.kartu__cover { display: grid; place-items: center; min-height: 140px; background: var(--c-soft-blue); }
.kartu__cover img { width: 100%; height: 100%; object-fit: cover; }
.kartu__huruf { padding: var(--space-3); font-size: 1.4rem; font-weight: 800; text-align: center; color: var(--c-navy); }
.kartu__isi { display: grid; gap: var(--space-2); padding: 0 var(--space-4) var(--space-4); justify-items: start; }
.kartu__judul { margin: 0; font-size: 1.05rem; }
.kartu__ringkas { margin: 0; color: var(--c-muted); font-size: 0.9rem; }
.kartu__menit { color: var(--c-muted); }

@media (min-width: 760px) {
  .kartu--unggulan { grid-template-columns: 1fr 1.2fr; align-items: center; }
  .kartu--unggulan .kartu__cover { min-height: 240px; height: 100%; }
  .kartu--unggulan .kartu__judul { font-size: 1.4rem; }
  .kartu--unggulan .kartu__isi { padding: var(--space-4); }
}
</style>
