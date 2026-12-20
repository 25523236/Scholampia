<?php
// GET /api/penyelenggara.php -> daftar penyelenggara (bentuknya sama dengan public/data/penyelenggara.json)
require_once __DIR__ . '/_bantu.php';

jalankan(function () {
    $baris = koneksi()->query('SELECT * FROM penyelenggara ORDER BY id_penyelenggara')->fetchAll();
    return array_map(fn($o) => [
        'id' => (int) $o['id_penyelenggara'],
        'nama' => $o['nama'],
        'jenis' => $o['jenis_penyelenggara'],
        'email' => $o['email_resmi'],
        'kontak' => $o['telepon'],
        'website' => $o['website'],
        'sosmed' => $o['instagram'],
        'alamat' => $o['alamat'],
        'foto' => $o['logo'],
        'riwayat' => $o['deskripsi'],
        'statusVerifikasi' => $o['status_verifikasi'],
        'keahlian' => null,
        'bimbingan' => [],
        'jadwal' => [],
    ], $baris);
});
