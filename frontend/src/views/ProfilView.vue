<script setup>
// halaman profil. data diri cuma bisa diubah setelah klik ikon pensil (mode edit), kata sandi nggak pernah
// ditampilkan: ganti sandi lewat pop-up yang wajib isi sandi lama dulu. halaman ini wajib login (meta.auth di router).
import { computed, onMounted, reactive, ref } from 'vue'
import { useRouter } from 'vue-router'
import { useAuth } from '../composables/useAuth'
import { useRiwayatCek } from '../composables/useRiwayatCek'
import { ambilRiwayatCheckout } from '../services/paketService'
import { JENJANG_PENGGUNA } from '../config/label'
import { assetUrl, formatTanggal } from '../utils/format'
import BaseModal from '../components/ui/BaseModal.vue'
import PasswordInput from '../components/ui/PasswordInput.vue'

const router = useRouter()
const { user, foto, simpanFoto, isPremium, simpanProfil, gantiSandi, keluar } = useAuth()
const { riwayat } = useRiwayatCek()

// ---- data diri ----
const mengedit = ref(false)
const form = reactive({ nama: user.value.nama, email: user.value.email, jenjang: user.value.jenjang })
const pesan = ref('')
const error = ref('')

function mulaiEdit() {
  Object.assign(form, { nama: user.value.nama, email: user.value.email, jenjang: user.value.jenjang })
  pesan.value = ''
  error.value = ''
  mengedit.value = true
}
function batal() {
  Object.assign(form, { nama: user.value.nama, email: user.value.email, jenjang: user.value.jenjang })
  mengedit.value = false
  error.value = ''
}
async function simpan() {
  if (!form.nama.trim()) return (error.value = 'Nama lengkap wajib diisi.')
  if (!/^\S+@\S+\.\S+$/.test(form.email.trim())) return (error.value = 'Format email belum benar.')
  error.value = ''
  const hasil = await simpanProfil(form)
  if (!hasil.ok) return (error.value = hasil.pesan)
  mengedit.value = false
  pesan.value = 'Perubahan tersimpan.'
}

// ---- foto profil ----
// pilihan: avatar bawaan (daftar di bawah) atau upload foto sendiri dari perangkat.
const AVATAR_BAWAAN = [
  'avatar-default', 'avatar-user-01', 'avatar-user-03', 'avatar-user-05', 'avatar-user-07', 'avatar-user-09',
  'avatar-user-10', 'avatar-user-11', 'avatar-user-13', 'avatar-user-14', 'avatar-user-16', 'avatar-user-17', 'avatar-user-19',
].map((n) => `assets/img/avatar/${n}.png`)

const modalFoto = ref(false)
const galatFoto = ref('')

// yang ditampilin: foto pilihan user, kalau belum ada pakai avatar default.
// data URL (hasil upload) dipakai apa adanya, path biasa harus lewat assetUrl biar ikut base path GitHub Pages
const srcFoto = computed(() => {
  const f = foto.value || AVATAR_BAWAAN[0]
  return f.startsWith('data:') ? f : assetUrl(f)
})

function pilihAvatar(path) {
  simpanFoto(path)
  modalFoto.value = false
}
function hapusFoto() {
  simpanFoto(null)
  modalFoto.value = false
}

// foto upload dikecilin dulu ke 256x256 (dipotong kotak di tengah) lewat canvas,
// biar muat di localStorage yang batasnya cuma sekitar 5 MB.
function pilihFile(e) {
  const file = e.target.files?.[0]
  e.target.value = '' // reset, biar file yang sama bisa dipilih lagi
  if (!file) return
  if (!file.type.startsWith('image/')) return (galatFoto.value = 'File harus berupa gambar (JPG/PNG).')
  if (file.size > 5 * 1024 * 1024) return (galatFoto.value = 'Ukuran foto maksimal 5 MB.')
  galatFoto.value = ''

  const url = URL.createObjectURL(file)
  const img = new Image()
  img.onload = () => {
    const sisi = Math.min(img.width, img.height) // ambil kotak terbesar dari tengah gambar
    const canvas = document.createElement('canvas')
    canvas.width = canvas.height = 256
    canvas.getContext('2d').drawImage(img, (img.width - sisi) / 2, (img.height - sisi) / 2, sisi, sisi, 0, 0, 256, 256)
    simpanFoto(canvas.toDataURL('image/jpeg', 0.85))
    URL.revokeObjectURL(url)
    modalFoto.value = false
  }
  img.onerror = () => {
    URL.revokeObjectURL(url)
    galatFoto.value = 'Foto nggak bisa dibaca, coba file lain.'
  }
  img.src = url
}

