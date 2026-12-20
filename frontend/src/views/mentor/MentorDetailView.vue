<script setup>
// tahap 3: profil satu mentor + program yang dibimbing + materi kelas + jadwal bimbingan.
// kelas yang tampil mengikuti program yang dipilih (tombol "Lihat kelas"). pas halaman dibuka:
//  - ?program=ID  -> kelas program itu yang langsung kebuka
//  - ?lihat=jadwal -> halaman otomatis scroll ke bagian jadwal
// link sesi cuma kebuka buat user premium (diatur di JadwalList).
import { computed, nextTick, ref, watch } from 'vue'
import { useAsync } from '../../composables/useAsync'
import { useAuth } from '../../composables/useAuth'
import { ambilMentorById } from '../../services/mentorService'
import { PERAN } from '../../config/label'
import BackLink from '../../components/ui/BackLink.vue'
import DataState from '../../components/ui/DataState.vue'
import SafeImage from '../../components/ui/SafeImage.vue'
import ProgramBimbingList from '../../components/mentor/ProgramBimbingList.vue'
import MateriKelas from '../../components/mentor/MateriKelas.vue'
import JadwalList from '../../components/mentor/JadwalList.vue'

const props = defineProps({
  id: { type: Number, required: true },
  programId: { type: Number, default: null },
  lihat: { type: String, default: '' },
})

const { isPremium } = useAuth()
const { data: mentor, loading, error, muat } = useAsync(() => ambilMentorById(props.id), () => props.id)

// program yang kelasnya lagi ditampilkan
const kelasId = ref(null)

// begitu data mentor masuk: tentuin kelas awal (dari ?program kalau valid, kalau nggak program pertama)
watch(mentor, async (m) => {
  if (!m) return
  const ada = m.bimbingan.some((b) => b.programId === props.programId)
  kelasId.value = ada ? props.programId : m.bimbingan[0].programId

  if (props.lihat === 'jadwal') {
    await nextTick() // tunggu kartunya ke-render dulu baru di-scroll
    document.getElementById('jadwal')?.scrollIntoView({ behavior: 'smooth' })
  }
})

const kelas = computed(() => mentor.value?.bimbingan.find((b) => b.programId === kelasId.value)?.program ?? null)

// "Membimbing 2 beasiswa dan 2 lomba" (bagian yang jumlahnya 0 dibuang)
const ringkasan = computed(() => {
  const m = mentor.value
  const bagian = []
  if (m.jumlahBeasiswa) bagian.push(`${m.jumlahBeasiswa} beasiswa`)
  if (m.jumlahLomba) bagian.push(`${m.jumlahLomba} lomba`)
  return 'Membimbing ' + bagian.join(' dan ')
})
</script>

<template>
  <section class="container page">
    <BackLink fallback="/mentorship" />

    <DataState :loading="loading" :error="error" :kosong="!mentor" pesan-kosong="Mentor tidak ditemukan." @ulang="muat">
      <div v-if="mentor" class="layout">
        <section class="card profil">
          <SafeImage class="profil__foto" :src="mentor.foto" jenis="avatar" :alt="'Foto ' + mentor.nama" />
          <h1 class="profil__nama">{{ mentor.nama }}</h1>
          <ul class="profil__peran">
            <li v-for="r in mentor.peran" :key="r">{{ PERAN[r].profil }}</li>
          </ul>
          <p v-if="mentor.kampus" class="profil__kampus">{{ mentor.kampus }}</p>
          <h2 class="profil__sub">Riwayat singkat pencapaian</h2>
          <p class="profil__riwayat">{{ mentor.bio || mentor.riwayat }}</p>
          <ul v-if="mentor.riwayatList?.length" class="capaian">
            <li v-for="(r, i) in mentor.riwayatList" :key="i"><strong>{{ r.tahun }}</strong> {{ r.nama }} <span class="capaian__hasil">{{ r.hasil }}</span></li>
          </ul>
          <p v-if="mentor.keahlian" class="profil__keahlian"><strong>Keahlian:</strong> {{ mentor.keahlian }}</p>
          <p class="profil__ringkasan">{{ ringkasan }}</p>
        </section>

        <div class="stack">
          <ProgramBimbingList :bimbingan="mentor.bimbingan" :aktif-id="kelasId" @pilih="kelasId = $event" />
          <MateriKelas :program-judul="kelas?.judul ?? ''" :materi="kelas?.materiKelas" />

          <!-- id="jadwal" dipakai buat scroll otomatis dari tombol "Lihat jadwal" -->
          <section id="jadwal" class="card">
            <h2 class="card-title">Jadwal bimbingan</h2>
            <JadwalList :jadwal="mentor.jadwal" :premium="isPremium" />
          </section>
        </div>
      </div>
    </DataState>
  </section>
</template>

<style scoped>
.layout { display: grid; gap: var(--space-5); grid-template-columns: 1fr; align-items: start; }
.profil { display: grid; gap: var(--space-2); justify-items: start; }
.profil__foto { width: 120px; height: 120px; object-fit: cover; background: var(--c-soft-blue); border-radius: 50%; }
.profil__foto.is-pengganti { object-fit: contain; padding: var(--space-4); }
.profil__nama { margin: var(--space-2) 0 0; font-size: 1.6rem; overflow-wrap: anywhere; }
.profil__peran { display: grid; gap: var(--space-1); margin: 0; padding: 0; list-style: none; font-size: 0.8rem; font-weight: 700; }
.profil__sub { margin: var(--space-3) 0 0; font-size: 1.05rem; }
.profil__riwayat { margin: 0; color: var(--c-muted); }
.profil__kampus { margin: 0; font-size: 0.85rem; color: var(--c-muted); }
.profil__keahlian { margin: 0; font-size: 0.85rem; }
.capaian { display: grid; gap: var(--space-1); margin: 0; padding: 0; list-style: none; font-size: 0.85rem; }
.capaian__hasil { margin-left: var(--space-1); padding: 0 0.5rem; font-size: 0.7rem; font-weight: 700; background: var(--c-soft-blue); border-radius: var(--radius-pill); }
.profil__ringkasan { margin: var(--space-2) 0 0; font-weight: 600; }
/* kartu jadwal ketutup navbar yang nempel kalau di-scroll, jadi dikasih jarak atas */
#jadwal { scroll-margin-top: calc(var(--nav-h) + var(--space-4)); }

@media (min-width: 900px) {
  .layout { grid-template-columns: 320px 1fr; }
  .profil { position: sticky; top: calc(var(--nav-h) + var(--space-4)); }
}
</style>
