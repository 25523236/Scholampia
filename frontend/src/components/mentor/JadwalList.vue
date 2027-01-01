<script setup>
// daftar jadwal bimbingan satu mentor (bisa dari beberapa program, tiap baris ada chip programnya).
// semua jam di sini WIB. link sesi (Zoom/Meet) cuma bisa dibuka user premium;
// user biasa dapat ajakan berlangganan di bawah daftar.
import { formatRentangJam } from '../../utils/format'
import { LABEL_STATUS_SESI, DESKRIPSI_SESI } from '../../config/label'

defineProps({
  jadwal: { type: Array, required: true },
  premium: Boolean,
})

// status sesi -> warna pill (kelas pill ada di komponen.css)
const WARNA = { tersedia: 'pill-aman', terjadwal: 'pill-aman', menunggu: 'pill-waspada', penuh: 'pill-waspada', selesai: 'pill-netral', dibatalkan: 'pill-bahaya' }
// tombol gabung cuma buat sesi yang masih bisa diikuti
const bisaGabung = (s) => ['tersedia', 'terjadwal'].includes(s.status) && s.tautan
</script>

<template>
  <details class="info">
    <summary>Bagaimana jadwal bimbingan bekerja?</summary>
    <p>Bimbingan tetap bisa diikuti sampai 60 hari setelah pendaftaran ditutup, supaya kamu terbantu menghadapi seleksi.</p>
    <ul>
      <li v-for="(penjelasan, jenis) in DESKRIPSI_SESI" :key="jenis"><strong>{{ jenis }}:</strong> {{ penjelasan }}.</li>
    </ul>
    <p>Status <strong>Tersedia</strong> berarti masih ada kursi, <strong>Kuota penuh</strong> berarti kursi habis, dan <strong>Selesai</strong> berarti jam sesi sudah lewat.</p>
  </details>

  <p v-if="jadwal.length === 0" class="hint-text">Belum ada jadwal bimbingan untuk mentor ini.</p>
  <template v-else>
    <ul class="jadwal">
      <li v-for="s in jadwal" :key="s.id" class="jadwal__baris">
        <div>
          <p class="jadwal__atas">
            <span class="jadwal__waktu">{{ formatRentangJam(s.waktu, s.selesai) }}</span>
            <span v-if="s.program" class="jadwal__program">{{ s.program.judul }}</span>
          </p>
          <p class="jadwal__topik">{{ s.topik }}</p>
          <p v-if="DESKRIPSI_SESI[s.topik]" class="jadwal__kuota">{{ DESKRIPSI_SESI[s.topik] }}</p>
          <p v-if="s.kuota" class="jadwal__kuota">Terisi {{ s.terisi }} dari {{ s.kuota }} kursi</p>
        </div>
        <div class="jadwal__aksi">
          <span class="pill" :class="WARNA[s.status]">{{ LABEL_STATUS_SESI[s.status] }}</span>
          <a
            v-if="premium && bisaGabung(s)"
            class="btn btn-primary"
            :href="s.tautan"
            target="_blank"
            rel="noopener noreferrer"
          >Gabung sesi</a>
        </div>
      </li>
    </ul>

    <div v-if="!premium" class="kunci">
      <p class="hint-text">Tautan sesi hanya tersedia untuk pelanggan Premium.</p>
      <RouterLink to="/paket" class="btn btn-gold">Berlangganan untuk ikut sesi</RouterLink>
    </div>
  </template>
</template>

<style scoped>
.info { margin-bottom: var(--space-3); color: var(--c-muted); font-size: 0.85rem; }
.info summary { cursor: pointer; font-weight: 600; }
.jadwal { margin: 0; padding: 0; list-style: none; }
.jadwal__baris { display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center; gap: var(--space-3); padding: var(--space-3) 0; border-bottom: 1px solid var(--c-border); }
.jadwal__atas { display: flex; flex-wrap: wrap; align-items: center; gap: var(--space-2); margin: 0; }
.jadwal__waktu { font-weight: 600; }
.jadwal__program { padding: 0.1rem 0.7rem; font-size: 0.75rem; font-weight: 700; background: var(--c-soft-blue); border-radius: var(--radius-pill); }
.jadwal__topik { margin: var(--space-1) 0 0; color: var(--c-muted); font-size: 0.9rem; }
.jadwal__kuota { margin: 2px 0 0; color: var(--c-muted); font-size: 0.8rem; }
.jadwal__aksi { display: flex; align-items: center; gap: var(--space-3); flex-wrap: wrap; }
.kunci { display: grid; gap: var(--space-2); justify-items: start; margin-top: var(--space-3); }
.kunci p { margin: 0; }
</style>