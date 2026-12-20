<script setup>
// perbandingan poster asli vs palsu, dua kolom berdampingan (satu kolom di hp).
// data `asli` dan `palsu` bentuknya sama: { gambar, alt, label, poin: [{ judul, isi }] }, jadi cukup v-for.
import { computed } from 'vue'
import SafeImage from '../ui/SafeImage.vue'

const props = defineProps({
  banding: { type: Object, required: true }, // seluruh bagian "banding" dari edukasi.json
})

// ikon ✓ / ✕ dan warna label beda tiap kolom
const kolom = computed(() => [
  { kunci: 'asli', data: props.banding.asli, pill: 'pill-aman', ikon: '✓' },
  { kunci: 'palsu', data: props.banding.palsu, pill: 'pill-bahaya', ikon: '✕' },
])
</script>

<template>
  <section class="card">
    <h2 class="card-title">{{ banding.judul }}</h2>
    <p class="sub">{{ banding.sub }}</p>
    <p class="ket">{{ banding.keterangan }}</p>

    <div class="two-col">
      <div v-for="k in kolom" :key="k.kunci" class="kolom">
        <SafeImage class="kolom__gambar" :src="k.data.gambar" :alt="k.data.alt" />
        <span class="pill kolom__label" :class="k.pill">{{ k.ikon }} {{ k.data.label }}</span>
        <ol class="kolom__poin">
          <li v-for="p in k.data.poin" :key="p.judul">
            <strong>{{ p.judul }}</strong>
            <span>{{ p.isi }}</span>
          </li>
        </ol>
      </div>
    </div>

    <p class="catatan">{{ banding.catatan }}</p>
  </section>
</template>

<style scoped>
.sub { margin: 0 0 var(--space-2); color: var(--c-muted); }
.ket { margin: 0 0 var(--space-4); font-size: 0.85rem; font-weight: 600; }
.kolom { display: grid; gap: var(--space-3); align-content: start; }
.kolom__gambar { width: 100%; border-radius: 12px; }
.kolom__label { justify-self: start; font-size: 1rem; padding: 0.15rem 1rem; }
.kolom__poin { display: grid; gap: var(--space-3); margin: 0; padding-left: 1.3rem; }
.kolom__poin li span { display: block; color: var(--c-muted); font-size: 0.9rem; }
.catatan { margin: var(--space-4) 0 0; font-size: 0.8rem; color: var(--c-muted); }
</style>
