// state login + langganan, dipakai di navbar, router, profil, paket, dll.
// proyek ini nggak pakai Pinia, jadi state-nya ditaruh di level modul (satu objek yang dibagi semua
// komponen yang manggil useAuth()) lalu disimpan ke localStorage biar nggak hilang pas refresh.
import { computed, reactive } from 'vue'
import { tanggalSetelahHari } from '../utils/format'

const KUNCI_USER = 'scholampia_user'
const KUNCI_AKUN = 'scholampia_akun'

// localStorage bisa error (mode private, penuh, dll) jadi dibungkus try/catch
function baca(kunci, cadangan) {
  try {
    const mentah = localStorage.getItem(kunci)
    return mentah ? JSON.parse(mentah) : cadangan
  } catch {
    return cadangan
  }
}
function tulis(kunci, nilai) {
  try {
    localStorage.setItem(kunci, JSON.stringify(nilai))
  } catch {
    /* abaikan, state tetap jalan di memori */
  }
}

const state = reactive({ user: baca(KUNCI_USER, null), foto: null })

// foto profil disimpan per akun di localStorage (kuncinya ikut id user), jadi cuma tersimpan di browser ini.
// isinya bisa path avatar bawaan ("assets/img/avatar/...") atau data URL dari foto yang diupload.
const kunciFoto = (id) => `scholampia_foto_${id}`
function muatFoto() {
  state.foto = state.user ? baca(kunciFoto(state.user.id), null) : null
}
muatFoto() // dipanggil sekali pas modul pertama kali dimuat (refresh halaman)

function simpanUser(user) {
  state.user = user
  tulis(KUNCI_USER, user)
  muatFoto() // ganti akun -> foto ikut ganti
  const buatan = baca(KUNCI_AKUN, [])
  const idx = buatan.findIndex((a) => a.email === user.email)
  if (idx !== -1) {
    buatan[idx] = user
    tulis(KUNCI_AKUN, buatan)
  }
}

export function useAuth() {
  const sudahLogin = computed(() => state.user !== null)

  // premium = punya paket selain gratis (id 1) dan belum kedaluwarsa
  const isPremium = computed(() => {
    const u = state.user
    if (!u || u.paketId <= 1) return false
    return !u.paketBerakhir || u.paketBerakhir >= tanggalSetelahHari(0)
  })

  const paketAktifId = computed(() => (isPremium.value ? state.user.paketId : 1))

  async function masuk(email, sandi) {
    const apiUrl = import.meta.env.VITE_API_URL || 'http://localhost/scholampia/backend/api'
    try {
      const res = await fetch(`${apiUrl}/login.php`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ email: email.trim(), password: sandi }),
      })
      const data = await res.json()

      if (!res.ok || data.status !== 'ok') {
        return { ok: false, pesan: data.pesan || 'Gagal masuk.' }
      }

      const u = data.user
      const isPrem = u.status_langganan === 'Premium aktif'
      simpanUser({
        ...u,
        paketId: isPrem ? 3 : 1,
        paketBerakhir: u.berakhir_langganan || null,
      })

      return { ok: true }
    } catch {
      return { ok: false, pesan: 'Tidak dapat terhubung ke server backend.' }
    }
  }

  async function daftar({ nama, email, jenjang, sandi }) {
    const apiUrl = import.meta.env.VITE_API_URL || 'http://localhost/scholampia/backend/api'
    try {
      const res = await fetch(`${apiUrl}/register.php`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          nama: nama.trim(),
          email: email.trim().toLowerCase(),
          jenjang,
          password: sandi,
        }),
      })
      const data = await res.json()

      if (!res.ok || data.status !== 'ok') {
        return { ok: false, pesan: data.pesan || 'Gagal mendaftar.' }
      }

      const u = data.user
      simpanUser({
        ...u,
        paketId: 1,
        paketBerakhir: null,
      })

      return { ok: true }
    } catch {
      return { ok: false, pesan: 'Tidak dapat terhubung ke server backend.' }
    }
  }

  // simpan foto pilihan (path avatar bawaan atau data URL); null = balik ke foto default
  function simpanFoto(nilai) {
    if (!state.user) return
    state.foto = nilai
    if (nilai) tulis(kunciFoto(state.user.id), nilai)
    else {
      try {
        localStorage.removeItem(kunciFoto(state.user.id))
      } catch {
        /* abaikan */
      }
    }
  }

  function keluar() {
    state.user = null
    state.foto = null
    try {
      localStorage.removeItem(KUNCI_USER)
    } catch {
      /* abaikan */
    }
  }

  async function simpanProfil({ nama, email, jenjang }) {
    const apiUrl = import.meta.env.VITE_API_URL || 'http://localhost/scholampia/backend/api'
    try {
      const res = await fetch(`${apiUrl}/update_profil.php`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          id: state.user.id,
          nama: nama.trim(),
          email: email.trim().toLowerCase(),
          jenjang,
        }),
      })
      const data = await res.json()

      if (!res.ok || data.status !== 'ok') {
        return { ok: false, pesan: data.pesan || 'Gagal menyimpan profil.' }
      }

      simpanUser({
        ...state.user,
        nama: data.user.nama,
        email: data.user.email,
        jenjang: data.user.jenjang,
      })
      return { ok: true }
    } catch {
      return { ok: false, pesan: 'Tidak dapat terhubung ke server backend.' }
    }
  }

  async function gantiSandi(lama, baru) {
    const apiUrl = import.meta.env.VITE_API_URL || 'http://localhost/scholampia/backend/api'
    try {
      const res = await fetch(`${apiUrl}/ganti_sandi.php`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          id: state.user.id,
          lama,
          baru,
        }),
      })
      const data = await res.json()

      if (!res.ok || data.status !== 'ok') {
        return { ok: false, pesan: data.pesan || 'Gagal mengganti kata sandi.' }
      }

      return { ok: true }
    } catch {
      return { ok: false, pesan: 'Tidak dapat terhubung ke server backend.' }
    }
  }

  // dipanggil setelah pembayaran berhasil (sementara: simulasi)
  function aktifkanPremium(paket) {
    simpanUser({ ...state.user, paketId: paket.id, paketBerakhir: tanggalSetelahHari(paket.durasiHari) })
  }

  return {
    user: computed(() => state.user),
    foto: computed(() => state.foto),
    simpanFoto,
    sudahLogin,
    isPremium,
    paketAktifId,
    masuk,
    daftar,
    keluar,
    simpanProfil,
    gantiSandi,
    aktifkanPremium,
  }
}