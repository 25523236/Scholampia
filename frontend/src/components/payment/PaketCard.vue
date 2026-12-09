<script setup>
// kartu satu paket langganan. tombol bawahnya berubah sesuai kondisi:
//  - paket yang lagi dipakai user -> "Paket saat ini" (nonaktif)
//  - paket gratis (tapi user lagi premium) -> "Paket gratis" (nonaktif, nggak ada yang perlu dibayar)
//  - paket berbayar lainnya -> "Pilih paket" menuju halaman pembayaran
import { computed } from 'vue'
import { formatRupiah } from '../../utils/format'

const props = defineProps({
  paket: { type: Object, required: true },
  aktif: Boolean, // true kalau ini paket yang sedang dipakai
})

const gratis = computed(() => props.paket.harga === 0)
</script>

<template>
  <article class="paket card" :class="{ 'is-aktif': aktif }">
    <h3 class="paket__nama">{{ paket.label }}</h3>
    <p class="paket__harga">{{ gratis ? 'Rp.0' : formatRupiah(paket.harga) }}</p>
    <ul class="paket__fitur">
      <li v-for="f in paket.fitur" :key="f">{{ f }}</li>
    </ul>

    <button v-if="aktif" type="button" class="btn btn-outline paket__tombol" disabled>Paket saat ini</button>
    <button v-else-if="gratis" type="button" class="btn btn-outline paket__tombol" disabled>Paket gratis</button>
    <RouterLink v-else :to="{ name: 'pembayaran', params: { paketId: paket.id } }" class="btn btn-primary paket__tombol">Pilih paket</RouterLink>
  </article>
</template>

<style scoped>
.paket { display: flex; flex-direction: column; gap: var(--space-3); }
.paket.is-aktif { outline: 3px solid var(--c-navy); }
.paket__nama { margin: 0; font-size: 1.25rem; }
.paket__harga { margin: 0; font-size: 2rem; font-weight: 800; }
.paket__fitur { flex: 1; display: grid; gap: var(--space-2); margin: 0 0 var(--space-3); padding-left: 1.2rem; }
</style>
