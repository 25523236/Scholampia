#!/bin/bash
# skrip ini download gambar sampul artikel edukasi dari situs aslinya, lalu dikecilin
# biar halaman Edukasi ringan dan nggak tergantung situs orang lain.
# cara pakai (dari folder utama Scholampia):  bash ambil-gambar-artikel.sh
# butuh: curl dan sips (dua-duanya sudah ada di Mac).

TUJUAN="frontend/public/assets/img/edukasi/artikel"
mkdir -p "$TUJUAN"

# satu fungsi dipakai berulang: $1 = nomor artikel, $2 = alamat gambar
ambil() {
  nomor="$1"
  alamat="$2"
  mentah="/tmp/artikel-$nomor.mentah"
  hasil="$TUJUAN/artikel-$nomor.jpg"

  # -L ikut redirect, -f gagal kalau error server, -A pura-pura jadi browser biasa (beberapa situs nolak curl)
  if curl -L -f -s -A "Mozilla/5.0" -o "$mentah" "$alamat"; then
    # kecilin ke lebar maksimal 720px lalu simpan jadi jpg kualitas 75
    if sips -Z 720 -s format jpeg -s formatOptions 75 "$mentah" --out "$hasil" > /dev/null 2>&1; then
      echo "artikel $nomor: berhasil"
    else
      echo "artikel $nomor: gagal dikecilkan (format gambar nggak kebaca), lewati"
    fi
  else
    echo "artikel $nomor: gagal download, lewati (nanti dipakai gambar dari situs aslinya)"
  fi
  rm -f "$mentah"
}

ambil 1 "https://osccdn.medcom.id/images/content/2025/07/30/1cc9b5ed3bdfb5ccbe54765194a7f816.jpg"
ambil 2 "https://lister.co.id/wp-content/uploads/2020/10/BIMBINGAN-DOKUMEN-BEASISWA.jpg"
ambil 3 "https://masoemuniversity.ac.id/wp-content/uploads/2026/03/22_20260220_120301_0021.jpg-4.jpeg"
ambil 4 "https://puslapdik.kemendikdasmen.go.id/wp-content/uploads/2023/01/image_2023-01-09_095752252.png"
ambil 5 "https://blog.rumahweb.com/wp-content/uploads/2026/07/banner-blog-Cek-AI-Detector.webp"
# artikel 6 (idntimes) sudah ada di repo, nggak perlu download

echo "selesai. cek hasilnya di $TUJUAN"
