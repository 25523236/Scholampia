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
$nama = trim($input['nama'] ?? '');
$email = trim(strtolower($input['email'] ?? ''));
$jenjang = trim($input['jenjang'] ?? '');
$password = $input['password'] ?? '';

if ($nama === '' || $email === '' || $jenjang === '' || $password === '') {
    http_response_code(400);
    echo json_encode(['status' => 'error', 'pesan' => 'Semua kolom wajib diisi.']);
    exit;
}

if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    http_response_code(400);
    echo json_encode(['status' => 'error', 'pesan' => 'Format email tidak valid.']);
    exit;
}

if (strlen($password) < 8) {
    http_response_code(400);
    echo json_encode(['status' => 'error', 'pesan' => 'Kata sandi minimal 8 karakter.']);
    exit;
}

try {
    $pdo = koneksi();

    $cek = $pdo->prepare("SELECT id FROM users WHERE email = ? LIMIT 1");
    $cek->execute([$email]);
    if ($cek->fetch()) {
        http_response_code(409);
        echo json_encode(['status' => 'error', 'pesan' => 'Email sudah terdaftar.']);
        exit;
    }

    $hash = password_hash($password, PASSWORD_BCRYPT);

    $stmt = $pdo->prepare("
        INSERT INTO users (nama, email, password, role, jenjang, status_langganan)
        VALUES (?, ?, ?, 'user', ?, 'Gratis')
    ");
    $stmt->execute([$nama, $email, $hash, $jenjang]);

    $userId = $pdo->lastInsertId();

    echo json_encode([
        'status' => 'ok',
        'pesan' => 'Pendaftaran berhasil.',
        'user' => [
            'id' => (int) $userId,
            'nama' => $nama,
            'email' => $email,
            'role' => 'user',
            'jenjang' => $jenjang,
            'status_langganan' => 'Gratis',
            'berakhir_langganan' => null,
        ],
    ]);
} catch (Throwable $e) {
    http_response_code(500);
    echo json_encode(['status' => 'error', 'pesan' => 'Terjadi kesalahan server: ' . $e->getMessage()]);
}