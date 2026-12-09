<script setup>
// halaman pembayaran: rincian + metode di kiri, kode bayar + hitung mundur di kanan.
// statusnya: 'menunggu' -> 'berhasil' (atau 'kedaluwarsa' kalau 30 menit habis).
// pembayaran masih SIMULASI: tombol "tandai sudah dibayar" menggantikan konfirmasi dari payment gateway.
import { ref, watch } from 'vue'
import { useRouter } from 'vue-router'
import { useAsync } from '../composables/useAsync'
import { useAuth } from '../composables/useAuth'
import { useCountdown } from '../composables/useCountdown'
import { ambilPaketById } from '../services/paketService'
import DataState from '../components/ui/DataState.vue'
import PaymentSummary from '../components/payment/PaymentSummary.vue'
import PaymentQr from '../components/payment/PaymentQr.vue'
import PaymentSuccess from '../components/payment/PaymentSuccess.vue'

const props = defineProps({
  paketId: { type: String, required: true }, // dari URL, selalu string
})

const router = useRouter()
const { aktifkanPremium } = useAuth()

const { data: paket, loading, error, muat } = useAsync(async () => {
  const p = await ambilPaketById(Number(props.paketId))
  // paket nggak ada atau gratis = nggak ada yang perlu dibayar, balikin ke halaman paket
  if (!p || p.harga === 0) router.replace({ name: 'paket' })
  return p
})

const metode = ref('qris')
const status = ref('menunggu') // 'menunggu' | 'berhasil' | 'kedaluwarsa'
const { tampil, habis, berhenti, ulang } = useCountdown(30 * 60)

// waktu habis sebelum dibayar -> kedaluwarsa
watch(habis, (h) => {
  if (h && status.value === 'menunggu') status.value = 'kedaluwarsa'
})

function tandaiLunas() {
  berhenti()
  status.value = 'berhasil'
  aktifkanPremium(paket.value)
}

function buatKodeBaru() {
  status.value = 'menunggu'
  ulang()
}
</script>

<template>
  <section class="container page">
    <h1 class="page-title">Selesaikan pembayaran</h1>

    <DataState :loading="loading" :error="error" :kosong="!paket" @ulang="muat">
      <div v-if="paket" class="stack">
        <div class="two-col">
          <PaymentSummary v-model="metode" :paket="paket" :terkunci="status === 'berhasil'" />

          <PaymentQr v-if="status !== 'berhasil'" :metode="metode" :waktu="tampil" :kedaluwarsa="status === 'kedaluwarsa'">
            <button v-if="status === 'menunggu'" type="button" class="btn btn-outline" @click="tandaiLunas">Simulasi: tandai sudah dibayar</button>
            <button v-else type="button" class="btn btn-primary" @click="buatKodeBaru">Buat kode baru</button>
          </PaymentQr>
        </div>

        <PaymentSuccess v-if="status === 'berhasil'" :paket="paket" />
      </div>
    </DataState>
  </section>
</template>
