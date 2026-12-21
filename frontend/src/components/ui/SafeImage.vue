<script setup>
// <img> yang nggak jelek kalau file gambarnya belum ada / gagal dimuat:
// otomatis ganti ke gambar pengganti. jadi data JSON boleh duluan nulis path gambar
// walau fotonya belum kamu taruh di public/assets/img/.
import { computed, ref, watch } from 'vue'
import { assetUrl } from '../../utils/format'

const props = defineProps({
  src: { type: String, default: null },
  alt: { type: String, default: '' },
  // gambar pengganti: poster (kotak lebar) atau avatar (bulat)
  jenis: { type: String, default: 'poster' }, // 'poster' | 'avatar'
})

const gagal = ref(false)
watch(() => props.src, () => (gagal.value = false))

const pengganti = computed(() =>
  props.jenis === 'avatar' ? 'assets/img/placeholder-avatar.svg' : 'assets/img/placeholder-poster.svg',
)
const dipakaiPengganti = computed(() => gagal.value || !props.src)
const url = computed(() => assetUrl(dipakaiPengganti.value ? pengganti.value : props.src))
</script>

<template>
  <!-- class is-pengganti dipakai CSS induk kalau mau ngatur tampilan gambar pengganti secara khusus -->
  <img :src="url" :alt="alt" loading="lazy" decoding="async" :class="{ 'is-pengganti': dipakaiPengganti }" @error="gagal = true" />
</template>
