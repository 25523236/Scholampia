<script setup>
// form kirim pesan di halaman kontak. validasinya manual (nama, email, kategori, pesan wajib).
// belum ada backend, jadi "kirim" cuma simulasi: tampil pesan sukses lalu form dikosongin.
// nanti kalau API PHP udah siap, ganti isi fungsi kirim() dengan fetch POST.
import { reactive, ref } from 'vue'

defineProps({
  kategori: { type: Array, required: true }, // pilihan dropdown
})

const form = reactive({ nama: '', email: '', kategori: '', pesan: '' })
const galat = reactive({})
const sukses = ref(false)

function validasi() {
  // kosongin galat lama dulu
  Object.keys(galat).forEach((k) => delete galat[k])
  if (!form.nama.trim()) galat.nama = 'Nama wajib diisi.'
  if (!/^\S+@\S+\.\S+$/.test(form.email)) galat.email = 'Format email belum benar.'
  if (!form.kategori) galat.kategori = 'Pilih kategori pesan.'
  if (form.pesan.trim().length < 10) galat.pesan = 'Pesan minimal 10 karakter.'
  return Object.keys(galat).length === 0
}

function kirim() {
  sukses.value = false
  if (!validasi()) return
  // simulasi sukses (belum nembak ke server)
  sukses.value = true
  Object.assign(form, { nama: '', email: '', kategori: '', pesan: '' })
}
</script>

<template>
  <form class="card form" novalidate @submit.prevent="kirim">
    <h2 class="card-title">Kirim pesan</h2>

    <p v-if="sukses" class="sukses" role="status">Pesan kamu sudah kami terima. Kami balas secepatnya.</p>

    <label class="field">
      <span>Nama</span>
      <input v-model="form.nama" type="text" autocomplete="name" :aria-invalid="!!galat.nama" />
      <small v-if="galat.nama" class="galat">{{ galat.nama }}</small>
    </label>

    <label class="field">
      <span>Email</span>
      <input v-model="form.email" type="email" autocomplete="email" :aria-invalid="!!galat.email" />
      <small v-if="galat.email" class="galat">{{ galat.email }}</small>
    </label>

    <label class="field">
      <span>Kategori</span>
      <select v-model="form.kategori" :aria-invalid="!!galat.kategori">
        <option value="" disabled>Pilih kategori</option>
        <option v-for="k in kategori" :key="k" :value="k">{{ k }}</option>
      </select>
      <small v-if="galat.kategori" class="galat">{{ galat.kategori }}</small>
    </label>

    <label class="field">
      <span>Pesan</span>
      <textarea v-model="form.pesan" rows="5" :aria-invalid="!!galat.pesan" />
      <small v-if="galat.pesan" class="galat">{{ galat.pesan }}</small>
    </label>

    <button type="submit" class="btn btn-primary">Kirim pesan</button>
  </form>
</template>

<style scoped>
.form { display: grid; gap: var(--space-3); }
.field { display: grid; gap: var(--space-1); font-size: 0.9rem; font-weight: 600; }
.field input, .field select, .field textarea { padding: 0.6rem 0.8rem; font: inherit; font-weight: 400; border: 1px solid #b7c0c8; border-radius: 8px; background: #fff; }
.field [aria-invalid='true'] { border-color: #c62828; }
.galat { font-weight: 400; color: #c62828; }
.sukses { margin: 0; padding: var(--space-3); color: #0d4a14; background: var(--c-green-soft); border-radius: 8px; }
</style>
