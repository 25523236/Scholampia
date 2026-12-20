<script setup>
// kartu satu ciri penipuan: nomor, judul, penjelasan, dan "contoh di poster".
// dirender berulang pakai v-for dari edukasi.json (ciri.daftar).
defineProps({
  nomor: { type: Number, required: true },
  judul: { type: String, required: true },
  isi: { type: String, required: true },
  contoh: { type: String, default: '' }, // boleh kosong, kotak contoh nggak muncul
})
</script>

<template>
  <article class="card tip">
    <span class="tip__nomor" aria-hidden="true">{{ nomor }}</span>
    <h3 class="tip__judul">{{ judul }}</h3>
    <p class="tip__isi">{{ isi }}</p>
    <p v-if="contoh" class="tip__contoh"><strong>Contoh di poster:</strong> {{ contoh }}</p>
  </article>
</template>

<style scoped>
.tip { display: grid; gap: var(--space-2); align-content: start; }
.tip__nomor { display: grid; place-items: center; width: 2rem; height: 2rem; font-weight: 700; color: #fff; background: var(--c-navy); border-radius: 50%; }
.tip__judul { margin: 0; font-size: 1.1rem; }
.tip__isi { margin: 0; }
.tip__contoh { margin: 0; padding: var(--space-2) var(--space-3); font-size: 0.9rem; background: var(--c-soft-blue); border-radius: 8px; }
</style>
