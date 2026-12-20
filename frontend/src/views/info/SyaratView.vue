<script setup>
// halaman Syarat dan Ketentuan. isinya dari public/data/legal.json (kunci "syarat"), dirender TocLayout.
// kalau pasal diubah, cukup edit JSON-nya.
import { useAsync } from '../../composables/useAsync'
import { ambilLegal } from '../../services/infoService'
import DataState from '../../components/ui/DataState.vue'
import TocLayout from '../../components/info/TocLayout.vue'

const { data, loading, error, muat } = useAsync(() => ambilLegal('syarat'))
</script>

<template>
  <DataState v-if="loading || error || !data" :loading="loading" :error="error" :kosong="!data" pesan-kosong="Halaman tidak ditemukan." @ulang="muat" />
  <TocLayout v-else :judul="data.judul" :sub="data.sub" :bagian="data.bagian" />
</template>
