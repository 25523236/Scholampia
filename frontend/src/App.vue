<script setup>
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