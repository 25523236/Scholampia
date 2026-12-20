<script setup>
// halaman "Kontak Kami": form pesan di kiri, kontak resmi + kartu waspada scam di kanan.
// isi (email, jam layanan, kategori pesan, dll) dari public/data/kontak.json.
import { RouterLink } from 'vue-router'
import { useAsync } from '../../composables/useAsync'
import { ambilKontak } from '../../services/infoService'
import DataState from '../../components/ui/DataState.vue'
import KontakForm from '../../components/info/KontakForm.vue'
import KontakResmi from '../../components/info/KontakResmi.vue'

const { data, loading, error, muat } = useAsync(ambilKontak)
</script>

<template>
  <section class="container page">
    <DataState :loading="loading" :error="error" @ulang="muat">
      <div v-if="data">
        <span class="eyebrow">{{ data.label }}</span>
        <h1 class="page-title">{{ data.judul }}</h1>
        <p class="page-sub">{{ data.pengantar }}</p>

        <div class="two-col">
          <KontakForm :kategori="data.kategori" />
          <div class="stack">
            <KontakResmi :daftar="data.resmi" />
            <aside class="card waspada">
              <h2 class="card-title">{{ data.waspada.judul }}</h2>
              <p>{{ data.waspada.isi }}</p>
              <RouterLink :to="data.waspada.tombol.ke" class="btn btn-gold">{{ data.waspada.tombol.label }}</RouterLink>
            </aside>
          </div>
        </div>
      </div>
    </DataState>
  </section>
</template>

<style scoped>
.waspada p { margin: 0 0 var(--space-3); }
</style>
