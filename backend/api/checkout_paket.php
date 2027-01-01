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
            'SELECT t.id_transaksi, t.id_user, t.id_paket,
                    COALESCE(p.nama_paket, t.nama_paket) AS nama_paket,
                    t.harga, t.total_bayar, t.metode_pembayaran,
                    t.status_pembayaran, t.status, t.dibuat_pada AS created_at
             FROM transaksi_langganan t
             LEFT JOIN paket_langganan p ON p.id_paket = t.id_paket
             ORDER BY t.id_transaksi DESC
             LIMIT 20'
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

    if (session_status() === PHP_SESSION_NONE && !headers_sent()) {
        @session_start();
    }

    $idPaket = (int) ($body['id_paket'] ?? 0);
    $metode = trim((string) ($body['metode_pembayaran'] ?? ''));

    $rawUser = $body['id_user']
        ?? $body['user_id']
        ?? ($_SESSION['user_id'] ?? $_SESSION['id_user'] ?? null);
    $idUser = ($rawUser !== null && $rawUser !== '') ? (int) $rawUser : null;

    if ($idPaket <= 0 || $metode === '') {
        kirim(['ok' => false, 'message' => 'id_paket dan metode_pembayaran wajib diisi.'], 400);
    }

    if ($idUser !== null && $idUser > 0) {
        $stmtUser = $pdo->prepare('SELECT id FROM users WHERE id = :id LIMIT 1');
        $stmtUser->execute([':id' => $idUser]);
        if (!$stmtUser->fetch()) {
            $idUser = null;
        }
    } else {
        $idUser = null;
    }

    $stmtPaket = $pdo->prepare(
        'SELECT id_paket, nama_paket, harga FROM paket_langganan WHERE id_paket = :id LIMIT 1'
    );
    $stmtPaket->execute([':id' => $idPaket]);
    $paket = $stmtPaket->fetch();

    if (!$paket) {
        kirim(['ok' => false, 'message' => 'Paket langganan tidak ditemukan.'], 404);
    }

    $namaPaket = (string) ($paket['nama_paket'] ?? 'Paket Langganan');
    $totalBayar = angka($paket['harga']) ?? 0;

    $stmtInsert = $pdo->prepare(
        'INSERT INTO transaksi_langganan
            (id_user, id_paket, nama_paket, harga, total_bayar, metode_pembayaran, status_pembayaran, status)
         VALUES
            (:id_user, :id_paket, :nama_paket, :harga, :total_bayar, :metode, :status_pembayaran, :status)'
    );
    $stmtInsert->execute([
        ':id_user' => $idUser,
        ':id_paket' => $idPaket,
        ':nama_paket' => $namaPaket,
        ':harga' => $totalBayar,
        ':total_bayar' => $totalBayar,
        ':metode' => $metode,
        ':status_pembayaran' => 'lunas',
        ':status' => 'aktif',
    ]);

    kirim([
        'ok' => true,
        'data' => [
            'id_transaksi' => (int) $pdo->lastInsertId(),
            'id_user' => $idUser,
            'id_paket' => $idPaket,
            'nama_paket' => $namaPaket,
            'harga' => $totalBayar,
            'total_bayar' => $totalBayar,
            'metode_pembayaran' => $metode,
            'status_pembayaran' => 'lunas',
            'status' => 'aktif',
            'is_premium' => true,
        ],
    ], 201);
});