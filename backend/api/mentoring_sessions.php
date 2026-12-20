<?php
declare(strict_types=1);

require_once __DIR__ . '/_bantu.php';

header('Access-Control-Allow-Methods: GET, POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type, Authorization');

$method = $_SERVER['REQUEST_METHOD'] ?? 'GET';
if ($method === 'OPTIONS') {
    http_response_code(204);
    exit;
}

jalankan(function () use ($method) {
    $pdo = koneksi();

    if ($method === 'GET') {
        $stmt = $pdo->query(
            'SELECT id_sesi, id_mentor, nama_peserta, email_peserta,
                    jadwal_sesi, topik, status_sesi, created_at
             FROM mentoring_sessions
             ORDER BY id_sesi DESC
             LIMIT 50'
        );

        return ['ok' => true, 'data' => $stmt->fetchAll()];
    }

    if ($method !== 'POST') {
        kirim(['ok' => false, 'message' => 'Metode tidak diizinkan.'], 405);
    }

    $raw = file_get_contents('php://input') ?: '';
    $body = json_decode($raw, true);
    if (!is_array($body)) {
        $body = $_POST;
    }

    $idMentor = (int) ($body['id_mentor'] ?? 0);
    $namaPeserta = trim((string) ($body['nama_peserta'] ?? ''));
    $emailPeserta = trim((string) ($body['email_peserta'] ?? ''));
    $jadwalSesi = trim((string) ($body['jadwal_sesi'] ?? $body['jadwal_waktu'] ?? ''));
    $topik = trim((string) ($body['topik'] ?? ''));

    if ($idMentor <= 0 || $namaPeserta === '' || $emailPeserta === '' || $jadwalSesi === '' || $topik === '') {
        kirim([
            'ok' => false,
            'message' => 'id_mentor, nama_peserta, email_peserta, jadwal_sesi, dan topik wajib diisi.',
        ], 400);
    }

    $stmtMentor = $pdo->prepare('SELECT id_mentor FROM mentors WHERE id_mentor = :id LIMIT 1');
    $stmtMentor->execute([':id' => $idMentor]);
    if (!$stmtMentor->fetch()) {
        kirim(['ok' => false, 'message' => 'Mentor tidak ditemukan.'], 404);
    }

    $stmtInsert = $pdo->prepare(
        'INSERT INTO mentoring_sessions
            (id_mentor, nama_peserta, email_peserta, jadwal_sesi, topik, status_sesi)
         VALUES
            (:id_mentor, :nama_peserta, :email_peserta, :jadwal_sesi, :topik, :status_sesi)'
    );
    $stmtInsert->execute([
        ':id_mentor' => $idMentor,
        ':nama_peserta' => $namaPeserta,
        ':email_peserta' => $emailPeserta,
        ':jadwal_sesi' => $jadwalSesi,
        ':topik' => $topik,
        ':status_sesi' => 'terjadwal',
    ]);

    kirim([
        'ok' => true,
        'data' => [
            'id_sesi' => (int) $pdo->lastInsertId(),
            'id_mentor' => $idMentor,
            'nama_peserta' => $namaPeserta,
            'email_peserta' => $emailPeserta,
            'jadwal_sesi' => $jadwalSesi,
            'topik' => $topik,
            'status_sesi' => 'terjadwal',
        ],
    ], 201);
});