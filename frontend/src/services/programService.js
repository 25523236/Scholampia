// ambil data program (beasiswa + lomba).
// di database tabel program cuma nyimpen id_penyelenggara, jadi di sini kita "JOIN" manual:
// tiap program ditempelin objek penyelenggaranya.
import { ambilJson } from './api'
import { statusProgram } from '../utils/program'

// yang masih bisa didaftar tampil duluan, yang sudah ditutup di belakang
const URUTAN_STATUS = ['segera-tutup', 'dibuka', 'akan-dibuka', 'perlu-dicek', 'selesai']
const peringkat = (p) => URUTAN_STATUS.indexOf(statusProgram(p))

async function ambilGabungan() {
  const [program, penyelenggara] = await Promise.all([ambilJson('program'), ambilJson('penyelenggara')])
  return program
    // yang tampil di katalog cuma yang sudah diverifikasi admin
    .filter((p) => p.statusVerifikasi === 'terverifikasi')
    .map((p) => ({ ...p, penyelenggara: penyelenggara.find((o) => o.id === p.penyelenggaraId) }))
    // sort stabil: urutan awal di JSON tetap dipakai kalau statusnya sama
    .sort((a, b) => peringkat(a) - peringkat(b))
}

export function ambilSemuaProgram() {
  return ambilGabungan()
}

export async function ambilProgram(kategori) {
  const semua = await ambilGabungan()
  return semua.filter((p) => p.kategori === kategori)
}

// balikin null kalau id nggak ada, atau id-nya ada tapi kategorinya salah (misal /lomba/1)
export async function ambilProgramById(id, kategori) {
  const semua = await ambilGabungan()
  const ketemu = semua.find((p) => p.id === id)
  if (!ketemu) return null
  return !kategori || ketemu.kategori === kategori ? ketemu : null
}

// daftar penyelenggara yang sudah terverifikasi, dipakai mesin cek risiko buat ngecocokin nama dan domain
export async function ambilPenyelenggaraTerverifikasi() {
  const semua = await ambilJson('penyelenggara')
  return semua.filter((o) => o.statusVerifikasi === 'terverifikasi')
}
