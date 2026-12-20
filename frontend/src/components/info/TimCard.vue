<script setup>
// kartu satu anggota tim (foto, nama, NIM, peran). foto belum ada -> otomatis avatar pengganti (SafeImage).
import SafeImage from '../ui/SafeImage.vue'

defineProps({
  anggota: { type: Object, required: true }, // { nama, nim, peran, foto }
})
</script>

<template>
  <article class="card tim">
    <SafeImage class="tim__foto" :src="anggota.foto" jenis="avatar" :alt="'Foto ' + anggota.nama" />
    <h3 class="tim__nama">{{ anggota.nama }}</h3>
    <p class="tim__nim">{{ anggota.nim }}</p>
    <p class="tim__peran">{{ anggota.peran }}</p>
  </article>
</template>

<style scoped>
.tim { display: grid; justify-items: center; gap: var(--space-1); text-align: center; }
.tim__foto { width: 96px; height: 96px; object-fit: cover; border-radius: 50%; background: var(--c-soft-blue); }
.tim__nama { margin: var(--space-2) 0 0; font-size: 1rem; overflow-wrap: anywhere; }
.tim__nim { margin: 0; font-size: 0.85rem; color: var(--c-muted); }
.tim__peran { margin: 0; font-size: 0.85rem; font-weight: 600; }
</style>
