<script setup>
// daftar mentor + chip filter peran. kalau dibuka dari tombol "Lihat Mentor" di detail program,
// URL-nya bawa ?program=ID dan daftarnya otomatis dipersempit ke mentor program itu.
import { computed, ref } from 'vue'
import { useRoute } from 'vue-router'
import { useAsync } from '../../composables/useAsync'
import { ambilMentor } from '../../services/mentorService'
import { LABEL_PERAN } from '../../config/label'
import DataState from '../../components/ui/DataState.vue'
import MentorCard from '../../components/mentor/MentorCard.vue'

const route = useRoute()
const { data, loading, error, muat } = useAsync(ambilMentor)

const peranAktif = ref('semua')
// chip: "Semua" + satu chip per peran di kamus label
const chip = [['semua', 'Semua'], ...Object.entries(LABEL_PERAN)]

const programId = computed(() => Number(route.query.program) || null)

const tampil = computed(() =>
  (data.value ?? []).filter(
    (m) =>
      (peranAktif.value === 'semua' || m.peran === peranAktif.value) &&
      (!programId.value || m.programIds.includes(programId.value)),
  ),
)
</script>

<template>
  <section class="container page">
    <h1 class="page-title">Mentorship lomba dan beasiswa</h1>
    <p class="page-sub">Latihan bersama pemenang sebelumnya dan pihak penyelenggara.</p>

    <div class="chip-filter" role="group" aria-label="Filter peran mentor">
      <button
        v-for="[nilai, label] in chip"
        :key="nilai"
        type="button"
        class="chip-filter__item"
        :class="{ 'is-aktif': peranAktif === nilai }"
        :aria-pressed="peranAktif === nilai"
        @click="peranAktif = nilai"
      >{{ label }}</button>
    </div>

    <p v-if="programId" class="hint-text info">
      Menampilkan mentor untuk satu program. <RouterLink to="/mentorship" class="link">Tampilkan semua mentor</RouterLink>
    </p>

    <DataState :loading="loading" :error="error" :kosong="tampil.length === 0" pesan-kosong="Belum ada mentor untuk pilihan ini." @ulang="muat">
      <div class="grid-cards">
        <MentorCard v-for="m in tampil" :key="m.id" :mentor="m" />
      </div>
    </DataState>
  </section>
</template>

<style scoped>
.chip-filter { display: flex; flex-wrap: wrap; gap: var(--space-3); margin-bottom: var(--space-5); }
.chip-filter__item { padding: 0.35rem 1rem; font: inherit; background: #fff; border: 1px solid var(--c-border); border-radius: var(--radius-pill); box-shadow: 0 1px 3px rgba(0, 0, 0, 0.15); cursor: pointer; }
.chip-filter__item.is-aktif { color: #fff; background: var(--c-navy); border-color: var(--c-navy); }
.info { margin: calc(-1 * var(--space-2)) 0 var(--space-4); }
</style>
