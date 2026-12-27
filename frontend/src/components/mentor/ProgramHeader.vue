<script setup>
// banner biru di atas daftar mentor satu program: poster kecil, judul, jumlah mentor,
// dan tombol ke halaman detail programnya.
import SafeImage from '../ui/SafeImage.vue'
import { LABEL_KATEGORI } from '../../config/label'

defineProps({
  program: { type: Object, required: true },
  jumlahMentor: { type: Number, required: true },
})
</script>

<template>
  <section class="kepala">
    <SafeImage class="kepala__poster" :src="program.thumb || program.poster" :alt="'Poster ' + program.judul" />
    <div class="kepala__teks">
      <p class="kepala__tag">
        <span>{{ LABEL_KATEGORI[program.kategori] }}</span>
        <span class="pill pill-aman">Terverifikasi</span>
      </p>
      <h1 class="kepala__judul">{{ program.judul }}</h1>
      <p class="kepala__info">{{ jumlahMentor }} mentor membimbing program ini</p>
    </div>
    <RouterLink :to="{ name: program.kategori + '-detail', params: { id: program.id } }" class="kepala__tombol">Lihat detail program</RouterLink>
  </section>
</template>

<style scoped>
.kepala { display: grid; gap: var(--space-4); align-items: center; padding: var(--space-5); margin-bottom: var(--space-5); color: #fff; background: var(--c-navy); border-radius: var(--radius-card); }
.kepala__poster { width: 100%; max-width: 180px; aspect-ratio: 16 / 9; object-fit: contain; background: #fff; border-radius: 12px; }
.kepala__tag { display: flex; align-items: center; gap: var(--space-3); margin: 0 0 var(--space-1); font-size: 0.8rem; font-weight: 600; }
.kepala__judul { margin: 0 0 var(--space-1); font-size: 1.5rem; }
.kepala__info { margin: 0; font-size: 0.9rem; }
.kepala__tombol { justify-self: start; padding: 0.6rem 1.25rem; font-weight: 600; font-size: 0.9rem; border: 1px solid #fff; border-radius: var(--radius-pill); }
.kepala__tombol:hover { background: rgba(255, 255, 255, 0.12); }
@media (min-width: 800px) {
  .kepala { grid-template-columns: auto 1fr auto; gap: var(--space-5); }
}
</style>
