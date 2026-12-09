<script setup>
// jendela pop-up generik (dipakai buat "Lupa kata sandi"). isinya lewat slot.
// bisa ditutup pakai tombol Esc atau klik area gelap di luar kotak.
import { onUnmounted, watch } from 'vue'

const props = defineProps({
  open: Boolean,
  label: { type: String, default: 'Dialog' }, // dibaca screen reader
})
const emit = defineEmits(['close'])

function tekanTombol(e) {
  if (e.key === 'Escape') emit('close')
}

// listener Esc cuma dipasang selama modal kebuka
watch(
  () => props.open,
  (buka) => {
    if (buka) window.addEventListener('keydown', tekanTombol)
    else window.removeEventListener('keydown', tekanTombol)
  },
  { immediate: true },
)
onUnmounted(() => window.removeEventListener('keydown', tekanTombol))
</script>

<template>
  <!-- Teleport: kotaknya dipindah ke <body> biar nggak ketimpa layout halaman -->
  <Teleport to="body">
    <div v-if="open" class="modal" @click.self="emit('close')">
      <div class="modal__box" role="dialog" aria-modal="true" :aria-label="label">
        <slot />
      </div>
    </div>
  </Teleport>
</template>

<style scoped>
.modal { position: fixed; inset: 0; z-index: 50; display: grid; place-items: center; padding: var(--space-4); background: rgba(0, 38, 59, 0.55); }
.modal__box { width: 100%; max-width: 440px; padding: var(--space-5); background: #fff; border: 4px solid #a9d6f0; border-radius: 20px; }
</style>
