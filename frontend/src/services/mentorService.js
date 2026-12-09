// ambil data mentor. mentor di sini = baris penyelenggara yang punya "peran"
// (lembaga penyelenggara, alumni penerima beasiswa, atau pemenang lomba).
import { ambilJson } from './api'
import { ambilSemuaProgram } from './programService'

export async function ambilMentor() {
  const [penyelenggara, program] = await Promise.all([ambilJson('penyelenggara'), ambilSemuaProgram()])
  return penyelenggara
    .filter((o) => o.peran && o.statusVerifikasi === 'terverifikasi')
    .map((o) => ({
      ...o,
      // program yang didampingi mentor ini (dipakai di kartu dashboard: "Program: ...")
      programTerkait: program.filter((p) => o.programIds.includes(p.id)).map((p) => ({ id: p.id, judul: p.judul })),
    }))
}

export async function ambilMentorById(id) {
  const semua = await ambilMentor()
  return semua.find((m) => m.id === id) ?? null
}

// mentor yang terkait ke satu program (buat kartu "Tingkatkan peluang lolosmu" di halaman detail)
export async function ambilMentorByProgram(programId) {
  const semua = await ambilMentor()
  return semua.filter((m) => m.programIds.includes(programId))
}
