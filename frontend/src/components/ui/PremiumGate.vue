<script setup>
// kunci fitur premium. kalau user belum premium, isi slot tetap kelihatan (buram dan nggak bisa
// diklik) dengan kartu ajakan berlangganan di atasnya. kalau sudah premium, slot tampil biasa.
defineProps({
  aktif: Boolean, // true = user sudah premium
  judul: { type: String, default: 'Fitur Premium' },
  deskripsi: { type: String, default: 'Berlangganan untuk membuka fitur ini.' },
})
</script>

<template>
  <slot v-if="aktif" />
  <div v-else class="gate">
    <!-- inert = isinya nggak bisa difokus/diklik, termasuk lewat keyboard -->
    <div class="gate__isi" inert aria-hidden="true"><slot /></div>
    <div class="gate__ajakan card">
      <span class="badge badge-gold">Premium</span>
      <h2 class="gate__judul">{{ judul }}</h2>
      <p>{{ deskripsi }}</p>
      <RouterLink to="/paket" class="btn btn-gold">Lihat paket</RouterLink>
    </div>
  </div>
</template>

<style scoped>
.gate { position: relative; }
.gate__isi { filter: blur(3px); opacity: 0.6; pointer-events: none; user-select: none; }
.gate__ajakan { position: absolute; top: 50%; left: 50%; transform: translate(-50%, -50%); width: min(92%, 380px); display: grid; gap: var(--space-2); justify-items: center; text-align: center; }
.gate__judul { margin: 0; font-size: 1.25rem; }
.gate__ajakan p { margin: 0; color: var(--c-muted); }
</style>
