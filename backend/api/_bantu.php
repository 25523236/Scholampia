<?php
// fungsi kecil yang dipakai semua endpoint: header JSON + CORS, kirim hasil, dan pengelompokan baris.
// nama file diawali _ supaya jelas ini bukan endpoint.

require_once __DIR__ . '/../config/koneksi.php';

header('Content-Type: application/json; charset=utf-8');
// vite dev jalan di port 5173 sedangkan PHP di XAMPP/MAMP, jadi beda origin: CORS perlu dibuka.
// nanti pas deploy, ganti '*' jadi alamat web kalian.
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET, POST, PUT, PATCH, DELETE, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type, Authorization, X-Requested-With');
header('Access-Control-Max-Age: 86400');

if (($_SERVER['REQUEST_METHOD'] ?? '') === 'OPTIONS') {
    http_response_code(204);
    exit;
}

function kirim($data, int $status = 200): void
{
    http_response_code($status);
    echo json_encode($data, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
    exit;
}

// bungkus semua endpoint: kalau database error, balikin JSON error (bukan halaman PHP berantakan)
function jalankan(callable $isi): void
{
    try {
        kirim($isi());
    } catch (Throwable $e) {
        kirim(['error' => 'Gagal membaca database. Cek koneksi di config/koneksi.php dan pastikan scholampia.sql sudah diimport.', 'detail' => $e->getMessage()], 500);
    }
}

// [{id_program: 1, ...}, {id_program: 1, ...}] -> [1 => [baris, baris]]
function kelompok(array $baris, string $kunci): array
{
    $hasil = [];
    foreach ($baris as $b) {
        $hasil[$b[$kunci]][] = $b;
    }
    return $hasil;
}

// DECIMAL dari MySQL datang sebagai string, jadi diubah ke angka (NULL tetap NULL)
function angka($v): ?int
{
    return $v === null ? null : (int) $v;
}