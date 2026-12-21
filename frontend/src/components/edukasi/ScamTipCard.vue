<script setup>
// kartu satu ciri penipuan: nomor, judul, penjelasan, dan kotak "contoh di poster".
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
    <div class="tip__atas">
      <span class="tip__nomor" aria-hidden="true">{{ nomor }}</span>
      <h3 class="tip__judul">{{ judul }}</h3>
    </div>
    <p class="tip__isi">{{ isi }}</p>
    <div v-if="contoh" class="tip__contoh">
      <span class="tip__label">Contoh di poster</span>
      <p>“{{ contoh }}”</p>
    </div>
  </article>
</template>

<style scoped>
.tip { display: grid; gap: var(--space-3); align-content: start; padding: var(--space-4); box-shadow: none; border: 1px solid var(--c-border); }
.tip__atas { display: flex; align-items: center; gap: var(--space-2); }
.tip__nomor { flex: none; display: grid; place-items: center; width: 1.5rem; height: 1.5rem; font-size: 0.8rem; font-weight: 700; color: var(--c-red); background: #fde8e8; border-radius: 50%; }
.tip__judul { margin: 0; font-size: 1rem; }
.tip__isi { margin: 0; color: var(--c-muted); font-size: 0.9rem; }
.tip__contoh { padding: var(--space-2) var(--space-3); background: #fdeeee; border-left: 3px solid var(--c-red); border-radius: 4px; }
.tip__label { font-size: 0.65rem; font-weight: 700; letter-spacing: 0.06em; text-transform: uppercase; color: #8a0f0f; }
.tip__contoh p { margin: 2px 0 0; font-size: 0.85rem; color: #5a1010; }
</style>
