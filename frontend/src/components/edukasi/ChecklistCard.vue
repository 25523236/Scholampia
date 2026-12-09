<script setup>
// "Checklist sebelum mendaftar". centangnya cuma buat bantu user mikir (nggak disimpan).
// kalau semua udah dicentang, muncul pesan semangat; tombol di bawah ngarahin ke Cek Keaslian.
import { computed, ref } from 'vue'

const props = defineProps({
  items: { type: Array, required: true }, // array string
})

const tercentang = ref([]) // isinya index item yang dicentang
const semuaBeres = computed(() => tercentang.value.length === props.items.length)
</script>

<template>
  <section class="card">
    <h2 class="card-title">Checklist sebelum mendaftar</h2>
    <ul class="cek">
      <li v-for="(item, i) in items" :key="item">
        <label class="cek__baris">
          <input v-model="tercentang" type="checkbox" :value="i" />
          <span>{{ item }}</span>
        </label>
      </li>
    </ul>
    <p v-if="semuaBeres" class="cek__beres" role="status">
      Semua poin terpenuhi. Tetap cek kanal resmi penyelenggara sebelum membayar atau mengirim data.
    </p>
    <RouterLink to="/cek-keaslian" class="btn btn-primary">Cek dengan AI</RouterLink>
  </section>
</template>

<style scoped>
.cek { display: grid; gap: var(--space-2); margin: 0 0 var(--space-4); padding: 0; list-style: none; }
.cek__baris { display: flex; align-items: center; gap: var(--space-3); cursor: pointer; }
.cek__baris input { appearance: none; flex: none; width: 22px; height: 22px; margin: 0; border: 2px solid var(--c-navy); border-radius: 6px; background: #fff; cursor: pointer; }
.cek__baris input:checked { background: var(--c-navy) url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'%3E%3Cpath d='M3 8.5l3.2 3L13 4.5' fill='none' stroke='white' stroke-width='2.2' stroke-linecap='round' stroke-linejoin='round'/%3E%3C/svg%3E") center / 80% no-repeat; }
.cek__beres { margin: 0 0 var(--space-4); color: #0d4a14; font-weight: 500; }
</style>
