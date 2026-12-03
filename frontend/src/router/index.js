import { createRouter, createWebHistory } from 'vue-router'

const routes = [
  { path: '/', name: 'dashboard', component: () => import('../views/DashboardView.vue') },

  { path: '/lomba', name: 'lomba', component: () => import('../views/program/LombaListView.vue') },
  { path: '/beasiswa', name: 'beasiswa', component: () => import('../views/program/BeasiswaListView.vue') },
  {
    path: '/lomba/:id', name: 'lomba-detail',
    component: () => import('../views/program/ProgramDetailView.vue'),
    props: (r) => ({ id: Number(r.params.id), kategori: 'lomba' }),
  },
  {
    path: '/beasiswa/:id', name: 'beasiswa-detail',
    component: () => import('../views/program/ProgramDetailView.vue'),
    props: (r) => ({ id: Number(r.params.id), kategori: 'beasiswa' }),
  },

  { path: '/edukasi', name: 'edukasi', component: () => import('../views/EdukasiView.vue') },
  { path: '/cek-keaslian', name: 'cek-keaslian', component: () => import('../views/CekKeaslianView.vue'), meta: { premium: true } },

  { path: '/mentorship', name: 'mentorship', component: () => import('../views/mentor/MentorListView.vue') },
  { path: '/mentorship/:id', name: 'mentor-detail', component: () => import('../views/mentor/MentorDetailView.vue'), props: (r) => ({ id: Number(r.params.id) }) },

  { path: '/paket', name: 'paket', component: () => import('../views/PaketView.vue') },
  { path: '/pembayaran/:paketId', name: 'pembayaran', component: () => import('../views/PembayaranView.vue'), props: true },
  { path: '/profil', name: 'profil', component: () => import('../views/ProfilView.vue'), meta: { auth: true } },

  { path: '/login', name: 'login', component: () => import('../views/auth/LoginView.vue'), meta: { blank: true } },
  { path: '/daftar', name: 'daftar', component: () => import('../views/auth/RegisterView.vue'), meta: { blank: true } },
  { path: '/lupa-sandi', name: 'lupa-sandi', component: () => import('../views/auth/ForgotPasswordView.vue'), meta: { blank: true } },

  { path: '/:pathMatch(.*)*', name: 'not-found', component: () => import('../views/NotFoundView.vue') },
]

export default createRouter({
  history: createWebHistory(),
  routes,
  scrollBehavior: () => ({ top: 0 }),
})