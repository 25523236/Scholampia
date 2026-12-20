<script setup>
// kartu "Ringkasan" di halaman detail. barisnya beda antara beasiswa dan lomba (sesuai prototipe),
// makanya baris dibuat dari data: [label, nilai, panjang?]. `panjang` = nilainya teks panjang,
// jadi ditaruh di bawah labelnya, bukan di kanan.
import { computed } from 'vue'
import { formatTanggal } from '../../utils/format'
import { labelBiaya, statusProgram } from '../../utils/program'
import { LABEL_BANTUAN, LABEL_BIDANG, FORMAT_PROGRAM, LABEL_STATUS_PROGRAM, WARNA_STATUS_PROGRAM } from '../../config/label'

const props = defineProps({
  program: { type: Object, required: true },
})

const status = computed(() => statusProgram(props.program))
const ditutup = computed(() => status.value === 'selesai')

const baris = computed(() => {
  const p = props.program
  const buka = p.tanggalMulai ? formatTanggal(p.tanggalMulai) : 'Belum diumumkan'
  const tutup = p.tanggalTutup ? formatTanggal(p.tanggalTutup) : 'Belum diumumkan'
  const umum = [
    ['Edisi', p.edisi],
    ['Format', FORMAT_PROGRAM[p.format] ?? '-'],
    ['Jenjang', p.jenjang.join(', ') || 'Tidak dibatasi'],
    ['Biaya pendaftaran', labelBiaya(p)],
    ['Pendaftaran dibuka', buka],
    ['Batas daftar', tutup],
  ]
  if (p.kategori === 'beasiswa') return [['Jenis bantuan', LABEL_BANTUAN[p.jenisBantuan] ?? '-'], ...umum]
  return [['Kategori', LABEL_BIDANG[p.bidang] ?? '-'], ...umum]
})

// link daftar resmi dari data; kalau nggak ada pakai website penyelenggara
const linkDaftar = computed(() => props.program.linkDaftar || props.program.penyelenggara?.website || null)
</script>

<template>
  <section class="card">
    <h2 class="card-title">Ringkasan</h2>
    <p class="status"><span class="badge" :class="WARNA_STATUS_PROGRAM[status]">{{ LABEL_STATUS_PROGRAM[status] }}</span></p>
    <ul class="ringkasan">
      <li v-for="[label, nilai, panjang] in baris" :key="label" class="ringkasan__baris" :class="{ 'is-panjang': panjang }">
        <span>{{ label }}</span>
        <span class="ringkasan__nilai">{{ nilai }}</span>
      </li>
    </ul>
    <a
      v-if="linkDaftar && !ditutup"
      class="btn btn-primary btn-block daftar"
      :href="linkDaftar"
      target="_blank"
      rel="noopener noreferrer"
    >Daftar di situs resmi</a>
    <button v-else type="button" class="btn btn-outline btn-block daftar" disabled>
      {{ ditutup ? 'Pendaftaran sudah ditutup' : 'Link pendaftaran belum tersedia' }}
    </button>
    <p class="hint-text">Pendaftaran selalu dilakukan di situs resmi penyelenggara, bukan lewat Scholampia.</p>
  </section>
</template>

<style scoped>
.status { margin: 0 0 var(--space-3); }
.daftar { margin: var(--space-5) 0 var(--space-2); }
</style>
