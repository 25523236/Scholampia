<script setup>
// deretan tombol pil buat milih satu pilihan (Semua / Beasiswa / Lomba, atau filter peran mentor).
// dipakai pakai v-model: <ChipFilter v-model="pilihan" :opsi="[['semua', 'Semua'], ['lomba', 'Lomba']]" />
defineProps({
  opsi: { type: Array, required: true }, // [[nilai, tulisan], ...]
  modelValue: { type: String, required: true },
  label: { type: String, default: 'Filter' }, // dibaca screen reader
})
defineEmits(['update:modelValue'])
</script>

<template>
  <div class="chip-filter" role="group" :aria-label="label">
    <button
      v-for="[nilai, teks] in opsi"
      :key="nilai"
      type="button"
      class="chip-filter__item"
      :class="{ 'is-aktif': modelValue === nilai }"
      :aria-pressed="modelValue === nilai"
      @click="$emit('update:modelValue', nilai)"
    >{{ teks }}</button>
  </div>
</template>

<style scoped>
.chip-filter { display: flex; flex-wrap: wrap; gap: var(--space-2); }
.chip-filter__item { padding: 0.35rem 1rem; font: inherit; font-size: 0.9rem; font-weight: 500; background: #fff; border: 1px solid var(--c-navy); border-radius: var(--radius-pill); cursor: pointer; }
.chip-filter__item.is-aktif { color: #fff; background: var(--c-navy); }
</style>
