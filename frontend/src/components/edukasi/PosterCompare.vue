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
  { kunci: 'asli', data: props.banding.asli, pill: 'label--aman', ikon: '✓' },
  { kunci: 'palsu', data: props.banding.palsu, pill: 'label--bahaya', ikon: '✕' },
])
</script>

<template>
  <section aria-labelledby="judul-poster">
    <h2 id="judul-poster" class="section-title">{{ banding.judul }}</h2>
    <p class="page-sub">{{ banding.sub }}</p>

    <div class="card panel">
      <p class="ket">{{ banding.keterangan }}</p>

      <div class="kolom-2">
        <div v-for="k in kolom" :key="k.kunci" class="kolom">
          <!-- bingkai poster ukurannya tetap (rasio 4:5) biar halaman nggak loncat pas gambar kebuka -->
          <div class="kolom__bingkai">
            <SafeImage class="kolom__gambar" :src="k.data.gambar" :alt="k.data.alt" />
          </div>
          <span class="label" :class="k.pill"><b aria-hidden="true">{{ k.ikon }}</b> {{ k.data.label }}</span>
          <ol class="kolom__poin">
            <li v-for="(p, i) in k.data.poin" :key="p.judul">
              <span class="kolom__no" :class="k.pill" aria-hidden="true">{{ i + 1 }}</span>
              <div>
                <strong>{{ p.judul }}</strong>
                <span class="kolom__isi">{{ p.isi }}</span>
              </div>
            </li>
          </ol>
        </div>
      </div>

      <p class="catatan">{{ banding.catatan }}</p>
    </div>
  </section>
</template>

<style scoped>
.panel { padding: var(--space-4); }
.ket { margin: 0 0 var(--space-3); font-size: 0.85rem; font-weight: 600; }

.kolom-2 { display: grid; gap: var(--space-5); grid-template-columns: 1fr; }
.kolom-2 > * { min-width: 0; }
@media (min-width: 760px) {
  /* garis tipis di tengah, kayak prototipe */
  .kolom-2 { grid-template-columns: 1fr 1fr; gap: 0; }
  .kolom:first-child { padding-right: var(--space-5); border-right: 1px solid var(--c-border); }
  .kolom:last-child { padding-left: var(--space-5); }
}

.kolom { display: grid; gap: var(--space-3); align-content: start; justify-items: center; }
.kolom__bingkai { width: min(100%, 300px); aspect-ratio: 4 / 5; background: #eef0f2; border-radius: 8px; overflow: hidden; }
.kolom__gambar { width: 100%; height: 100%; object-fit: contain; }

.label { display: inline-flex; align-items: center; gap: 0.4rem; padding: 0.25rem 1rem; font-size: 0.8rem; font-weight: 700; color: #fff; border-radius: var(--radius-pill); }
.label--aman { background: var(--c-green); }
.label--bahaya { background: var(--c-red); }

.kolom__poin { display: grid; gap: var(--space-3); width: 100%; margin: 0; padding: 0; list-style: none; }
.kolom__poin li { display: flex; gap: var(--space-3); font-size: 0.85rem; }
.kolom__no { flex: none; display: grid; place-items: center; width: 1.3rem; height: 1.3rem; margin-top: 2px; font-size: 0.7rem; font-weight: 700; color: #fff; border-radius: 50%; }
.kolom__isi { display: block; color: var(--c-muted); }
.catatan { margin: var(--space-4) 0 0; font-size: 0.75rem; color: var(--c-muted); }
</style>
