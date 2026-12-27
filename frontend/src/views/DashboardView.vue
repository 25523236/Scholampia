<script setup>
// dashboard: hero + pencarian cepat, 3 beasiswa, 3 lomba, 3 mentor, lalu banner premium.
// semua daftar dirender dari data (v-for), jadi isinya otomatis ikut berubah kalau datanya diubah.
import { computed, ref, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { useRiwayatCari } from '../composables/useRiwayatCari'
import { cocokKata } from '../utils/pencarian'
import { useAsync } from '../composables/useAsync'
import { ambilProgram } from '../services/programService'
import { ambilMentor } from '../services/mentorService'
import { assetUrl } from '../utils/format'
import DataState from '../components/ui/DataState.vue'
import ProgramCard from '../components/program/ProgramCard.vue'
import MentorCard from '../components/mentor/MentorCard.vue'
import PromoPremium from '../components/ui/PromoPremium.vue'

const beasiswa = useAsync(() => ambilProgram('beasiswa'))
const lomba = useAsync(() => ambilProgram('lomba'))
const mentor = useAsync(() => ambilMentor())

// kolom cari di hero. kata kunci disimpan di URL (/?q=lpdp), jadi nggak hilang
// waktu buka detail program lalu tekan "kembali"
const route = useRoute()
const router = useRouter()
const kata = ref(String(route.query.q ?? ''))
const cari = computed(() => kata.value.trim())

watch(kata, (q) => router.replace({ query: { ...route.query, q: q || undefined } }))
watch(() => route.query.q, (q) => (kata.value = String(q ?? '')))

const { riwayat, simpan, hapus, hapusSemua } = useRiwayatCari()

function pakaiRiwayat(k) {
  kata.value = k
  simpan(k)
  keHasil()
}

function keHasil() {
  document.getElementById('hasil')?.scrollIntoView({ behavior: 'smooth' })
}

// tanpa kata kunci tampil 3 pertama; kalau lagi mencari tampil semua yang cocok
function tampil(daftar) {
  const arr = daftar ?? []
  return cari.value ? arr.filter((p) => cocokKata(p, cari.value)) : arr.slice(0, 3)
}
const beasiswaTampil = computed(() => tampil(beasiswa.data.value))
const lombaTampil = computed(() => tampil(lomba.data.value))
const jumlahHasil = computed(() => beasiswaTampil.value.length + lombaTampil.value.length)
const sudahDimuat = computed(() => Boolean(beasiswa.data.value && lomba.data.value))
const mentorTampil = computed(() => (mentor.data.value ?? []).slice(0, 3))
</script>

<template>
  <div class="container page">
    <section class="hero">
      <div class="hero__teks">
        <p class="hero__atas">Lomba dan beasiswa terverifikasi</p>
        <h1 class="hero__judul">Raih peluangmu, tanpa takut tertipu.</h1>
        <p>Temukan lomba dan beasiswa yang jelas penyelenggaraannya, lengkap dengan timeline dan syaratnya.</p>
        <form class="hero__cari" role="search" @submit.prevent="simpan(kata); keHasil()">
          <label class="sr-only" for="cari-program">Cari lomba dan beasiswa</label>
          <div class="hero__kotak">
            <svg class="hero__ikon" viewBox="0 0 24 24" aria-hidden="true">
              <circle cx="11" cy="11" r="7" />
              <path d="M16.5 16.5L21 21" />
            </svg>
            <input id="cari-program" v-model="kata" class="input" type="search" @change="simpan(kata)" placeholder="Cari Lomba & Beasiswa" />
          </div>
          <button type="submit" class="btn btn-primary">Cari</button>
        </form>
        <div v-if="riwayat.length" class="riwayat">
          <span class="riwayat__label">Terakhir dicari:</span>
          <span v-for="r in riwayat" :key="r" class="riwayat__item">
            <button type="button" @click="pakaiRiwayat(r)">{{ r }}</button>
            <button type="button" :aria-label="`Hapus ${r} dari riwayat`" @click="hapus(r)">×</button>
          </span>
          <button type="button" class="riwayat__bersih" @click="hapusSemua">Hapus riwayat</button>
        </div>
      </div>
      <!-- fetchpriority="high": browser ngunduh gambar ini duluan karena ini elemen terbesar di layar (LCP).
           dua ukuran file, hp dapat yang kecil. dibungkus div berasio 3:2 (lihat CSS) supaya tinggi foto pasti
           stabil dan layout nggak loncat. -->
      <div class="hero__gambar">
      <img
        class="hero__foto"
        :src="assetUrl('assets/img/hero-dashboard.webp')"
        :srcset="`${assetUrl('assets/img/hero-dashboard-kecil.webp')} 560w, ${assetUrl('assets/img/hero-dashboard.webp')} 1100w`"
        sizes="(min-width: 900px) 50vw, 100vw"
        fetchpriority="high"
        decoding="async"
        alt="Siswa menerima piala dalam acara penghargaan"
      />
      </div>
    </section>

    <div id="hasil">
      <p v-if="cari && sudahDimuat" class="hasil-info" aria-live="polite">
        {{ jumlahHasil }} hasil untuk "{{ cari }}"
        <button type="button" class="btn btn-outline" @click="kata = ''">Hapus pencarian</button>
      </p>
    </div>

    <div class="section-head">
      <h2 class="section-title">Beasiswa:</h2>
      <RouterLink to="/beasiswa">Lihat semua</RouterLink>
    </div>
    <DataState :loading="beasiswa.loading.value" :error="beasiswa.error.value" :kosong="beasiswaTampil.length === 0" pesan-kosong="Tidak ada beasiswa yang cocok." @ulang="beasiswa.muat">
      <div class="grid-cards"><ProgramCard v-for="p in beasiswaTampil" :key="p.id" :program="p" /></div>
    </DataState>

    <div class="section-head">
      <h2 class="section-title">Lomba:</h2>
      <RouterLink to="/lomba">Lihat semua</RouterLink>
    </div>
    <DataState :loading="lomba.loading.value" :error="lomba.error.value" :kosong="lombaTampil.length === 0" pesan-kosong="Tidak ada lomba yang cocok." @ulang="lomba.muat">
      <div class="grid-cards"><ProgramCard v-for="p in lombaTampil" :key="p.id" :program="p" /></div>
    </DataState>

    <div class="section-head">
      <h2 class="section-title">Profil Mentor:</h2>
      <RouterLink to="/mentorship">Lihat semua</RouterLink>
    </div>
    <DataState :loading="mentor.loading.value" :error="mentor.error.value" :kosong="mentorTampil.length === 0" @ulang="mentor.muat">
      <div class="grid-cards"><MentorCard v-for="m in mentorTampil" :key="m.id" :mentor="m" variant="dashboard" /></div>
    </DataState>

    <PromoPremium />
  </div>
</template>

<style scoped>
.hero { display: grid; gap: var(--space-5); align-items: center; }
.hero__atas { margin: 0 0 var(--space-2); }
.hero__judul { margin: 0 0 var(--space-3); font-family: var(--font-display); font-size: 2.2rem; line-height: 1.15; }
.hero__teks p { max-width: 46ch; }
.hero__cari { display: flex; gap: var(--space-3); margin-top: var(--space-4); }
.hero__kotak { position: relative; flex: 1; }
.hero__kotak .input { width: 100%; padding-left: 2.75rem; box-shadow: 0 2px 4px rgba(0, 0, 0, 0.15); }
.hero__ikon { position: absolute; left: 1rem; top: 50%; transform: translateY(-50%); width: 18px; height: 18px; fill: none; stroke: currentColor; stroke-width: 2; pointer-events: none; }
#hasil { scroll-margin-top: calc(var(--nav-h) + var(--space-4)); }
.hasil-info { display: flex; flex-wrap: wrap; align-items: center; gap: var(--space-3); margin: var(--space-5) 0 0; }
.riwayat { display: flex; flex-wrap: wrap; align-items: center; gap: var(--space-2); margin-top: var(--space-3); font-size: 0.9rem; }
.riwayat__label { color: var(--c-muted); }
.riwayat__item { display: inline-flex; border: 1px solid var(--c-navy); border-radius: 999px; overflow: hidden; }
.riwayat button { padding: 0.25rem 0.6rem; background: none; border: 0; font: inherit; color: var(--c-navy); cursor: pointer; }
.riwayat .riwayat__bersih { text-decoration: underline; }
/* bingkai rasio 3:2, foto ngisi penuh bingkai. tinggi ditentuin bingkai, bukan file fotonya */
.hero__gambar { position: relative; width: 100%; aspect-ratio: 3 / 2; overflow: hidden; border-radius: 20px; }
.hero__foto { position: absolute; inset: 0; width: 100%; height: 100%; object-fit: cover; }

@media (min-width: 900px) {
  .hero { grid-template-columns: 1fr 1fr; gap: var(--space-6); }
  .hero__judul { font-size: 3rem; }
}
</style>