<script setup>
// halaman baca satu artikel (/edukasi/:id). isi artikel = array paragraf di edukasi.json.
// kalau id nggak ketemu, tampil pesan "nggak ditemukan" (lewat DataState).
import { computed } from 'vue'
import { useAsync } from '../../composables/useAsync'
import { ambilArtikelById } from '../../services/edukasiService'
import { WARNA_ARTIKEL } from '../../config/label'
import BackLink from '../../components/ui/BackLink.vue'
import DataState from '../../components/ui/DataState.vue'

const props = defineProps({
  id: { type: Number, required: true }, // id artikel di edukasi.json berupa angka
})

// id berubah (misal klik artikel lain) -> data diambil ulang otomatis
const { data: artikel, loading, error, muat } = useAsync(() => ambilArtikelById(props.id), () => props.id)
const warna = computed(() => WARNA_ARTIKEL[artikel.value?.kategori] ?? 'badge-blue')
</script>

<template>
  <section class="container page">
    <BackLink fallback="/edukasi" label="Kembali ke edukasi" />

    <DataState :loading="loading" :error="error" :kosong="!artikel" pesan-kosong="Artikel tidak ditemukan." @ulang="muat">
      <article v-if="artikel" class="isi">
        <span class="badge" :class="warna">{{ artikel.kategori }}</span>
        <h1 class="isi__judul">{{ artikel.judul }}</h1>
        <small class="isi__menit">{{ artikel.menitBaca }} menit baca</small>
        <p v-for="(p, i) in artikel.isi" :key="i" class="isi__p">{{ p }}</p>
      </article>
    </DataState>
  </section>
</template>

<style scoped>
.isi { display: grid; gap: var(--space-3); max-width: 70ch; margin-inline: auto; justify-items: start; }
.isi__judul { margin: 0; font-size: 1.9rem; line-height: 1.25; }
.isi__menit { color: var(--c-muted); }
.isi__p { margin: 0; line-height: 1.7; }
</style>
