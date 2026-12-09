// data paket langganan (padanan tabel paket_langganan di database)
import { ambilJson } from './api'

export function ambilPaket() {
  return ambilJson('paket')
}

export async function ambilPaketById(id) {
  const semua = await ambilJson('paket')
  return semua.find((p) => p.id === id) ?? null
}
