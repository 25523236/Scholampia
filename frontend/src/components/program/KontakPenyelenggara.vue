<script setup>
// kartu "Kontak resmi penyelenggara". field yang kosong (null) nggak ditampilin.
defineProps({
  penyelenggara: { type: Object, required: true },
})
</script>

<template>
  <section class="card">
    <h2 class="card-title">Kontak resmi penyelenggara</h2>
    <ul class="kontak">
      <li>{{ penyelenggara.nama }}</li>
      <li v-if="penyelenggara.email"><a class="link" :href="'mailto:' + penyelenggara.email">{{ penyelenggara.email }}</a></li>
      <li v-if="penyelenggara.kontak">{{ penyelenggara.kontak }}</li>
      <li v-if="penyelenggara.website">
        <a class="link" :href="penyelenggara.website" target="_blank" rel="noopener noreferrer">{{ penyelenggara.website }}</a>
      </li>
      <li v-if="penyelenggara.sosmed">{{ penyelenggara.sosmed }}</li>
    </ul>
  </section>
</template>

<style scoped>
.kontak { display: grid; gap: var(--space-3); margin: 0; padding: 0; list-style: none; overflow-wrap: anywhere; }
</style>
