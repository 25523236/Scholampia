<script setup>
import { computed, onMounted, ref, watch } from 'vue'
import { ambilDaftarEdukasi } from '../services/edukasiService'
import { assetUrl, formatTanggal } from '../utils/format'

const kategoriAktif = ref('Semua')
const kataKunci = ref('')
const daftarArtikel = ref([])
const artikelTerpilih = ref(null)
const loading = ref(false)
const errorMsg = ref('')

const posterAsliGagal = ref(false)
const posterPalsuGagal = ref(false)

const tandaBahayaUtama = [
  'Diminta biaya pendaftaran atau biaya admin',
  'Sertifikat atau hadiah mewajibkan membayar',
  'Jumlah pemenang tidak masuk akal',
  'Paksa tag, share, dan ajak banyak orang',
  'Penyelenggara dan kontak tidak jelas',
]

const limaCiriPenipuan = [
  {
    nomor: 1,
    judul: 'Pungutan biaya ilegal',
    deskripsi: 'Permintaan biaya kuis atau meminta biaya administrasi atau transfer ke rekening pribadi.',
    contoh: '“Biaya administrasi Rp 50.000, dikirimkan sebelum seleksi”',
  },
  {
    nomor: 2,
    judul: 'Sertifikat berbayar',
    deskripsi: 'Kewajiban membayar biaya untuk mengklaim sertifikat atau piagam.',
    contoh: '“Sertifikat hanya Rp 75.000”',
  },
  {
    nomor: 3,
    judul: 'Pemenang tidak wajar',
    deskripsi: 'Jumlah pemenang terlalu banyak atau pemenangnya sering tidak jelas atau fiktif.',
    contoh: '“300 pemenang, semua pasti dapat hadiah”',
  },
  {
    nomor: 4,
    judul: 'Mengejar engagement',
    deskripsi: 'Syarat wajib follow, like, dan share secara berlebihan demi mendapat pengikut.',
    contoh: '“Tag 20 teman dan share ke 10 grup”',
  },
  {
    nomor: 5,
    judul: 'Penyelenggara tidak jelas',
    deskripsi: 'Tidak ada profil, kontak resmi, atau rekam jejak yang bisa dicek.',
    contoh: '“Hubungi admin lewat WhatsApp pribadi”',
  },
]

const poinPosterAsli = [
  { judul: 'Penyelenggara jelas', deskripsi: 'Nama dan logo lembaga resmi tercantum dan bisa dicek di situs resminya.' },
  { judul: 'Syarat dan seleksi transparan', deskripsi: 'Alur seleksi, ketentuan teknis, serta jadwal penilaian tertulis jelas.' },
  { judul: 'Timeline lengkap', deskripsi: 'Tanggal pendaftaran, seleksi, wawancara, dan pengumuman tersusun rinci.' },
  { judul: 'Domain resmi dan gratis', deskripsi: 'Tautan berdomain .go.id/.ac.id/resmi tanpa biaya pendaftaran.' },
]

const poinPosterPalsu = [
  { judul: 'Penyelenggara tidak jelas', deskripsi: 'Logo disusun ulang dan nama yayasan tidak bisa diverifikasi.' },
  { judul: 'Janji tidak masuk akal', deskripsi: 'Pasti lolos tanpa seleksi dan nominal bantuan terlalu besar.' },
  { judul: 'Minta biaya dan data sensitif', deskripsi: 'Biaya admin, foto KTP, dan data rekening diminta di awal.' },
  { judul: 'Link gratisan dan kontak pribadi', deskripsi: 'Domain gratis, WhatsApp admin, dan email pribadi.' },
]

const kategoriList = ['Semua', 'Beasiswa', 'Lomba', 'Keamanan Akun', 'Umum']

const kategoriTersedia = computed(() => {
  const dariData = daftarArtikel.value.map((a) => a.kategori).filter(Boolean)
  return Array.from(new Set([...kategoriList, ...dariData]))
})

