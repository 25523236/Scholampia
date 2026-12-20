<?php
// GET /api/mentor.php -> semua mentor lengkap dengan program yang dibimbing, riwayat, dan jadwal sesi
// (bentuknya sama dengan public/data/mentor.json). jam jadwal = WIB.
require_once __DIR__ . '/_bantu.php';

jalankan(function () {
    $db = koneksi();
    $mentor = $db->query('SELECT * FROM mentor ORDER BY id_mentor')->fetchAll();
    $riwayat = kelompok($db->query('SELECT * FROM mentor_riwayat ORDER BY tahun')->fetchAll(), 'id_mentor');
    $bimbingan = kelompok($db->query('SELECT * FROM mentor_program ORDER BY id_program')->fetchAll(), 'id_mentor');
    $jadwal = kelompok($db->query('SELECT * FROM jadwal_sesi ORDER BY mulai')->fetchAll(), 'id_mentor');

    return array_map(function ($m) use ($riwayat, $bimbingan, $jadwal) {
        $k = $m['id_mentor'];
        return [
            'id' => (int) $k,
            'nama' => $m['nama'],
            'jenis' => $m['jenis'],
            'foto' => $m['foto'],
            'kampus' => $m['kampus'],
            'bio' => $m['bio'],
            'riwayat' => $m['bio'],
            'riwayatList' => array_map(fn($r) => ['tahun' => angka($r['tahun']), 'nama' => $r['nama'], 'hasil' => $r['hasil'], 'tingkat' => $r['tingkat']], $riwayat[$k] ?? []),
            'keahlian' => $m['keahlian'],
            'statusVerifikasi' => $m['status_verifikasi'],
            'bimbingan' => array_map(fn($b) => ['programId' => (int) $b['id_program'], 'peran' => $b['peran']], $bimbingan[$k] ?? []),
            'jadwal' => array_map(fn($j) => [
                'id' => (int) $j['id_jadwal'],
                'programId' => (int) $j['id_program'],
                'topik' => $j['topik'],
                'waktu' => $j['mulai'],                    // 'YYYY-MM-DD HH:MM:SS'
                'selesai' => substr($j['selesai'], 0, 5),  // 'HH:MM'
                'kuota' => (int) $j['kuota'],
                'terisi' => (int) $j['terisi'],
                'tautan' => $j['tautan'],
                'status' => $j['status'],
            ], $jadwal[$k] ?? []),
        ];
    }, $mentor);
});
