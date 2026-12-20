<script setup>
// daftar kontak resmi (email, WA, jam layanan, sosmed). yang punya href jadi link, sisanya teks biasa.
defineProps({
  daftar: { type: Array, required: true }, // [{ label, nilai, href }]
})
</script>

<template>
  <section class="card">
    <h2 class="card-title">Kontak resmi</h2>
    <dl class="resmi">
      <div v-for="k in daftar" :key="k.label" class="resmi__baris">
        <dt>{{ k.label }}</dt>
        <dd><a v-if="k.href" :href="k.href">{{ k.nilai }}</a><span v-else>{{ k.nilai }}</span></dd>
      </div>
    </dl>
  </section>
</template>

<style scoped>
.resmi { display: grid; gap: var(--space-3); margin: 0; }
.resmi__baris { display: grid; gap: 2px; }
.resmi dt { font-size: 0.8rem; color: var(--c-muted); }
.resmi dd { margin: 0; font-weight: 600; overflow-wrap: anywhere; }
</style>
