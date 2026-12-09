// pembungkus buat ambil data async (fetch) dengan state loading / error.
// dipakai di view: const { data, loading, error, muat } = useAsync(() => ambilProgram('lomba'))
// kalau parameter ke-2 diisi (misal () => props.id), data otomatis diambil ulang pas nilainya berubah.
import { ref, watch } from 'vue'

export function useAsync(ambil, pantau = null) {
  const data = ref(null)
  const loading = ref(true)
  const error = ref(null)

  async function muat() {
    loading.value = true
    error.value = null
    try {
      data.value = await ambil()
    } catch (e) {
      error.value = e.message || 'Gagal memuat data.'
    } finally {
      loading.value = false
    }
  }

  muat()
  if (pantau) watch(pantau, muat)

  return { data, loading, error, muat }
}
