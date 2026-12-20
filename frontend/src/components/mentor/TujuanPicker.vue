<script setup>
// kartu "Apa tujuanmu?": 1) pilih jenis (beasiswa/lomba), 2) cari dan pilih programnya,
// lalu tombol "Lihat mentor untuk program ini". komponen ini cuma ngurus pilihan;
// pindah halamannya dikerjain induk lewat event `lihat`.
import { computed, ref, watch } from 'vue'

const props = defineProps({
  program: { type: Array, required: true }, // program yang punya mentor (tiap program bawa array `mentor`)
})
const emit = defineEmits(['lihat'])

const jenis = ref('beasiswa')
const kata = ref('')
const dipilihId = ref(null)

const JENIS = [
  ['beasiswa', 'Beasiswa'],
  ['lomba', 'Lomba'],
]

const daftar = computed(() => {
  const cari = kata.value.trim().toLowerCase()
  return props.program.filter((p) => p.kategori === jenis.value && p.judul.toLowerCase().includes(cari))
})

// ganti jenis atau ngetik pencarian = pilihan lama dibuang, biar tombol nggak nyangkut ke program yang udah nggak kelihatan
watch([jenis, kata], () => (dipilihId.value = null))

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

    <p class="tujuan__langkah"><strong>2.</strong> Pilih beasiswa atau lomba yang dituju</p>
    <label class="sr-only" for="cari-tujuan">Cari nama beasiswa atau lomba</label>
    <input id="cari-tujuan" v-model="kata" class="input" type="search" placeholder="Cari nama beasiswa atau lomba" />

    <ul class="daftar">
      <li v-for="p in daftar" :key="p.id">
        <button type="button" class="daftar__baris" :class="{ 'is-pilih': dipilihId === p.id }" :aria-pressed="dipilihId === p.id" @click="dipilihId = p.id">
          <span>{{ p.judul }}</span>
          <span class="daftar__jumlah">{{ p.mentor.length }} mentor</span>
        </button>
      </li>
      <li v-if="daftar.length === 0" class="daftar__kosong">Belum ada program yang cocok.</li>
    </ul>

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

.daftar { margin: var(--space-3) 0; padding: var(--space-2); list-style: none; border: 1px solid var(--c-border); border-radius: var(--radius-input); max-height: 260px; overflow-y: auto; }
.daftar__baris { display: flex; justify-content: space-between; align-items: center; gap: var(--space-3); width: 100%; padding: 0.6rem 0.8rem; font: inherit; text-align: left; background: none; border: 0; border-radius: 8px; cursor: pointer; }
.daftar__baris:hover { background: var(--c-soft-blue); }
.daftar__baris.is-pilih { background: var(--c-select); }
.daftar__jumlah { flex: none; padding: 0.1rem 0.7rem; font-size: 0.75rem; font-weight: 600; background: var(--c-soft-blue); border-radius: var(--radius-pill); }
.daftar__kosong { padding: var(--space-3); color: var(--c-muted); font-size: 0.9rem; }
.lanjut { margin-top: var(--space-2); }
</style>
