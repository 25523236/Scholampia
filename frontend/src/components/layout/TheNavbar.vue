<script setup>
import { ref } from 'vue'
import { useRoute } from 'vue-router'

const route = useRoute()
const open = ref(false)

const menu = [
    { to: '/', label: 'Dashboard' },
    { to: '/lomba', label: 'Lomba' },
    { to: '/beasiswa', label: 'Beasiswa' },
    { to: '/edukasi', label: 'Edukasi Anti-Scam' },
    { to: '/cek-keaslian', label: 'Cek Keaslian' },
    { to: '/mentorship', label: 'Mentorship' },
]

function aktif(to) {
    return to === '/' ? route.path === '/' : route.path.startsWith(to)
}
</script>

<template>
<header class="navbar">
    <div class="navbar__inner container">
        <RouterLink to="/" class="navbar__logo">SCHOLAMPIA</RouterLink>
        <button class="navbar__toggle" :aria-expanded="open" aria-label="Buka menu" @click="open = !open">☰</button>
        <nav class="navbar__menu" :class="{ 'is-open': open }">
        <RouterLink
        v-for="m in menu"
        :key="m.to"
        :to="m.to"
        class="navbar__link"
        :class="{ 'is-active': aktif(m.to) }"
        @click="open = false"
        >{{ m.label }}</RouterLink>
    </nav>
    <RouterLink to="/profil" class="navbar__profile">Profil</RouterLink>
    </div>
    </header>
</template>