const artikelUnggulan = computed(() => daftarArtikel.value[0] || null)
const artikelTerbaru = computed(() => daftarArtikel.value.slice(1))

const posterAsliSrc = computed(() => assetUrl('assets/img/edukasi/poster-asli.png'))
const posterPalsuSrc = computed(() => assetUrl('assets/img/edukasi/poster-palsu.png'))

async function muatEdukasi() {
  loading.value = true
  errorMsg.value = ''
  try {
    const hasil = await ambilDaftarEdukasi({
      kategori: kategoriAktif.value,
      q: kataKunci.value,
    })
    daftarArtikel.value = hasil
    if (artikelTerpilih.value) {
      artikelTerpilih.value = hasil.find((a) => a.id === artikelTerpilih.value.id) || null
    }
  } catch (err) {
    errorMsg.value = err?.message || 'Gagal memuat pusat edukasi.'
  } finally {
    loading.value = false
  }
}

function bukaArtikel(item) {
  artikelTerpilih.value = item
}

function tutupArtikel() {
  artikelTerpilih.value = null
}

watch(kategoriAktif, () => {
  muatEdukasi()
})

let timerCari = null
watch(kataKunci, () => {
  clearTimeout(timerCari)
  timerCari = setTimeout(() => {
    muatEdukasi()
  }, 250)
})

onMounted(muatEdukasi)
</script>

