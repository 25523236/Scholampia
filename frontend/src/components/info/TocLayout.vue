<script setup>
// layout dua kolom buat halaman panjang (privacy policy & syarat ketentuan):
// kiri daftar isi (nempel pas di-scroll), kanan isi per bagian.
// menu kiri otomatis nandain bagian yang lagi kelihatan (scroll-spy pakai IntersectionObserver).
// bentuk bagian: { id, judul, menu, isi: [ "paragraf" | { poin: [ "teks" | { judul, isi } ] } ] }
import { onBeforeUnmount, onMounted, ref } from 'vue'

const props = defineProps({
  judul: { type: String, required: true },
  sub: { type: String, default: '' },
  bagian: { type: Array, required: true },
})

const aktif = ref(props.bagian[0]?.id ?? '')
let pengamat = null

// id elemen dikasih awalan "bagian-" biar nggak tabrakan sama id lain di halaman
const idEl = (id) => 'bagian-' + id

onMounted(() => {
  // bagian dianggap "aktif" kalau lewat garis 20%-30% dari atas layar
  pengamat = new IntersectionObserver(
    (entri) => {
      for (const e of entri) {
        if (e.isIntersecting) aktif.value = e.target.id.replace('bagian-', '')
      }
    },
    { rootMargin: '-20% 0px -70% 0px' },
  )
  props.bagian.forEach((b) => {
    const el = document.getElementById(idEl(b.id))
    if (el) pengamat.observe(el)
  })
})
onBeforeUnmount(() => pengamat?.disconnect())

function loncat(id) {
  aktif.value = id
  document.getElementById(idEl(id))?.scrollIntoView({ behavior: 'smooth' })
}
</script>

<template>
  <section class="container page">
    <h1 class="page-title">{{ judul }}</h1>
    <p v-if="sub" class="page-sub">{{ sub }}</p>

    <div class="toc">
      <nav class="card toc__menu" aria-label="Daftar isi">
        <ul>
          <li v-for="b in bagian" :key="b.id">
            <button type="button" :class="{ 'is-aktif': aktif === b.id }" @click="loncat(b.id)">{{ b.menu }}</button>
          </li>
        </ul>
      </nav>

      <div class="stack">
        <section v-for="b in bagian" :id="idEl(b.id)" :key="b.id" class="card bagian">
          <h2 class="bagian__judul">{{ b.judul }}</h2>
          <template v-for="(blok, i) in b.isi" :key="i">
            <p v-if="typeof blok === 'string'">{{ blok }}</p>
            <ul v-else class="bagian__poin">
              <li v-for="(p, j) in blok.poin" :key="j">
                <template v-if="typeof p === 'string'">{{ p }}</template>
                <template v-else><strong>{{ p.judul }}:</strong> {{ p.isi }}</template>
              </li>
            </ul>
          </template>
        </section>
      </div>
    </div>
  </section>
</template>

<style scoped>
.toc { display: grid; gap: var(--space-5); grid-template-columns: 1fr; align-items: start; }
.toc__menu ul { display: grid; gap: var(--space-1); margin: 0; padding: 0; list-style: none; }
.toc__menu button { width: 100%; padding: var(--space-2) var(--space-3); font: inherit; font-size: 0.9rem; text-align: left; background: none; border: 0; border-left: 3px solid transparent; cursor: pointer; }
.toc__menu button.is-aktif { font-weight: 700; color: var(--c-navy); background: var(--c-soft-blue); border-left-color: var(--c-navy); }
.bagian { scroll-margin-top: calc(var(--nav-h) + var(--space-4)); }
.bagian__judul { margin: 0 0 var(--space-3); font-size: 1.2rem; }
.bagian p { margin: 0 0 var(--space-3); }
.bagian__poin { display: grid; gap: var(--space-2); margin: 0 0 var(--space-3); padding-left: 1.2rem; }

@media (min-width: 900px) {
  .toc { grid-template-columns: 280px 1fr; }
  .toc__menu { position: sticky; top: calc(var(--nav-h) + var(--space-4)); }
}
</style>
