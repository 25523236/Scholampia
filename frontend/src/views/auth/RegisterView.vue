<script setup>
// halaman daftar akun. validasi dibuat satu fungsi `validasi()` yang ngumpulin semua pesan error
// per kolom, jadi pesannya bisa muncul sekaligus di bawah kolom yang salah.
import { reactive, ref } from 'vue'
import { useRouter } from 'vue-router'
import { useAuth } from '../../composables/useAuth'
import { JENJANG_PENGGUNA } from '../../config/label'
import PasswordInput from '../../components/ui/PasswordInput.vue'
import AuthSplitLayout from '../../components/auth/AuthSplitLayout.vue'

const router = useRouter()
const { daftar } = useAuth()

const form = reactive({ nama: '', email: '', jenjang: '', sandi: '', ulang: '', setuju: false })
const galat = ref({}) // { namaKolom: 'pesan' }
const galatUmum = ref('')

function validasi() {
  const e = {}
  if (!form.nama.trim()) e.nama = 'Nama lengkap wajib diisi.'
  if (!/^\S+@\S+\.\S+$/.test(form.email.trim())) e.email = 'Format email belum benar.'
  if (!form.jenjang) e.jenjang = 'Pilih jenjang pendidikan.'
  if (form.sandi.length < 8) e.sandi = 'Kata sandi minimal 8 karakter.'
  if (form.ulang !== form.sandi) e.ulang = 'Kata sandi tidak sama.'
  if (!form.setuju) e.setuju = 'Kamu harus menyetujui syarat dan ketentuan.'
  return e
}

function kirim() {
  galat.value = validasi()
  galatUmum.value = ''
  if (Object.keys(galat.value).length) return
  const hasil = daftar(form) // form.sandi ikut dikirim (sementara disimpan di browser, lihat useAuth)
  if (!hasil.ok) return (galatUmum.value = hasil.pesan)
  router.push('/')
}
</script>

<template>
  <AuthSplitLayout>
    <h1 class="judul">Daftar akun</h1>
    <p class="sub">Buat akun untuk menyimpan lomba dan beasiswa.</p>

    <form novalidate @submit.prevent="kirim">
      <div class="field">
        <label class="label" for="r-nama">Nama lengkap</label>
        <input id="r-nama" v-model="form.nama" class="input" :class="{ 'is-error': galat.nama }" type="text" autocomplete="name" />
        <p v-if="galat.nama" class="error-text" role="alert">{{ galat.nama }}</p>
      </div>
      <div class="field">
        <label class="label" for="r-email">Email</label>
        <input id="r-email" v-model="form.email" class="input" :class="{ 'is-error': galat.email }" type="email" autocomplete="email" />
        <p v-if="galat.email" class="error-text" role="alert">{{ galat.email }}</p>
      </div>
      <div class="field">
        <label class="label" for="r-jenjang">Jenjang pendidikan</label>
        <select id="r-jenjang" v-model="form.jenjang" class="input" :class="{ 'is-error': galat.jenjang }">
          <option value="" disabled>Pilih jenjang</option>
          <option v-for="j in JENJANG_PENGGUNA" :key="j" :value="j">{{ j }}</option>
        </select>
        <p v-if="galat.jenjang" class="error-text" role="alert">{{ galat.jenjang }}</p>
      </div>
      <div class="field">
        <label class="label" for="r-sandi">Kata sandi</label>
        <PasswordInput id="r-sandi" v-model="form.sandi" :error="!!galat.sandi" autocomplete="new-password" />
        <p v-if="galat.sandi" class="error-text" role="alert">{{ galat.sandi }}</p>
      </div>
      <div class="field">
        <label class="label" for="r-ulang">Ulangi kata sandi</label>
        <PasswordInput id="r-ulang" v-model="form.ulang" :error="!!galat.ulang" autocomplete="new-password" />
        <p v-if="galat.ulang" class="error-text" role="alert">{{ galat.ulang }}</p>
      </div>

      <label class="setuju">
        <input v-model="form.setuju" type="checkbox" />
        <span>Saya setuju dengan <RouterLink :to="{ name: 'syarat' }" target="_blank" class="link">syarat dan ketentuan</RouterLink> Scholampia.</span>
      </label>
      <p v-if="galat.setuju" class="error-text" role="alert">{{ galat.setuju }}</p>
      <p v-if="galatUmum" class="error-text" role="alert">{{ galatUmum }}</p>

      <button type="submit" class="btn btn-primary btn-block">Daftar sekarang</button>
    </form>
    <p class="ganti">Sudah punya akun? <RouterLink to="/login" class="link">Masuk di sini</RouterLink></p>
  </AuthSplitLayout>
</template>

<style scoped>
.judul { margin: 0; font-size: 1.6rem; }
.sub { margin: 0 0 var(--space-4); }
.setuju { display: flex; align-items: center; gap: var(--space-2); margin-bottom: var(--space-3); cursor: pointer; }
.ganti { margin: var(--space-4) 0 0; }
</style>
