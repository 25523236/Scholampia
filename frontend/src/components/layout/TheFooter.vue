<script setup>
const jelajahi = [
    { to: '/beasiswa', label: 'Katalog' },
    { to: '/edukasi', label: 'Edukasi' },
    { to: '/mentorship', label: 'Mentoring' },
    { to: '/cek-keaslian', label: 'Cek Resiko AI' },
]
const tentang = ['Tentang Kami', 'Kontak Kami', 'Privacy Policy', 'Syarat dan Ketentuan']
</script>

<template>
<footer class="footer">
    <div class="footer__grid container">
        <div>
        <p class="footer__tagline">Raih peluang, tanpa tertipu</p>
        <p>Temukan lomba dan beasiswa yang jelas penyelenggaraannya, lengkap dengan timeline dan syaratnya.</p>
        <small>©2026</small>
    </div>
    <div>
        <h3 class="footer__title">Jelajahi</h3>
        <ul class="footer__list">
            <li v-for="l in jelajahi" :key="l.to"><RouterLink :to="l.to">{{ l.label }}</RouterLink></li>
        </ul>
    </div>
    <div>
        <h3 class="footer__title">Tentang Scholampia</h3>
        <ul class="footer__list">
            <li v-for="t in tentang" :key="t">{{ t }}</li>
        </ul>
    </div>
    <div>
        <h3 class="footer__title">Ikuti Kami</h3>
        <p>Info lomba dan beasiswa terbaru.</p>
    </div>
    </div>
    </footer>
</template>