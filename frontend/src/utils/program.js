// aturan turunan buat data program (status pendaftaran, label biaya).
// status dihitung dari tanggal, jadi nggak perlu disimpan di database.
import { formatRupiah } from './format'

// kurang dari segini hari sebelum tutup = dianggap "segera ditutup"
export const HARI_SEGERA = 14

// hasil: 'akan-dibuka' | 'dibuka' | 'segera-tutup' | 'selesai' | 'perlu-dicek'
// 'selesai' = pendaftaran sudah ditutup. 'perlu-dicek' = tanggalnya belum ada di sumber resmi.
export function statusProgram(program, sekarang = new Date()) {
  if (!program.tanggalMulai && !program.tanggalTutup) return 'perlu-dicek'
  const mulai = program.tanggalMulai ? new Date(program.tanggalMulai + 'T00:00:00') : null
  const tutup = program.tanggalTutup ? new Date(program.tanggalTutup + 'T23:59:59') : null
  if (mulai && sekarang < mulai) return 'akan-dibuka'
  if (!tutup) return 'perlu-dicek'
  if (sekarang > tutup) return 'selesai'
  const sisaHari = (tutup - sekarang) / (1000 * 60 * 60 * 24)
  return sisaHari <= HARI_SEGERA ? 'segera-tutup' : 'dibuka'
}

// biaya: 0 = gratis, angka = ada nominal, null = belum dicantumkan di sumber resmi
export function labelBiaya(program) {
  if (program.biaya === 0) return 'Gratis'
  if (program.biaya > 0) return program.biayaTeks?.startsWith('Rp') ? program.biayaTeks.replace(/ per tim.*/, '') : formatRupiah(program.biaya)
  return 'Biaya belum tercantum'
}
