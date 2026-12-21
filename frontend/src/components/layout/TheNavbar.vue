<script setup>
// navbar atas: logo di kiri, menu utama di tengah, tombol profil di kanan.
// di layar sempit (di bawah 900px) menu jadi dropdown yang dibuka tombol hamburger.
// di tablet (900-1100px) menu masih sejajar tapi dirapatkan, dan tombol Profil cuma ikon.
import { ref, watch } from 'vue'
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

// pindah halaman = dropdown otomatis nutup
watch(() => route.path, () => (terbuka.value = false))
</script>

<template>
  <header class="navbar" @keydown.esc="terbuka = false">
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
        >{{ m.label }}</RouterLink>
      </nav>

      <div class="navbar__kanan">
        <RouterLink to="/profil" class="navbar__profile" :class="{ 'is-active': route.path === '/profil' }" aria-label="Profil">
          <img :src="assetUrl('assets/img/brand/logo-profil.png')" alt="" width="28" height="28" />
          <span>Profil</span>
        </RouterLink>
        <button
          class="navbar__toggle"
          type="button"
          aria-controls="menu-utama"
          :aria-expanded="terbuka"
          :aria-label="terbuka ? 'Tutup menu' : 'Buka menu'"
          @click="terbuka = !terbuka"
        >
          <svg viewBox="0 0 24 24" width="26" height="26" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" aria-hidden="true">
            <path v-if="!terbuka" d="M4 6h16M4 12h16M4 18h16" />
            <path v-else d="M6 6l12 12M18 6L6 18" />
          </svg>
        </button>
      </div>
    </div>
  </header>
</template>

<style scoped>
.navbar { position: sticky; top: 0; z-index: 20; background: var(--c-navy); color: #fff; box-shadow: 0 2px 4px rgba(0, 0, 0, 0.25); }
.navbar__inner { display: flex; align-items: center; justify-content: space-between; gap: var(--space-3); min-height: var(--nav-h); }
.navbar__logo { flex: none; display: flex; }
.navbar__logo img { height: 46px; width: auto; }

/* hp/tablet: menu disembunyiin, muncul sebagai dropdown pas hamburger ditekan */
.navbar__menu { display: none; position: absolute; top: 100%; left: 0; right: 0; flex-direction: column; max-height: calc(100vh - var(--nav-h)); overflow-y: auto; padding: var(--space-2) var(--space-4) var(--space-4); background: var(--c-navy); box-shadow: 0 8px 10px rgba(0, 0, 0, 0.25); }
.navbar__menu.is-open { display: flex; }
.navbar__link { padding: var(--space-3) 0; border-bottom: 1px solid rgba(255, 255, 255, 0.12); white-space: nowrap; }
.navbar__link.is-active { font-weight: 700; color: var(--c-yellow); }

.navbar__kanan { display: flex; align-items: center; gap: var(--space-2); }
.navbar__profile { display: inline-flex; align-items: center; gap: var(--space-2); padding: 0.35rem 0.6rem; border-radius: var(--radius-pill); background: rgba(255, 255, 255, 0.12); white-space: nowrap; }
.navbar__profile span { display: none; }
.navbar__profile.is-active { outline: 2px solid #fff; }
.navbar__toggle { display: grid; place-items: center; width: 42px; height: 42px; padding: 0; color: #fff; background: none; border: 0; border-radius: 8px; cursor: pointer; }
.navbar__toggle:hover { background: rgba(255, 255, 255, 0.12); }

/* tablet ke atas (900px): menu sejajar di tengah, hamburger hilang.
   jarak antar menu dirapatkan dulu biar enam menu + profil muat di 900-1100px */
@media (min-width: 900px) {
  .navbar__menu { display: flex; position: static; flex: 1; flex-direction: row; justify-content: center; gap: var(--space-4); max-height: none; padding: 0; background: none; box-shadow: none; overflow: visible; }
  .navbar__link { padding: var(--space-1) 0; border-bottom: 0; font-size: 0.88rem; }
  .navbar__link.is-active { color: #fff; text-decoration: underline; text-decoration-thickness: 2px; text-underline-offset: 8px; }
  .navbar__toggle { display: none; }
}

/* layar lebar (1100px+): jarak menu dilonggarkan lagi dan tombol Profil ada tulisannya */
@media (min-width: 1100px) {
  .navbar__menu { gap: var(--space-5); }
  .navbar__link { font-size: 0.95rem; }
  .navbar__profile { padding: 0.35rem 0.9rem; }
  .navbar__profile span { display: inline; }
}
</style>
