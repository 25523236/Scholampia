<script setup>
// halaman profil: form data diri, status paket, riwayat cek AI, dan tombol keluar.
// halaman ini wajib login (dijaga di router lewat meta.auth).
import { reactive, ref } from 'vue'
import { useRouter } from 'vue-router'
import { useAuth } from '../composables/useAuth'
import { useRiwayatCek } from '../composables/useRiwayatCek'
import { JENJANG_PENGGUNA } from '../config/label'
import { formatTanggal } from '../utils/format'
import { assetUrl } from '../utils/format'

const router = useRouter()
const { user, isPremium, simpanProfil, keluar } = useAuth()
const { riwayat } = useRiwayatCek()

// salinan data user buat form, supaya perubahan baru kesimpen pas tombol Simpan ditekan
const form = reactive({ nama: user.value.nama, email: user.value.email, jenjang: user.value.jenjang })
const pesan = ref('')
const error = ref('')

function simpan() {
  pesan.value = ''
  if (!form.nama.trim()) return (error.value = 'Nama lengkap wajib diisi.')
  if (!/^\S+@\S+\.\S+$/.test(form.email.trim())) return (error.value = 'Format email belum benar.')
  error.value = ''
  simpanProfil(form)
  pesan.value = 'Perubahan tersimpan.'
}

function logout() {
  keluar()
  router.push({ name: 'login' })
}

const PILL_LEVEL = { rendah: 'pill-aman', sedang: 'pill-waspada', tinggi: 'pill-bahaya' }
</script>

<template>
  <section class="container page">
    <button type="button" class="link link-back balik" @click="router.back()">← Kembali</button>
    <h1 class="page-title">Profil</h1>
    <p class="page-sub">Kelola data diri</p>

    <div class="two-col">
      <form class="card" novalidate @submit.prevent="simpan">
        <div class="kepala">
          <img :src="assetUrl('assets/img/brand/logo-profil.png')" alt="" width="56" height="56" />
          <h2 class="kepala__nama">{{ user.nama }}</h2>
        </div>

        <div class="field">
          <label class="label" for="p-nama">Nama Lengkap</label>
          <input id="p-nama" v-model="form.nama" class="input" type="text" autocomplete="name" />
        </div>
        <div class="field">
          <label class="label" for="p-email">Email</label>
          <input id="p-email" v-model="form.email" class="input" type="email" autocomplete="email" />
        </div>
        <div class="field">
          <label class="label" for="p-jenjang">Jenjang pendidikan</label>
          <select id="p-jenjang" v-model="form.jenjang" class="input">
            <option v-for="j in JENJANG_PENGGUNA" :key="j" :value="j">{{ j }}</option>
          </select>
        </div>
        <div class="field">
          <label class="label" for="p-sandi">Kata sandi</label>
          <input id="p-sandi" class="input" type="password" value="********" disabled />
          <p class="hint-text">Ganti kata sandi aktif setelah backend terhubung.</p>
        </div>

        <p v-if="error" class="error-text" role="alert">{{ error }}</p>
        <p v-if="pesan" class="pesan-ok" role="status">{{ pesan }}</p>
        <button type="submit" class="btn btn-primary btn-block">Simpan perubahan</button>
      </form>

      <div class="stack">
        <section class="card">
          <h2 class="card-title">Paket</h2>
          <p class="paket">Saat ini: <strong>{{ isPremium ? 'Premium' : 'Gratis' }}</strong></p>
          <p v-if="isPremium && user.paketBerakhir" class="hint-text">Aktif sampai {{ formatTanggal(user.paketBerakhir) }}</p>
          <RouterLink v-if="!isPremium" to="/paket" class="btn btn-primary">Upgrade ke premium</RouterLink>
        </section>

        <section class="card">
          <h2 class="card-title">Riwayat cek AI</h2>
          <p v-if="riwayat.length === 0" class="hint-text">Belum ada riwayat. Coba fitur Cek Keaslian.</p>
          <ul v-else class="riwayat">
            <li v-for="(r, i) in riwayat" :key="i">
              <span class="riwayat__judul">{{ r.judul }}</span>
              <span class="pill" :class="PILL_LEVEL[r.level]">{{ r.skor }}</span>
              <span class="riwayat__tgl">{{ formatTanggal(r.tanggal) }}</span>
            </li>
          </ul>
        </section>

        <button type="button" class="btn btn-outline btn-block" @click="logout">Keluar</button>
      </div>
    </div>
  </section>
</template>

<style scoped>
.balik { padding: 0; background: none; border: 0; font: inherit; cursor: pointer; }
.kepala { display: flex; align-items: center; gap: var(--space-3); margin-bottom: var(--space-4); }
.kepala__nama { margin: 0; font-size: 1.5rem; overflow-wrap: anywhere; }
.pesan-ok { margin: 0 0 var(--space-3); color: #0d4a14; font-weight: 500; }
.paket { margin: 0 0 var(--space-3); }
.riwayat { margin: 0; padding: 0; list-style: none; }
.riwayat li { display: grid; grid-template-columns: 1fr auto auto; align-items: center; gap: var(--space-3); padding: var(--space-2) 0; border-bottom: 1px solid var(--c-border); }
.riwayat__judul { overflow-wrap: anywhere; }
.riwayat__tgl { color: var(--c-muted); font-size: 0.85rem; }
</style>
