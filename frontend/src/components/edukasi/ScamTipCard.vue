<script setup>
// kartu satu ciri penipuan: nomor + judul, penjelasan, dan satu baris contoh kalimatnya di poster.
// dirender berulang pakai v-for dari edukasi.json (ciri.daftar).
defineProps({
  nomor: { type: Number, required: true },
  judul: { type: String, required: true },
  isi: { type: String, required: true },
  contoh: { type: String, default: '' }, // boleh kosong, baris contoh nggak muncul
})
</script>

<template>
  <article class="card tip">
    <h3 class="tip__judul">{{ nomor }}. {{ judul }}</h3>
    <p class="tip__isi">{{ isi }}</p>
    <p v-if="contoh" class="tip__contoh">Contoh di poster: <em>“{{ contoh }}”</em></p>
  </article>
</template>

<style scoped>
/* sengaja polos: kartu putih, garis tipis, teks biasa. */
.tip { display: grid; gap: var(--space-2); align-content: start; padding: var(--space-4); box-shadow: none; border: 1px solid var(--c-border); }
.tip__judul { margin: 0; font-size: 1rem; }
.tip__isi { margin: 0; color: var(--c-muted); font-size: 0.9rem; }
.tip__contoh { margin: 0; font-size: 0.85rem; color: var(--c-text, #1a2433); }
</style>
