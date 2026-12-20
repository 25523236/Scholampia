<script setup>
// kartu "Apa tujuanmu?": 1) pilih jenis (beasiswa/lomba), 2) buka kotak pilihan lalu pilih programnya,
// 3) tombol "Lihat mentor untuk program ini". daftar program cuma muncul setelah kotak pilihan diklik
// (kayak dropdown biasa), bukan langsung dibentangin semua. pindah halamannya dikerjain induk lewat event `lihat`.
import { computed, onBeforeUnmount, onMounted, ref, watch } from 'vue'

const props = defineProps({
  program: { type: Array, required: true }, // program yang punya mentor (tiap program bawa array `mentor`)
})
const emit = defineEmits(['lihat'])

const jenis = ref('beasiswa')
const kata = ref('')
const dipilihId = ref(null)
const terbuka = ref(false)
const kotak = ref(null) // pembungkus dropdown, dipakai buat deteksi klik di luar

const JENIS = [
  ['beasiswa', 'Beasiswa'],
  ['lomba', 'Lomba'],
]

const daftar = computed(() => {
  const cari = kata.value.trim().toLowerCase()
  return props.program.filter((p) => p.kategori === jenis.value && p.judul.toLowerCase().includes(cari))
})
const dipilih = computed(() => props.program.find((p) => p.id === dipilihId.value) ?? null)

// ganti jenis = pilihan lama dibuang, biar tombol nggak nyangkut ke program yang udah nggak relevan
watch(jenis, () => {
  dipilihId.value = null
  kata.value = ''
})

function pilih(p) {
  dipilihId.value = p.id
  terbuka.value = false
  kata.value = ''
}

function tutupKalauDiLuar(e) {
  if (kotak.value && !kotak.value.contains(e.target)) terbuka.value = false
}
onMounted(() => document.addEventListener('click', tutupKalauDiLuar))
onBeforeUnmount(() => document.removeEventListener('click', tutupKalauDiLuar))

function lanjut() {
  if (dipilihId.value !== null) emit('lihat', dipilihId.value)
}
</script>

<template>
  <section class="card tujuan">
    <h2 class="tujuan__judul">Apa tujuanmu?</h2>

    <p class="tujuan__langkah"><strong>1.</strong> Pilih jenis tujuan</p>
    <div class="tujuan__jenis" role="group" aria-label="Jenis tujuan">
      <button
        v-for="[nilai, teks] in JENIS"
        :key="nilai"
        type="button"
        class="jenis"
        :class="{ 'is-aktif': jenis === nilai }"
        :aria-pressed="jenis === nilai"
        @click="jenis = nilai"
      >{{ teks }}</button>
    </div>

    <p class="tujuan__langkah"><strong>2.</strong> Pilih {{ jenis === 'beasiswa' ? 'beasiswa' : 'lomba' }} yang dituju</p>
    <div ref="kotak" class="pilih" @keydown.esc="terbuka = false">
      <button type="button" class="input pilih__tombol" :aria-expanded="terbuka" aria-haspopup="listbox" @click="terbuka = !terbuka">
        <span :class="{ 'pilih__kosong': !dipilih }">{{ dipilih ? dipilih.judul : 'Klik untuk memilih ' + (jenis === 'beasiswa' ? 'beasiswa' : 'lomba') }}</span>
        <span class="pilih__panah" aria-hidden="true">{{ terbuka ? '▴' : '▾' }}</span>
      </button>

      <div v-if="terbuka" class="pilih__panel">
        <label class="sr-only" for="cari-tujuan">Cari nama program</label>
        <input id="cari-tujuan" v-model="kata" class="input" type="search" placeholder="Ketik untuk mencari" autocomplete="off" />
        <ul class="daftar" role="listbox">
          <li v-for="p in daftar" :key="p.id" role="option" :aria-selected="dipilihId === p.id">
            <button type="button" class="daftar__baris" :class="{ 'is-pilih': dipilihId === p.id }" @click="pilih(p)">
              <span>{{ p.judul }}</span>
              <span class="daftar__jumlah">{{ p.mentor.length }} mentor</span>
            </button>
          </li>
          <li v-if="daftar.length === 0" class="daftar__kosong">Belum ada program yang cocok.</li>
        </ul>
      </div>
    </div>

    <button type="button" class="btn btn-gold lanjut" :disabled="dipilihId === null" @click="lanjut">Lihat mentor untuk program ini</button>
  </section>
</template>

<style scoped>
.tujuan { margin-bottom: var(--space-6); }
.tujuan__judul { margin: 0 0 var(--space-3); font-size: 1.4rem; }
.tujuan__langkah { margin: var(--space-3) 0 var(--space-2); font-size: 0.9rem; }
.tujuan__jenis { display: flex; gap: var(--space-2); }
.jenis { padding: 0.3rem 1.1rem; font: inherit; font-size: 0.9rem; font-weight: 600; background: #fff; border: 1px solid var(--c-navy); border-radius: var(--radius-pill); cursor: pointer; }
.jenis.is-aktif { color: #fff; background: var(--c-navy); }

.pilih { position: relative; }
.pilih__tombol { display: flex; justify-content: space-between; align-items: center; gap: var(--space-3); text-align: left; cursor: pointer; }
.pilih__tombol span:first-child { overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.pilih__kosong { color: var(--c-muted); }
.pilih__panel { position: absolute; z-index: 5; left: 0; right: 0; top: calc(100% + 4px); display: grid; gap: var(--space-2); padding: var(--space-2); background: #fff; border: 1px solid var(--c-border); border-radius: var(--radius-input); box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15); }
.daftar { margin: 0; padding: 0; list-style: none; max-height: 240px; overflow-y: auto; }
.daftar__baris { display: flex; justify-content: space-between; align-items: center; gap: var(--space-3); width: 100%; padding: 0.6rem 0.8rem; font: inherit; text-align: left; background: none; border: 0; border-radius: 8px; cursor: pointer; }
.daftar__baris:hover { background: var(--c-soft-blue); }
.daftar__baris.is-pilih { background: var(--c-select); }
.daftar__jumlah { flex: none; padding: 0.1rem 0.7rem; font-size: 0.75rem; font-weight: 600; background: var(--c-soft-blue); border-radius: var(--radius-pill); }
.daftar__kosong { padding: var(--space-3); color: var(--c-muted); font-size: 0.9rem; }
.lanjut { margin-top: var(--space-4); }
</style>