// ---- ganti kata sandi ----
const modalSandi = ref(false)
const sandi = reactive({ lama: '', baru: '', ulang: '' })
const galatSandi = ref('')
const sandiOk = ref('')

function bukaSandi() {
  Object.assign(sandi, { lama: '', baru: '', ulang: '' })
  galatSandi.value = ''
  modalSandi.value = true
}
async function kirimSandi() {
  if (!sandi.lama || !sandi.baru || !sandi.ulang) return (galatSandi.value = 'Semua kolom wajib diisi.')
  if (sandi.baru !== sandi.ulang) return (galatSandi.value = 'Kata sandi baru dan pengulangannya tidak sama.')
  const hasil = await gantiSandi(sandi.lama, sandi.baru)
  if (!hasil.ok) return (galatSandi.value = hasil.pesan)
  modalSandi.value = false
  sandiOk.value = 'Kata sandi berhasil diganti.'
}

// ---- riwayat checkout paket ----
const riwayatCheckout = ref([])
async function muatCheckout() {
  riwayatCheckout.value = await ambilRiwayatCheckout(user.value?.email || '')
}
onMounted(muatCheckout)

function logout() {
  keluar()
  router.push({ name: 'login' })
}
const PILL_LEVEL = { rendah: 'pill-aman', sedang: 'pill-waspada', tinggi: 'pill-bahaya' }
</script>

