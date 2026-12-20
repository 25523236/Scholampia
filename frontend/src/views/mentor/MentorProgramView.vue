<script setup>
// tahap 2: semua mentor yang membimbing SATU program (/mentorship/program/:programId).
// ada chip filter peran (alumni penerima / pemenang / perwakilan lembaga).
import { computed, ref } from 'vue'
import { useAsync } from '../../composables/useAsync'
import { ambilProgramById } from '../../services/programService'
import { ambilMentorByProgram } from '../../services/mentorService'
import { PERAN } from '../../config/label'
import BackLink from '../../components/ui/BackLink.vue'
import ChipFilter from '../../components/ui/ChipFilter.vue'
import DataState from '../../components/ui/DataState.vue'
import ProgramHeader from '../../components/mentor/ProgramHeader.vue'
import MentorCard from '../../components/mentor/MentorCard.vue'

const props = defineProps({
  programId: { type: Number, required: true },
})

// program dan mentornya diambil bareng, diulang kalau programId di URL berubah
const { data, loading, error, muat } = useAsync(
  async () => {
    const [program, mentor] = await Promise.all([ambilProgramById(props.programId), ambilMentorByProgram(props.programId)])
    return { program, mentor }
  },
  () => props.programId,
)

const peran = ref('semua')
// "Semua peran" + satu chip per peran di kamus PERAN
const CHIP = [['semua', 'Semua peran'], ...Object.entries(PERAN).map(([kunci, p]) => [kunci, p.chip])]

const semuaMentor = computed(() => data.value?.mentor ?? [])
const tampil = computed(() => semuaMentor.value.filter((m) => peran.value === 'semua' || m.peranDiProgram === peran.value))
</script>

<template>
  <section class="container page">
    <BackLink fallback="/mentorship" />

    <DataState :loading="loading" :error="error" :kosong="!data?.program" pesan-kosong="Program tidak ditemukan." @ulang="muat">
      <div v-if="data?.program">
        <ProgramHeader :program="data.program" :jumlah-mentor="semuaMentor.length" />

        <ChipFilter v-model="peran" :opsi="CHIP" label="Filter peran mentor" class="filter" />

        <p v-if="tampil.length === 0" class="state-box">Belum ada mentor dengan peran ini.</p>
        <div v-else class="grid-mentor">
          <MentorCard v-for="m in tampil" :key="m.id" :mentor="m" :program-id="programId" variant="program" />
        </div>
      </div>
    </DataState>
  </section>
</template>

<style scoped>
.filter { margin-bottom: var(--space-5); }
.grid-mentor { display: grid; gap: var(--space-5); grid-template-columns: 1fr; }
@media (min-width: 900px) { .grid-mentor { grid-template-columns: 1fr 1fr; } }
</style>
