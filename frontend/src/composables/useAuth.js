// state login + langganan, dipakai di navbar, router, profil, paket, dll.
// proyek ini nggak pakai Pinia, jadi state-nya ditaruh di level modul (satu objek yang dibagi semua
// komponen yang manggil useAuth()) lalu disimpan ke localStorage biar nggak hilang pas refresh.
//
// !! INI SEMENTARA !!  belum ada backend, jadi:
//  - password nggak disimpan dan nggak dicek beneran (cuma dicek panjangnya)
//  - akun disimpan di browser, bukan database
// nanti diganti ke PHP session + password_hash (materi P24). pas itu, cukup ubah isi fungsi di file ini.
import { computed, reactive } from 'vue'
import { tanggalSetelahHari } from '../utils/format'

const KUNCI_USER = 'scholampia_user'
const KUNCI_AKUN = 'scholampia_akun'

// dua akun contoh buat ngetes tampilan gratis vs premium (password bebas, minimal 6 karakter)
const AKUN_DEMO = [
  { email: 'gratis@scholampia.id', nama: 'Pengguna Gratis', jenjang: 'D4/S1', paketId: 1, paketBerakhir: null },
  { email: 'premium@scholampia.id', nama: 'Pengguna Premium', jenjang: 'D4/S1', paketId: 3, paketBerakhir: '2027-06-01' },
]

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

const state = reactive({ user: baca(KUNCI_USER, null) })

const semuaAkun = () => [...AKUN_DEMO, ...baca(KUNCI_AKUN, [])]

function simpanUser(user) {
  state.user = user
  tulis(KUNCI_USER, user)
  // akun buatan sendiri juga di-update di daftar akun (akun demo nggak disimpan)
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

  function masuk(email, sandi) {
    const akun = semuaAkun().find((a) => a.email === email.trim().toLowerCase())
    if (!akun) return { ok: false, pesan: 'Email belum terdaftar.' }
    if (sandi.length < 6) return { ok: false, pesan: 'Kata sandi minimal 6 karakter.' }
    // akun buatan sendiri: sandinya dicek beneran. akun demo: bebas (minimal 6 karakter)
    if (akun.sandi && akun.sandi !== sandi) return { ok: false, pesan: 'Kata sandi salah.' }
    simpanUser(akun)
    return { ok: true }
  }

  function daftar({ nama, email, jenjang, sandi }) {
    const emailRapi = email.trim().toLowerCase()
    if (semuaAkun().some((a) => a.email === emailRapi)) return { ok: false, pesan: 'Email sudah terdaftar.' }
    // !! sandi disimpan polos di localStorage cuma buat simulasi. di backend nanti pakai password_hash()
    const akunBaru = { email: emailRapi, nama: nama.trim(), jenjang, sandi, paketId: 1, paketBerakhir: null }
    tulis(KUNCI_AKUN, [...baca(KUNCI_AKUN, []), akunBaru])
    simpanUser(akunBaru)
    return { ok: true }
  }

  function keluar() {
    state.user = null
    try {
      localStorage.removeItem(KUNCI_USER)
    } catch {
      /* abaikan */
    }
  }

  function simpanProfil({ nama, email, jenjang }) {
    simpanUser({ ...state.user, nama: nama.trim(), email: email.trim().toLowerCase(), jenjang })
  }

  // ganti kata sandi: wajib isi sandi lama dulu. akun demo nggak punya sandi tersimpan, jadi sandi lamanya bebas (min. 6)
  function gantiSandi(lama, baru) {
    const akun = state.user
    if (lama.length < 6 || (akun.sandi && akun.sandi !== lama)) return { ok: false, pesan: 'Kata sandi lama salah.' }
    if (baru.length < 8) return { ok: false, pesan: 'Kata sandi baru minimal 8 karakter.' }
    if (baru === lama) return { ok: false, pesan: 'Kata sandi baru harus berbeda dari yang lama.' }
    simpanUser({ ...akun, sandi: baru })
    return { ok: true }
  }

  // dipanggil setelah pembayaran berhasil (sementara: simulasi)
  function aktifkanPremium(paket) {
    simpanUser({ ...state.user, paketId: paket.id, paketBerakhir: tanggalSetelahHari(paket.durasiHari) })
  }

  return {
    user: computed(() => state.user),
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
