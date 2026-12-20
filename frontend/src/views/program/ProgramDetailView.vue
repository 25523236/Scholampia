<script setup>
// detail satu program. dipakai bareng untuk /beasiswa/:id dan /lomba/:id (kategori dikirim dari router).
// kartu "Lihat Mentor" cuma muncul kalau program ini punya mentor (sesuai prototipe versi "tanpa mentor").
import { computed } from 'vue'
import { useAsync } from '../../composables/useAsync'
import { ambilProgramById } from '../../services/programService'
import { ambilMentorByProgram } from '../../services/mentorService'
import { LABEL_KATEGORI, WARNA_KATEGORI } from '../../config/label'
import { labelBiaya } from '../../utils/program'
import DataState from '../../components/ui/DataState.vue'
import SafeImage from '../../components/ui/SafeImage.vue'
import ProgramRingkasan from '../../components/program/ProgramRingkasan.vue'
import KontakPenyelenggara from '../../components/program/KontakPenyelenggara.vue'

const props = defineProps({
  id: { type: Number, required: true },
  kategori: { type: String, required: true },
})

// parameter ke-2 = pantau props.id, jadi pindah dari program A ke B datanya diambil ulang
const { data: program, loading, error, muat } = useAsync(() => ambilProgramById(props.id, props.kategori), () => props.id)
const { data: mentor } = useAsync(() => ambilMentorByProgram(props.id), () => props.id)

const balik = computed(() => ({ to: '/' + props.kategori, label: 'Kembali ke ' + props.kategori }))
const punyaMentor = computed(() => (mentor.value ?? []).length > 0)
</script>

<template>
  <section class="container page">
    <RouterLink :to="balik.to" class="link-back">← {{ balik.label }}</RouterLink>

    <DataState :loading="loading" :error="error" :kosong="!program" pesan-kosong="Program tidak ditemukan." @ulang="muat">
      <div v-if="program">
        <div class="kepala">
          <SafeImage class="kepala__gambar" :src="program.poster" :alt="'Poster ' + program.judul" />
          <div>
            <div class="kepala__tag">
              <span class="badge" :class="WARNA_KATEGORI[program.kategori]">{{ LABEL_KATEGORI[program.kategori] }}</span>
              <span class="badge" :class="program.biaya === 0 ? 'badge-green' : 'badge-gold'">{{ labelBiaya(program) }}</span>
            </div>
            <h1 class="kepala__judul">{{ program.judul }}</h1>
            <p>Penyelenggara: {{ program.penyelenggara?.nama }}</p>
            <p class="kepala__lokasi">{{ program.lokasi }}</p>
            <ul class="kepala__jenjang">
              <li v-for="j in program.jenjang" :key="j" class="chip">{{ j }}</li>
            </ul>
          </div>
        </div>

        <div class="two-col">
          <div class="stack">
            <section class="card">
              <h2 class="card-title">Deskripsi</h2>
              <p>{{ program.deskripsi }}</p>
            </section>
            <section class="card">
              <h2 class="card-title">Tata cara pendaftaran</h2>
              <ol v-if="program.langkah.length" class="langkah">
                <li v-for="(l, i) in program.langkah" :key="i">{{ l }}</li>
              </ol>
              <p v-else class="hint-text">Tata cara belum tersedia. Lihat situs resmi penyelenggara.</p>
            </section>
            <KontakPenyelenggara v-if="program.penyelenggara" :penyelenggara="program.penyelenggara" />
          </div>

          <div class="stack">
            <ProgramRingkasan :program="program" />
            <section v-if="punyaMentor" class="card">
              <span class="badge badge-gold">Premium</span>
              <h2 class="card-title premium__judul">Tingkatkan peluang lolosmu!</h2>
              <p>Dapatkan bimbingan, <em>insight</em> penilaian, bedah berkas, dan tips lolos langsung dari ahlinya.</p>
              <RouterLink :to="{ name: 'mentor-program', params: { programId: program.id } }" class="btn btn-outline btn-block">Lihat Mentor</RouterLink>
            </section>
          </div>
        </div>
      </div>
    </DataState>
  </section>
</template>

<style scoped>
.kepala { display: grid; gap: var(--space-5); margin-bottom: var(--space-6); align-items: start; }
.kepala__gambar { width: 100%; aspect-ratio: 2 / 1; object-fit: cover; border-radius: 16px; background: #e6eaee; }
.kepala__tag { display: flex; gap: var(--space-2); }
.kepala__judul { margin: var(--space-3) 0 var(--space-2); font-size: 1.8rem; font-weight: 800; }
.kepala p { margin: 0 0 var(--space-2); }
.kepala__lokasi { color: var(--c-muted); }
.kepala__jenjang { display: flex; flex-wrap: wrap; gap: var(--space-2); margin: 0; padding: 0; list-style: none; }
.langkah { margin: 0; padding-left: 1.3rem; display: grid; gap: var(--space-2); }
.premium__judul { margin-top: var(--space-2); }

@media (min-width: 900px) {
  .kepala { grid-template-columns: 1.5fr 1fr; }
  .kepala__judul { font-size: 2.4rem; }
}
</style>