<template>
  <section class="container page edukasi-page">
    <!-- Hero + 5 Tanda Bahaya Utama -->
    <div class="hero-grid">
      <div class="hero-copy">
        <p class="eyebrow">PUSAT EDUKASI</p>
        <h1 class="hero-title">Kenali penipuan lomba dan beasiswa sebelum kamu mendaftar</h1>
        <p class="hero-sub">
          Pelajari ciri-ciri yang perlu diwaspadai, lihat contoh poster asli dan palsu, lalu cek programmu dengan lebih mudah.
        </p>
        <div class="hero-actions">
          <RouterLink to="/cek-keaslian" class="btn btn-outline">Cek dengan AI</RouterLink>
        </div>
      </div>

      <aside class="bahaya-card" aria-label="5 tanda bahaya utama">
        <div class="bahaya-card__head">
          <span class="bahaya-tag">Waspada</span>
          <h2>5 tanda bahaya utama</h2>
        </div>
        <ul class="bahaya-list">
          <li v-for="tanda in tandaBahayaUtama" :key="tanda">
            <span class="dot" aria-hidden="true">!</span>
            <span>{{ tanda }}</span>
          </li>
        </ul>
      </aside>
    </div>

    <!-- Lima Ciri Penipuan -->
    <section class="section-block" aria-labelledby="judul-lima-ciri">
      <h2 id="judul-lima-ciri" class="section-title">Lima ciri penipuan yang paling sering muncul</h2>
      <p class="section-sub">Kalau satu saja ciri ini muncul, berhenti dulu dan periksa sebelum mendaftar:</p>

      <div class="ciri-grid">
        <article v-for="ciri in limaCiriPenipuan" :key="ciri.nomor" class="ciri-card">
          <div class="ciri-card__top">
            <span class="nomor-badge">{{ ciri.nomor }}</span>
            <h3>{{ ciri.judul }}</h3>
          </div>
          <p class="ciri-card__desc">{{ ciri.deskripsi }}</p>
          <div class="contoh-box">
            <span class="contoh-label">CONTOH DI POSTER</span>
            <p>{{ ciri.contoh }}</p>
          </div>
        </article>

        <aside class="tips-card">
          <span class="tips-tag">Tips cepat</span>
          <h3>Cek dulu sebelum transfer atau kirim data</h3>
          <p>Periksa domain situs, kontak penyelenggara, dan alasan di baliknya.</p>
        </aside>
      </div>
    </section>

    <!-- Belajar dari Contoh Poster -->
    <section class="section-block" aria-labelledby="judul-poster">
      <h2 id="judul-poster" class="section-title">Belajar dari contoh poster</h2>
      <p class="section-sub">Bandingkan poster asli dan palsu, lalu baca penjelasan ciri-cirinya di bawah.</p>

      <div class="poster-panel">
        <p class="poster-caption">Contoh poster: Beasiswa</p>
        <div class="poster-compare">
          <div class="poster-col">
            <div class="poster-frame">
              <img
                v-if="!posterAsliGagal"
                :src="posterAsliSrc"
                alt="Contoh poster beasiswa asli"
                @error="posterAsliGagal = true"
              />
              <div v-else class="poster-placeholder poster-placeholder--asli">
                <strong>POSTER ASLI (ILUSTRASI)</strong>
                <span>Beasiswa Unggulan Resmi</span>
                <small>Domain resmi · Tanpa biaya</small>
              </div>
            </div>
            <div class="status-bar status-bar--asli">BEASISWA ASLI / RESMI</div>
            <ul class="poin-list">
              <li v-for="p in poinPosterAsli" :key="p.judul">
                <span class="icon-ok" aria-hidden="true">✓</span>
                <div>
                  <strong>{{ p.judul }}</strong>
                  <p>{{ p.deskripsi }}</p>
                </div>
              </li>
            </ul>
          </div>

          <div class="poster-col">
            <div class="poster-frame">
              <img
                v-if="!posterPalsuGagal"
                :src="posterPalsuSrc"
                alt="Contoh poster beasiswa palsu"
                @error="posterPalsuGagal = true"
              />
              <div v-else class="poster-placeholder poster-placeholder--palsu">
                <strong>POSTER BOHONG (ILUSTRASI)</strong>
                <span>100% Lolos Tanpa Seleksi</span>
                <small>WA pribadi · Biaya admin</small>
              </div>
            </div>
            <div class="status-bar status-bar--palsu">BEASISWA BOHONG / PALSU</div>
            <ul class="poin-list">
              <li v-for="p in poinPosterPalsu" :key="p.judul">
                <span class="icon-warn" aria-hidden="true">!</span>
                <div>
                  <strong>{{ p.judul }}</strong>
                  <p>{{ p.deskripsi }}</p>
                </div>
              </li>
            </ul>
          </div>
        </div>
      </div>
    </section>

    <!-- Filter & Pencarian Artikel (Terhubung ke edukasi.php) -->
    <section class="section-block" aria-labelledby="judul-artikel">
      <div class="artikel-head">
        <div>
          <h2 id="judul-artikel" class="section-title">Artikel edukasi terbaru</h2>
          <p class="section-sub">Data tersinkronisasi dengan backend PHP & database edukasi_anti_scam.</p>
        </div>

        <div class="toolbar">
          <div class="pills" role="tablist" aria-label="Filter kategori edukasi">
            <button
              v-for="kat in kategoriTersedia"
              :key="kat"
              type="button"
              class="pill-btn"
              :class="{ 'is-active': kategoriAktif === kat }"
              @click="kategoriAktif = kat"
            >
              {{ kat }}
            </button>
          </div>
          <input
            v-model="kataKunci"
            type="search"
            class="input cari-input"
            placeholder="Cari topik, beasiswa, OTP..."
            aria-label="Cari artikel edukasi"
          />
        </div>
      </div>

      <p v-if="errorMsg" class="error-text" role="alert">{{ errorMsg }}</p>

      <div v-if="loading" class="grid-edukasi">
        <article v-for="n in 3" :key="n" class="card kartu-skeleton" aria-hidden="true" />
      </div>

      <div v-else-if="daftarArtikel.length === 0" class="card kosong">
        <p class="hint-text">Belum ada artikel yang cocok dengan filter saat ini.</p>
        <button
          type="button"
          class="btn btn-outline"
          @click="kategoriAktif = 'Semua'; kataKunci = ''"
        >
          Reset filter
        </button>
      </div>

      <template v-else>
        <!-- Artikel Unggulan -->
        <article v-if="artikelUnggulan" class="featured-card">
          <div class="featured-thumb" aria-hidden="true">
            <span class="brand-mark">S</span>
          </div>
          <div class="featured-body">
            <span class="badge">{{ artikelUnggulan.kategori }}</span>
            <h3>{{ artikelUnggulan.judul }}</h3>
            <p>{{ artikelUnggulan.ringkasan }}</p>
            <div class="meta-row">
              <span>{{ artikelUnggulan.sumber }} · {{ artikelUnggulan.durasiBaca }}</span>
              <button type="button" class="btn btn-primary btn-sm" @click="bukaArtikel(artikelUnggulan)">
                Baca artikel
              </button>
            </div>
          </div>
        </article>

        <!-- Grid Artikel Terbaru -->
        <div class="grid-edukasi">
          <article
            v-for="item in (artikelTerbaru.length ? artikelTerbaru : daftarArtikel)"
            :key="item.id"
            class="card kartu-edukasi"
          >
            <div class="kartu-thumb" aria-hidden="true">
              <span class="brand-mark">S</span>
            </div>
            <div class="kartu-body">
              <div class="kartu-meta">
                <span class="badge">{{ item.kategori }}</span>
                <span class="meta-text">{{ item.durasiBaca }}</span>
              </div>
              <h3>{{ item.judul }}</h3>
              <p>{{ item.ringkasan }}</p>
              <div class="kartu-footer">
                <span class="meta-text">
                  {{ item.sumber }}
                  <template v-if="item.tanggalTerbit"> · {{ formatTanggal(item.tanggalTerbit) }}</template>
                </span>
                <button type="button" class="btn btn-outline btn-sm" @click="bukaArtikel(item)">
                  Baca panduan
                </button>
              </div>
            </div>
          </article>
        </div>
      </template>
    </section>

    <!-- CTA Banner -->
    <section class="cta-banner" aria-label="Cek keaslian dengan AI">
      <h2>Masih ragu? Biar kami yang cek!</h2>
      <p>
        Belajar mengenai ciri penipuan itu bagus, tapi kamu juga bisa cek dengan jauh lebih mudah. Unggah poster, tautan, atau deskripsi programnya, biar AI kami yang menilai risikonya untukmu.
      </p>
      <RouterLink to="/cek-keaslian" class="btn btn-outline btn-light">Cek Keaslian</RouterLink>
    </section>

    <!-- Modal Baca Artikel -->
    <div
      v-if="artikelTerpilih"
      class="modal-backdrop"
      role="dialog"
      aria-modal="true"
      :aria-label="artikelTerpilih.judul"
      @click.self="tutupArtikel"
    >
      <article class="card modal-artikel">
        <div class="modal-artikel__top">
          <span class="badge">{{ artikelTerpilih.kategori }}</span>
          <button type="button" class="btn btn-outline btn-sm" @click="tutupArtikel">Tutup</button>
        </div>
        <h2 class="modal-artikel__judul">{{ artikelTerpilih.judul }}</h2>
        <p class="meta-text">
          {{ artikelTerpilih.sumber }} · {{ artikelTerpilih.durasiBaca }}
        </p>
        <p class="modal-artikel__isi">{{ artikelTerpilih.konten }}</p>
      </article>
    </div>
  </section>