<template>
  <section v-if="user" class="container page">
    <button type="button" class="link link-back balik" @click="router.back()">← Kembali</button>
    <h1 class="page-title">Profil</h1>
    <p class="page-sub">Kelola data diri</p>

    <div class="two-col">
      <form class="card" novalidate @submit.prevent="simpan">
        <div class="kepala">
          <!-- foto bisa diklik buat ganti (selalu bisa, nggak perlu masuk mode edit data diri dulu) -->
          <button type="button" class="foto" aria-label="Ganti foto profil" title="Ganti foto profil" @click="modalFoto = true">
            <img :src="srcFoto" alt="" />
            <span class="foto__ubah">Ganti</span>
          </button>
          <h2 class="kepala__nama">{{ user.nama }}</h2>
          <button v-if="!mengedit" type="button" class="edit" aria-label="Ubah data diri" title="Ubah data diri" @click="mulaiEdit">
            <svg viewBox="0 0 24 24" width="20" height="20" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
              <path d="M12 20h9" /><path d="M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4z" />
            </svg>
          </button>
        </div>

        <div class="field">
          <label class="label" for="p-nama">Nama Lengkap</label>
          <input id="p-nama" v-model="form.nama" class="input" type="text" autocomplete="name" :disabled="!mengedit" />
        </div>
        <div class="field">
          <label class="label" for="p-email">Email</label>
          <input id="p-email" v-model="form.email" class="input" type="email" autocomplete="email" :disabled="!mengedit" />
        </div>
        <div class="field">
          <label class="label" for="p-jenjang">Jenjang pendidikan</label>
          <select id="p-jenjang" v-model="form.jenjang" class="input" :disabled="!mengedit">
            <option v-for="j in JENJANG_PENGGUNA" :key="j" :value="j">{{ j }}</option>
          </select>
        </div>

        <p v-if="error" class="error-text" role="alert">{{ error }}</p>
        <p v-if="pesan" class="pesan-ok" role="status">{{ pesan }}</p>
        <div v-if="mengedit" class="aksi">
          <button type="submit" class="btn btn-primary">Simpan perubahan</button>
          <button type="button" class="btn btn-outline" @click="batal">Batal</button>
        </div>

        <div class="sandi-baris">
          <div>
            <p class="label sandi-baris__judul">Kata sandi</p>
            <p class="sandi-baris__titik" aria-label="Kata sandi disembunyikan">••••••••</p>
          </div>
          <button type="button" class="btn btn-outline" @click="bukaSandi">Ubah kata sandi</button>
        </div>
        <p v-if="sandiOk" class="pesan-ok" role="status">{{ sandiOk }}</p>
      </form>

      <div class="stack">
        <section class="card">
          <h2 class="card-title">Paket</h2>
          <p class="paket">Saat ini: <strong>{{ isPremium ? 'Premium' : 'Gratis' }}</strong></p>
          <p v-if="isPremium && user.paketBerakhir" class="hint-text">Aktif sampai {{ formatTanggal(user.paketBerakhir) }}</p>
          <RouterLink v-if="!isPremium" to="/paket" class="btn btn-primary">Upgrade ke premium</RouterLink>

          <ul v-if="riwayatCheckout.length" class="riwayat checkout-list">
            <li v-for="(c, idx) in riwayatCheckout" :key="c.id_checkout ?? c.id ?? idx">
              <span class="riwayat__judul">{{ c.nama_paket || `Paket #${c.id_paket}` }}</span>
              <span class="pill pill-aman">{{ c.status_pembayaran || c.status || 'lunas' }}</span>
              <span class="riwayat__tgl">{{ c.metode_pembayaran || '-' }}</span>
            </li>
          </ul>
        </section>

        <section class="card">
          <h2 class="card-title">Riwayat cek AI</h2>
          <p v-if="riwayat.length === 0" class="hint-text">Belum ada riwayat. Coba fitur Cek Keaslian.</p>
          <ul v-else class="riwayat">
            <li v-for="(r, i) in riwayat" :key="i">
              <span class="riwayat__judul">{{ r.judul }}</span>
              <span class="pill" :class="PILL_LEVEL[r.level]" :title="'Skor risiko ' + r.skor + ' dari 100'">{{ r.skor }}%</span>
              <span class="riwayat__tgl">{{ formatTanggal(r.tanggal) }}</span>
            </li>
          </ul>
        </section>
        <button type="button" class="btn btn-outline btn-block" @click="logout">Keluar</button>
      </div>
    </div>

    <BaseModal :open="modalFoto" label="Ganti foto profil" @close="modalFoto = false">
      <h2 class="modal-judul">Ganti foto profil</h2>
      <p class="hint-text">Pilih salah satu avatar, atau upload fotomu sendiri.</p>
      <div class="avatar-grid">
        <button
          v-for="a in AVATAR_BAWAAN"
          :key="a"
          type="button"
          class="avatar-pilih"
          :class="{ 'is-dipilih': foto === a }"
          :aria-label="'Pilih ' + a.split('/').pop()"
          @click="pilihAvatar(a)"
        >
          <img :src="assetUrl(a)" alt="" loading="lazy" />
        </button>
      </div>
      <p v-if="galatFoto" class="error-text" role="alert">{{ galatFoto }}</p>
      <div class="aksi">
        <!-- label dibikin kelihatan kayak tombol; input file aslinya disembunyiin -->
        <label class="btn btn-primary upload">
          Upload foto
          <input type="file" accept="image/*" class="upload__input" @change="pilihFile" />
        </label>
        <button v-if="foto" type="button" class="btn btn-outline" @click="hapusFoto">Pakai foto default</button>
        <button type="button" class="btn btn-outline" @click="modalFoto = false">Tutup</button>
      </div>
    </BaseModal>

    <BaseModal :open="modalSandi" label="Ubah kata sandi" @close="modalSandi = false">
      <h2 class="modal-judul">Ubah kata sandi</h2>
      <form novalidate @submit.prevent="kirimSandi">
        <div class="field">
          <label class="label" for="s-lama">Kata sandi lama</label>
          <PasswordInput id="s-lama" v-model="sandi.lama" autocomplete="current-password" />
        </div>
        <div class="field">
          <label class="label" for="s-baru">Kata sandi baru</label>
          <PasswordInput id="s-baru" v-model="sandi.baru" autocomplete="new-password" />
          <p class="hint-text">Minimal 8 karakter.</p>
        </div>
        <div class="field">
          <label class="label" for="s-ulang">Ulangi kata sandi baru</label>
          <PasswordInput id="s-ulang" v-model="sandi.ulang" autocomplete="new-password" />
        </div>
        <p v-if="galatSandi" class="error-text" role="alert">{{ galatSandi }}</p>
        <div class="aksi">
          <button type="submit" class="btn btn-primary">Simpan kata sandi</button>
          <button type="button" class="btn btn-outline" @click="modalSandi = false">Batal</button>
        </div>
      </form>
    </BaseModal>
  </section>
