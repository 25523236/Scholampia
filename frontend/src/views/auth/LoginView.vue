<script setup>
// halaman masuk. "Lupa kata sandi?" ngebuka pop-up (ForgotPasswordModal), bukan pindah halaman.
// setelah berhasil masuk, user dibalikin ke halaman yang tadi mau dibuka (query ?redirect=...).
import { reactive, ref } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { useAuth } from '../../composables/useAuth'
import PasswordInput from '../../components/ui/PasswordInput.vue'
import AuthSplitLayout from '../../components/auth/AuthSplitLayout.vue'
import ForgotPasswordModal from '../../components/auth/ForgotPasswordModal.vue'

const route = useRoute()
const router = useRouter()
const { masuk } = useAuth()

const form = reactive({ email: '', sandi: '' })
const error = ref('')
const modalLupa = ref(false)

function kirim() {
  if (!form.email.trim() || !form.sandi) return (error.value = 'Email dan kata sandi wajib diisi.')
  const hasil = masuk(form.email, form.sandi)
  if (!hasil.ok) return (error.value = hasil.pesan)
  router.push(route.query.redirect || '/')
}
</script>

<template>
  <AuthSplitLayout>
    <h1 class="judul">Masuk</h1>
    <form novalidate @submit.prevent="kirim">
      <div class="field">
        <label class="label" for="l-email">Email</label>
        <input id="l-email" v-model="form.email" class="input" type="email" autocomplete="email" />
      </div>
      <div class="field">
        <label class="label" for="l-sandi">Kata sandi</label>
        <PasswordInput id="l-sandi" v-model="form.sandi" autocomplete="current-password" />
      </div>
      <button type="button" class="link lupa" @click="modalLupa = true">Lupa kata sandi?</button>
      <p v-if="error" class="error-text" role="alert">{{ error }}</p>
      <button type="submit" class="btn btn-primary btn-block">Masuk</button>
    </form>
    <p class="ganti">Belum punya akun? <RouterLink to="/daftar" class="link">Daftar sekarang</RouterLink></p>
    <p class="hint-text">Mode contoh (belum ada backend): coba gratis@scholampia.id atau premium@scholampia.id, kata sandi bebas minimal 6 karakter.</p>

    <ForgotPasswordModal :open="modalLupa" @close="modalLupa = false" />
  </AuthSplitLayout>
</template>

<style scoped>
.judul { margin: 0 0 var(--space-4); font-size: 1.6rem; }
.lupa { display: block; margin-bottom: var(--space-3); padding: 0; background: none; border: 0; font: inherit; cursor: pointer; }
.ganti { margin: var(--space-4) 0 var(--space-3); }
</style>
