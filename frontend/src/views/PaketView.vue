<script setup>
// halaman pilih paket. empat kartu dari paket.json; kartu yang sedang dipakai user ditandai.
import { useAsync } from '../composables/useAsync'
import { useAuth } from '../composables/useAuth'
import { ambilPaket } from '../services/paketService'
import DataState from '../components/ui/DataState.vue'
import PaketCard from '../components/payment/PaketCard.vue'

const { paketAktifId } = useAuth()
const { data, loading, error, muat } = useAsync(ambilPaket)
</script>

<template>
  <section class="container page">
    <h1 class="page-title">Pilih paket</h1>
    <p class="page-sub">Buka analisis AI dan mentorship untuk lebih aman dan siap mendaftar.</p>

    <DataState :loading="loading" :error="error" @ulang="muat">
      <div class="grid-paket">
        <PaketCard v-for="p in data" :key="p.id" :paket="p" :aktif="p.id === paketAktifId" />
      </div>
    </DataState>
  </section>
</template>

<style scoped>
/* 1 kolom di hp, 2 di tablet, 4 di desktop */
.grid-paket { display: grid; gap: var(--space-5); grid-template-columns: 1fr; }
@media (min-width: 600px) { .grid-paket { grid-template-columns: repeat(2, 1fr); } }
@media (min-width: 1000px) { .grid-paket { grid-template-columns: repeat(4, 1fr); } }
</style>
