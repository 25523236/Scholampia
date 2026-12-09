<script setup>
// halaman 404: muncul kalau alamat nggak cocok dengan route mana pun (catch-all di router).
</script>

<template>
  <section class="container page tengah">
    <h1 class="page-title">Halaman tidak ditemukan</h1>
    <p class="page-sub">Alamat yang kamu buka tidak ada atau sudah dipindah.</p>
    <RouterLink to="/" class="btn btn-primary">Kembali ke dashboard</RouterLink>
  </section>
</template>

<style scoped>
.tengah { text-align: center; padding-block: var(--space-7); }
</style>
