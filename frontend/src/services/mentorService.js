// ambil data mentor. mentor = baris penyelenggara yang punya daftar "bimbingan"
// (lembaga penyelenggara, alumni penerima beasiswa, atau pemenang lomba).
//
// di prototipe baru semuanya muter di PROGRAM: pilih program -> lihat mentornya -> lihat kelas
// per program. jadi tiap mentor punya `bimbingan: [{ programId, peran }]` dan peran itu nempel ke
// programnya (satu mentor bisa beda peran di program yang beda).
import { ambilJson, ambilSesiMentoring, buatSesiMentoring } from './api'
import { ambilSemuaProgram } from './programService'

const URUTAN_PERAN = ['penerima', 'pemenang', 'lembaga']

// "JOIN" manual: tempelin objek program ke tiap baris bimbingan dan jadwal.
// hasilnya dipakai semua fungsi di bawah, jadi join-nya cukup ditulis di sini.
async function ambilGabungan() {
  const [mentor, program] = await Promise.all([ambilJson('mentor'), ambilSemuaProgram()])
  const programById = new Map(program.map((p) => [p.id, p]))

  return mentor
    // yang tampil cuma yang sudah diverifikasi admin dan memang membimbing sesuatu
    .filter((o) => o.statusVerifikasi === 'terverifikasi' && o.bimbingan?.length)
    .map((o) => {
      // program yang belum terverifikasi (nggak ada di map) otomatis kebuang
      const bimbingan = o.bimbingan
        .filter((b) => programById.has(b.programId))
        .map((b) => ({ ...b, program: programById.get(b.programId) }))
      const jadwal = (o.jadwal ?? []).map((j) => ({ ...j, program: programById.get(j.programId) ?? null }))

      // peran unik milik mentor ini, urutannya tetap (penerima, pemenang, lembaga)
      const peran = URUTAN_PERAN.filter((r) => bimbingan.some((b) => b.peran === r))
      return {
        ...o,
        bimbingan,
        jadwal,
        peran,
        peranUtama: peran[0] ?? null, // dipakai buat badge di kartu dashboard
        jumlahBeasiswa: bimbingan.filter((b) => b.program.kategori === 'beasiswa').length,
        jumlahLomba: bimbingan.filter((b) => b.program.kategori === 'lomba').length,
      }
    })
    .filter((m) => m.bimbingan.length > 0)
}

export function ambilMentor() {
  return ambilGabungan()
}

export async function ambilMentorById(id) {
  const semua = await ambilGabungan()
  return semua.find((m) => m.id === id) ?? null
}

// daftar program yang punya mentor, tiap program bawa daftar mentornya.
// dipakai di halaman /mentorship (kartu program + picker "Apa tujuanmu?")
export async function ambilProgramBerMentor() {
  const semua = await ambilGabungan()
  const peta = new Map()
  for (const m of semua) {
    for (const b of m.bimbingan) {
      if (!peta.has(b.programId)) peta.set(b.programId, { ...b.program, mentor: [] })
      peta.get(b.programId).mentor.push({ id: m.id, nama: m.nama, foto: m.foto, peran: b.peran })
    }
  }
  return [...peta.values()]
}

// mentor yang membimbing satu program. tiap mentor dikasih:
//  - peranDiProgram : perannya di program INI
//  - lainnya        : program lain yang dia bimbing (buat chip "Juga membimbing")
// dipakai di halaman per program, dan di detail program buat nentuin kartu "Lihat Mentor" muncul atau nggak
export async function ambilMentorByProgram(programId) {
  const semua = await ambilGabungan()
  return semua
    .filter((m) => m.bimbingan.some((b) => b.programId === programId))
    .map((m) => ({
      ...m,
      peranDiProgram: m.bimbingan.find((b) => b.programId === programId).peran,
      lainnya: m.bimbingan.filter((b) => b.programId !== programId).map((b) => b.program),
    }))
}

// ---------------------------------------------------------------------------
// bagian di bawah ini punya temen kelompok (booking sesi mentoring ke mentoring_sessions.php).
// dipertahankan di sini supaya kalau ada halaman yang mau mulai pakai, tinggal import.
// ---------------------------------------------------------------------------

// '2027-01-20T10:00' (dari input datetime-local) -> '2027-01-20 10:00:00' (format DATETIME MySQL)
export function normalisasiJadwalMysql(nilai) {
  const raw = String(nilai || '').trim()
  if (!raw) return ''
  const diganti = raw.replace('T', ' ')
  return diganti.length === 16 ? `${diganti}:00` : diganti.slice(0, 19)
}

export async function ambilRiwayatSesiMentoring() {
  const res = await ambilSesiMentoring().catch(() => ({ data: [] }))
  return Array.isArray(res?.data) ? res.data : []
}

export function kirimBookingMentoring({ idMentor, namaPeserta, emailPeserta, jadwalSesi, topik }) {
  const payload = {
    id_mentor: Number(idMentor),
    nama_peserta: String(namaPeserta || '').trim(),
    email_peserta: String(emailPeserta || '').trim(),
    jadwal_sesi: normalisasiJadwalMysql(jadwalSesi),
    topik: String(topik || '').trim(),
  }
  if (!payload.id_mentor || !payload.nama_peserta || !payload.email_peserta || !payload.jadwal_sesi || !payload.topik) {
    throw new Error('Lengkapi mentor, nama, email, jadwal sesi, dan topik terlebih dahulu.')
  }
  return buatSesiMentoring(payload)
}
