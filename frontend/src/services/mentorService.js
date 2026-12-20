import { ambilJson, ambilSesiMentoring, buatSesiMentoring } from './api'

export function normalisasiJadwalMysql(nilai) {
  const raw = String(nilai || '').trim()
  if (!raw) return ''
  const diganti = raw.replace('T', ' ')
  return diganti.length === 16 ? `${diganti}:00` : diganti.slice(0, 19)
}

function ekstrakArray(data) {
  if (Array.isArray(data)) return data
  if (Array.isArray(data?.data)) return data.data
  if (Array.isArray(data?.mentor)) return data.mentor
  if (Array.isArray(data?.mentors)) return data.mentors
  if (Array.isArray(data?.program)) return data.program
  if (Array.isArray(data?.programs)) return data.programs
  return []
}

function normalisasiMentor(item, idx, listProgram = []) {
  const m = item && typeof item === 'object' ? item : {}
  const id = m.id_mentor ?? m.id ?? idx + 1
  const nama = m.nama || m.nama_mentor || `Mentor #${id}`

  // Cocokkan key untuk PERAN[mentor.peranUtama] & PERAN[mentor.peranDiProgram] di MentorCard.vue
  const jenisValid = m.jenis || 'alumni_pemenang'
  const peranUtama = m.peranUtama || jenisValid
  const peranDiProgram = m.peranDiProgram || jenisValid

  // Susun array bimbingan agar mentor.bimbingan[0].program.judul tidak error
  let bimbingan = Array.isArray(m.bimbingan) ? m.bimbingan : []
  if (bimbingan.length === 0) {
    const programCocok = listProgram.find((p) => {
      const pid = p?.id_mentor ?? p?.mentor_id
      return pid !== undefined && String(pid) === String(id)
    }) || listProgram[0]

    bimbingan = [
      {
        peran: peranUtama,
        program: {
          id: programCocok?.id_program ?? programCocok?.id ?? 1,
          judul: programCocok?.judul || programCocok?.nama || 'Program Unggulan Scholampia',
        },
      },
    ]
  } else {
    bimbingan = bimbingan.map((b) => ({
      ...b,
      program: b?.program && typeof b.program === 'object'
        ? { id: b.program.id ?? 1, judul: b.program.judul || 'Program Scholampia' }
        : { id: 1, judul: 'Program Scholampia' },
    }))
  }

  return {
    ...m,
    id,
    id_mentor: id,
    nama,
    jenis: jenisValid,
    peranUtama,
    peranDiProgram,
    foto: m.foto || '',
    riwayat: m.riwayat || m.kampus || m.institusi || '',
    bimbingan,
    lainnya: Array.isArray(m.lainnya) ? m.lainnya : [],
  }
}

export async function ambilDaftarMentor() {
  let rawMentor = []
  try {
    const res = await fetch(`${import.meta.env.BASE_URL}data/mentor.json`)
    if (res.ok) rawMentor = ekstrakArray(await res.json())
  } catch {
    rawMentor = []
  }

  if (rawMentor.length === 0) {
    rawMentor = ekstrakArray(await ambilJson('mentor').catch(() => []))
  }

  const listProgram = ekstrakArray(await ambilJson('program').catch(() => []))

  return rawMentor
    .filter((item) => item && typeof item === 'object')
    .map((item, idx) => normalisasiMentor(item, idx, listProgram))
}

// Dipakai DashboardView.vue -> MentorCard.vue (variant="dashboard")
export async function ambilMentor() {
  return ambilDaftarMentor()
}

// Dipakai MentorshipView.vue -> ProgramMentorCard.vue (butuh properti `mentor` berupa Array)
export async function ambilProgramBerMentor() {
  const [mentors, programs] = await Promise.all([
    ambilDaftarMentor(),
    ambilJson('program').catch(() => []),
  ])

  const listProgram = ekstrakArray(programs)

  return listProgram.map((prog, idx) => {
    const p = prog && typeof prog === 'object' ? prog : {}
    const progId = p.id_program ?? p.id ?? idx + 1

    const existing = ekstrakArray(p.mentor ?? p.mentors)
    const terkait =
      existing.length > 0
        ? existing.map((m, i) => normalisasiMentor(m, i, listProgram))
        : mentors.filter((m) => {
            const pid = p.id_mentor ?? p.mentor_id
            return pid !== undefined && String(pid) === String(m.id_mentor)
          })

    const arrayMentor = terkait.length > 0 ? terkait : mentors.slice(0, 2)

    return {
      ...p,
      id: progId,
      id_program: progId,
      judul: p.judul || p.nama || `Program #${progId}`,
      kategori: p.kategori || p.jenis || 'beasiswa',
      mentor: arrayMentor, // <-- WAJIB bernama `mentor` (array) untuk ProgramMentorCard.vue
    }
  })
}

export async function ambilRiwayatSesiMentoring() {
  const res = await ambilSesiMentoring().catch(() => ({ data: [] }))
  return ekstrakArray(res)
}

export async function kirimBookingMentoring({
  idMentor,
  namaPeserta,
  emailPeserta,
  jadwalSesi,
  topik,
}) {
  const payload = {
    id_mentor: Number(idMentor),
    nama_peserta: String(namaPeserta || '').trim(),
    email_peserta: String(emailPeserta || '').trim(),
    jadwal_sesi: normalisasiJadwalMysql(jadwalSesi),
    topik: String(topik || '').trim(),
  }

  if (
    !payload.id_mentor ||
    !payload.nama_peserta ||
    !payload.email_peserta ||
    !payload.jadwal_sesi ||
    !payload.topik
  ) {
    throw new Error('Lengkapi mentor, nama, email, jadwal sesi, dan topik terlebih dahulu.')
  }

  return buatSesiMentoring(payload)
}

// ---------------------------------------------------------------------------
// DITAMBAHKAN KEMBALI: tiga halaman Vue masih meng-import dua fungsi ini
// (ProgramDetailView, MentorProgramView, MentorDetailView). Tanpa ini
// `npm run build` gagal dengan error MISSING_EXPORT.
// ---------------------------------------------------------------------------

// id program dari satu baris bimbingan (mendukung bentuk { programId } maupun { program: { id } })
function idProgramBimbingan(b) {
  return b?.programId ?? b?.program?.id
}

function bimbinganUntukProgram(mentor, programId) {
  return mentor.bimbingan.find((b) => String(idProgramBimbingan(b)) === String(programId))
}

// dipakai MentorDetailView.vue
export async function ambilMentorById(id) {
  const semua = await ambilDaftarMentor()
  const m = semua.find((x) => String(x.id) === String(id))
  if (!m) return null

  const peran = [...new Set(m.bimbingan.map((b) => b.peran).filter(Boolean))]
  return {
    ...m,
    peran: m.peran ?? peran,
    jumlahBeasiswa: m.jumlahBeasiswa ?? m.bimbingan.filter((b) => b.program?.kategori === 'beasiswa').length,
    jumlahLomba: m.jumlahLomba ?? m.bimbingan.filter((b) => b.program?.kategori === 'lomba').length,
  }
}

// dipakai ProgramDetailView.vue dan MentorProgramView.vue (hasilnya berupa array mentor)
export async function ambilMentorByProgram(programId) {
  const semua = await ambilDaftarMentor()
  return semua
    .filter((m) => bimbinganUntukProgram(m, programId))
    .map((m) => ({
      ...m,
      peranDiProgram: bimbinganUntukProgram(m, programId).peran ?? m.peranDiProgram,
      lainnya: m.bimbingan
        .filter((b) => String(idProgramBimbingan(b)) !== String(programId))
        .map((b) => b.program),
    }))
}