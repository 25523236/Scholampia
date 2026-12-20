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
$email = trim($input['email'] ?? $_POST['email'] ?? '');
$password = $input['password'] ?? $_POST['password'] ?? '';

if ($email === '' || $password === '') {
    http_response_code(400);
    echo json_encode(['status' => 'error', 'pesan' => 'Email dan kata sandi wajib diisi.']);
    exit;
}

try {
    $pdo = koneksi();
    $stmt = $pdo->prepare("SELECT id, nama, email, password, role, peran_aplikasi, jenjang, asal_instansi, status_langganan, berakhir_langganan, foto FROM users WHERE email = ? LIMIT 1");
    $stmt->execute([$email]);
    $user = $stmt->fetch();

    if (!$user) {
        http_response_code(401);
        echo json_encode(['status' => 'error', 'pesan' => 'Email belum terdaftar.']);
        exit;
    }

    if (!password_verify($password, $user['password'])) {
        http_response_code(401);
        echo json_encode(['status' => 'error', 'pesan' => 'Kata sandi salah.']);
        exit;
    }

   
    unset($user['password']);

    echo json_encode([
        'status' => 'ok',
        'pesan' => 'Login berhasil',
        'user' => $user
    ]);
} catch (Throwable $e) {
    http_response_code(500);
    echo json_encode(['status' => 'error', 'pesan' => 'Terjadi kesalahan server: ' . $e->getMessage()]);
}