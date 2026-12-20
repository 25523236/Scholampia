<script setup>
// kartu "Program yang dibimbing" di profil mentor. dikelompokkan beasiswa dan lomba.
// baris yang lagi dilihat ditandai "Sedang dilihat", baris lain punya tombol "Lihat kelas"
// yang ngirim event `pilih` ke induk (induk yang nentuin kelas mana yang tampil).
import { computed } from 'vue'
import { PERAN } from '../../config/label'

const props = defineProps({
  bimbingan: { type: Array, required: true }, // [{ programId, peran, program }]
  aktifId: { type: Number, default: null },
})
defineEmits(['pilih'])

// grup yang kosong nggak ditampilin
const grup = computed(() =>
  [
    { kunci: 'beasiswa', judul: 'Beasiswa' },
    { kunci: 'lomba', judul: 'Lomba' },
  ]
    .map((g) => ({ ...g, item: props.bimbingan.filter((b) => b.program.kategori === g.kunci) }))
    .filter((g) => g.item.length > 0),
)
</script>

<template>
  <section class="card">
    <h2 class="card-title">Program yang dibimbing</h2>
    <div v-for="g in grup" :key="g.kunci" class="grup">
      <h3 class="grup__judul">{{ g.judul }}</h3>
      <ul class="daftar">
        <li v-for="b in g.item" :key="b.programId" class="baris" :class="{ 'is-aktif': b.programId === aktifId }">
          <span class="baris__judul">{{ b.program.judul }}</span>
          <span class="baris__peran">{{ PERAN[b.peran].baris }}</span>
          <span v-if="b.programId === aktifId" class="baris__aktif">Sedang dilihat</span>
          <button v-else type="button" class="btn btn-outline baris__tombol" @click="$emit('pilih', b.programId)">Lihat kelas</button>
        </li>
      </ul>
    </div>
  </section>
</template>

<style scoped>
.grup__judul { margin: var(--space-3) 0 var(--space-2); color: var(--c-muted); font-size: 0.7rem; letter-spacing: 0.1em; text-transform: uppercase; }
.daftar { display: grid; gap: var(--space-2); margin: 0; padding: 0; list-style: none; }
.baris { display: flex; flex-wrap: wrap; align-items: center; gap: var(--space-2) var(--space-3); padding: 0.6rem 0.9rem; border: 1px solid var(--c-border); border-radius: 12px; }
.baris.is-aktif { background: var(--c-select); border-color: var(--c-select); }
.baris__judul { font-weight: 600; }
.baris__peran { font-size: 0.75rem; font-weight: 700; }
.baris__tombol, .baris__aktif { margin-left: auto; padding: 0.25rem 1rem; font-size: 0.8rem; font-weight: 600; border-radius: var(--radius-pill); }
.baris__aktif { border: 1px solid var(--c-navy); }
</style>
