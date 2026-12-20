<script setup>
// daftar 6 materi kelas buat program yang lagi dipilih. kalau program punya isi materi sendiri
// (program.materiKelas dari data) yang ditampilin judul + penjelasannya; kalau belum, cuma daftar judul
// standar dari MATERI_KELAS di config/label.js.
import { computed } from 'vue'
import { MATERI_KELAS } from '../../config/label'

const props = defineProps({
  programJudul: { type: String, default: '' },
  materi: { type: Array, default: null }, // [{ judul, isi }]
})

const daftar = computed(() => (props.materi?.length ? props.materi : MATERI_KELAS.map((judul) => ({ judul, isi: null }))))
</script>

<template>
  <section class="card">
    <h2 class="card-title">Detail materi kelas</h2>
    <p v-if="programJudul" class="hint-text untuk">Untuk program: {{ programJudul }}</p>
    <ol class="materi">
      <li v-for="(m, i) in daftar" :key="m.judul" class="materi__item">
        <span class="materi__no">{{ i + 1 }}</span>
        <div>
          <p class="materi__judul">{{ m.judul }}</p>
          <p v-if="m.isi" class="materi__isi">{{ m.isi }}</p>
        </div>
      </li>
    </ol>
  </section>
</template>

<style scoped>
.untuk { margin: calc(-1 * var(--space-2)) 0 var(--space-3); }
.materi { margin: 0; padding: 0; list-style: none; }
.materi__item { display: flex; align-items: flex-start; gap: var(--space-3); padding: var(--space-2) 0; }
.materi__no { flex: none; display: inline-grid; place-items: center; width: 28px; height: 22px; margin-top: 2px; font-size: 0.8rem; font-weight: 700; background: var(--c-soft-blue); border-radius: var(--radius-pill); }
.materi__judul { margin: 0; font-weight: 600; }
.materi__isi { margin: 2px 0 0; color: var(--c-muted); font-size: 0.9rem; }
</style>
