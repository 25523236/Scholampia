<script setup>
// banner ajakan di dasar halaman edukasi ("Masih ragu? Biar kami yang cek!"). teks dari edukasi.json (ajakan).
import { RouterLink } from 'vue-router'

defineProps({
  ajakan: { type: Object, required: true }, // { judul, isi, tombol: { label, ke } }
})
</script>

<template>
  <section class="cta">
    <h2 class="cta__judul">{{ ajakan.judul }}</h2>
    <p class="cta__isi">{{ ajakan.isi }}</p>
    <RouterLink :to="ajakan.tombol.ke" class="btn cta__tombol">{{ ajakan.tombol.label }}</RouterLink>
  </section>
</template>

<style scoped>
.cta { display: grid; gap: var(--space-3); justify-items: center; padding: var(--space-6) var(--space-5); text-align: center; color: #fff; background: var(--c-navy); border-radius: var(--radius-card); }
.cta__judul { margin: 0; font-size: 1.4rem; }
.cta__isi { margin: 0; max-width: 60ch; font-size: 0.9rem; opacity: 0.92; }
.cta__tombol { margin-top: var(--space-2); min-width: 220px; color: #fff; border-color: #fff; background: transparent; }
.cta__tombol:hover { background: rgba(255, 255, 255, 0.12); }
</style>
