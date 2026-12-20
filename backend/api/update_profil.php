<?php
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(204);
    exit;
}

header('Content-Type: application/json; charset=utf-8');
require_once __DIR__ . '/../config/koneksi.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    http_response_code(405);
    echo json_encode(['status' => 'error', 'pesan' => 'Method tidak diizinkan']);
    exit;
}

$input = json_decode(file_get_contents('php://input'), true);
$id = (int) ($input['id'] ?? 0);
$nama = trim($input['nama'] ?? '');
$email = trim(strtolower($input['email'] ?? ''));
$jenjang = trim($input['jenjang'] ?? '');

if ($id <= 0 || $nama === '' || $email === '' || $jenjang === '') {
    http_response_code(400);
    echo json_encode(['status' => 'error', 'pesan' => 'Semua kolom wajib diisi.']);
    exit;
}

if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    http_response_code(400);
    echo json_encode(['status' => 'error', 'pesan' => 'Format email tidak valid.']);
    exit;
}

try {
    $pdo = koneksi();

    $cek = $pdo->prepare("SELECT id FROM users WHERE email = ? AND id != ? LIMIT 1");
    $cek->execute([$email, $id]);
    if ($cek->fetch()) {
        http_response_code(409);
        echo json_encode(['status' => 'error', 'pesan' => 'Email sudah digunakan akun lain.']);
        exit;
    }

    $stmt = $pdo->prepare("UPDATE users SET nama = ?, email = ?, jenjang = ? WHERE id = ?");
    $stmt->execute([$nama, $email, $jenjang, $id]);

    echo json_encode([
        'status' => 'ok',
        'pesan' => 'Profil berhasil diperbarui.',
        'user' => [
            'id' => $id,
            'nama' => $nama,
            'email' => $email,
            'jenjang' => $jenjang,
        ],
    ]);
} catch (Throwable $e) {
    http_response_code(500);
    echo json_encode(['status' => 'error', 'pesan' => 'Terjadi kesalahan server: ' . $e->getMessage()]);
}