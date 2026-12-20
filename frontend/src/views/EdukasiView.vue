<script setup>
// halaman edukasi anti-scam, urutannya ngikutin prototipe:
// hero -> 5 ciri + tips cepat -> banding poster -> artikel (1 unggulan + grid) -> ajakan cek.
// semua teksnya dari public/data/edukasi.json, jadi ganti isi cukup edit JSON-nya.
import { computed } from 'vue'
import { useAsync } from '../composables/useAsync'
import { ambilEdukasi } from '../services/edukasiService'
import DataState from '../components/ui/DataState.vue'
import EdukasiHero from '../components/edukasi/EdukasiHero.vue'
import ScamTipCard from '../components/edukasi/ScamTipCard.vue'
import TipsCepatCard from '../components/edukasi/TipsCepatCard.vue'
import PosterCompare from '../components/edukasi/PosterCompare.vue'
import ArtikelCard from '../components/edukasi/ArtikelCard.vue'
import CtaCek from '../components/edukasi/CtaCek.vue'

const { data, loading, error, muat } = useAsync(ambilEdukasi)

// artikel unggulan dipisah dari sisanya (id-nya ditentuin di JSON: unggulanId)
const unggulan = computed(() => data.value?.artikel.find((a) => a.id === data.value.unggulanId) ?? null)
const lainnya = computed(() => data.value?.artikel.filter((a) => a.id !== data.value.unggulanId) ?? [])
</script>

<template>
  <section class="container page">
    <DataState :loading="loading" :error="error" @ulang="muat">
      <div v-if="data" class="stack besar">
        <EdukasiHero :hero="data.hero" />

        <section>
          <h2 class="section-title">{{ data.ciri.judul }}</h2>
          <p class="page-sub">{{ data.ciri.sub }}</p>
          <div class="ciri">
            <div class="grid-cards">
              <ScamTipCard v-for="(c, i) in data.ciri.daftar" :key="c.id" :nomor="i + 1" :judul="c.judul" :isi="c.isi" :contoh="c.contoh" />
            </div>
            <TipsCepatCard :tips="data.ciri.tips" />
          </div>
        </section>

        <PosterCompare :banding="data.banding" />

        <section>
          <h2 class="section-title judul-artikel">{{ data.artikelJudul }}</h2>
          <div class="stack">
            <ArtikelCard v-if="unggulan" :artikel="unggulan" variant="unggulan" />
            <div class="grid-cards">
              <ArtikelCard v-for="a in lainnya" :key="a.id" :artikel="a" />
            </div>
          </div>
        </section>

        <CtaCek :ajakan="data.ajakan" />
      </div>
    </DataState>
  </section>
</template>

<style scoped>
.besar { gap: var(--space-7); }
.ciri { display: grid; gap: var(--space-5); grid-template-columns: 1fr; }
.judul-artikel { margin-bottom: var(--space-4); }
@media (min-width: 1100px) { .ciri { grid-template-columns: 1fr 300px; align-items: start; } }
</style>
