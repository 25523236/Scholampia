<script setup>
// formulir "Cek Keaslian": upload poster (klik atau seret), tautan, dan deskripsi.
// komponen ini cuma ngumpulin input dan ngirim lewat event `analisis`; hitungan skornya
// dikerjain di view lewat services/riskEngine.js.
import { onUnmounted, ref } from 'vue'

const emit = defineEmits(['analisis'])

const tautan = ref('')
const deskripsi = ref('')
const poster = ref(null) // objek File
const preview = ref(null) // alamat sementara buat nampilin gambar yang diupload
const seret = ref(false) // true pas file lagi diseret di atas kotak upload
const error = ref('')

const BATAS_UKURAN = 5 * 1024 * 1024 // 5 MB

function hapusPreview() {
  if (preview.value) URL.revokeObjectURL(preview.value) // lepas memori yang dipakai preview
  preview.value = null
}

function pilihFile(file) {
  if (!file) return
  if (!file.type.startsWith('image/')) return (error.value = 'File harus berupa gambar (JPG atau PNG).')
  if (file.size > BATAS_UKURAN) return (error.value = 'Ukuran gambar maksimal 5 MB.')
  error.value = ''
  hapusPreview()
  poster.value = file
  preview.value = URL.createObjectURL(file)
}

function hapusPoster() {
  hapusPreview()
  poster.value = null
}

function lepas(e) {
  seret.value = false
  pilihFile(e.dataTransfer.files[0])
}

function kirim() {
  if (!tautan.value.trim() && !deskripsi.value.trim() && !poster.value) {
    error.value = 'Isi minimal satu: poster, tautan, atau deskripsi.'
    return
  }
  error.value = ''
  emit('analisis', { tautan: tautan.value, deskripsi: deskripsi.value, poster: poster.value })
}

onUnmounted(hapusPreview)
</script>

<template>
  <form class="card" novalidate @submit.prevent="kirim">
    <p class="label">Unggah poster</p>
    <label class="drop" :class="{ 'is-seret': seret }" @dragover.prevent="seret = true" @dragleave="seret = false" @drop.prevent="lepas">
      <input class="sr-only" type="file" accept="image/*" @change="pilihFile($event.target.files[0])" />
      <img v-if="preview" :src="preview" alt="Poster yang diunggah" class="drop__preview" />
      <span v-else>Tarik gambar ke sini atau pilih berkas</span>
    </label>
    <button v-if="poster" type="button" class="link drop__hapus" @click="hapusPoster">Hapus poster ({{ poster.name }})</button>

    <div class="field">
      <label class="label" for="cek-tautan">Tautan atau akun media sosial</label>
      <input id="cek-tautan" v-model="tautan" class="input" type="text" inputmode="url" autocomplete="off" />
    </div>

    <div class="field">
      <label class="label" for="cek-deskripsi">Deskripsi atau syarat pendaftaran</label>
      <textarea id="cek-deskripsi" v-model="deskripsi" class="input" rows="7"></textarea>
      <p class="hint-text">Makin lengkap teksnya, makin akurat hasilnya.</p>
    </div>

    <p v-if="error" class="error-text" role="alert">{{ error }}</p>
    <button type="submit" class="btn btn-primary btn-block">Analisis sekarang</button>
  </form>
</template>

<style scoped>
.drop { display: grid; place-items: center; min-height: 180px; margin-bottom: var(--space-2); padding: var(--space-3); text-align: center; background: var(--c-chip); border-radius: var(--radius-input); cursor: pointer; }
.drop.is-seret { outline: 3px dashed var(--c-blue); }
.drop:focus-within { outline: 3px solid var(--c-blue); }
.drop__preview { max-height: 240px; width: auto; border-radius: 8px; }
.drop__hapus { display: block; margin-bottom: var(--space-4); padding: 0; background: none; border: 0; font: inherit; cursor: pointer; }
.field { margin-top: var(--space-4); }
</style>
