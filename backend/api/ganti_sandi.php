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
$lama = $input['lama'] ?? '';
$baru = $input['baru'] ?? '';

if ($id <= 0 || $lama === '' || $baru === '') {
    http_response_code(400);
    echo json_encode(['status' => 'error', 'pesan' => 'Semua kolom wajib diisi.']);
    exit;
}

if (strlen($baru) < 8) {
    http_response_code(400);
    echo json_encode(['status' => 'error', 'pesan' => 'Kata sandi baru minimal 8 karakter.']);
    exit;
}

if ($baru === $lama) {
    http_response_code(400);
    echo json_encode(['status' => 'error', 'pesan' => 'Kata sandi baru harus berbeda dari yang lama.']);
    exit;
}

try {
    $pdo = koneksi();

    $stmt = $pdo->prepare("SELECT password FROM users WHERE id = ? LIMIT 1");
    $stmt->execute([$id]);
    $user = $stmt->fetch(PDO::FETCH_ASSOC);

    if (!$user || !password_verify($lama, $user['password'])) {
        http_response_code(401);
        echo json_encode(['status' => 'error', 'pesan' => 'Kata sandi lama salah.']);
        exit;
    }

    $hash = password_hash($baru, PASSWORD_BCRYPT);
    $upd = $pdo->prepare("UPDATE users SET password = ? WHERE id = ?");
    $upd->execute([$hash, $id]);

    echo json_encode(['status' => 'ok', 'pesan' => 'Kata sandi berhasil diganti.']);
} catch (Throwable $e) {
    http_response_code(500);
    echo json_encode(['status' => 'error', 'pesan' => 'Terjadi kesalahan server: ' . $e->getMessage()]);
}