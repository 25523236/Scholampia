<script setup>
// pop-up "Lupa kata sandi" (di prototipe ini pop-up, bukan halaman sendiri).
// belum ada backend jadi nggak ada email yang beneran dikirim, cuma nampilin konfirmasi.
import { ref, watch } from 'vue'
import BaseModal from '../ui/BaseModal.vue'

const props = defineProps({ open: Boolean })
const emit = defineEmits(['close'])

const email = ref('')
const error = ref('')
const terkirim = ref(false)

// tiap kali modal dibuka lagi, form dikosongin
watch(
  () => props.open,
  (buka) => {
    if (buka) {
      email.value = ''
      error.value = ''
      terkirim.value = false
    }
  },
)

function kirim() {
  if (!/^\S+@\S+\.\S+$/.test(email.value.trim())) {
    error.value = 'Masukkan email yang valid.'
    return
  }
  error.value = ''
  terkirim.value = true
}
</script>

<template>
  <BaseModal :open="open" label="Lupa kata sandi" @close="emit('close')">
    <h2 class="judul">Lupa kata sandi</h2>

    <template v-if="!terkirim">
      <p>Masukkan email akunmu. Kami akan mengirim tautan untuk mengatur ulang kata sandi.</p>
      <form novalidate @submit.prevent="kirim">
        <div class="field">
          <label class="label" for="lupa-email">Email</label>
          <input id="lupa-email" v-model="email" class="input" :class="{ 'is-error': error }" type="email" autocomplete="email" />
          <p v-if="error" class="error-text" role="alert">{{ error }}</p>
        </div>
        <button type="submit" class="btn btn-primary btn-block">Kirim tautan reset</button>
      </form>
    </template>
    <p v-else role="status">Jika email terdaftar, tautan reset akan dikirim ke <strong>{{ email }}</strong>. (Simulasi: belum ada email yang dikirim.)</p>

    <button type="button" class="link tutup" @click="emit('close')">Kembali ke halaman masuk</button>
  </BaseModal>
</template>

<style scoped>
.judul { margin: 0 0 var(--space-3); font-size: 1.8rem; }
.tutup { display: block; margin-top: var(--space-4); padding: 0; background: none; border: 0; font: inherit; cursor: pointer; }
</style>
