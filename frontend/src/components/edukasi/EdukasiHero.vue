<script setup>
// bagian paling atas halaman edukasi: judul + tombol "Cek dengan AI" di kiri,
// kartu "5 tanda bahaya utama" di kanan. semua teks dari edukasi.json (bagian hero).
import { RouterLink } from 'vue-router'

defineProps({
  hero: { type: Object, required: true },
})
</script>

<template>
  <section class="hero">
    <div class="hero__teks">
      <span class="eyebrow">{{ hero.label }}</span>
      <h1 class="hero__judul">{{ hero.judul }}</h1>
      <p class="hero__desk">{{ hero.deskripsi }}</p>
      <RouterLink :to="hero.tombol.ke" class="btn btn-primary">{{ hero.tombol.label }}</RouterLink>
    </div>

    <aside class="card bahaya">
      <div class="bahaya__head">
        <h2 class="bahaya__judul">{{ hero.tandaBahaya.judul }}</h2>
        <span class="pill pill-bahaya">{{ hero.tandaBahaya.label }}</span>
      </div>
      <ol class="bahaya__list">
        <li v-for="(p, i) in hero.tandaBahaya.poin" :key="i">{{ p }}</li>
      </ol>
    </aside>
  </section>
</template>

<style scoped>
.hero { display: grid; gap: var(--space-5); grid-template-columns: 1fr; align-items: center; padding-block: var(--space-4) var(--space-5); }
.hero__judul { margin: var(--space-2) 0; font-size: 1.9rem; line-height: 1.2; }
.hero__desk { margin: 0 0 var(--space-4); color: var(--c-muted); max-width: 48ch; }
.bahaya__head { display: flex; justify-content: space-between; align-items: center; gap: var(--space-3); margin-bottom: var(--space-3); }
.bahaya__judul { margin: 0; font-size: 1.15rem; }
.bahaya__list { display: grid; gap: var(--space-2); margin: 0; padding-left: 1.3rem; }

@media (min-width: 900px) {
  .hero { grid-template-columns: 1.2fr 1fr; }
  .hero__judul { font-size: 2.4rem; }
}
</style>
