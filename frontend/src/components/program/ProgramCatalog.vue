<script setup>
// halaman katalog lengkap: judul + filter + daftar kartu.
// BeasiswaListView dan LombaListView cuma manggil komponen ini dengan `kategori` berbeda,
// supaya logikanya nggak ditulis dua kali.
import { computed } from 'vue'
import { useAsync } from '../../composables/useAsync'
import { useProgramFilter } from '../../composables/useProgramFilter'
import { ambilProgram } from '../../services/programService'
import { FILTER_PER_KATEGORI } from '../../config/filter'
import DataState from '../ui/DataState.vue'
import FilterSidebar from './FilterSidebar.vue'
import ProgramCard from './ProgramCard.vue'

const props = defineProps({
  kategori: { type: String, required: true }, // 'beasiswa' | 'lomba'
  judul: { type: String, required: true },
  subjudul: { type: String, default: '' },
})

const { data, loading, error, muat } = useAsync(() => ambilProgram(props.kategori))
const semua = computed(() => data.value ?? [])

// config filter dipilih berdasarkan kategori; props kategori nggak berubah selama komponen hidup
const grup = FILTER_PER_KATEGORI[props.kategori]
const { pilihan, hasil, adaFilter, toggle, reset } = useProgramFilter(semua, grup)
</script>

<template>
  <section class="container page">
    <h1 class="page-title">{{ judul }}</h1>
    <p class="page-sub">{{ subjudul }}</p>

    <div class="layout-filter">
      <FilterSidebar :grup="grup" :pilihan="pilihan" :ada-filter="adaFilter" @toggle="toggle" @reset="reset" />

      <div>
        <DataState
          :loading="loading"
          :error="error"
          :kosong="hasil.length === 0"
          pesan-kosong="Belum ada program yang cocok dengan filter ini."
          @ulang="muat"
        >
          <p class="hitung" aria-live="polite">{{ hasil.length }} program ditemukan</p>
          <div class="grid-cards">
            <ProgramCard v-for="p in hasil" :key="p.id" :program="p" />
          </div>
        </DataState>
      </div>
    </div>
  </section>
</template>

<style scoped>
.hitung { margin: 0 0 var(--space-3); color: var(--c-muted); font-size: 0.9rem; }
</style>
