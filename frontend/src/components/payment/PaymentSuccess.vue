<script setup>
// tampilan setelah pembayaran dikonfirmasi: centang hijau + tombol mulai pakai premium.
defineProps({
  paket: { type: Object, required: true },
})
</script>

<template>
  <section class="sukses" role="status">
    <h2 class="sukses__judul">Pembayaran dikonfirmasi</h2>
    <svg class="sukses__centang" viewBox="0 0 64 64" aria-hidden="true">
      <circle cx="32" cy="32" r="32" fill="var(--c-ok)" />
      <path d="M18 33l10 10 19-21" fill="none" stroke="#fff" stroke-width="7" stroke-linecap="round" stroke-linejoin="round" />
    </svg>
    <p>Pembayaran berhasil. Paket Premium {{ paket.label }} aktif.</p>
    <RouterLink to="/cek-keaslian" class="btn btn-primary">Mulai Gunakan Premium</RouterLink>
  </section>
</template>

<style scoped>
.sukses { display: grid; justify-items: center; gap: var(--space-3); padding: var(--space-6) var(--space-4); text-align: center; background: var(--c-green-soft); border-radius: var(--radius-card); }
.sukses__judul { margin: 0; font-size: 1.5rem; }
.sukses__centang { width: 64px; height: 64px; }
.sukses p { margin: 0; }
</style>
