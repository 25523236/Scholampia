<script setup>
// kolom kata sandi dengan ikon mata buat lihat/sembunyiin isinya (kayak web pada umumnya).
// dipakai di login, daftar, dan ubah kata sandi. v-model biasa: <PasswordInput v-model="form.sandi" id="..." />
import { ref } from 'vue'

defineProps({
  modelValue: { type: String, default: '' },
  id: { type: String, required: true },
  autocomplete: { type: String, default: 'current-password' },
  error: Boolean,
  placeholder: { type: String, default: '' },
})
defineEmits(['update:modelValue'])

const tampil = ref(false)
</script>

<template>
  <div class="sandi">
    <input
      :id="id"
      class="input sandi__input"
      :class="{ 'is-error': error }"
      :type="tampil ? 'text' : 'password'"
      :value="modelValue"
      :autocomplete="autocomplete"
      :placeholder="placeholder"
      @input="$emit('update:modelValue', $event.target.value)"
    />
    <button
      type="button"
      class="sandi__mata"
      :aria-label="tampil ? 'Sembunyikan kata sandi' : 'Lihat kata sandi'"
      :aria-pressed="tampil"
      @click="tampil = !tampil"
    >
      <svg v-if="!tampil" viewBox="0 0 24 24" width="20" height="20" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
        <path d="M1 12s4-7 11-7 11 7 11 7-4 7-11 7S1 12 1 12z" /><circle cx="12" cy="12" r="3" />
      </svg>
      <svg v-else viewBox="0 0 24 24" width="20" height="20" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
        <path d="M17.94 17.94A10.9 10.9 0 0 1 12 19c-7 0-11-7-11-7a19.8 19.8 0 0 1 5.06-5.94M9.9 4.24A10.9 10.9 0 0 1 12 5c7 0 11 7 11 7a19.8 19.8 0 0 1-3.17 4.19M1 1l22 22" /><path d="M14.12 14.12a3 3 0 1 1-4.24-4.24" />
      </svg>
    </button>
  </div>
</template>

<style scoped>
.sandi { position: relative; }
/* padding kanan dilebarin supaya teks nggak ketutup ikon mata */
.sandi__input { padding-right: 2.9rem; }
.sandi__mata { position: absolute; top: 50%; right: 0.6rem; display: grid; place-items: center; width: 32px; height: 32px; padding: 0; color: var(--c-muted); background: none; border: 0; border-radius: 50%; transform: translateY(-50%); cursor: pointer; }
.sandi__mata:hover { color: var(--c-navy); background: var(--c-soft-blue); }
</style>
