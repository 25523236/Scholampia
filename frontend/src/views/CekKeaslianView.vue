<script setup>
// halaman cek keaslian (fitur premium). form di kiri, laporan risiko di kanan.
// alurnya: RiskForm ngirim input -> riskEngine ngitung skor -> hasil ditampilin + disimpan ke riwayat.
import { ref } from 'vue'
import { useAuth } from '../composables/useAuth'
import { useRiwayatCek } from '../composables/useRiwayatCek'
import { ambilPenyelenggaraTerverifikasi } from '../services/programService'
import { analisisRisiko } from '../services/riskEngine'
import PremiumGate from '../components/ui/PremiumGate.vue'
import RiskForm from '../components/risk/RiskForm.vue'
import RiskGauge from '../components/risk/RiskGauge.vue'
import RiskIndicatorList from '../components/risk/RiskIndicatorList.vue'

const { isPremium } = useAuth()
const { tambah } = useRiwayatCek()

const hasil = ref(null)
const error = ref('')

async function analisis({ tautan, deskripsi, poster }) {
  error.value = ''
  try {
    const resmi = await ambilPenyelenggaraTerverifikasi()
    hasil.value = analisisRisiko({ tautan, deskripsi, adaPoster: !!poster }, resmi)
    // judul riwayat: tautan kalau ada, kalau nggak ya potongan awal deskripsi
    const judul = tautan.trim() || deskripsi.trim().slice(0, 40) || poster?.name || 'Pemeriksaan'
    tambah({ judul, skor: hasil.value.skor, level: hasil.value.level })
  } catch (e) {
    error.value = 'Gagal menganalisis: ' + e.message
  }
}
</script>

<template>
  <section class="container page">
    <h1 class="page-title">Cek keaslian lomba atau beasiswa</h1>
    <p class="page-sub">Tempel tautan atau deskripsi, AI akan menandai indikator penipuan.</p>

    <PremiumGate
      :aktif="isPremium"
      judul="Cek Risiko AI khusus Premium"
      deskripsi="Berlangganan untuk menganalisis poster, tautan, dan deskripsi program."
    >
      <div class="two-col">
        <RiskForm @analisis="analisis" />

        <section class="card laporan" aria-live="polite">
          <h2 class="card-title">Laporan risiko</h2>
          <p v-if="error" class="error-text" role="alert">{{ error }}</p>
          <p v-if="!hasil" class="hint-text">Isi formulir lalu tekan "Analisis sekarang". Hasilnya muncul di sini.</p>
          <template v-else>
            <RiskGauge :skor="hasil.skor" :level="hasil.level" :label-level="hasil.labelLevel" />
            <RiskIndicatorList :indikator="hasil.indikator" />
            <p class="hint-text">Keyakinan analisis: {{ hasil.keyakinan }} (tergantung kelengkapan informasi).</p>
            <ul class="rekom">
              <li v-for="r in hasil.rekomendasi" :key="r">{{ r }}</li>
              <li v-for="c in hasil.catatan" :key="c">{{ c }}</li>
            </ul>
            <p class="hint-text">Skor 0 sampai 100. Rendah, sedang, atau tinggi. Hasil AI adalah rekomendasi, bukan keputusan hukum.</p>
          </template>
        </section>
      </div>
    </PremiumGate>
  </section>
</template>

<style scoped>
.laporan { display: grid; gap: var(--space-4); align-content: start; }
.laporan .card-title { margin: 0; }
.rekom { margin: 0; padding-left: 1.2rem; display: grid; gap: var(--space-2); font-size: 0.9rem; }
</style>
