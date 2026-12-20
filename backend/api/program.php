<?php
// GET /api/program.php            -> semua program
// GET /api/program.php?id=3       -> satu program
// bentuk JSON-nya sama persis dengan frontend/public/data/program.json, jadi frontend nggak perlu diubah.
require_once __DIR__ . '/_bantu.php';

jalankan(function () {
    $db = koneksi();
    $id = isset($_GET['id']) ? (int) $_GET['id'] : null;

    $sql = 'SELECT * FROM program' . ($id ? ' WHERE id_program = ?' : '') . ' ORDER BY id_program';
    $stmt = $db->prepare($sql);
    $stmt->execute($id ? [$id] : []);
    $program = $stmt->fetchAll();

    // tabel anak diambil sekali semua lalu dikelompokkan per program (hindari query per baris)
    $jenjang = kelompok($db->query('SELECT * FROM program_jenjang ORDER BY jenjang')->fetchAll(), 'id_program');
    $desk = kelompok($db->query('SELECT * FROM program_deskripsi ORDER BY urutan')->fetchAll(), 'id_program');
    $dok = kelompok($db->query('SELECT * FROM program_dokumen ORDER BY urutan')->fetchAll(), 'id_program');
    $langkah = kelompok($db->query('SELECT * FROM program_langkah ORDER BY urutan')->fetchAll(), 'id_program');
    $timeline = kelompok($db->query('SELECT * FROM program_timeline ORDER BY urutan')->fetchAll(), 'id_program');
    $materi = kelompok($db->query('SELECT * FROM materi_kelas ORDER BY urutan')->fetchAll(), 'id_program');

    $hasil = [];
    foreach ($program as $p) {
        $k = $p['id_program'];
        $paragraf = array_column($desk[$k] ?? [], 'teks');
        $hasil[] = [
            'id' => (int) $k,
            'kode' => $p['kode'],
            'kategori' => $p['kategori'],
            'judul' => $p['judul'],
            'namaResmi' => $p['nama_resmi'],
            'penyelenggaraId' => (int) $p['id_penyelenggara'],
            'edisi' => $p['edisi'],
            'subJenis' => $p['sub_jenis'],
            'lokasi' => $p['lokasi'],
            'format' => $p['format_program'],
            'biaya' => angka($p['biaya']),
            'biayaTeks' => $p['biaya_teks'],
            'jenisBantuan' => $p['jenis_bantuan'],
            'bidang' => $p['bidang'],
            'jenjang' => array_column($jenjang[$k] ?? [], 'jenjang'),
            'tanggalMulai' => $p['tanggal_buka'],
            'tanggalTutup' => $p['tanggal_tutup'],
            'tanggalPengumuman' => null,
            'poster' => $p['poster'],
            'thumb' => $p['thumb'],
            'ringkasan' => $p['ringkasan'],
            'deskripsi' => $paragraf[0] ?? '',
            'deskripsiParagraf' => $paragraf,
            'manfaat' => $p['manfaat'],
            'cabang' => $p['cabang'],
            'syarat' => $p['syarat'],
            'dokumen' => array_column($dok[$k] ?? [], 'teks'),
            'ketentuanTim' => $p['ketentuan_tim'],
            'ketentuanBiaya' => $p['ketentuan_biaya'],
            'langkah' => array_column($langkah[$k] ?? [], 'teks'),
            'linkDaftar' => $p['link_daftar'],
            'timeline' => array_map(fn($t) => ['tahap' => $t['tahap'], 'waktu' => $t['waktu']], $timeline[$k] ?? []),
            'kontak' => [
                'website' => $p['kontak_website'],
                'email' => $p['kontak_email'],
                'instagram' => $p['kontak_instagram'],
                'telepon_wa' => $p['kontak_telepon'],
                'alamat' => $p['kontak_alamat'],
            ],
            'sumber' => $p['sumber'],
            'tanggalCek' => $p['tanggal_cek'],
            'materiKelas' => isset($materi[$k]) ? array_map(fn($m) => ['judul' => $m['judul'], 'isi' => $m['isi']], $materi[$k]) : null,
            'statusVerifikasi' => $p['status_verifikasi'],
        ];
    }

    if ($id) {
        // ?id= -> objek tunggal, atau 404 kalau nggak ada
        if (!$hasil) {
            kirim(['error' => 'Program tidak ditemukan.'], 404);
        }
        return $hasil[0];
    }
    return $hasil;
});
