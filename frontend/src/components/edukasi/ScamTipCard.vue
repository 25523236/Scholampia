<script setup>
// kartu satu ciri penipuan (judul + penjelasan singkat). dirender berulang dari edukasi.json.
defineProps({
  judul: { type: String, required: true },
  isi: { type: String, required: true },
})
</script>

<template>
  <article class="card tip">
    <h3 class="tip__judul">{{ judul }}</h3>
    <p class="tip__isi">{{ isi }}</p>
  </article>
</template>

<style scoped>
.tip__judul { margin: 0 0 var(--space-2); font-size: 1.15rem; }
.tip__isi { margin: 0; }
</style>
