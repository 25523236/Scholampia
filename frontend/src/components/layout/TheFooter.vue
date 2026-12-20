<script setup>
// footer sesuai prototipe baru: tagline, "Tentang Scholampia", dan ikon media sosial.
import { RouterLink } from 'vue-router'
import { assetUrl } from '../../utils/format'

// 4 halaman info, rutenya ada di router/index.js (name-nya dipakai buat link)
const tentang = [
  { teks: 'Tentang Kami', ke: 'tentang' },
  { teks: 'Kontak Kami', ke: 'kontak' },
  { teks: 'Privacy Policy', ke: 'privacy' },
  { teks: 'Syarat dan Ketentuan', ke: 'syarat' },
]

// href '#' = placeholder. ganti ke akun resmi Scholampia kalau sudah ada
const sosmed = [
  { nama: 'WhatsApp', ikon: 'whatsapp.png', href: '#' },
  { nama: 'TikTok', ikon: 'tiktok.png', href: '#' },
  { nama: 'Instagram', ikon: 'instagram.png', href: '#' },
  { nama: 'Facebook', ikon: 'facebook.png', href: '#' },
]
</script>

<template>
  <footer class="footer">
    <div class="footer__grid container">
      <div>
        <p class="footer__tagline">Raih peluang, tanpa tertipu</p>
        <p class="footer__teks">Temukan lomba dan beasiswa yang jelas penyelenggaraannya, lengkap dengan timeline dan syaratnya.</p>
        <small>©2026</small>
      </div>

      <div>
        <h2 class="footer__title">Tentang Scholampia</h2>
        <ul class="footer__list">
          <li v-for="t in tentang" :key="t.ke"><RouterLink :to="{ name: t.ke }">{{ t.teks }}</RouterLink></li>
        </ul>
      </div>

      <div class="footer__ikuti">
        <h2 class="footer__title">Ikuti Kami</h2>
        <p class="footer__kecil">Informasi lomba dan beasiswa terbaru</p>
        <ul class="footer__sosmed">
          <li v-for="s in sosmed" :key="s.nama">
            <a :href="s.href" :aria-label="s.nama"><img :src="assetUrl('assets/img/brand/' + s.ikon)" alt="" width="44" height="43" /></a>
          </li>
        </ul>
      </div>
    </div>
  </footer>
</template>

<style scoped>
.footer { margin-top: var(--space-7); padding-block: var(--space-6); background: var(--c-navy); color: #fff; }
.footer__grid { display: grid; gap: var(--space-5); grid-template-columns: 1fr; }
.footer__tagline { margin: 0 0 var(--space-2); font-size: 1.25rem; font-weight: 700; }
.footer__teks { margin: 0 0 var(--space-3); max-width: 38ch; }
.footer__title { margin: 0 0 var(--space-2); font-size: 1rem; font-weight: 600; letter-spacing: 0.05em; text-transform: uppercase; }
.footer__list { display: grid; gap: var(--space-1); margin: 0; padding: 0; list-style: none; font-size: 0.9rem; opacity: 0.9; }
.footer__list a:hover { text-decoration: underline; }
.footer__kecil { margin: 0 0 var(--space-3); font-size: 0.9rem; opacity: 0.9; }
.footer__sosmed { display: grid; grid-template-columns: repeat(4, 44px); gap: var(--space-3); margin: 0; padding: 0; list-style: none; }

@media (min-width: 760px) {
  .footer__grid { grid-template-columns: 1.4fr 1fr 1fr; }
  .footer__ikuti { text-align: center; }
  .footer__sosmed { grid-template-columns: repeat(2, 44px); justify-content: center; }
}
</style>
