<script setup>
// navbar atas: logo, menu utama, tombol profil. di layar kecil menu jadi dropdown (tombol ☰).
import { ref } from 'vue'
import { useRoute } from 'vue-router'
import { assetUrl } from '../../utils/format'

const route = useRoute()
const terbuka = ref(false) // status dropdown menu di hp

// daftar menu dibuat array biar nambah/ubah menu cukup di sini
const menu = [
  { to: '/', label: 'Dashboard' },
  { to: '/lomba', label: 'Lomba' },
  { to: '/beasiswa', label: 'Beasiswa' },
  { to: '/edukasi', label: 'Edukasi Anti-Scam' },
  { to: '/cek-keaslian', label: 'Cek Keaslian' },
  { to: '/mentorship', label: 'Mentorship' },
]

// "/" harus dicek persis, kalau pakai startsWith dia bakal aktif di semua halaman
function aktif(to) {
  return to === '/' ? route.path === '/' : route.path.startsWith(to)
}
</script>

<template>
  <header class="navbar">
    <div class="navbar__inner container">
      <RouterLink to="/" class="navbar__logo" aria-label="Scholampia, ke dashboard">
        <img :src="assetUrl('assets/img/brand/logo.png')" alt="" width="44" height="50" />
      </RouterLink>

      <nav id="menu-utama" class="navbar__menu" :class="{ 'is-open': terbuka }" aria-label="Menu utama">
        <RouterLink
          v-for="m in menu"
          :key="m.to"
          :to="m.to"
          class="navbar__link"
          :class="{ 'is-active': aktif(m.to) }"
          :aria-current="aktif(m.to) ? 'page' : null"
          @click="terbuka = false"
        >{{ m.label }}</RouterLink>
      </nav>

      <RouterLink to="/profil" class="navbar__profile" :class="{ 'is-active': route.path === '/profil' }">
        <img :src="assetUrl('assets/img/brand/logo-profil.png')" alt="" width="28" height="28" />
        <span>Profil</span>
      </RouterLink>

      <button
        class="navbar__toggle"
        type="button"
        aria-controls="menu-utama"
        :aria-expanded="terbuka"
        aria-label="Buka menu"
        @click="terbuka = !terbuka"
      >☰</button>
    </div>
  </header>
</template>

<style scoped>
.navbar { position: sticky; top: 0; z-index: 10; background: var(--c-navy); color: #fff; box-shadow: 0 2px 4px rgba(0, 0, 0, 0.25); }
.navbar__inner { display: flex; align-items: center; gap: var(--space-4); min-height: var(--nav-h); }
.navbar__logo img { height: 50px; width: auto; }

/* hp: menu disembunyiin, muncul sebagai dropdown pas tombol ☰ ditekan */
.navbar__menu { display: none; position: absolute; top: var(--nav-h); left: 0; right: 0; flex-direction: column; padding: var(--space-3) var(--space-4); background: var(--c-navy); box-shadow: 0 6px 8px rgba(0, 0, 0, 0.25); }
.navbar__menu.is-open { display: flex; }
.navbar__link { padding: var(--space-3) 0; border-bottom: 2px solid transparent; }
.navbar__link.is-active { font-weight: 600; text-decoration: underline; text-underline-offset: 6px; }

.navbar__profile { margin-left: auto; display: inline-flex; align-items: center; gap: var(--space-2); padding: 0.4rem 0.9rem; border-radius: var(--radius-pill); background: rgba(255, 255, 255, 0.1); }
.navbar__profile span { display: none; }
.navbar__profile.is-active { outline: 2px solid #fff; }
.navbar__toggle { background: none; border: 0; color: #fff; font-size: 1.6rem; cursor: pointer; }

/* desktop: menu tampil sejajar, tombol ☰ hilang */
@media (min-width: 900px) {
  .navbar__menu { display: flex; position: static; flex-direction: row; gap: var(--space-5); padding: 0; margin-right: auto; background: none; box-shadow: none; }
  .navbar__link { padding: var(--space-1) 0; }
  .navbar__link.is-active { text-decoration-thickness: 2px; }
  .navbar__profile span { display: inline; }
  .navbar__toggle { display: none; }
}
</style>
