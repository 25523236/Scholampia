<?php
declare(strict_types=1);

require_once __DIR__ . '/_bantu.php';

$origin = $_SERVER['HTTP_ORIGIN'] ?? '';
$allowedOrigins = [
    'http://localhost:5173',
    'http://127.0.0.1:5173',
    'http://localhost',
    'http://127.0.0.1',
];

if (in_array($origin, $allowedOrigins, true)) {
    header("Access-Control-Allow-Origin: {$origin}");
    header('Vary: Origin');
} else {
    header('Access-Control-Allow-Origin: http://localhost:5173');
}

header('Access-Control-Allow-Credentials: true');
header('Access-Control-Allow-Methods: GET, POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type, Authorization, X-Requested-With');
header('Access-Control-Max-Age: 86400');

$method = $_SERVER['REQUEST_METHOD'] ?? 'GET';
if ($method === 'OPTIONS') {
    http_response_code(204);
    exit;
}

jalankan(function () use ($method) {
    $pdo = koneksi();

    if ($method === 'GET') {
        $stmt = $pdo->query(
            'SELECT id_check, judul, penyelenggara, url, biaya, deskripsi,
                    risk_score, risk_level, indicators_json, recommendation,
                    source, dibuat_pada
             FROM risk_checks
             ORDER BY id_check DESC
             LIMIT 50'
        );
        $rows = $stmt->fetchAll();
        foreach ($rows as &$row) {
            $row['id_check'] = (int) $row['id_check'];
            $row['biaya'] = (int) $row['biaya'];
            $row['risk_score'] = (int) $row['risk_score'];
            $decoded = json_decode((string) $row['indicators_json'], true);
            $row['indicators'] = is_array($decoded) ? $decoded : [];
        }
        unset($row);

        return ['ok' => true, 'data' => $rows];
    }

    if ($method !== 'POST') {
        kirim(['ok' => false, 'message' => 'Metode tidak diizinkan.'], 405);
    }

    $raw = file_get_contents('php://input') ?: '';
    $body = json_decode($raw, true);
    if (!is_array($body)) {
        $body = $_POST;
    }

    $judul = trim((string) ($body['judul'] ?? ''));
    $deskripsi = trim((string) ($body['deskripsi'] ?? ''));
    if ($judul === '' || $deskripsi === '') {
        kirim(['ok' => false, 'message' => 'judul dan deskripsi wajib diisi.'], 400);
    }

    $penyelenggara = trim((string) ($body['penyelenggara'] ?? ''));
    $url = trim((string) ($body['url'] ?? ''));
    $biaya = isset($body['biaya']) ? max(0, (int) $body['biaya']) : 0;
    $source = trim((string) ($body['source'] ?? 'heuristic')) ?: 'heuristic';

    $teksGabungan = strtolower($judul . ' ' . $penyelenggara . ' ' . $url . ' ' . $deskripsi);
    $indicators = [];
    $score = 0;

    $aturan = [
        ['pola' => 'bayar pendaftaran', 'bobot' => 25, 'label' => 'Meminta biaya pendaftaran'],
        ['pola' => 'biaya admin', 'bobot' => 25, 'label' => 'Menyebut biaya administrasi'],
        ['pola' => 'transfer', 'bobot' => 20, 'label' => 'Mengarahkan transfer langsung'],
        ['pola' => 'tranfer', 'bobot' => 20, 'label' => 'Mengarahkan transfer langsung'],
        ['pola' => 'bit.ly', 'bobot' => 20, 'label' => 'Menggunakan tautan singkat'],
        ['pola' => 'tinyurl', 'bobot' => 20, 'label' => 'Menggunakan tautan singkat'],
        ['pola' => 'wa.me', 'bobot' => 15, 'label' => 'Mengarahkan ke chat pribadi'],
        ['pola' => 'slot terbatas', 'bobot' => 15, 'label' => 'Tekanan urgensi slot terbatas'],
    ];

    foreach ($aturan as $item) {
        if (str_contains($teksGabungan, $item['pola'])) {
            $score += $item['bobot'];
            $indicators[] = $item['label'];
        }
    }
    if ($biaya > 0) {
        $score += 25;
        $indicators[] = 'Biaya terdeteksi lebih dari 0';
    }

    if (isset($body['indicators']) && is_array($body['indicators'])) {
        $indicators = array_values(array_unique(array_merge($indicators, array_map('strval', $body['indicators']))));
    }

    $riskScore = isset($body['risk_score']) ? max(0, min(100, (int) $body['risk_score'])) : min(100, $score);

    $riskLevel = strtolower(trim((string) ($body['risk_level'] ?? '')));
    if (!in_array($riskLevel, ['rendah', 'sedang', 'tinggi'], true)) {
        if ($riskScore >= 60) {
            $riskLevel = 'tinggi';
        } elseif ($riskScore >= 30) {
            $riskLevel = 'sedang';
        } else {
            $riskLevel = 'rendah';
        }
    }

    $recommendation = trim((string) ($body['recommendation'] ?? ''));
    if ($recommendation === '') {
        $recommendation = match ($riskLevel) {
            'tinggi' => 'Jangan lakukan transfer atau kirim data pribadi. Verifikasi lewat situs resmi penyelenggara.',
            'sedang' => 'Periksa kembali domain resmi, kontak panitia, dan syarat seleksi sebelum mendaftar.',
            default => 'Indikator risiko rendah, tetap pastikan sumber informasi berasal dari kanal resmi.',
        };
    }

    $indicatorsJson = json_encode($indicators, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES) ?: '[]';

    $stmt = $pdo->prepare(
        'INSERT INTO risk_checks
            (judul, penyelenggara, url, biaya, deskripsi, risk_score, risk_level, indicators_json, recommendation, source)
         VALUES
            (:judul, :penyelenggara, :url, :biaya, :deskripsi, :risk_score, :risk_level, :indicators_json, :recommendation, :source)'
    );
    $stmt->execute([
        ':judul' => $judul,
        ':penyelenggara' => $penyelenggara !== '' ? $penyelenggara : null,
        ':url' => $url !== '' ? $url : null,
        ':biaya' => $biaya,
        ':deskripsi' => $deskripsi,
        ':risk_score' => $riskScore,
        ':risk_level' => $riskLevel,
        ':indicators_json' => $indicatorsJson,
        ':recommendation' => $recommendation,
        ':source' => $source,
    ]);

    kirim([
        'ok' => true,
        'data' => [
            'id_check' => (int) $pdo->lastInsertId(),
            'judul' => $judul,
            'penyelenggara' => $penyelenggara !== '' ? $penyelenggara : null,
            'url' => $url !== '' ? $url : null,
            'biaya' => $biaya,
            'deskripsi' => $deskripsi,
            'risk_score' => $riskScore,
            'risk_level' => $riskLevel,
            'indicators' => $indicators,
            'recommendation' => $recommendation,
            'source' => $source,
        ],
    ], 201);
});