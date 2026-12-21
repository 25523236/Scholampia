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

// artikel unggulan tampil lebar di atas (id-nya ditentuin di JSON: unggulanId),
// terus semua artikel tetap masuk grid di bawah judul "Artikel edukasi terbaru" (sama kayak prototipe)
const unggulan = computed(() => data.value?.artikel.find((a) => a.id === data.value.unggulanId) ?? null)
</script>

<template>
  <section class="container page">
    <DataState :loading="loading" :error="error" @ulang="muat">
      <div v-if="data" class="stack besar">
        <EdukasiHero :hero="data.hero" />

        <section aria-labelledby="judul-ciri">
          <h2 id="judul-ciri" class="section-title">{{ data.ciri.judul }}</h2>
          <p class="page-sub">{{ data.ciri.sub }}</p>
          <div class="grid-ciri">
            <ScamTipCard v-for="(c, i) in data.ciri.daftar" :key="c.id" :nomor="i + 1" :judul="c.judul" :isi="c.isi" :contoh="c.contoh" />
            <TipsCepatCard :tips="data.ciri.tips" />
          </div>
        </section>

        <PosterCompare :banding="data.banding" />

        <section aria-labelledby="judul-artikel">
          <ArtikelCard v-if="unggulan" :artikel="unggulan" variant="unggulan" class="unggulan" />
          <h2 id="judul-artikel" class="section-title judul-artikel">{{ data.artikelJudul }}</h2>
          <div class="grid-cards">
            <ArtikelCard v-for="a in data.artikel" :key="a.id" :artikel="a" />
          </div>
        </section>

        <CtaCek :ajakan="data.ajakan" />
      </div>
    </DataState>
  </section>
</template>

<style scoped>
.besar { gap: var(--space-7); }
.judul-artikel { margin: var(--space-6) 0 var(--space-4); }
.unggulan { margin-top: 0; }

/* 5 kartu ciri + kartu tips jadi satu grid: 1 kolom di hp, 2 di tablet, 3 di layar lebar
   (jadi kartu tips otomatis nempel di baris kedua kolom ketiga, persis prototipe) */
.grid-ciri { display: grid; gap: var(--space-4); grid-template-columns: 1fr; }
.grid-ciri > * { min-width: 0; }
@media (min-width: 640px) { .grid-ciri { grid-template-columns: repeat(2, 1fr); } }
@media (min-width: 1000px) { .grid-ciri { grid-template-columns: repeat(3, 1fr); } }
</style>
