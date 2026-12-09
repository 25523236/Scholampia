<script setup>
// daftar indikator hasil analisis: satu baris = nama indikator + status + catatan alasannya.
defineProps({
  indikator: { type: Array, required: true },
})

// status dari riskEngine -> tulisan dan warna pill
const TAMPIL = {
  aman: { teks: 'Aman', pill: 'pill-aman' },
  waspada: { teks: 'Waspada', pill: 'pill-waspada' },
  mencurigakan: { teks: 'Mencurigakan', pill: 'pill-bahaya' },
  belum: { teks: 'Belum cukup info', pill: 'pill-netral' },
}
</script>

<template>
  <ul class="indikator">
    <li v-for="i in indikator" :key="i.kode" class="indikator__baris">
      <div class="indikator__atas">
        <span>{{ i.nama }}</span>
        <span class="pill" :class="TAMPIL[i.status].pill">{{ TAMPIL[i.status].teks }}</span>
      </div>
      <p class="indikator__catatan">{{ i.catatan }}</p>
    </li>
  </ul>
</template>

<style scoped>
.indikator { margin: 0; padding: 0; list-style: none; }
.indikator__baris { padding: var(--space-2) 0; border-bottom: 1px solid #111; }
.indikator__atas { display: flex; justify-content: space-between; align-items: center; gap: var(--space-3); }
.indikator__catatan { margin: var(--space-1) 0 0; color: var(--c-muted); font-size: 0.85rem; }
</style>
