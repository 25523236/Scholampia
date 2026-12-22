<script setup>
// halaman cek keaslian (fitur premium). form di kiri, laporan risiko di kanan.
// alurnya: RiskForm ngirim input -> kirim ke backend risk_check.php (multipart jika ada poster, JSON jika tanpa poster) -> gabungkan detail indikator lokal.
import { ref } from 'vue'
import { useAuth } from '../composables/useAuth'
import { useRiwayatCek } from '../composables/useRiwayatCek'
import { ambilPenyelenggaraTerverifikasi } from '../services/programService'
import { analisisRisiko } from '../services/riskEngine'
import { postApi } from '../services/api'
import PremiumGate from '../components/ui/PremiumGate.vue'
import RiskForm from '../components/risk/RiskForm.vue'
import RiskGauge from '../components/risk/RiskGauge.vue'
import RiskIndicatorList from '../components/risk/RiskIndicatorList.vue'

const { isPremium } = useAuth()
const { tambah } = useRiwayatCek()

const hasil = ref(null)
const error = ref('')
const loading = ref(false)

const LABEL_LEVEL = {
  rendah: 'Risiko rendah',
  sedang: 'Risiko sedang',
  tinggi: 'Risiko tinggi',
}

async function kirimRiskCheck({ judul, deskripsi, url, poster }) {
  const payload = {
    judul,
    deskripsi,
    url,
    biaya: 0,
    source: 'web-client',
  }

  const isFile = typeof File !== 'undefined' && poster instanceof File
  const isBlob = typeof Blob !== 'undefined' && poster instanceof Blob

  if (isFile || isBlob) {
    const fd = new FormData()
    fd.append('judul', payload.judul)
    fd.append('deskripsi', payload.deskripsi)
    fd.append('url', payload.url)
    fd.append('biaya', String(payload.biaya))
    fd.append('source', payload.source)
    fd.append('file', poster, isFile ? poster.name : 'poster.png')

    const response = await fetch('/backend/api/risk_check.php', {
      method: 'POST',
      body: fd,
      credentials: 'include',
    })

    const data = await response.json().catch(() => null)
    if (!response.ok || data?.ok === false) {
      throw new Error(data?.message || `HTTP ${response.status}`)
    }
    return data
  }

  return postApi('risk_check.php', payload)
}

async function analisis({ tautan, deskripsi, poster }) {
  error.value = ''
  loading.value = true

  const cleanUrl = (tautan || '').trim()
  const cleanDesc = (deskripsi || '').trim()
  const judul = cleanUrl || cleanDesc.slice(0, 60) || poster?.name || 'Pemeriksaan'
  const deskripsiFinal = cleanDesc || cleanUrl || 'Pemeriksaan poster program'

  const resmi = await ambilPenyelenggaraTerverifikasi().catch(() => [])
  const lokal = analisisRisiko({ tautan: cleanUrl, deskripsi: cleanDesc, adaPoster: !!poster }, resmi)

  try {
    const res = await kirimRiskCheck({
      judul,
      deskripsi: deskripsiFinal,
      url: cleanUrl,
      poster,
    })

    const d = res?.data || {}
    const level = ['rendah', 'sedang', 'tinggi'].includes(d.risk_level) ? d.risk_level : lokal.level
    const rawBackendIndicators = Array.isArray(d.indicators) ? d.indicators : []

    const rekomendasiGabungan = [
      ...(d.recommendation ? [d.recommendation] : []),
      ...(Array.isArray(lokal.rekomendasi) ? lokal.rekomendasi : []),
    ]

    const attachmentName = d.attachment?.original_name || d.file_original_name || null
    const catatanTambahan = attachmentName
      ? [`Tersimpan ke riwayat database risk_checks (lampiran: ${attachmentName}).`]
      : ['Tersimpan ke riwayat database risk_checks.']

    hasil.value = {
      skor: Number(d.risk_score ?? lokal.skor ?? 0),
      level,
      labelLevel: LABEL_LEVEL[level] || lokal.labelLevel || 'Risiko rendah',
      indikator: Array.isArray(lokal.indikator) ? lokal.indikator : [],
      indikatorBackend: rawBackendIndicators.map((item) =>
        typeof item === 'object' && item !== null
          ? (item.label || item.judul || item.nama || JSON.stringify(item))
          : String(item)
      ),
      keyakinan: d.source === 'gemini'
        ? 'Tinggi (Gemini + MySQL)'
        : d.source === 'heuristic'
          ? 'Menengah (Backend MySQL)'
          : (lokal.keyakinan || 'Menengah'),
      rekomendasi: [...new Set(rekomendasiGabungan)],
      catatan: [
        ...catatanTambahan,
        ...(Array.isArray(lokal.catatan) ? lokal.catatan : []),
      ],
    }
    tambah({ judul, skor: hasil.value.skor, level: hasil.value.level })
  } catch (e) {
    hasil.value = {
      ...lokal,
      indikatorBackend: [],
    }
    error.value = `API backend belum terjangkau (${e.message}), menampilkan hasil lokal.`
    tambah({ judul, skor: hasil.value.skor, level: hasil.value.level })
  } finally {
    loading.value = false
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
          <p v-if="loading" class="hint-text">Menganalisis dan menyimpan ke database...</p>
          <p v-if="error" class="error-text" role="alert">{{ error }}</p>
          <p v-if="!hasil && !loading" class="hint-text">Isi formulir lalu tekan "Analisis sekarang". Hasilnya muncul di sini.</p>
          <template v-else-if="hasil">
            <RiskGauge :skor="hasil.skor" :level="hasil.level" :label-level="hasil.labelLevel" />
            <RiskIndicatorList :indikator="hasil.indikator" />

            <div v-if="hasil.indikatorBackend?.length" class="backend-flags">
              <h3 class="sub-title">Temuan aturan server (risk_checks)</h3>
              <ul class="rekom">
                <li v-for="flag in hasil.indikatorBackend" :key="flag">{{ flag }}</li>
              </ul>
            </div>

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
.sub-title { margin: 0 0 var(--space-2); font-size: 0.95rem; }
.rekom { margin: 0; padding-left: 1.2rem; display: grid; gap: var(--space-2); font-size: 0.9rem; }
</style>