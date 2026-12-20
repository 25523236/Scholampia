<script setup>
// halaman "Tentang Kami": pengantar, 3 fitur utama, misi, dan kartu tim.
// semua tulisan + daftar anggota ada di public/data/tentang.json.
import { useAsync } from '../../composables/useAsync'
import { ambilTentang } from '../../services/infoService'
import DataState from '../../components/ui/DataState.vue'
import TimCard from '../../components/info/TimCard.vue'

const { data, loading, error, muat } = useAsync(ambilTentang)
</script>

<template>
  <section class="container page">
    <DataState :loading="loading" :error="error" @ulang="muat">
      <div v-if="data" class="stack besar">
        <header>
          <span class="eyebrow">{{ data.label }}</span>
          <h1 class="page-title">{{ data.judul }}</h1>
          <p class="pengantar">{{ data.pengantar }}</p>
        </header>

        <div class="grid-cards">
          <article v-for="f in data.fitur" :key="f.judul" class="card">
            <h2 class="fitur__judul">{{ f.judul }}</h2>
            <p class="fitur__isi">{{ f.isi }}</p>
          </article>
        </div>

        <section class="card misi">
          <h2 class="card-title">{{ data.misi.judul }}</h2>
          <p>{{ data.misi.isi }}</p>
        </section>

        <section>
          <h2 class="section-title tim-judul">{{ data.timJudul }}</h2>
          <div class="grid-tim">
            <TimCard v-for="a in data.tim" :key="a.nim" :anggota="a" />
          </div>
        </section>
      </div>
    </DataState>
  </section>
</template>

<style scoped>
.besar { gap: var(--space-6); }
.pengantar { max-width: 70ch; color: var(--c-muted); }
.fitur__judul { margin: 0 0 var(--space-2); font-size: 1.1rem; }
.fitur__isi { margin: 0; }
.misi p { margin: 0; }
.tim-judul { margin-bottom: var(--space-4); }
.grid-tim { display: grid; gap: var(--space-4); grid-template-columns: repeat(auto-fill, minmax(200px, 1fr)); }
</style>
