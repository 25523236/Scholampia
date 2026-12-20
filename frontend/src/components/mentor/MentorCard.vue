<script setup>
// kartu mentor. ada dua tampilan lewat prop `variant`:
//  - 'dashboard' : foto besar + badge peran + program yang dibimbing + "Lihat Profil Mentor" (dashboard)
//  - 'program'   : avatar + peran di program ini + chip "Juga membimbing" + dua tombol (halaman per program)
import { computed } from 'vue'
import SafeImage from '../ui/SafeImage.vue'
import { PERAN } from '../../config/label'

const props = defineProps({
  mentor: { type: Object, required: true },
  variant: { type: String, default: 'program' },
  programId: { type: Number, default: null }, // dipakai variant 'program' biar profilnya langsung buka kelas program ini
})

// tujuan tombol. kelas program ini langsung kebuka lewat ?program=
const keProfil = computed(() => ({
  name: 'mentor-detail',
  params: { id: props.mentor.id },
  query: props.programId ? { program: props.programId } : {},
}))
const keJadwal = computed(() => ({ ...keProfil.value, query: { ...keProfil.value.query, lihat: 'jadwal' } }))
</script>

<template>
  <article class="mentor card" :class="'mentor--' + variant">
    <!-- tampilan dashboard -->
    <template v-if="variant === 'dashboard'">
      <SafeImage class="mentor__foto" :src="mentor.foto" jenis="avatar" />
      <span class="badge badge-gold mentor__peran">{{ PERAN[mentor.peranUtama]?.profil || mentor.peranUtama || 'Mentor' }}</span>
      <h3 class="mentor__nama">{{ mentor.nama }}</h3>
      <p class="mentor__riwayat">{{ mentor.riwayat }}</p>
      <p class="mentor__program">Program: {{ mentor.bimbingan?.[0]?.program?.judul || '-' }}</p>
      <RouterLink :to="{ name: 'mentor-detail', params: { id: mentor.id } }" class="btn btn-primary btn-block mentor__tombol">Lihat Profil Mentor</RouterLink>
    </template>

    <!-- tampilan di halaman per program -->
    <template v-else>
      <div class="mentor__kepala">
        <SafeImage class="mentor__avatar" :src="mentor.foto" jenis="avatar" />
        <div>
          <h3 class="mentor__nama">{{ mentor.nama }}</h3>
          <p class="mentor__kartu">{{ PERAN[mentor.peranDiProgram]?.kartu || mentor.peranDiProgram || 'Mentor' }}</p>
        </div>
      </div>
      <div v-if="mentor.lainnya.length" class="mentor__lain">
        <p class="mentor__lain-judul">Juga membimbing</p>
        <ul class="mentor__chip">
          <li v-for="p in mentor.lainnya" :key="p.id">{{ p.judul }}</li>
        </ul>
      </div>
      <div class="mentor__aksi">
        <RouterLink :to="keProfil" class="btn btn-outline btn-kecil">Lihat profil mentor</RouterLink>
        <RouterLink :to="keJadwal" class="btn btn-primary btn-kecil">Lihat jadwal</RouterLink>
      </div>
    </template>
  </article>
</template>

<style scoped>
.mentor { display: flex; flex-direction: column; gap: var(--space-2); }
.mentor__nama { margin: 0 0 var(--space-1); font-size: 1.1rem; font-weight: 600; }
.mentor__riwayat, .mentor__program { margin: 0; color: var(--c-muted); font-size: 0.9rem; }
.mentor__program { font-size: 0.8rem; }
.mentor__tombol { margin-top: auto; }

/* variant dashboard */
.mentor__foto { width: 100%; aspect-ratio: 16 / 9; object-fit: cover; border-radius: 14px; background: #e6eaee; }
/* foto asli di-crop (cover), tapi ikon pengganti jangan dipotong */
.mentor__foto.is-pengganti { object-fit: contain; padding: var(--space-3); }
.mentor__peran { align-self: flex-start; }

/* variant program */
.mentor__kepala { display: flex; align-items: center; gap: var(--space-3); }
.mentor__avatar { width: 72px; height: 72px; flex: none; object-fit: cover; background: var(--c-soft-blue); border-radius: 50%; }
.mentor__avatar.is-pengganti { object-fit: contain; padding: var(--space-2); }
.mentor__kartu { margin: 0; font-size: 0.85rem; font-weight: 600; }
.mentor__lain-judul { margin: 0 0 var(--space-1); color: var(--c-muted); font-size: 0.7rem; font-weight: 700; letter-spacing: 0.08em; text-transform: uppercase; }
.mentor__chip { display: flex; flex-wrap: wrap; gap: var(--space-2); margin: 0; padding: 0; list-style: none; }
.mentor__chip li { padding: 0.1rem 0.7rem; font-size: 0.75rem; font-weight: 600; background: var(--c-soft-blue); border-radius: var(--radius-pill); }
.mentor__aksi { display: flex; flex-wrap: wrap; gap: var(--space-2); margin-top: auto; padding-top: var(--space-2); }
.btn-kecil { padding: 0.35rem 1rem; font-size: 0.85rem; }
</style>
