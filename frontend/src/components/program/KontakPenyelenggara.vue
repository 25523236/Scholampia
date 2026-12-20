<script setup>
// kartu "Kontak resmi penyelenggara". cuma nampilin yang memang dipublikasikan lembaganya.
// field yang kosong (null) nggak ditampilin, dan kalau semuanya kosong muncul keterangan.
import { computed } from 'vue'

const props = defineProps({
  penyelenggara: { type: Object, required: true },
  kontak: { type: Object, default: () => ({}) }, // kontak khusus program (program.kontak)
})

// website di data kadang tanpa "https://", dibenerin di sini biar link-nya bisa diklik
const urlWebsite = computed(() => {
  const w = props.kontak.website || props.penyelenggara.website
  if (!w) return null
  return /^https?:\/\//.test(w) ? w : 'https://' + w
})
const email = computed(() => props.kontak.email || props.penyelenggara.email)
const telepon = computed(() => props.kontak.telepon_wa || props.penyelenggara.kontak)
const sosmed = computed(() => props.kontak.instagram || props.penyelenggara.sosmed)
const alamat = computed(() => props.kontak.alamat || props.penyelenggara.alamat)
const adaKontak = computed(() => urlWebsite.value || email.value || telepon.value || sosmed.value || alamat.value)
</script>

<template>
  <section class="card">
    <h2 class="card-title">Kontak resmi penyelenggara</h2>
    <ul class="kontak">
      <li><strong>{{ penyelenggara.nama }}</strong></li>
      <li v-if="urlWebsite"><span class="k">Website</span><a class="link" :href="urlWebsite" target="_blank" rel="noopener noreferrer">{{ urlWebsite }}</a></li>
      <li v-if="email"><span class="k">Email</span><a class="link" :href="'mailto:' + email">{{ email }}</a></li>
      <li v-if="telepon"><span class="k">Telepon / WA</span>{{ telepon }}</li>
      <li v-if="sosmed"><span class="k">Instagram</span>{{ sosmed }}</li>
      <li v-if="alamat"><span class="k">Alamat</span>{{ alamat }}</li>
    </ul>
    <p v-if="!adaKontak" class="hint-text">Belum ada kontak resmi yang dipublikasikan. Cek situs resmi penyelenggara.</p>
  </section>
</template>

<style scoped>
.kontak { display: grid; gap: var(--space-3); margin: 0; padding: 0; list-style: none; overflow-wrap: anywhere; }
.k { display: block; color: var(--c-muted); font-size: 0.75rem; }
</style>
