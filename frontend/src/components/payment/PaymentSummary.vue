<script setup>
// kartu kiri halaman pembayaran: rincian paket + pilihan metode (QRIS / Virtual Account).
// metode dikirim ke induk lewat v-model (modelValue + update:modelValue).
import { formatRupiah } from '../../utils/format'

defineProps({
  paket: { type: Object, required: true },
  modelValue: { type: String, required: true }, // 'qris' | 'va'
  terkunci: Boolean, // true kalau pembayaran sudah selesai, metode nggak boleh diganti
})
defineEmits(['update:modelValue'])

const METODE = [
  { nilai: 'qris', label: 'QRIS' },
  { nilai: 'va', label: 'Transfer Bank (Virtual Account)' },
]
</script>

<template>
  <section class="card">
    <h2 class="card-title">Rincian paket</h2>
    <ul class="ringkasan">
      <li class="ringkasan__baris"><span>Paket Premium {{ paket.label }}</span><span>{{ formatRupiah(paket.harga) }}</span></li>
      <li class="ringkasan__baris"><span>Total</span><strong>{{ formatRupiah(paket.harga) }}</strong></li>
    </ul>

    <h3 class="metode__judul">Metode pembayaran</h3>
    <div class="metode" role="group" aria-label="Metode pembayaran">
      <button
        v-for="m in METODE"
        :key="m.nilai"
        type="button"
        class="btn"
        :class="modelValue === m.nilai ? 'btn-primary' : 'btn-outline'"
        :aria-pressed="modelValue === m.nilai"
        :disabled="terkunci"
        @click="$emit('update:modelValue', m.nilai)"
      >{{ m.label }}</button>
    </div>
    <p v-if="modelValue === 'qris'" class="hint-text">QRIS mendukung GoPay, OVO, Dana, ShopeePay, dan m-Banking.</p>
  </section>
</template>

<style scoped>
.metode__judul { margin: var(--space-5) 0 var(--space-3); font-size: 1.1rem; }
.metode { display: flex; flex-wrap: wrap; gap: var(--space-3); margin-bottom: var(--space-3); }
</style>
