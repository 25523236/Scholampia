<script setup>
// timeline tahapan program (tabel dua kolom: tahap dan waktu). dipakai di halaman detail.
defineProps({
  timeline: { type: Array, required: true }, // [{ tahap, waktu }]
})
</script>

<template>
  <ol class="timeline">
    <li v-for="(t, i) in timeline" :key="i" class="timeline__item">
      <span class="timeline__titik" aria-hidden="true"></span>
      <div>
        <p class="timeline__tahap">{{ t.tahap }}</p>
        <p class="timeline__waktu">{{ t.waktu }}</p>
      </div>
    </li>
  </ol>
</template>

<style scoped>
.timeline { margin: 0; padding: 0; list-style: none; }
.timeline__item { position: relative; display: flex; gap: var(--space-3); padding-bottom: var(--space-3); }
/* garis vertikal penghubung antar titik */
.timeline__item:not(:last-child)::before { content: ''; position: absolute; left: 5px; top: 14px; bottom: 0; width: 2px; background: var(--c-border); }
.timeline__titik { flex: none; width: 12px; height: 12px; margin-top: 5px; background: var(--c-navy); border-radius: 50%; }
.timeline__tahap { margin: 0; font-weight: 600; }
.timeline__waktu { margin: 0; color: var(--c-muted); font-size: 0.9rem; }
</style>
