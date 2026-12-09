<script setup>
// kerangka halaman masuk/daftar: panel biru berisi logo + tagline di kiri, form (slot) di kanan.
// di hp panel biru ada di atas form. dipakai LoginView dan RegisterView.
import { assetUrl } from '../../utils/format'
</script>

<template>
  <main class="auth">
    <section class="auth__panel">
      <RouterLink to="/" aria-label="Kembali ke dashboard">
        <img class="auth__logo" :src="assetUrl('assets/img/brand/logo.png')" alt="Scholampia" width="120" height="138" />
      </RouterLink>
      <h2 class="auth__judul">Lomba dan beasiswa terpercaya, tanpa tipu-tipu.</h2>
      <p>Masuk untuk menyimpan peluang, mengecek keaslian dengan AI, dan belajar bersama mentor.</p>
    </section>
    <section class="auth__form">
      <div class="auth__isi"><slot /></div>
    </section>
  </main>
</template>

<style scoped>
.auth { display: grid; min-height: 100vh; }
.auth__panel { display: grid; gap: var(--space-4); align-content: center; justify-items: start; padding: var(--space-6) var(--space-5); background: var(--c-navy); color: #fff; }
.auth__logo { width: 90px; height: auto; }
.auth__judul { margin: 0; font-size: 1.6rem; line-height: 1.3; }
.auth__panel p { margin: 0; max-width: 40ch; }
.auth__form { display: grid; align-items: center; padding: var(--space-6) var(--space-5); }
.auth__isi { width: 100%; max-width: 460px; margin-inline: auto; }

@media (min-width: 900px) {
  .auth { grid-template-columns: 1fr 1fr; }
  .auth__panel { padding: var(--space-7); }
  .auth__logo { width: 130px; margin-bottom: var(--space-6); }
  .auth__judul { font-size: 2.2rem; }
}
</style>
