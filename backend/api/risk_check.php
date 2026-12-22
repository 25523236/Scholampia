<?php
declare(strict_types=1);

require_once __DIR__ . '/_bantu.php';

$origin = $_SERVER['HTTP_ORIGIN'] ?? '';$allowedOrigins = [
    'http://localhost:5173',
    'http://127.0.0.1:5173',
    'http://localhost',
    'http://127.0.0.1',
    'http://localhost:8080',
    'http://127.0.0.1:8080',
];

if (in_array($origin,$allowedOrigins, true)) {
    header("Access-Control-Allow-Origin: {$origin}");
    header('Vary: Origin');
} else {
    header('Access-Control-Allow-Origin: http://localhost:5173');
}

header('Access-Control-Allow-Credentials: true');
header('Access-Control-Allow-Methods: GET, POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type, Authorization, X-Requested-With');
header('Access-Control-Max-Age: 86400');

$method =$_SERVER['REQUEST_METHOD'] ?? 'GET';
if ($method === 'OPTIONS') {
    http_response_code(204);
    exit;
}

/**
 * Fallback heuristik bila Gemini tidak dapat dihubungi atau mengembalikan error.
 *
 * @return array{risk_score:int,risk_level:string,indicators:array<int,string>,recommendation:string,source:string}
 */
function analisisHeuristik(string $judul, string$penyelenggara, string $url, string$biayaText, int $biaya, string$deskripsi): array
{
    $teks = strtolower($judul . ' ' . $penyelenggara . ' ' .$url . ' ' . $biayaText . ' ' .$deskripsi);
    $indicators = [];$score = 0;

    $aturan = [
        ['pola' => 'bayar pendaftaran', 'bobot' => 25, 'label' => 'Meminta biaya pendaftaran'],
        ['pola' => 'pembayaran dahulu', 'bobot' => 30, 'label' => 'Meminta pembayaran di awal'],
        ['pola' => 'biaya admin', 'bobot' => 25, 'label' => 'Menyebut biaya administrasi'],
        ['pola' => 'transfer', 'bobot' => 20, 'label' => 'Mengarahkan transfer langsung'],
        ['pola' => 'tranfer', 'bobot' => 20, 'label' => 'Mengarahkan transfer langsung'],
        ['pola' => '100% langsung', 'bobot' => 25, 'label' => 'Klaim kelulusan pasti / tidak realistis'],
        ['pola' => 'pasti lolos', 'bobot' => 25, 'label' => 'Klaim kelulusan pasti / tidak realistis'],
        ['pola' => 'bit.ly', 'bobot' => 20, 'label' => 'Menggunakan tautan singkat'],
        ['pola' => 'tinyurl', 'bobot' => 20, 'label' => 'Menggunakan tautan singkat'],
        ['pola' => 'wa.me', 'bobot' => 15, 'label' => 'Mengarahkan ke chat pribadi'],
        ['pola' => 'slot terbatas', 'bobot' => 15, 'label' => 'Tekanan urgensi slot terbatas'],
    ];

    foreach ($aturan as$item) {
        if (str_contains($teks,$item['pola'])) {
            $score +=$item['bobot'];
            $indicators[] =$item['label'];
        }
    }

    if ($biaya > 0) {$score += 25;
        $indicators[] = 'Biaya terdeteksi lebih dari 0';
    }

    $penyelenggaraNorm = strtolower(trim($penyelenggara));
    if ($penyelenggaraNorm === '' || in_array($penyelenggaraNorm, ['anon', 'anonim', 'anonymous', '-'], true)) {$score += 20;
        $indicators[] = 'Identitas penyelenggara tidak jelas atau anonim';
    }

    if ($url !== '') {
        $host = strtolower((string) parse_url($url, PHP_URL_HOST));
        if ($host !== '' && !str_ends_with($host, '.go.id') && !str_ends_with($host, '.ac.id') && !str_ends_with($host, '.edu')) {$score += 10;
            $indicators[] = 'Domain bukan institusi resmi (.go.id / .ac.id / .edu)';
        }
    }

    $indicators = array_values(array_unique($indicators));$riskScore = max(0, min(100, $score));$riskLevel = $riskScore >= 60 ? 'tinggi' : ($riskScore >= 30 ? 'sedang' : 'rendah');

    $recommendation = match ($riskLevel) {
        'tinggi' => 'Jangan lakukan transfer atau kirim data pribadi. Verifikasi lewat situs resmi penyelenggara.',
        'sedang' => 'Periksa kembali domain resmi, kontak panitia, dan syarat seleksi sebelum mendaftar.',
        default => 'Indikator risiko rendah, tetap pastikan sumber informasi berasal dari kanal resmi.',
    };

    return [
        'risk_score' => $riskScore,
        'risk_level' => $riskLevel,
        'indicators' => $indicators,
        'recommendation' => $recommendation,
        'source' => 'heuristic',
    ];
}

/**
 * Memanggil Gemini generateContent dan mengembalikan hasil terstruktur.
 *
 * @return array{risk_score:int,risk_level:string,indicators:array<int,string>,recommendation:string,source:string}|null
 */
