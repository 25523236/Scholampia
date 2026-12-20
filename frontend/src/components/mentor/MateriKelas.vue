<script setup>
// daftar 6 materi kelas buat program yang lagi dipilih. isi materinya sama buat semua program
// (diambil dari MATERI_KELAS di config/label.js), yang ganti cuma tulisan "Untuk program: ...".
import { MATERI_KELAS } from '../../config/label'

defineProps({
  programJudul: { type: String, default: '' },
})
</script>

<template>
  <section class="card">
    <h2 class="card-title">Detail materi kelas</h2>
    <p v-if="programJudul" class="hint-text untuk">Untuk program: {{ programJudul }}</p>
    <ol class="materi">
      <li v-for="(m, i) in MATERI_KELAS" :key="m"><span class="materi__no">{{ i + 1 }}</span>{{ m }}</li>
    </ol>
  </section>
</template>

<style scoped>
.untuk { margin: calc(-1 * var(--space-2)) 0 var(--space-3); }
.materi { margin: 0; padding: 0; list-style: none; }
.materi li { display: flex; align-items: center; gap: var(--space-3); padding: var(--space-2) 0; }
.materi__no { display: inline-grid; place-items: center; width: 28px; height: 22px; font-size: 0.8rem; font-weight: 700; background: var(--c-soft-blue); border-radius: var(--radius-pill); }
</style>
