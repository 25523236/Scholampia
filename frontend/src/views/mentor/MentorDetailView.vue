<script setup>
// halaman "Jadwalkan sesi": profil mentor, materi kelas, dan jadwal bimbingan.
// link sesi cuma kebuka buat user premium (diatur di JadwalList).
import { useAsync } from '../../composables/useAsync'
import { useAuth } from '../../composables/useAuth'
import { ambilMentorById } from '../../services/mentorService'
import { LABEL_PERAN, MATERI_KELAS } from '../../config/label'
import DataState from '../../components/ui/DataState.vue'
import SafeImage from '../../components/ui/SafeImage.vue'
import JadwalList from '../../components/mentor/JadwalList.vue'

const props = defineProps({
  id: { type: Number, required: true },
})

const { isPremium } = useAuth()
const { data: mentor, loading, error, muat } = useAsync(() => ambilMentorById(props.id), () => props.id)
</script>

<template>
  <section class="container page">
    <RouterLink to="/mentorship" class="link-back">← Kembali ke mentorship</RouterLink>
    <h1 class="page-title">Jadwalkan sesi</h1>

    <DataState :loading="loading" :error="error" :kosong="!mentor" pesan-kosong="Mentor tidak ditemukan." @ulang="muat">
      <div v-if="mentor" class="stack">
        <div class="two-col">
          <section class="card profil">
            <SafeImage class="profil__foto" :src="mentor.foto" jenis="avatar" :alt="'Foto ' + mentor.nama" />
            <h2 class="profil__nama">{{ mentor.nama }}</h2>
            <span class="profil__peran">{{ LABEL_PERAN[mentor.peran] }}</span>
            <h3 class="profil__sub">Riwayat singkat pencapaian</h3>
            <p class="profil__riwayat">{{ mentor.riwayat }}</p>
          </section>

          <section class="card">
            <h2 class="card-title">Detail materi kelas</h2>
            <ol class="materi">
              <li v-for="(m, i) in MATERI_KELAS" :key="m"><span class="materi__no">{{ i + 1 }}</span>{{ m }}</li>
            </ol>
          </section>
        </div>

        <section class="card">
          <h2 class="card-title">Jadwal bimbingan</h2>
          <p v-if="!isPremium" class="hint-text jadwal__info">Link sesi hanya tersedia untuk pelanggan Premium.</p>
          <JadwalList :jadwal="mentor.jadwal" :premium="isPremium" />
        </section>
      </div>
    </DataState>
  </section>
</template>

<style scoped>
.profil { display: grid; gap: var(--space-2); justify-items: start; }
.profil__foto { width: 112px; height: 112px; border-radius: 50%; object-fit: cover; }
.profil__nama { margin: var(--space-2) 0 0; font-size: 1.6rem; }
.profil__peran { padding: 0.35rem 1rem; color: #fff; background: var(--c-navy); border-radius: 12px; }
.profil__sub { margin: var(--space-3) 0 0; font-size: 1.1rem; font-weight: 500; }
.profil__riwayat { margin: 0; color: var(--c-muted); }
.materi { margin: 0; padding: 0; list-style: none; }
.materi li { display: flex; align-items: center; gap: var(--space-3); padding: var(--space-2) 0; border-bottom: 1px solid #111; }
.materi__no { display: inline-grid; place-items: center; width: 28px; height: 22px; color: #fff; background: var(--c-navy); border-radius: 4px; font-size: 0.85rem; }
.jadwal__info { margin: 0 0 var(--space-2); }
</style>
