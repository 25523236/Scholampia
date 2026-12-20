<script setup>
// speedometer skor risiko 0-100 (SVG). tiga busur: hijau (0-34), kuning (35-69), merah (70-100),
// jarumnya muter sesuai skor. batasnya harus sama dengan batas level di riskEngine.js.
import { computed } from 'vue'

const props = defineProps({
  skor: { type: Number, required: true },
  level: { type: String, required: true }, // 'rendah' | 'sedang' | 'tinggi'
  labelLevel: { type: String, required: true },
})

// geometri setengah lingkaran: pusat (100,100), jari-jari 80
const PX = 100
const PY = 100
const R = 80

// sudut 0 = ujung kiri, 90 = atas, 180 = ujung kanan
function titik(sudut) {
  const rad = (sudut * Math.PI) / 180
  return [PX - R * Math.cos(rad), PY - R * Math.sin(rad)]
}
function busur(dariSkor, keSkor) {
  const [x1, y1] = titik(dariSkor * 1.8)
  const [x2, y2] = titik(keSkor * 1.8)
  return `M ${x1.toFixed(2)} ${y1.toFixed(2)} A ${R} ${R} 0 0 1 ${x2.toFixed(2)} ${y2.toFixed(2)}`
}

const segmen = [
  { d: busur(0, 35), warna: 'var(--c-ok)' },
  { d: busur(35, 70), warna: 'var(--c-yellow)' },
  { d: busur(70, 100), warna: 'var(--c-red)' },
]

const sudutJarum = computed(() => Math.min(100, Math.max(0, props.skor)) * 1.8)
const pill = computed(() => ({ rendah: 'pill-aman', sedang: 'pill-waspada', tinggi: 'pill-bahaya' })[props.level])
</script>

<template>
  <div class="gauge">
    <svg viewBox="0 0 200 115" role="img" :aria-label="`Skor risiko ${skor} dari 100, ${labelLevel}`">
      <path v-for="s in segmen" :key="s.warna" :d="s.d" fill="none" :stroke="s.warna" stroke-width="22" />
      <!-- jarum: digambar menghadap kiri lalu diputar sesuai skor -->
      <g class="gauge__jarum" :style="{ transform: `rotate(${sudutJarum}deg)` }">
        <line x1="100" y1="100" x2="38" y2="100" stroke="#111" stroke-width="4" stroke-linecap="round" />
      </g>
      <circle cx="100" cy="100" r="9" fill="#111" />
    </svg>
    <p class="gauge__skor">{{ skor }}%</p>
    <span class="pill gauge__level" :class="pill">{{ labelLevel }}</span>
  </div>
</template>

<style scoped>
.gauge { display: grid; justify-items: center; gap: var(--space-1); }
.gauge svg { width: min(100%, 320px); }
.gauge__jarum { transform-origin: 100px 100px; transition: transform 0.8s ease-out; }
.gauge__skor { margin: 0; font-size: 1.5rem; font-weight: 700; }
.gauge__level { font-size: 1rem; padding: 0.25rem 1.5rem; border-radius: var(--radius-pill); }
</style>