</template>

<style scoped>
.edukasi-page { display: grid; gap: 2.5rem; }
.eyebrow { margin: 0 0 0.5rem; font-size: 0.78rem; font-weight: 700; letter-spacing: 0.08em; color: var(--c-muted); }
.hero-grid { display: grid; gap: 1.5rem; align-items: stretch; }
@media (min-width: 860px) { .hero-grid { grid-template-columns: 1.35fr 0.9fr; } }
.hero-title { margin: 0 0 0.75rem; font-size: clamp(1.85rem, 3.2vw, 2.55rem); line-height: 1.15; color: var(--c-navy); }
.hero-sub { margin: 0 0 1.25rem; color: var(--c-muted); line-height: 1.6; }

.bahaya-card, .tips-card, .cta-banner {
  background: var(--c-navy, #063d5b);
  color: #fff;
  border-radius: 16px;
  padding: 1.5rem;
}
.bahaya-card__head { display: flex; align-items: center; gap: 0.6rem; margin-bottom: 1rem; }
.bahaya-card__head h2 { margin: 0; font-size: 1.15rem; }
.bahaya-tag, .tips-tag { background: #dc2626; color: #fff; font-size: 0.75rem; font-weight: 700; padding: 0.2rem 0.55rem; border-radius: 999px; }
.bahaya-list { list-style: none; margin: 0; padding: 0; display: grid; gap: 0.7rem; }
.bahaya-list li { display: flex; align-items: center; gap: 0.65rem; font-size: 0.92rem; }
.dot { display: grid; place-items: center; width: 22px; height: 22px; border-radius: 50%; background: rgba(255, 255, 255, 0.16); font-weight: 700; flex: none; }

.section-title { margin: 0 0 0.35rem; font-size: 1.5rem; color: var(--c-navy); }
.section-sub { margin: 0 0 1.25rem; color: var(--c-muted); }

.ciri-grid { display: grid; gap: 1rem; grid-template-columns: 1fr; }
@media (min-width: 700px) { .ciri-grid { grid-template-columns: repeat(2, minmax(0, 1fr)); } }
@media (min-width: 1024px) { .ciri-grid { grid-template-columns: repeat(3, minmax(0, 1fr)); } }
.ciri-card { background: #fff; border: 1px solid var(--c-border); border-radius: 14px; padding: 1.15rem; display: grid; gap: 0.65rem; align-content: start; }
.ciri-card__top { display: flex; align-items: center; gap: 0.6rem; }
.ciri-card__top h3, .tips-card h3 { margin: 0; font-size: 1.05rem; }
.nomor-badge { width: 26px; height: 26px; border-radius: 50%; display: grid; place-items: center; background: #fee2e2; color: #b91c1c; font-weight: 700; font-size: 0.85rem; flex: none; }
.ciri-card__desc { margin: 0; color: var(--c-muted); font-size: 0.92rem; line-height: 1.5; }
.contoh-box { background: #fef2f2; border-left: 3px solid #ef4444; border-radius: 8px; padding: 0.65rem 0.8rem; }
.contoh-label { font-size: 0.72rem; font-weight: 700; color: #b91c1c; letter-spacing: 0.04em; }
.contoh-box p { margin: 0.25rem 0 0; font-size: 0.88rem; color: #7f1d1d; }
.tips-card { display: grid; gap: 0.6rem; align-content: center; justify-items: start; }

.poster-panel { background: #fff; border: 1px solid var(--c-border); border-radius: 16px; padding: 1.5rem; }
.poster-caption { margin: 0 0 1rem; font-weight: 600; color: var(--c-navy); }
.poster-compare { display: grid; gap: 1.5rem; }
@media (min-width: 820px) { .poster-compare { grid-template-columns: repeat(2, minmax(0, 1fr)); } }
.poster-frame { border-radius: 12px; overflow: hidden; border: 1px solid var(--c-border); aspect-ratio: 4 / 3; background: #f8fafc; }
.poster-frame img { width: 100%; height: 100%; object-fit: cover; display: block; }
.poster-placeholder { width: 100%; height: 100%; display: grid; place-content: center; text-align: center; gap: 0.35rem; padding: 1rem; }
.poster-placeholder--asli { background: #ecfdf5; color: #065f46; }
.poster-placeholder--palsu { background: #fef2f2; color: #991b1b; }
.status-bar { margin-top: 0.75rem; padding: 0.5rem 0.85rem; border-radius: 8px; font-weight: 700; font-size: 0.85rem; text-align: center; }
.status-bar--asli { background: #dcfce7; color: #166534; }
.status-bar--palsu { background: #fee2e2; color: #991b1b; }
.poin-list { list-style: none; margin: 1rem 0 0; padding: 0; display: grid; gap: 0.75rem; }
.poin-list li { display: flex; gap: 0.65rem; align-items: flex-start; }
.poin-list strong { font-size: 0.94rem; }
.poin-list p { margin: 0.15rem 0 0; font-size: 0.86rem; color: var(--c-muted); }
.icon-ok { color: #15803d; font-weight: 700; }
.icon-warn { color: #b91c1c; font-weight: 700; }

.artikel-head { display: grid; gap: 1rem; margin-bottom: 1.25rem; }
.toolbar { display: flex; flex-wrap: wrap; justify-content: space-between; gap: 0.75rem; }
.pills { display: flex; flex-wrap: wrap; gap: 0.5rem; }
.pill-btn { padding: 0.45rem 0.9rem; border: 1px solid var(--c-border); border-radius: 999px; background: #fff; color: var(--c-navy); cursor: pointer; }
.pill-btn.is-active { background: var(--c-navy); color: #fff; border-color: var(--c-navy); }
.cari-input { min-width: 240px; }

.featured-card { display: grid; gap: 1.25rem; background: #fff; border: 1px solid var(--c-border); border-radius: 16px; overflow: hidden; margin-bottom: 1.5rem; }
@media (min-width: 768px) { .featured-card { grid-template-columns: 1.1fr 1.2fr; } }
.featured-thumb, .kartu-thumb { background: #7cb3d4; display: grid; place-items: center; min-height: 170px; }
.brand-mark { display: grid; place-items: center; width: 44px; height: 44px; border-radius: 10px; background: var(--c-navy); color: #fff; font-weight: 800; font-size: 1.2rem; }
.featured-body { padding: 1.5rem; display: grid; gap: 0.75rem; align-content: center; }
.featured-body h3 { margin: 0; font-size: 1.35rem; color: var(--c-navy); }
.featured-body p { margin: 0; color: var(--c-muted); line-height: 1.55; }
.meta-row, .kartu-footer { display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center; gap: 0.5rem; }

.grid-edukasi { display: grid; gap: 1.25rem; grid-template-columns: 1fr; }
@media (min-width: 768px) { .grid-edukasi { grid-template-columns: repeat(3, minmax(0, 1fr)); } }
.kartu-edukasi { padding: 0; overflow: hidden; display: flex; flex-direction: column; }
.kartu-body { padding: 1.15rem; display: flex; flex-direction: column; gap: 0.65rem; flex: 1; }
.kartu-meta { display: flex; justify-content: space-between; align-items: center; gap: 0.5rem; }
.kartu-body h3 { margin: 0; font-size: 1.05rem; }
.kartu-body p { margin: 0; color: var(--c-muted); font-size: 0.9rem; line-height: 1.5; }
.kartu-footer { margin-top: auto; padding-top: 0.75rem; border-top: 1px solid var(--c-border); }

.badge { display: inline-block; width: fit-content; padding: 0.2rem 0.65rem; border-radius: 999px; background: #e6f0f7; color: var(--c-navy); font-size: 0.78rem; font-weight: 700; }
.meta-text { color: var(--c-muted); font-size: 0.82rem; }
.kartu-skeleton { min-height: 240px; background: #eef2f6; }
.kosong { text-align: center; display: grid; gap: 0.75rem; justify-items: center; }

.cta-banner { text-align: center; display: grid; gap: 0.85rem; justify-items: center; padding: 2.25rem 1.5rem; }
.cta-banner h2 { margin: 0; font-size: 1.6rem; }
.cta-banner p { margin: 0; max-width: 620px; color: rgba(255, 255, 255, 0.88); line-height: 1.6; }
.btn-light { color: #fff; border-color: rgba(255, 255, 255, 0.65); }

.modal-backdrop { position: fixed; inset: 0; background: rgba(15, 23, 42, 0.55); display: grid; place-items: center; padding: 1rem; z-index: 50; }
.modal-artikel { max-width: 640px; width: 100%; display: grid; gap: 0.85rem; }
.modal-artikel__top { display: flex; justify-content: space-between; align-items: center; }
.modal-artikel__judul { margin: 0; font-size: 1.35rem; }
.modal-artikel__isi { margin: 0; line-height: 1.7; white-space: pre-line; }
</style>