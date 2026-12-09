<script setup>
// kerangka aplikasi: navbar + isi halaman + footer.
// halaman dengan meta.blank (login, daftar) tampil tanpa navbar dan footer.
import { useRoute } from 'vue-router'
import TheNavbar from './components/layout/TheNavbar.vue'
import TheFooter from './components/layout/TheFooter.vue'

const route = useRoute()
</script>

<template>
  <TheNavbar v-if="!route.meta.blank" />
  <main class="app-main">
    <RouterView />
  </main>
  <TheFooter v-if="!route.meta.blank" />
</template>