</template>

<style scoped>
.balik { padding: 0; background: none; border: 0; font: inherit; cursor: pointer; }
.kepala { display: flex; align-items: center; gap: var(--space-3); margin-bottom: var(--space-4); }
.kepala__nama { margin: 0; font-size: 1.5rem; overflow-wrap: anywhere; }
.foto { position: relative; flex: none; width: 64px; height: 64px; padding: 0; overflow: hidden; background: var(--c-soft-blue); border: 2px solid var(--c-border); border-radius: 50%; cursor: pointer; }
.foto img { width: 100%; height: 100%; object-fit: cover; }
/* tulisan "Ganti" muncul di bawah foto pas di-hover / difokus */
.foto__ubah { position: absolute; inset: auto 0 0; padding: 2px 0; font-size: 0.65rem; color: #fff; background: rgba(0, 0, 0, 0.55); opacity: 0; transition: opacity 0.15s; }
.foto:hover .foto__ubah, .foto:focus-visible .foto__ubah { opacity: 1; }
.avatar-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(64px, 1fr)); gap: var(--space-3); margin: var(--space-4) 0; }
.avatar-pilih { padding: 0; overflow: hidden; aspect-ratio: 1; background: var(--c-soft-blue); border: 2px solid transparent; border-radius: 50%; cursor: pointer; }
.avatar-pilih img { width: 100%; height: 100%; object-fit: cover; }
.avatar-pilih:hover { border-color: var(--c-blue); }
.avatar-pilih.is-dipilih { border-color: var(--c-navy); }
.upload { position: relative; cursor: pointer; }
.upload__input { position: absolute; inset: 0; width: 100%; opacity: 0; cursor: pointer; }
.edit { display: grid; place-items: center; flex: none; width: 38px; height: 38px; margin-left: auto; padding: 0; color: var(--c-navy); background: none; border: 1px solid var(--c-border); border-radius: 50%; cursor: pointer; }
.edit:hover { background: var(--c-soft-blue); }
.aksi { display: flex; flex-wrap: wrap; gap: var(--space-3); }
.sandi-baris { display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center; gap: var(--space-3); margin-top: var(--space-5); padding-top: var(--space-4); border-top: 1px solid var(--c-border); }
.sandi-baris__judul { margin: 0; }
.sandi-baris__titik { margin: 0; letter-spacing: 0.2em; color: var(--c-muted); }
.modal-judul { margin: 0 0 var(--space-4); font-size: 1.3rem; }
.pesan-ok { margin: var(--space-3) 0; color: #0d4a14; font-weight: 500; }
.paket { margin: 0 0 var(--space-3); }
.checkout-list { margin-top: var(--space-3); }
.riwayat { margin: 0; padding: 0; list-style: none; }
.riwayat li { display: grid; grid-template-columns: 1fr auto auto; align-items: center; gap: var(--space-3); padding: var(--space-2) 0; border-bottom: 1px solid var(--c-border); }
.riwayat__judul { overflow-wrap: anywhere; }
.riwayat__tgl { color: var(--c-muted); font-size: 0.85rem; }
@media (max-width: 480px) {
  .riwayat li { grid-template-columns: 1fr auto; }
  .riwayat__tgl { grid-column: 1 / -1; }
}
</style>