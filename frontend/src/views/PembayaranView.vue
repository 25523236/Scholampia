<script setup>
import { ref, watch } from 'vue'
import { useRouter } from 'vue-router'
import { useAsync } from '../composables/useAsync'
import { useAuth } from '../composables/useAuth'
import { useCountdown } from '../composables/useCountdown'
import { ambilPaketById, kirimCheckoutPaket } from '../services/paketService'
import DataState from '../components/ui/DataState.vue'
import PaymentSummary from '../components/payment/PaymentSummary.vue'
import PaymentQr from '../components/payment/PaymentQr.vue'
import PaymentSuccess from '../components/payment/PaymentSuccess.vue'

const props = defineProps({
  paketId: { type: String, required: true },
})

const router = useRouter()
const { user, aktifkanPremium } = useAuth()

const { data: paket, loading, error, muat } = useAsync(async () => {
  const p = await ambilPaketById(Number(props.paketId))
  if (!p || Number(p.harga) === 0) router.replace({ name: 'paket' })
  return p
})

const metode = ref('qris')
const status = ref('menunggu') // 'menunggu' | 'berhasil' | 'kedaluwarsa'
const sedangKirim = ref(false)
const catatanCheckout = ref('')
const { tampil, habis, berhenti, ulang } = useCountdown(30 * 60)

watch(habis, (h) => {
  if (h && status.value === 'menunggu') status.value = 'kedaluwarsa'
})

async function tandaiLunas() {
  if (!paket.value || sedangKirim.value) return
  sedangKirim.value = true
  catatanCheckout.value = ''

  try {
    await kirimCheckoutPaket({
      idPaket: paket.value.id ?? paket.value.id_paket ?? Number(props.paketId),
      namaLengkap: user.value?.nama || 'Pengguna Scholampia',
      email: user.value?.email || 'user@scholampia.local',
      metodePembayaran: metode.value,
      statusPembayaran: 'lunas',
      catatan: `Pembayaran ${paket.value.nama || paket.value.nama_paket || 'paket'} via ${metode.value}`,
    })
  } catch (err) {
    catatanCheckout.value = err?.message || 'Tercatat lokal; sinkronisasi backend gagal.'
  } finally {
    sedangKirim.value = false
    berhenti()
    status.value = 'berhasil'
    aktifkanPremium(paket.value)
  }
}

function buatKodeBaru() {
  catatanCheckout.value = ''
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

          <PaymentQr
            v-if="status !== 'berhasil'"
            :metode="metode"
            :waktu="tampil"
            :kedaluwarsa="status === 'kedaluwarsa'"
          >
            <button
              v-if="status === 'menunggu'"
              type="button"
              class="btn btn-outline"
              :disabled="sedangKirim"
              @click="tandaiLunas"
            >
              {{ sedangKirim ? 'Menyimpan...' : 'Simulasi: tandai sudah dibayar' }}
            </button>
            <button v-else type="button" class="btn btn-primary" @click="buatKodeBaru">
              Buat kode baru
            </button>
          </PaymentQr>
        </div>

        <p v-if="catatanCheckout" class="hint-text" role="status">{{ catatanCheckout }}</p>
        <PaymentSuccess v-if="status === 'berhasil'" :paket="paket" />
      </div>
    </DataState>
  </section>
</template>