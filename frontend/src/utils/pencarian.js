// pencarian program: dipakai Dashboard (dan nanti halaman katalog).
// yang dicari bukan cuma judul, tapi juga penyelenggara, lokasi, jenjang, dll.
// tiap kata harus ketemu, urutannya bebas. contoh: "s1 gratis", "lomba sma".
export function cocokKata(program, kataKunci) {
  const teks = [
    program.judul,
    program.namaResmi,
    program.penyelenggara?.nama,
    program.kategori,
    program.lokasi,
    program.bidang,
    program.biayaTeks,
    ...(program.jenjang ?? []),
  ]
    .filter(Boolean)
    .join(' ')
    .toLowerCase()

  return kataKunci.toLowerCase().split(/\s+/).every((k) => teks.includes(k))
}