<script setup>
// daftar jadwal bimbingan satu mentor. link sesi (Zoom/Meet) cuma bisa dibuka user premium;
// user biasa dapat tombol yang ngarahin ke halaman paket.
import { formatTanggalJam } from '../../utils/format'
import { LABEL_STATUS_SESI } from '../../config/label'

defineProps({
  jadwal: { type: Array, required: true },
  premium: Boolean,
})

// status sesi -> warna pill (kelas pill ada di komponen.css)
const WARNA = { terjadwal: 'pill-aman', menunggu: 'pill-waspada', selesai: 'pill-netral', dibatalkan: 'pill-bahaya' }
</script>

<template>
  <p v-if="jadwal.length === 0" class="hint-text">Belum ada jadwal bimbingan untuk mentor ini.</p>
  <ul v-else class="jadwal">
    <li v-for="s in jadwal" :key="s.id" class="jadwal__baris">
      <div>
        <p class="jadwal__waktu">{{ formatTanggalJam(s.waktu) }}</p>
        <p class="jadwal__topik">{{ s.topik }}</p>
      </div>
      <div class="jadwal__aksi">
        <span class="pill" :class="WARNA[s.status]">{{ LABEL_STATUS_SESI[s.status] }}</span>
        <RouterLink v-if="!premium" to="/paket" class="btn btn-outline">Buka dengan Premium</RouterLink>
        <a
          v-else-if="s.status === 'terjadwal' && s.tautan"
          class="btn btn-primary"
          :href="s.tautan"
          target="_blank"
          rel="noopener noreferrer"
        >Gabung sesi</a>
      </div>
    </li>
  </ul>
</template>

<style scoped>
.jadwal { margin: 0; padding: 0; list-style: none; }
.jadwal__baris { display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center; gap: var(--space-3); padding: var(--space-3) 0; border-bottom: 1px solid #111; }
.jadwal__waktu { margin: 0; font-weight: 600; }
.jadwal__topik { margin: 0; color: var(--c-muted); font-size: 0.9rem; }
.jadwal__aksi { display: flex; align-items: center; gap: var(--space-3); flex-wrap: wrap; }
</style>
