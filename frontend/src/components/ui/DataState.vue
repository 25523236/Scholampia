<script setup>
// pembungkus status data: loading -> error -> kosong -> baru tampilin isinya (slot).
// jadi di tiap halaman nggak perlu nulis v-if loading/error/kosong berulang-ulang.
defineProps({
  loading: Boolean,
  error: { type: String, default: null },
  kosong: Boolean,
  pesanKosong: { type: String, default: 'Belum ada data yang cocok.' },
})
defineEmits(['ulang'])
</script>

<template>
  <div v-if="loading" class="state-box" role="status">Memuat data...</div>
  <div v-else-if="error" class="state-box" role="alert">
    <p>{{ error }}</p>
    <button type="button" class="btn btn-outline" @click="$emit('ulang')">Coba lagi</button>
  </div>
  <div v-else-if="kosong" class="state-box">{{ pesanKosong }}</div>
  <slot v-else />
</template>
