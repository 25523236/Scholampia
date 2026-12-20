<script setup>
// tombol "← Kembali". kalau dikasih `to`, pindah ke alamat itu.
// kalau nggak, mundur satu halaman kayak tombol back browser. kalau halamannya dibuka langsung
// (belum ada riwayat), dilempar ke `fallback` biar tombolnya nggak mati.
import { useRouter } from 'vue-router'

const props = defineProps({
  to: { type: [String, Object], default: null },
  fallback: { type: String, default: '/' },
  label: { type: String, default: 'Kembali' },
})

const router = useRouter()

function mundur() {
  // vue-router nyimpen alamat sebelumnya di history.state.back
  if (router.options.history.state.back) router.back()
  else router.push(props.fallback)
}
</script>

<template>
  <RouterLink v-if="to" :to="to" class="link link-back">← {{ label }}</RouterLink>
  <button v-else type="button" class="link link-back tombol" @click="mundur">← {{ label }}</button>
</template>

<style scoped>
.tombol { padding: 0; background: none; border: 0; font: inherit; cursor: pointer; }
</style>
