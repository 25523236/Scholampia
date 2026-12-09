<script setup>
// banner biru tua di bawah dashboard: dua kotak ajakan berlangganan.
// isi kotaknya dari array `kotak`, jadi kalau mau tambah/ubah tinggal edit datanya.
defineProps({
  kotak: {
    type: Array,
    default: () => [
      {
        judul: 'Cek Risiko dengan AI',
        isi: 'Unggah poster, tautan, dan deskripsi program. Dapatkan skor dan ringkasan indikator yang mencurigakan.',
      },
      {
        judul: 'Mentoring alumni dan lembaga',
        isi: 'Belajar langsung dari penerima beasiswa, pemenang lomba, dan perwakilan lembaga.',
      },
    ],
  },
})
</script>

<template>
  <section class="promo" aria-label="Fitur Premium">
    <div v-for="k in kotak" :key="k.judul" class="promo__kotak">
      <span class="promo__label">Premium</span>
      <h2 class="promo__judul">{{ k.judul }}</h2>
      <p>{{ k.isi }}</p>
      <RouterLink to="/paket" class="btn btn-gold">Berlangganan</RouterLink>
    </div>
  </section>
</template>

<style scoped>
.promo { display: grid; gap: var(--space-5); padding: var(--space-5); margin-top: var(--space-7); background: var(--c-navy); color: #fff; border-radius: var(--radius-card); }
.promo__kotak { display: grid; gap: var(--space-3); justify-items: start; align-content: start; }
.promo__label { display: block; width: 100%; padding: 0.25rem 1rem; text-align: center; font-weight: 600; background: var(--c-navy-dark); border-radius: var(--radius-pill); }
.promo__judul { margin: 0; font-size: 1.5rem; font-weight: 500; }
.promo p { margin: 0; }
@media (min-width: 760px) {
  .promo { grid-template-columns: 1fr 1fr; padding: var(--space-6); gap: var(--space-6); }
}
</style>
