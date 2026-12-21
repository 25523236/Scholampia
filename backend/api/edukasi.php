<?php
declare(strict_types=1);

require_once __DIR__ . '/_bantu.php';

function ambil_pdo(): PDO
{
    if (function_exists('koneksi')) {
        $pdo = koneksi();
        if ($pdo instanceof PDO) {
            return $pdo;
        }
    }

    if (function_exists('db')) {
        $pdo = db();
        if ($pdo instanceof PDO) {
            return $pdo;
        }
    }

    global $pdo;
    if ($pdo instanceof PDO) {
        return $pdo;
    }

    throw new RuntimeException('Objek PDO tidak ditemukan di backend/config/koneksi.php.');
}

$method = $_SERVER['REQUEST_METHOD'] ?? 'GET';

if ($method === 'GET') {
    jalankan(function () {
        $pdo = ambil_pdo();
        $id = isset($_GET['id']) ? (int) $_GET['id'] : 0;
        $kategori = trim((string) ($_GET['kategori'] ?? ''));
        $q = trim((string) ($_GET['q'] ?? ''));

        if ($id > 0) {
            $stmt = $pdo->prepare(
                'SELECT id_edukasi, judul, kategori, ringkasan, konten, sumber, durasi_baca, url, url_lain, tanggal_terbit
                 FROM edukasi_anti_scam
                 WHERE id_edukasi = :id
                 LIMIT 1'
            );
            $stmt->execute([':id' => $id]);
            $row = $stmt->fetch(PDO::FETCH_ASSOC);

            if (!$row) {
                kirim(['ok' => false, 'message' => 'Artikel edukasi tidak ditemukan.'], 404);
            }

            return ['ok' => true, 'data' => $row];
        }

        $where = [];
        $params = [];

        if ($kategori !== '' && strtolower($kategori) !== 'semua') {
            $where[] = 'LOWER(kategori) = LOWER(:kategori)';
            $params[':kategori'] = $kategori;
        }

        if ($q !== '') {
            $where[] = '(judul LIKE :q OR ringkasan LIKE :q OR konten LIKE :q)';
            $params[':q'] = '%' . $q . '%';
        }

        $sql = 'SELECT id_edukasi, judul, kategori, ringkasan, konten, sumber, durasi_baca, url, url_lain, tanggal_terbit
                FROM edukasi_anti_scam';
        if ($where) {
            $sql .= ' WHERE ' . implode(' AND ', $where);
        }
        $sql .= ' ORDER BY tanggal_terbit DESC, id_edukasi DESC';

        $stmt = $pdo->prepare($sql);
        $stmt->execute($params);
        $rows = $stmt->fetchAll(PDO::FETCH_ASSOC);

        return ['ok' => true, 'data' => $rows];
    });
}

if ($method === 'POST') {
    jalankan(function () {
        $pdo = ambil_pdo();
        $raw = file_get_contents('php://input');
        $body = json_decode($raw ?: '', true);
        if (!is_array($body)) {
            $body = $_POST;
        }

        $judul = trim((string) ($body['judul'] ?? ''));
        $kategori = trim((string) ($body['kategori'] ?? 'Umum'));
        $ringkasan = trim((string) ($body['ringkasan'] ?? ''));
        $konten = trim((string) ($body['konten'] ?? ''));
        $sumber = trim((string) ($body['sumber'] ?? 'Tim Scholampia'));
        $durasiBaca = trim((string) ($body['durasi_baca'] ?? '3 menit'));
        $tanggalTerbit = trim((string) ($body['tanggal_terbit'] ?? date('Y-m-d')));

        if ($judul === '' || $ringkasan === '' || $konten === '') {
            kirim(['ok' => false, 'message' => 'Judul, ringkasan, dan konten wajib diisi.'], 400);
        }

        $stmt = $pdo->prepare(
            'INSERT INTO edukasi_anti_scam
               (judul, kategori, ringkasan, konten, sumber, durasi_baca, tanggal_terbit)
             VALUES
               (:judul, :kategori, :ringkasan, :konten, :sumber, :durasi_baca, :tanggal_terbit)'
        );
        $stmt->execute([
            ':judul' => $judul,
            ':kategori' => $kategori,
            ':ringkasan' => $ringkasan,
            ':konten' => $konten,
            ':sumber' => $sumber,
            ':durasi_baca' => $durasiBaca,
            ':tanggal_terbit' => $tanggalTerbit,
        ]);

        $newId = (int) $pdo->lastInsertId();
        kirim([
            'ok' => true,
            'message' => 'Artikel edukasi berhasil ditambahkan.',
            'data' => [
                'id_edukasi' => $newId,
                'judul' => $judul,
                'kategori' => $kategori,
                'ringkasan' => $ringkasan,
                'konten' => $konten,
                'sumber' => $sumber,
                'durasi_baca' => $durasiBaca,
                'tanggal_terbit' => $tanggalTerbit,
            ],
        ], 201);
    });
}

kirim(['ok' => false, 'message' => 'Method tidak diizinkan.'], 405);