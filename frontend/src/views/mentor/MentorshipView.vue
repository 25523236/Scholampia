<script setup>
// halaman awal mentorship (tahap 1): "Cari mentor sesuai tujuanmu".
// atas: banner premium + kartu pilih tujuan. bawah: kartu semua program yang punya mentor (bisa difilter).
// data programnya sama buat dua bagian itu, jadi cukup diambil sekali.
import { computed, ref } from 'vue'
import { useRouter } from 'vue-router'
import { useAsync } from '../../composables/useAsync'
import { useAuth } from '../../composables/useAuth'
import { ambilProgramBerMentor } from '../../services/mentorService'
import ChipFilter from '../../components/ui/ChipFilter.vue'
import DataState from '../../components/ui/DataState.vue'
import MentorPremiumBanner from '../../components/mentor/MentorPremiumBanner.vue'
import TujuanPicker from '../../components/mentor/TujuanPicker.vue'
import ProgramMentorCard from '../../components/mentor/ProgramMentorCard.vue'

const router = useRouter()
const { isPremium } = useAuth()
const { data, loading, error, muat } = useAsync(ambilProgramBerMentor)

const program = computed(() => data.value ?? [])

const kategori = ref('semua')
const CHIP = [
  ['semua', 'Semua'],
  ['beasiswa', 'Beasiswa'],
  ['lomba', 'Lomba'],
]
const tampil = computed(() => (kategori.value === 'semua' ? program.value : program.value.filter((p) => p.kategori === kategori.value)))

// dipanggil TujuanPicker pas tombol "Lihat mentor untuk program ini" ditekan
function lihat(programId) {
  router.push({ name: 'mentor-program', params: { programId } })
}
</script>

<template>
  <section class="container page">
    <!-- ini halaman utama menu Mentorship, jadi nggak ada tombol kembali -->
    <h1 class="page-title judul">Cari mentor sesuai tujuanmu</h1>
    <p class="page-sub">Pilih lomba atau beasiswa yang ingin kamu raih. Kami langsung tunjukkan mentor yang membimbingnya.</p>

    <MentorPremiumBanner v-if="!isPremium" />

    <DataState :loading="loading" :error="error" :kosong="program.length === 0" pesan-kosong="Belum ada program yang punya mentor." @ulang="muat">
      <TujuanPicker :program="program" @lihat="lihat" />

      <div class="section-head jelajah">
        <h2 class="section-title">Atau jelajahi program yang memiliki mentor</h2>
        <ChipFilter v-model="kategori" :opsi="CHIP" label="Filter kategori program" />
      </div>

      <p v-if="tampil.length === 0" class="hint-text">Belum ada program di kategori ini.</p>
      <div v-else class="grid-cards">
        <ProgramMentorCard v-for="p in tampil" :key="p.id" :program="p" />
      </div>
    </DataState>
  </section>
</template>

<style scoped>
/* judul halaman ini lebih kecil dari halaman lain, sesuai prototipe */
.judul { font-size: 1.6rem; }
.jelajah { flex-wrap: wrap; align-items: center; margin-top: 0; }
</style>
