<script setup>
// kartu "Tips cepat" yang jadi sel terakhir di grid 5 ciri. isinya dari edukasi.json (ciri.tips).
defineProps({
  tips: { type: Object, required: true }, // { label, judul, isi }
})
</script>

<template>
  <aside class="tips">
    <p class="tips__label">{{ tips.label }}</p>
    <h3 class="tips__judul">{{ tips.judul }}</h3>
    <p class="tips__isi">{{ tips.isi }}</p>
  </aside>
</template>

<style scoped>
/* sama polosnya kayak kartu ciri, bedanya cuma latar abu muda biar kebaca sebagai catatan tambahan */
.tips { display: grid; gap: var(--space-2); align-content: start; padding: var(--space-4); background: #f1f4f8; border: 1px solid var(--c-border); border-radius: var(--radius-card); }
.tips__label { margin: 0; font-size: 0.8rem; font-weight: 600; color: var(--c-muted); }
.tips__judul { margin: 0; font-size: 1rem; }
.tips__isi { margin: 0; color: var(--c-muted); font-size: 0.9rem; }
</style>
