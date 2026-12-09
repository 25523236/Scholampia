<script setup>
// kartu mentor. ada dua tampilan lewat prop `variant`:
//  - 'daftar'    : avatar kecil + keahlian + "Jadwalkan sesi" (halaman mentorship)
//  - 'dashboard' : foto besar + program yang didampingi + "Lihat Profil Mentor" (dashboard)
import SafeImage from '../ui/SafeImage.vue'
import { LABEL_PERAN } from '../../config/label'

defineProps({
  mentor: { type: Object, required: true },
  variant: { type: String, default: 'daftar' },
})
</script>

<template>
  <article class="mentor card" :class="'mentor--' + variant">
    <!-- tampilan dashboard -->
    <template v-if="variant === 'dashboard'">
      <SafeImage class="mentor__foto" :src="mentor.foto" jenis="avatar" />
      <span class="badge badge-gold mentor__peran">{{ LABEL_PERAN[mentor.peran] }}</span>
      <h3 class="mentor__nama">{{ mentor.nama }}</h3>
      <p class="mentor__riwayat">{{ mentor.riwayat }}</p>
      <p v-if="mentor.programTerkait.length" class="mentor__program">Program: {{ mentor.programTerkait[0].judul }}</p>
      <RouterLink :to="{ name: 'mentor-detail', params: { id: mentor.id } }" class="btn btn-primary btn-block mentor__tombol">Lihat Profil Mentor</RouterLink>
    </template>

    <!-- tampilan daftar mentorship -->
    <template v-else>
      <div class="mentor__kepala">
        <SafeImage class="mentor__avatar" :src="mentor.foto" jenis="avatar" />
        <div>
          <h3 class="mentor__nama">{{ mentor.nama }}</h3>
          <span class="badge badge-gold">{{ LABEL_PERAN[mentor.peran] }}</span>
        </div>
      </div>
      <p class="mentor__riwayat">{{ mentor.riwayat }}</p>
      <p class="mentor__keahlian">{{ mentor.keahlian }}</p>
      <RouterLink :to="{ name: 'mentor-detail', params: { id: mentor.id } }" class="btn btn-primary btn-block mentor__tombol">Jadwalkan sesi</RouterLink>
    </template>
  </article>
</template>

<style scoped>
.mentor { display: flex; flex-direction: column; gap: var(--space-2); }
.mentor__nama { margin: 0 0 var(--space-1); font-size: 1rem; font-weight: 600; }
.mentor__riwayat, .mentor__keahlian, .mentor__program { margin: 0; color: var(--c-muted); font-size: 0.9rem; }
.mentor__program { font-size: 0.8rem; }
.mentor__tombol { margin-top: auto; }

.mentor__kepala { display: flex; align-items: center; gap: var(--space-3); }
.mentor__avatar { width: 64px; height: 64px; flex: none; border-radius: 50%; object-fit: cover; }

.mentor__foto { width: 100%; aspect-ratio: 16 / 9; object-fit: cover; border-radius: 14px; background: #e6eaee; }
/* foto asli di-crop (cover), tapi ikon pengganti jangan dipotong */
.mentor__foto.is-pengganti { object-fit: contain; padding: var(--space-3); }
.mentor__peran { align-self: flex-start; }
</style>
