<script setup>
// kartu satu program yang punya mentor (halaman /mentorship): poster, judul, tumpukan foto mentor,
// jumlah mentor, dan tombol ke daftar mentornya. dirender berulang dari array program.
import { computed } from 'vue'
import SafeImage from '../ui/SafeImage.vue'
import { LABEL_KATEGORI } from '../../config/label'

const props = defineProps({
  program: { type: Object, required: true }, // program + array `mentor`
})

// foto yang ditumpuk maksimal 3
const avatar = computed(() => props.program.mentor.slice(0, 3))

// "Aulia Rahma Sari, Muhammad Farhan Hakim, +1 lainnya". gelar di belakang koma dibuang
const ringkas = computed(() => {
  const semua = props.program.mentor.map((m) => m.nama.split(',')[0])
  const sisa = semua.length - 2
  return semua.slice(0, 2).join(', ') + (sisa > 0 ? `, +${sisa} lainnya` : '')
})
</script>

<template>
  <article class="kartu">
    <SafeImage class="kartu__poster" :src="program.thumb || program.poster" :alt="'Poster ' + program.judul" />
    <p class="kartu__tag">
      <span class="kartu__kategori">{{ LABEL_KATEGORI[program.kategori] }}</span>
      <span class="pill pill-aman">Terverifikasi</span>
    </p>
    <h3 class="kartu__judul">{{ program.judul }}</h3>
    <div class="kartu__mentor">
      <span class="tumpuk" aria-hidden="true">
        <SafeImage v-for="m in avatar" :key="m.id" class="tumpuk__foto" :src="m.foto" jenis="avatar" />
      </span>
      <span class="kartu__jumlah">{{ program.mentor.length }} mentor</span>
    </div>
    <p class="kartu__nama">{{ ringkas }}</p>
    <RouterLink :to="{ name: 'mentor-program', params: { programId: program.id } }" class="btn btn-outline btn-block kartu__tombol">Lihat mentor</RouterLink>
  </article>
</template>

<style scoped>
.kartu { display: flex; flex-direction: column; gap: var(--space-2); padding: var(--space-4); background: #fff; border: 1px solid var(--c-border); border-radius: var(--radius-card); }
.kartu__poster { width: 100%; aspect-ratio: 16 / 9; object-fit: contain; border-radius: 12px; background: #fff; }
.kartu__tag { display: flex; align-items: center; gap: var(--space-3); margin: var(--space-1) 0 0; font-size: 0.8rem; }
.kartu__kategori { font-weight: 700; }
.kartu__judul { margin: 0; font-size: 1.1rem; }
.kartu__mentor { display: flex; align-items: center; gap: var(--space-3); }
.tumpuk { display: flex; }
.tumpuk__foto { width: 32px; height: 32px; object-fit: cover; background: var(--c-soft-blue); border: 2px solid #fff; border-radius: 50%; }
.tumpuk__foto + .tumpuk__foto { margin-left: -10px; }
.kartu__jumlah { font-size: 0.85rem; font-weight: 600; }
.kartu__nama { margin: 0; color: var(--c-muted); font-size: 0.8rem; }
.kartu__tombol { margin-top: auto; }
</style>
