<script setup>
// banner biru di atas halaman mentorship: ngasih tau mentoring itu khusus Premium.
// harga "mulai dari" diambil dari paket.json (paket 30 hari), jadi ikut berubah kalau harga diganti.
import { computed } from 'vue'
import { useAsync } from '../../composables/useAsync'
import { ambilPaket } from '../../services/paketService'
import { formatRupiah } from '../../utils/format'

const { data } = useAsync(ambilPaket)
const sebulan = computed(() => (data.value ?? []).find((p) => p.durasiHari === 30))
</script>

<template>
  <section class="banner" aria-label="Info paket Premium">
    <div>
      <span class="banner__label">Premium</span>
      <h2 class="banner__judul">Mentoring khusus pelanggan Premium</h2>
      <p class="banner__isi">
        <template v-if="sebulan">Paket mulai dari {{ formatRupiah(sebulan.harga) }} per bulan.</template>
        <template v-else>Lihat pilihan paket langganan.</template>
      </p>
    </div>
    <RouterLink to="/paket" class="btn btn-gold">Berlangganan Premium</RouterLink>
  </section>
</template>

<style scoped>
.banner { display: grid; gap: var(--space-4); align-items: center; padding: var(--space-5); margin-bottom: var(--space-5); color: #fff; background: var(--c-navy); border-radius: var(--radius-card); }
.banner__label { display: inline-block; padding: 0.1rem 0.7rem; margin-bottom: var(--space-2); font-size: 0.75rem; font-weight: 600; background: var(--c-navy-dark); border-radius: var(--radius-pill); }
.banner__judul { margin: 0 0 var(--space-1); font-size: 1.25rem; }
.banner__isi { margin: 0; font-size: 0.9rem; }
@media (min-width: 700px) { .banner { grid-template-columns: 1fr auto; } }
</style>
