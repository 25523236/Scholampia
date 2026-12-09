<script setup>
// perbandingan poster asli vs palsu, dua kolom berdampingan (satu kolom di hp).
// data `asli` dan `palsu` bentuknya sama: { gambar, alt, label, poin[] }, jadi pakai v-for aja.
import { computed } from 'vue'
import SafeImage from '../ui/SafeImage.vue'

const props = defineProps({
  judul: { type: String, required: true },
  asli: { type: Object, required: true },
  palsu: { type: Object, required: true },
})

const kolom = computed(() => [
  { kunci: 'asli', data: props.asli, pill: 'pill-aman' },
  { kunci: 'palsu', data: props.palsu, pill: 'pill-bahaya' },
])
</script>

<template>
  <section class="card">
    <h2 class="card-title">{{ judul }}</h2>
    <div class="two-col">
      <div v-for="k in kolom" :key="k.kunci" class="banding__kolom">
        <SafeImage class="banding__gambar" :src="k.data.gambar" :alt="k.data.alt" />
        <span class="pill banding__label" :class="k.pill">{{ k.data.label }}</span>
        <ul class="banding__poin">
          <li v-for="p in k.data.poin" :key="p">{{ p }}</li>
        </ul>
      </div>
    </div>
  </section>
</template>

<style scoped>
.banding__kolom { display: grid; gap: var(--space-3); align-content: start; }
.banding__gambar { width: 100%; border-radius: 12px; }
.banding__label { justify-self: start; font-size: 1rem; padding: 0.15rem 1rem; }
.banding__poin { margin: 0; padding-left: 1.2rem; display: grid; gap: var(--space-2); }
</style>
