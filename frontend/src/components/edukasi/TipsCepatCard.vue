<script setup>
// kartu gelap "Tips cepat" yang jadi sel terakhir di grid 5 ciri. isinya dari edukasi.json (ciri.tips).
defineProps({
  tips: { type: Object, required: true }, // { label, judul, isi }
})
</script>

<template>
  <aside class="tips">
    <span class="tips__tag">{{ tips.label }}</span>
    <h3 class="tips__judul">{{ tips.judul }}</h3>
    <p class="tips__isi">{{ tips.isi }}</p>
  </aside>
</template>

<style scoped>
.tips { display: grid; gap: var(--space-2); align-content: start; padding: var(--space-4); color: #fff; background: var(--c-navy); border-radius: var(--radius-card); }
.tips__tag { justify-self: start; padding: 0.1rem 0.7rem; font-size: 0.7rem; font-weight: 700; background: var(--c-red); border-radius: var(--radius-pill); }
.tips__judul { margin: var(--space-1) 0; font-size: 1.1rem; line-height: 1.3; }
.tips__isi { margin: 0; font-size: 0.9rem; opacity: 0.92; }
</style>
