<script setup>
// bagian paling atas halaman edukasi: judul + tombol "Cek dengan AI" di kiri,
// kartu gelap "5 tanda bahaya utama" di kanan. semua teks dari edukasi.json (bagian hero).
import { RouterLink } from 'vue-router'

defineProps({
  hero: { type: Object, required: true },
})
</script>

<template>
  <section class="hero">
    <div class="hero__teks">
      <p class="eyebrow">{{ hero.label }}</p>
      <h1 class="hero__judul">{{ hero.judul }}</h1>
      <p class="hero__desk">{{ hero.deskripsi }}</p>
      <RouterLink :to="hero.tombol.ke" class="btn btn-outline">{{ hero.tombol.label }}</RouterLink>
    </div>

    <aside class="bahaya" :aria-label="hero.tandaBahaya.judul">
      <div class="bahaya__head">
        <span class="bahaya__tag">{{ hero.tandaBahaya.label }}</span>
        <h2 class="bahaya__judul">{{ hero.tandaBahaya.judul }}</h2>
      </div>
      <ul class="bahaya__list">
        <li v-for="(p, i) in hero.tandaBahaya.poin" :key="i">
          <!-- ikon silang dibuat pakai CSS, jadi nggak butuh file gambar -->
          <span class="bahaya__ikon" aria-hidden="true">✕</span>
          <span>{{ p }}</span>
        </li>
      </ul>
    </aside>
  </section>
</template>

<style scoped>
.hero { display: grid; gap: var(--space-5); grid-template-columns: 1fr; align-items: center; padding-block: var(--space-4) var(--space-5); }
.hero__judul { margin: var(--space-2) 0; font-size: 1.9rem; line-height: 1.2; color: var(--c-navy); }
.hero__desk { margin: 0 0 var(--space-4); color: var(--c-muted); max-width: 48ch; }

/* kartu gelap di kanan */
.bahaya { padding: var(--space-5); color: #fff; background: var(--c-navy); border-radius: var(--radius-card); box-shadow: var(--shadow-card); }
.bahaya__head { display: flex; flex-wrap: wrap; align-items: center; gap: var(--space-3); margin-bottom: var(--space-4); }
.bahaya__tag { padding: 0.15rem 0.75rem; font-size: 0.75rem; font-weight: 700; color: #fff; background: var(--c-red); border-radius: var(--radius-pill); }
.bahaya__judul { margin: 0; font-size: 1.15rem; }
.bahaya__list { display: grid; gap: var(--space-3); margin: 0; padding: 0; list-style: none; }
.bahaya__list li { display: flex; align-items: center; gap: var(--space-3); font-size: 0.9rem; }
.bahaya__ikon { flex: none; display: grid; place-items: center; width: 1.3rem; height: 1.3rem; font-size: 0.65rem; font-weight: 800; color: #fff; background: var(--c-red); border-radius: 50%; }

@media (min-width: 900px) {
  .hero { grid-template-columns: 1.3fr 1fr; }
  .hero__judul { font-size: 2.4rem; }
}
</style>
