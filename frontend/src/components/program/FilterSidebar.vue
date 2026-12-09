<script setup>
// panel filter di samping katalog. isinya digenerate dari config (config/filter.js),
// jadi komponen yang sama dipakai buat beasiswa dan lomba walau pilihan filternya beda.
// komponen ini nggak nyimpen state sendiri: dia cuma nampilin `pilihan` dan ngirim event.
import { ref } from 'vue'

defineProps({
  grup: { type: Array, required: true }, // dari FILTER_BEASISWA / FILTER_LOMBA
  pilihan: { type: Object, required: true }, // { key: [nilai yang dicentang] }
  adaFilter: Boolean,
})
const emit = defineEmits(['toggle', 'reset'])

// di hp panel filter bisa dilipat biar daftar programnya nggak kedorong jauh ke bawah
const buka = ref(false)
</script>

<template>
  <aside class="filter card">
    <button class="filter__kepala" type="button" :aria-expanded="buka" @click="buka = !buka">
      <h2 class="filter__judul">Filter</h2>
      <span class="filter__tanda" aria-hidden="true">{{ buka ? '−' : '+' }}</span>
    </button>

    <div class="filter__isi" :class="{ 'is-buka': buka }">
      <fieldset v-for="g in grup" :key="g.key" class="filter__grup">
        <legend>{{ g.label }}</legend>
        <label v-for="o in g.opsi" :key="o.value" class="filter__opsi">
          <input
            type="checkbox"
            :checked="pilihan[g.key].includes(o.value)"
            @change="emit('toggle', g.key, o.value)"
          />
          <span>{{ o.label }}</span>
        </label>
      </fieldset>

      <button v-if="adaFilter" type="button" class="btn btn-outline" @click="emit('reset')">Reset filter</button>
    </div>
  </aside>
</template>

<style scoped>
.filter { padding: var(--space-4) var(--space-5); }
.filter__kepala { display: flex; justify-content: space-between; align-items: center; width: 100%; padding: 0; background: none; border: 0; font: inherit; color: inherit; cursor: pointer; }
.filter__judul { margin: 0; font-size: 1.35rem; }
.filter__tanda { font-size: 1.5rem; }
.filter__isi { display: none; margin-top: var(--space-3); }
.filter__isi.is-buka { display: block; }
.filter__grup { margin: 0 0 var(--space-3); padding: 0; border: 0; }
.filter__grup legend { padding: 0; margin-bottom: var(--space-2); font-size: 1.05rem; font-weight: 500; }
.filter__opsi { display: flex; align-items: center; gap: var(--space-3); padding: 0.2rem 0; cursor: pointer; }

/* checkbox dibuat sendiri (kotak membulat) supaya mirip prototipe */
.filter__opsi input { appearance: none; flex: none; width: 22px; height: 22px; margin: 0; border: 2px solid var(--c-navy); border-radius: 6px; background: #fff; cursor: pointer; }
.filter__opsi input:checked { background: var(--c-navy) url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'%3E%3Cpath d='M3 8.5l3.2 3L13 4.5' fill='none' stroke='white' stroke-width='2.2' stroke-linecap='round' stroke-linejoin='round'/%3E%3C/svg%3E") center / 80% no-repeat; }

/* desktop: panel selalu terbuka, tombol lipat dimatiin */
@media (min-width: 900px) {
  .filter__kepala { pointer-events: none; }
  .filter__tanda { display: none; }
  .filter__isi { display: block; }
}
</style>
