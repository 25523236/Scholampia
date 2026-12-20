<script setup>
// banner ajakan di dasar halaman edukasi ("Masih ragu? Biar kami yang cek!"). teks dari edukasi.json (ajakan).
import { RouterLink } from 'vue-router'

defineProps({
  ajakan: { type: Object, required: true }, // { judul, isi, tombol: { label, ke } }
})
</script>

<template>
  <section class="cta">
    <div>
      <h2 class="cta__judul">{{ ajakan.judul }}</h2>
      <p class="cta__isi">{{ ajakan.isi }}</p>
    </div>
    <RouterLink :to="ajakan.tombol.ke" class="btn btn-gold">{{ ajakan.tombol.label }}</RouterLink>
  </section>
</template>

<style scoped>
.cta { display: grid; gap: var(--space-4); align-items: center; padding: var(--space-5); color: #fff; background: var(--c-navy); border-radius: 16px; }
.cta__judul { margin: 0 0 var(--space-2); font-size: 1.4rem; }
.cta__isi { margin: 0; opacity: 0.92; }
@media (min-width: 760px) { .cta { grid-template-columns: 1fr auto; } }
</style>
