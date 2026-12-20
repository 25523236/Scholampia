<script setup>
// detail satu program. dipakai bareng untuk /beasiswa/:id dan /lomba/:id (kategori dikirim dari router).
// isinya mengikuti lembar data program: deskripsi, syarat, tata cara, timeline, kontak resmi, verifikasi, mentor.
// kartu "Lihat Mentor" cuma muncul kalau program ini punya mentor (sesuai prototipe versi "tanpa mentor").
import { computed } from 'vue'
import { useAsync } from '../../composables/useAsync'
import { ambilProgramById } from '../../services/programService'
import { ambilMentorByProgram } from '../../services/mentorService'
import { LABEL_KATEGORI, WARNA_KATEGORI, LABEL_STATUS_PROGRAM, WARNA_STATUS_PROGRAM } from '../../config/label'
import { labelBiaya, statusProgram } from '../../utils/program'
import { formatTanggal } from '../../utils/format'
import DataState from '../../components/ui/DataState.vue'
import SafeImage from '../../components/ui/SafeImage.vue'
import ProgramRingkasan from '../../components/program/ProgramRingkasan.vue'
import ProgramTimeline from '../../components/program/ProgramTimeline.vue'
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
const status = computed(() => (program.value ? statusProgram(program.value) : null))
const paragraf = computed(() => program.value?.deskripsiParagraf ?? [program.value?.deskripsi])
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
              <span class="badge" :class="WARNA_STATUS_PROGRAM[status]">{{ LABEL_STATUS_PROGRAM[status] }}</span>
              <span class="badge" :class="program.biaya === 0 ? 'badge-green' : 'badge-navy'">{{ labelBiaya(program) }}</span>
            </div>
            <h1 class="kepala__judul">{{ program.namaResmi }}</h1>
            <p>Penyelenggara: <strong>{{ program.penyelenggara?.nama }}</strong></p>
            <p class="kepala__lokasi">{{ program.lokasi }}</p>
            <ul class="kepala__jenjang">
              <li v-for="j in program.jenjang" :key="j" class="chip">{{ j }}</li>
            </ul>
          </div>
        </div>

        <p v-if="status === 'selesai'" class="info info--tutup" role="status">
          Pendaftaran program ini sudah ditutup. Data di bawah adalah edisi {{ program.edisi }}, cek situs resmi untuk edisi berikutnya.
        </p>
        <p v-else-if="status === 'perlu-dicek'" class="info" role="status">
          Tanggal pendaftaran belum ditemukan di sumber resmi. Cek langsung ke situs penyelenggara.
        </p>

        <div class="two-col">
          <div class="stack">
            <section class="card">
              <h2 class="card-title">Deskripsi</h2>
              <p v-for="(p, i) in paragraf" :key="i" class="para">{{ p }}</p>
              <h3 class="sub">{{ program.kategori === 'beasiswa' ? 'Manfaat yang didapat' : 'Hadiah dan manfaat' }}</h3>
              <p class="para">{{ program.manfaat }}</p>
              <template v-if="program.cabang">
                <h3 class="sub">Cabang / bidang</h3>
                <p class="para">{{ program.cabang }}</p>
              </template>
            </section>

            <section class="card">
              <h2 class="card-title">Syarat dan ketentuan</h2>
              <h3 class="sub sub--awal">Syarat peserta</h3>
              <p class="para">{{ program.syarat }}</p>
              <h3 class="sub">Dokumen yang diminta</h3>
              <ul v-if="program.dokumen?.length" class="daftar">
                <li v-for="d in program.dokumen" :key="d">{{ d }}</li>
              </ul>
              <p v-else class="hint-text">Belum dicantumkan di sumber resmi.</p>
              <template v-if="program.ketentuanTim">
                <h3 class="sub">Ketentuan tim</h3>
                <p class="para">{{ program.ketentuanTim }}</p>
              </template>
              <h3 class="sub">Ketentuan biaya</h3>
              <p class="para">{{ program.ketentuanBiaya }}</p>
            </section>

            <section class="card">
              <h2 class="card-title">Tata cara pendaftaran</h2>
              <ol v-if="program.langkah.length" class="langkah">
                <li v-for="(l, i) in program.langkah" :key="i">{{ l }}</li>
              </ol>
              <p v-else class="hint-text">Tata cara belum tersedia. Lihat situs resmi penyelenggara.</p>
            </section>

            <section class="card">
              <h2 class="card-title">Timeline</h2>
              <ProgramTimeline v-if="program.timeline?.length" :timeline="program.timeline" />
              <p v-else class="hint-text">Timeline belum diumumkan.</p>
            </section>
          </div>

          <div class="stack">
            <ProgramRingkasan :program="program" />
            <section v-if="punyaMentor" class="card">
              <span class="badge badge-gold">Premium</span>
              <h2 class="card-title premium__judul">Tingkatkan peluang lolosmu!</h2>
              <p>Dapatkan bimbingan, <em>insight</em> penilaian, bedah berkas, dan tips lolos langsung dari ahlinya.</p>
              <RouterLink :to="{ name: 'mentor-program', params: { programId: program.id } }" class="btn btn-outline btn-block">Lihat Mentor</RouterLink>
            </section>
            <KontakPenyelenggara v-if="program.penyelenggara" :penyelenggara="program.penyelenggara" :kontak="program.kontak" />
            <section class="card">
              <h2 class="card-title">Sumber verifikasi</h2>
              <p class="para">Data dicek admin Scholampia dari sumber resmi pada {{ formatTanggal(program.tanggalCek) }}.</p>
              <a v-if="program.sumber" class="link sumber" :href="program.sumber" target="_blank" rel="noopener noreferrer">{{ program.sumber }}</a>
            </section>
          </div>
        </div>
      </div>
    </DataState>
  </section>
</template>

<style scoped>
.kepala { display: grid; gap: var(--space-5); margin-bottom: var(--space-5); align-items: start; }
.kepala__gambar { width: 100%; max-height: 420px; object-fit: contain; border-radius: 16px; background: #e6eaee; }
.kepala__tag { display: flex; flex-wrap: wrap; gap: var(--space-2); }
.kepala__judul { margin: var(--space-3) 0 var(--space-2); font-size: 1.5rem; font-weight: 800; overflow-wrap: anywhere; }
.kepala p { margin: 0 0 var(--space-2); }
.kepala__lokasi { color: var(--c-muted); }
.kepala__jenjang { display: flex; flex-wrap: wrap; gap: var(--space-2); margin: 0; padding: 0; list-style: none; }
.info { margin: 0 0 var(--space-5); padding: var(--space-3) var(--space-4); background: var(--c-yellow-soft); border-radius: 12px; }
.info--tutup { background: var(--c-red-soft); }
.para { margin: 0 0 var(--space-3); overflow-wrap: anywhere; }
.sub { margin: var(--space-4) 0 var(--space-2); font-size: 0.95rem; }
.sub--awal { margin-top: 0; }
.daftar { margin: 0 0 var(--space-3); padding-left: 1.2rem; display: grid; gap: var(--space-1); }
.langkah { margin: 0; padding-left: 1.3rem; display: grid; gap: var(--space-2); }
.premium__judul { margin-top: var(--space-2); }
.sumber { overflow-wrap: anywhere; font-size: 0.85rem; }

@media (min-width: 900px) {
  .kepala { grid-template-columns: 1fr 1.2fr; }
  .kepala__judul { font-size: 2rem; }
}
</style>
