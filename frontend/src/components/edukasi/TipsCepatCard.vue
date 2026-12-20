<script setup>
// kartu "Tips cepat" yang nempel di samping daftar 5 ciri. isinya dari edukasi.json (ciri.tips).
defineProps({
  tips: { type: Object, required: true }, // { label, judul, isi }
})
</script>

<template>
  <aside class="card tips">
    <span class="eyebrow">{{ tips.label }}</span>
    <h3 class="tips__judul">{{ tips.judul }}</h3>
    <p class="tips__isi">{{ tips.isi }}</p>
  </aside>
</template>

<style scoped>
.tips { background: var(--c-soft-blue); align-self: start; }
.tips__judul { margin: var(--space-2) 0; font-size: 1.15rem; }
.tips__isi { margin: 0; }
</style>
