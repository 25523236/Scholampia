<script setup>
// halaman edukasi anti-scam. semua kontennya dari public/data/edukasi.json,
// jadi kalau isinya mau diganti cukup edit JSON-nya, nggak perlu nyentuh kode ini.
import { useAsync } from '../composables/useAsync'
import { ambilEdukasi } from '../services/edukasiService'
import DataState from '../components/ui/DataState.vue'
import ScamTipCard from '../components/edukasi/ScamTipCard.vue'
import ChecklistCard from '../components/edukasi/ChecklistCard.vue'
import PosterCompare from '../components/edukasi/PosterCompare.vue'

const { data, loading, error, muat } = useAsync(ambilEdukasi)
</script>

<template>
  <section class="container page">
    <h1 class="page-title">Edukasi anti-scam</h1>
    <p class="page-sub">Kenali ciri lomba dan beasiswa bodong sebelum kamu mendaftar!</p>

    <DataState :loading="loading" :error="error" @ulang="muat">
      <div v-if="data" class="stack">
        <div class="grid-cards">
          <ScamTipCard v-for="c in data.ciri" :key="c.id" :judul="c.judul" :isi="c.isi" />
        </div>
        <ChecklistCard :items="data.checklist" />
        <PosterCompare :judul="data.banding.judul" :asli="data.banding.asli" :palsu="data.banding.palsu" />
      </div>
    </DataState>
  </section>
</template>
