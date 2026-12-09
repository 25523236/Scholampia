<script setup>
// kartu kanan halaman pembayaran: status, kode QRIS atau nomor VA, dan hitung mundur 30 menit.
// SEMUA ISINYA SIMULASI (belum ada payment gateway), makanya ada catatan "simulasi" yang kelihatan.
import { assetUrl } from '../../utils/format'

defineProps({
  metode: { type: String, required: true }, // 'qris' | 'va'
  waktu: { type: String, required: true }, // sudah diformat 'mm:ss'
  kedaluwarsa: Boolean,
})

// nomor VA contoh
const NOMOR_VA = '8808 0000 0000 0001'
</script>

<template>
  <section class="card bayar">
    <span class="pill bayar__status" :class="kedaluwarsa ? 'pill-bahaya' : 'pill-waspada'">
      {{ kedaluwarsa ? 'Kedaluwarsa' : 'Menunggu Pembayaran' }}
    </span>

    <template v-if="!kedaluwarsa">
      <img v-if="metode === 'qris'" class="bayar__qr" :src="assetUrl('assets/img/qris-simulasi.png')" alt="Kode QRIS contoh (simulasi)" width="200" height="200" />
      <div v-else class="bayar__va">
        <p class="hint-text">Nomor Virtual Account</p>
        <p class="bayar__nomor">{{ NOMOR_VA }}</p>
      </div>

      <p class="bayar__waktu" role="timer" aria-live="off">{{ waktu }}</p>
      <p class="hint-text">Bayar sebelum batas waktu 30 menit berakhir.</p>
    </template>
    <p v-else class="hint-text">Batas waktu pembayaran sudah habis. Buat kode baru untuk melanjutkan.</p>

    <p class="bayar__simulasi">Simulasi: belum ada transaksi sungguhan.</p>
    <slot />
  </section>
</template>

<style scoped>
.bayar { display: grid; justify-items: center; gap: var(--space-3); text-align: center; }
.bayar__status { font-size: 1rem; padding: 0.25rem 1.25rem; }
.bayar__qr { width: 200px; height: 200px; image-rendering: pixelated; }
.bayar__nomor { margin: 0; font-size: 1.6rem; font-weight: 700; letter-spacing: 0.05em; }
.bayar__waktu { margin: 0; font-size: 2.2rem; font-weight: 600; font-variant-numeric: tabular-nums; }
.bayar__simulasi { margin: 0; padding: 0.2rem 0.75rem; font-size: 0.8rem; color: #6b5200; background: var(--c-yellow-soft); border-radius: 6px; }
.bayar p { margin: 0; }
</style>