function analisisGemini(string $judul, string$penyelenggara, string $url, string$biayaText, int $biaya, string$deskripsi): ?array
{
    $apiKey = trim((string) (getenv('GEMINI_API_KEY') ?: ''));
    if ($apiKey === '') {
        error_log('risk_check.php: GEMINI_API_KEY kosong.');
        return null;
    }

    $model = trim((string) (getenv('GEMINI_MODEL') ?: 'gemini-3.5-flash-lite'));
    $model = preg_replace('#^models/#', '', $model) ?: 'gemini-3.5-flash-lite';

    $endpoint = sprintf(
        'https://generativelanguage.googleapis.com/v1beta/models/%s:generateContent?key=%s',
        rawurlencode($model),
        rawurlencode($apiKey)
    );

    $prompt = <<<PROMPT
Anda adalah analis anti-scam beasiswa dan kompetisi di Indonesia untuk platform Scholampia.
Evaluasi data berikut secara objektif dan kembalikan HANYA JSON valid (tanpa markdown fence):
{
  "risk_score": integer 0..100,
  "risk_level": "rendah" | "sedang" | "tinggi",
  "indicators": string[],
  "recommendation": string
}

Data:
- Judul: {$judul}
- Penyelenggara: {$penyelenggara}
- URL: {$url}
- Biaya (angka): {$biaya}
- Biaya (teks): {$biayaText}
- Deskripsi: {$deskripsi}
PROMPT;

    $payload = [
        'contents' => [
            [
                'role' => 'user',
                'parts' => [
                    ['text' => $prompt],
                ],
            ],
        ],
        'generationConfig' => [
            'temperature' => 0.2,
            'responseMimeType' => 'application/json',
        ],
    ];

    $jsonPayload = json_encode($payload, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
    if ($jsonPayload === false) {
        return null;
    }

    $ch = curl_init($endpoint);
    if ($ch === false) {
        return null;
    }

    curl_setopt_array($ch, [
        CURLOPT_POST => true,
        CURLOPT_HTTPHEADER => ['Content-Type: application/json'],
        CURLOPT_POSTFIELDS => $jsonPayload,
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_TIMEOUT => 25,
        CURLOPT_CONNECTTIMEOUT => 10,
    ]);

    $rawResponse = curl_exec($ch);
    $curlErrno = curl_errno($ch);
    $curlError = curl_error($ch);
    $httpCode = (int) curl_getinfo($ch, CURLINFO_HTTP_CODE);

    if ($curlErrno !== 0 || $rawResponse === false) {
    error_log("risk_check.php Gemini cURL error ({$curlErrno}): {$curlError}");
    return null;
    }

    if ($httpCode < 200 || $httpCode >= 300) {
    error_log("risk_check.php Gemini HTTP {$httpCode}: " . substr((string) $rawResponse, 0, 400));
    return null;
    }

    $decoded = json_decode((string)$rawResponse, true);
    if (!is_array($decoded)) {
        error_log('risk_check.php Gemini response bukan JSON valid.');
        return null;
    }

    $textPart = '';
    foreach ($decoded['candidates'][0]['content']['parts'] ?? [] as$part) {
        if (isset($part['text']) && is_string($part['text'])) {
            $textPart .=$part['text'];
        }
    }

    $textPart = trim($textPart);
    if (str_starts_with($textPart, '```')) {
        $textPart = preg_replace('/^```(?:json)?\s*|\s*```$/i', '', $textPart) ?? $textPart;
        $textPart = trim($textPart);
    }

    $parsed = json_decode($textPart, true);
    if (!is_array($parsed)) {
        error_log('risk_check.php output model bukan JSON: ' . substr($textPart, 0, 300));
        return null;
    }

    $riskScore = isset($parsed['risk_score']) ? max(0, min(100, (int) $parsed['risk_score'])) : 0;
    $riskLevel = strtolower(trim((string) ($parsed['risk_level'] ?? '')));
    if (!in_array($riskLevel, ['rendah', 'sedang', 'tinggi'], true)) {
        $riskLevel = $riskScore >= 60 ? 'tinggi' : ($riskScore >= 30 ? 'sedang' : 'rendah');
    }

    $indicators = [];
    if (isset($parsed['indicators']) && is_array($parsed['indicators'])) {
        foreach ($parsed['indicators'] as $ind) {
            $str = trim((string) $ind);
            if ($str !== '') {
                $indicators[] = $str;
            }
        }
    }
    $indicators = array_values(array_unique($indicators));

    $recommendation = trim((string) ($parsed['recommendation'] ?? ''));
    if ($recommendation === '') {
        $recommendation = match ($riskLevel) {
            'tinggi' => 'Jangan lakukan transfer atau kirim data pribadi. Verifikasi lewat situs resmi penyelenggara.',
            'sedang' => 'Periksa kembali domain resmi, kontak panitia, dan syarat seleksi sebelum mendaftar.',
            default => 'Indikator risiko rendah, tetap pastikan sumber informasi berasal dari kanal resmi.',
        };
    }

    return [
        'risk_score' => $riskScore,
        'risk_level' => $riskLevel,
        'indicators' => $indicators,
        'recommendation' => $recommendation,
        'source' => 'gemini',
    ];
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
    $biayaText = trim((string) ($body['biaya_teks'] ?? ($body['biaya'] ?? '0')));
    $biaya = isset($body['biaya']) && is_numeric($body['biaya']) ? max(0, (int) $body['biaya']) : 0;

    $analysis = analisisGemini($judul, $penyelenggara, $url, $biayaText, $biaya, $deskripsi);
    if ($analysis === null) {
        $analysis = analisisHeuristik($judul, $penyelenggara, $url, $biayaText, $biaya, $deskripsi);
    }

    $indicators = $analysis['indicators'];
    if (isset($body['indicators']) && is_array($body['indicators'])) {
        $indicators = array_values(array_unique(array_merge($indicators, array_map('strval', $body['indicators']))));
    }

    $riskScore = $analysis['risk_score'];
    $riskLevel = $analysis['risk_level'];
    $recommendation = $analysis['recommendation'];
    $source = $analysis['source'];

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