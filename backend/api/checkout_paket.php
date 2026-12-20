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
            'SELECT t.id_transaksi, t.id_user, t.id_paket, p.nama_paket,
                    t.metode_pembayaran, t.status_pembayaran, t.total_bayar, t.created_at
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

    $idPaket = (int) ($body['id_paket'] ?? 0);
    $metode = trim((string) ($body['metode_pembayaran'] ?? ''));
    $idUser = isset($body['id_user']) && $body['id_user'] !== '' ? (int) $body['id_user'] : null;

    if ($idPaket <= 0 || $metode === '') {
        kirim(['ok' => false, 'message' => 'id_paket dan metode_pembayaran wajib diisi.'], 400);
    }

    $stmtPaket = $pdo->prepare(
        'SELECT id_paket, nama_paket, harga FROM paket_langganan WHERE id_paket = :id LIMIT 1'
    );
    $stmtPaket->execute([':id' => $idPaket]);
    $paket = $stmtPaket->fetch();

    if (!$paket) {
        kirim(['ok' => false, 'message' => 'Paket langganan tidak ditemukan.'], 404);
    }

    $totalBayar = angka($paket['harga']) ?? 0;

    $stmtInsert = $pdo->prepare(
        'INSERT INTO transaksi_langganan
            (id_user, id_paket, metode_pembayaran, status_pembayaran, total_bayar)
         VALUES
            (:id_user, :id_paket, :metode, :status, :total)'
    );
    $stmtInsert->execute([
        ':id_user' => $idUser,
        ':id_paket' => $idPaket,
        ':metode' => $metode,
        ':status' => 'lunas',
        ':total' => $totalBayar,
    ]);

    kirim([
        'ok' => true,
        'data' => [
            'id_transaksi' => (int) $pdo->lastInsertId(),
            'id_paket' => $idPaket,
            'nama_paket' => $paket['nama_paket'],
            'metode_pembayaran' => $metode,
            'status_pembayaran' => 'lunas',
            'total_bayar' => $totalBayar,
            'is_premium' => true,
        ],
    ], 201);
});