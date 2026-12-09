<script setup>
// kartu "Ringkasan" di halaman detail. barisnya beda antara beasiswa dan lomba (sesuai prototipe),
// makanya baris dibuat dari data: [label, nilai, panjang?]. `panjang` = nilainya teks panjang,
// jadi ditaruh di bawah labelnya, bukan di kanan.
import { computed } from 'vue'
import { formatTanggal } from '../../utils/format'
import { labelBiaya } from '../../utils/program'
import { LABEL_BANTUAN, LABEL_BIDANG } from '../../config/label'

const props = defineProps({
  program: { type: Object, required: true },
})

const baris = computed(() => {
  const p = props.program
  const jenjang = p.jenjang.join(', ')
  const batas = formatTanggal(p.tanggalTutup)
  const umum = p.tanggalPengumuman ? formatTanggal(p.tanggalPengumuman) : 'Lihat situs resmi'

  if (p.kategori === 'beasiswa') {
    return [
      ['Jenis bantuan', LABEL_BANTUAN[p.jenisBantuan] ?? '-'],
      ['Jenjang', jenjang],
      ['Persyaratan utama', p.syarat, true],
      ['Batas daftar', batas],
      ['Pengumuman', umum],
    ]
  }
  return [
    ['Kategori', LABEL_BIDANG[p.bidang] ?? '-'],
    ['Jenjang', jenjang],
    ['Biaya pendaftaran', labelBiaya(p)],
    ['Batas daftar', batas],
    ['Pengumuman', umum],
  ]
})
</script>

<template>
  <section class="card">
    <h2 class="card-title">Ringkasan</h2>
    <ul class="ringkasan">
      <li v-for="[label, nilai, panjang] in baris" :key="label" class="ringkasan__baris" :class="{ 'is-panjang': panjang }">
        <span>{{ label }}</span>
        <span class="ringkasan__nilai">{{ nilai }}</span>
      </li>
    </ul>
    <a
      class="btn btn-primary btn-block daftar"
      :href="program.penyelenggara?.website"
      target="_blank"
      rel="noopener noreferrer"
    >Daftar</a>
    <p class="hint-text">Pendaftaran dilakukan di situs resmi penyelenggara.</p>
  </section>
</template>

<style scoped>
.daftar { margin: var(--space-5) 0 var(--space-2); }
</style>
