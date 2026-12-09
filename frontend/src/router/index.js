// daftar halaman (route). semua view di-import lazy (() => import(...)) supaya
// tiap halaman jadi file terpisah dan baru diunduh pas dibuka.
//
// meta yang dipakai:
//  - title : judul tab browser
//  - blank : true = halaman tanpa navbar & footer (login, daftar)
//  - auth  : true = harus login dulu, kalau belum diarahkan ke /login
// fitur premium (cek keaslian, link sesi mentor) nggak dikunci di sini, tapi di komponen PremiumGate,
// supaya user gratis tetap bisa lihat halamannya dan diajak berlangganan.
import { createRouter, createWebHistory } from 'vue-router'
import { useAuth } from '../composables/useAuth'

const routes = [
  { path: '/', name: 'dashboard', component: () => import('../views/DashboardView.vue'), meta: { title: 'Dashboard' } },

  { path: '/lomba', name: 'lomba', component: () => import('../views/program/LombaListView.vue'), meta: { title: 'Lomba' } },
  { path: '/beasiswa', name: 'beasiswa', component: () => import('../views/program/BeasiswaListView.vue'), meta: { title: 'Beasiswa' } },
  {
    path: '/lomba/:id', name: 'lomba-detail',
    component: () => import('../views/program/ProgramDetailView.vue'),
    props: (r) => ({ id: Number(r.params.id), kategori: 'lomba' }),
    meta: { title: 'Detail Lomba' },
  },
  {
    path: '/beasiswa/:id', name: 'beasiswa-detail',
    component: () => import('../views/program/ProgramDetailView.vue'),
    props: (r) => ({ id: Number(r.params.id), kategori: 'beasiswa' }),
    meta: { title: 'Detail Beasiswa' },
  },

  { path: '/edukasi', name: 'edukasi', component: () => import('../views/EdukasiView.vue'), meta: { title: 'Edukasi Anti-Scam' } },
  { path: '/cek-keaslian', name: 'cek-keaslian', component: () => import('../views/CekKeaslianView.vue'), meta: { title: 'Cek Keaslian' } },

  { path: '/mentorship', name: 'mentorship', component: () => import('../views/mentor/MentorListView.vue'), meta: { title: 'Mentorship' } },
  {
    path: '/mentorship/:id', name: 'mentor-detail',
    component: () => import('../views/mentor/MentorDetailView.vue'),
    props: (r) => ({ id: Number(r.params.id) }),
    meta: { title: 'Jadwalkan Sesi' },
  },

  { path: '/paket', name: 'paket', component: () => import('../views/PaketView.vue'), meta: { title: 'Pilih Paket' } },
  {
    path: '/pembayaran/:paketId', name: 'pembayaran',
    component: () => import('../views/PembayaranView.vue'),
    props: true,
    meta: { title: 'Pembayaran', auth: true },
  },
  { path: '/profil', name: 'profil', component: () => import('../views/ProfilView.vue'), meta: { title: 'Profil', auth: true } },

  { path: '/login', name: 'login', component: () => import('../views/auth/LoginView.vue'), meta: { title: 'Masuk', blank: true } },
  { path: '/daftar', name: 'daftar', component: () => import('../views/auth/RegisterView.vue'), meta: { title: 'Daftar', blank: true } },

  { path: '/:pathMatch(.*)*', name: 'not-found', component: () => import('../views/NotFoundView.vue'), meta: { title: 'Tidak ditemukan' } },
]

const router = createRouter({
  // BASE_URL dari Vite, biar tetap jalan kalau situs di-deploy di subfolder
  history: createWebHistory(import.meta.env.BASE_URL),
  routes,
  scrollBehavior: () => ({ top: 0 }),
})

// penjaga halaman: yang butuh login dilempar ke /login, abis login balik ke halaman tujuan
router.beforeEach((to) => {
  const { sudahLogin } = useAuth()
  if (to.meta.auth && !sudahLogin.value) {
    return { name: 'login', query: { redirect: to.fullPath } }
  }
})

router.afterEach((to) => {
  document.title = (to.meta.title ? to.meta.title + ' | ' : '') + 'Scholampia'
})

export default router
