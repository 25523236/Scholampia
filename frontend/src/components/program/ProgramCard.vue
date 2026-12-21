<script setup>
// kartu satu program (beasiswa/lomba). dipakai di dashboard dan di halaman katalog.
// komponen ini cuma nerima satu objek `program` lewat props, jadi dipakai berulang pakai v-for.
import { computed } from 'vue'
import SafeImage from '../ui/SafeImage.vue'
import { formatTanggal } from '../../utils/format'
import { labelBiaya, statusProgram } from '../../utils/program'
import { LABEL_KATEGORI, WARNA_KATEGORI, LABEL_STATUS_PROGRAM, WARNA_STATUS_PROGRAM } from '../../config/label'

const props = defineProps({
  program: { type: Object, required: true },
})

// tujuan klik: halaman detail sesuai kategorinya (route 'beasiswa-detail' atau 'lomba-detail')
const tujuan = computed(() => ({
  name: props.program.kategori + '-detail',
  params: { id: props.program.id },
}))
const gratis = computed(() => props.program.biaya === 0)
const status = computed(() => statusProgram(props.program))
const ditutup = computed(() => status.value === 'selesai')
</script>

<template>
  <article class="program card">
    <RouterLink :to="tujuan" class="program__gambar" tabindex="-1" aria-hidden="true">
      <!-- sengaja TANPA atribut width/height: tinggi gambar diatur CSS lewat aspect-ratio (16/9),
           jadi ruangnya tetap kepesan dari awal dan layout nggak loncat -->
      <SafeImage :src="program.thumb || program.poster" :alt="''" />
    </RouterLink>
    <div class="program__tag">
      <span class="badge" :class="WARNA_KATEGORI[program.kategori]">{{ LABEL_KATEGORI[program.kategori] }}</span>
      <span class="badge" :class="WARNA_STATUS_PROGRAM[status]">{{ LABEL_STATUS_PROGRAM[status] }}</span>
      <span class="badge" :class="gratis ? 'badge-green' : 'badge-navy'">{{ labelBiaya(program) }}</span>
    </div>
    <h3 class="program__judul"><RouterLink :to="tujuan">{{ program.judul }}</RouterLink></h3>
    <p class="program__lokasi">{{ program.lokasi }}</p>
    <ul class="program__jenjang" aria-label="Jenjang">
      <li v-for="j in program.jenjang" :key="j" class="chip">{{ j }}</li>
    </ul>
    <p class="program__tanggal">
      <span>Mulai {{ formatTanggal(program.tanggalMulai) }}</span>
      <span>Tutup {{ formatTanggal(program.tanggalTutup) }}</span>
    </p>
    <RouterLink :to="tujuan" class="btn btn-block program__tombol" :class="ditutup ? 'btn-outline' : 'btn-primary'">
      {{ ditutup ? 'Lihat detail' : 'Daftar' }}
    </RouterLink>
  </article>
</template>

<style scoped>
.program { display: flex; flex-direction: column; gap: var(--space-2); min-width: 0; }
/* bingkai yang megang rasio 16:9. gambarnya dipaksa ngisi bingkai (absolute + object-fit cover),
   jadi tinggi kartu nggak tergantung ukuran asli file gambar sama sekali */
.program__gambar { position: relative; display: block; aspect-ratio: 16 / 9; overflow: hidden; border-radius: 14px; background: #e6eaee; }
.program__gambar img { position: absolute; inset: 0; width: 100%; height: 100%; object-fit: cover; }
.program__tag { display: flex; gap: var(--space-2); flex-wrap: wrap; }
.program__judul { margin: var(--space-1) 0 0; font-size: 1rem; font-weight: 600; overflow-wrap: anywhere; }
.program__judul a:hover { text-decoration: underline; }
.program__lokasi { margin: 0; color: var(--c-muted); font-size: 0.9rem; }
.program__jenjang { display: flex; flex-wrap: wrap; gap: var(--space-2); margin: 0; padding: 0; list-style: none; }
.program__tanggal { display: flex; justify-content: space-between; gap: var(--space-2); margin: 0; color: var(--c-muted); font-size: 0.75rem; }
/* margin-top auto: tombol selalu nempel di bawah kartu, biar tinggi kartu satu baris sama rata */
.program__tombol { margin-top: auto; }
</style>
