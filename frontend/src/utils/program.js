// aturan turunan buat data program (status pendaftaran, label biaya).
// status dihitung dari tanggal, jadi nggak perlu disimpan di database.
import { formatRupiah } from './format'

// kurang dari segini hari sebelum tutup = dianggap "segera ditutup"
export const HARI_SEGERA = 14

// hasil: 'akan-dibuka' | 'dibuka' | 'segera-tutup' | 'selesai'
export function statusProgram(program, sekarang = new Date()) {
  const mulai = new Date(program.tanggalMulai + 'T00:00:00')
  const tutup = new Date(program.tanggalTutup + 'T23:59:59')
  if (sekarang < mulai) return 'akan-dibuka'
  if (sekarang > tutup) return 'selesai'
  const sisaHari = (tutup - sekarang) / (1000 * 60 * 60 * 24)
  return sisaHari <= HARI_SEGERA ? 'segera-tutup' : 'dibuka'
}

export function labelBiaya(program) {
  return program.biaya > 0 ? formatRupiah(program.biaya) : 'Gratis'
}
