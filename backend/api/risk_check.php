<?php
declare(strict_types=1);

require_once __DIR__ . '/_bantu.php';

$uploadHelperPath = dirname(__DIR__) . DIRECTORY_SEPARATOR . 'helpers' . DIRECTORY_SEPARATOR . 'upload_helper.php';
if (is_file($uploadHelperPath)) {
    require_once $uploadHelperPath;
}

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
    header('Access-Control-Allow-Origin: http://localhost:8080');
}

header('Access-Control-Allow-Credentials: true');
header('Access-Control-Allow-Methods: GET, POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type, Authorization, X-Requested-With');
header('Access-Control-Max-Age: 86400');

$method = strtoupper((string) ($_SERVER['REQUEST_METHOD'] ?? 'GET'));
if ($method === 'OPTIONS') {
    http_response_code(204);
    exit;
}

function potensialTeks(string $text, int$maxChars = 8000): string
{
    $trimmed = trim($text);
    if ($trimmed === '') {
        return '';
    }
    if (function_exists('mb_substr')) {
        return mb_substr($trimmed, 0,$maxChars, 'UTF-8');
    }
    return substr($trimmed, 0,$maxChars);
}

/**
 * Validasi dan simpan berkas upload (field: 'berkas' atau 'file').
 *
 * @return array{
 *   uploaded:bool,
 *   original_name:?string,
 *   stored_path:?string,
 *   absolute_path:?string,
 *   mime:?string,
 *   size_bytes:?int,
 *   ext:?string,
 *   extracted_text:?string
 * }
 */
if (!function_exists('prosesUploadBerkasRiskCheck')) {
    function prosesUploadBerkasRiskCheck(array $fieldNames = ['berkas', 'file']): array
    {
        $file = null;
        foreach ($fieldNames as$field) {
            if (
                isset($_FILES[$field])
                && is_array($_FILES[$field])
                && (int) ($_FILES[$field]['error'] ?? UPLOAD_ERR_NO_FILE) !== UPLOAD_ERR_NO_FILE
            ) {
                $file = $_FILES[$field];
                break;
            }
        }

        if ($file === null) {
            return [
                'uploaded' => false,
                'original_name' => null,
                'stored_path' => null,
                'absolute_path' => null,
                'mime' => null,
                'size_bytes' => null,
                'ext' => null,
                'extracted_text' => null,
            ];
        }

        $uploadError = (int) ($file['error'] ?? UPLOAD_ERR_NO_FILE);
        if ($uploadError !== UPLOAD_ERR_OK) {
            kirim(['ok' => false, 'message' => "Upload berkas gagal (kode error: {$uploadError})."], 400);
        }

        $sizeBytes = (int) ($file['size'] ?? 0);$maxBytes = 5 * 1024 * 1024; // 5 MB
        if ($sizeBytes <= 0 || $sizeBytes >$maxBytes) {
            kirim(['ok' => false, 'message' => 'Ukuran berkas harus lebih dari 0 byte dan maksimal 5 MB.'], 400);
        }

        $originalName = basename((string) ($file['name'] ?? 'berkas'));$ext = strtolower(pathinfo($originalName, PATHINFO_EXTENSION));$allowedExt = ['pdf', 'png', 'jpg', 'jpeg', 'webp', 'txt'];
        if (!in_array($ext,$allowedExt, true)) {
            kirim([
                'ok' => false,
                'message' => 'Format berkas tidak didukung. Gunakan PDF, JPG, PNG, WEBP, atau TXT.',
            ], 400);
        }

        $tmpName = (string) ($file['tmp_name'] ?? '');
        if ($tmpName === '' || !is_uploaded_file($tmpName)) {
            kirim(['ok' => false, 'message' => 'Berkas upload tidak valid.'], 400);
        }

        $finfo = new finfo(FILEINFO_MIME_TYPE);
        $mime = (string)$finfo->file($tmpName);$allowedMime = [
            'application/pdf',
            'image/png',
            'image/jpeg',
            'image/webp',
            'text/plain',
        ];
        if (!in_array($mime,$allowedMime, true)) {
            kirim(['ok' => false, 'message' => 'Tipe MIME berkas tidak sesuai dengan format yang diizinkan.'], 400);
        }

        $storageDir = dirname(__DIR__) . DIRECTORY_SEPARATOR . 'storage' . DIRECTORY_SEPARATOR . 'risk_uploads';
        if (!is_dir($storageDir) && !mkdir($storageDir, 0775, true) && !is_dir($storageDir)) {
            kirim(['ok' => false, 'message' => 'Gagal menyiapkan direktori penyimpanan berkas.'], 500);
        }

        $safeName = bin2hex(random_bytes(12)) . '.' .$ext;
        $targetPath = $storageDir . DIRECTORY_SEPARATOR . $safeName;

        if (!move_uploaded_file($tmpName,$targetPath)) {
            kirim(['ok' => false, 'message' => 'Gagal menyimpan berkas ke server.'], 500);
        }

        $extractedText = null;
        if ($ext === 'txt') {
            $rawText = @file_get_contents($targetPath);
            if ($rawText !== false) {
                $snippet = potensialTeks($rawText, 8000);
                if ($snippet !== '') {
                    $extractedText =$snippet;
                }
            }
        }

        return [
            'uploaded' => true,
            'original_name' => $originalName,
            'stored_path' => 'backend/storage/risk_uploads/' . $safeName,
            'absolute_path' => $targetPath,
            'mime' => $mime,
            'size_bytes' => $sizeBytes,
            'ext' => $ext,
            'extracted_text' => $extractedText,
        ];
    }
}

function hapusBerkasJikaAda(?string $absolutePath): void
{
    if ($absolutePath !== null && $absolutePath !== '' && is_file($absolutePath)) {
        @unlink($absolutePath);
    }
}

/**
 * Fallback heuristik bila Gemini tidak dapat dihubungi atau mengembalikan error.
 *
 * @return array{risk_score:int,risk_level:string,indicators:array<int,string>,recommendation:string,source:string}
 */
function analisisHeuristik(
    string $judul,
    string $penyelenggara,
    string $url,
    string $biayaText,
    int $biaya,
    string $deskripsi,
    ?string $extractedText = null,
    ?string $fileName = null
): array {
    $teks = strtolower(implode(' ', [$judul,
        $penyelenggara,$url,
        $biayaText,$deskripsi,
        (string) $extractedText,
        (string) $fileName,
    ]));

    $indicators = [];$score = 0;

    $aturan = [
        ['pola' => 'bayar pendaftaran', 'bobot' => 25, 'label' => 'Meminta biaya pendaftaran'],
        ['pola' => 'pembayaran dahulu', 'bobot' => 30, 'label' => 'Meminta pembayaran di awal'],
        ['pola' => 'biaya admin', 'bobot' => 25, 'label' => 'Menyebut biaya administrasi'],
        ['pola' => 'transfer', 'bobot' => 20, 'label' => 'Mengarahkan transfer langsung'],
        ['pola' => 'tranfer', 'bobot' => 20, 'label' => 'Mengarahkan transfer langsung'],
        ['pola' => 'rekening pribadi', 'bobot' => 25, 'label' => 'Menggunakan rekening pribadi'],
        ['pola' => 'ktp', 'bobot' => 15, 'label' => 'Meminta dokumen identitas sensitif'],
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
 * Memanggil Gemini generateContent (mendukung teks + lampiran PDF/gambar) dan mengembalikan hasil terstruktur.
 *
 * @return array{risk_score:int,risk_level:string,indicators:array<int,string>,recommendation:string,source:string}|null
 */
function analisisGemini(
    string $judul,
    string $penyelenggara,
    string $url,
    string $biayaText,
    int $biaya,
    string $deskripsi,
    array $uploadMeta = []
): ?array {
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

    $extractedSection = '';
    if (!empty($uploadMeta['extracted_text'])) {$extractedSection = "\n- Cuplikan isi berkas TXT:\n" . $uploadMeta['extracted_text'];
    }

    $attachmentInfo = '-';
    if (!empty($uploadMeta['uploaded'])) {$attachmentInfo = sprintf(
            '%s (%s, %d bytes)',
            (string) $uploadMeta['original_name'],
            (string) $uploadMeta['mime'],
            (int) $uploadMeta['size_bytes']
        );
    }

    $prompt = <<<PROMPT
Anda adalah analis anti-scam beasiswa dan kompetisi di Indonesia untuk platform Scholampia.
Evaluasi data dan berkas lampiran (jika ada) secara objektif lalu kembalikan HANYA JSON valid (tanpa markdown fence):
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
- Lampiran: {$attachmentInfo}
- Deskripsi: {$deskripsi}{$extractedSection}
PROMPT;

    $parts = [
        ['text' => $prompt],
    ];

    $ext = (string) ($uploadMeta['ext'] ?? '');
    $absPath = (string) ($uploadMeta['absolute_path'] ?? '');
    $mime = (string) ($uploadMeta['mime'] ?? '');
    $sizeBytes = (int) ($uploadMeta['size_bytes'] ?? 0);

    if (
        !empty($uploadMeta['uploaded'])
        && in_array($ext, ['pdf', 'png', 'jpg', 'jpeg', 'webp'], true)
        && $absPath !== ''
        && is_file($absPath)
        && $sizeBytes > 0 &&$sizeBytes <= 4 * 1024 * 1024
    ) {
        $bytes = @file_get_contents($absPath);
        if ($bytes !== false) {$parts[] = [
                'inlineData' => [
                    'mimeType' => $mime,
                    'data' => base64_encode($bytes),
                ],
            ];
        }
    }

    $payload = [
        'contents' => [
            [
                'role' => 'user',
                'parts' => $parts,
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
        CURLOPT_TIMEOUT => 35,
        CURLOPT_CONNECTTIMEOUT => 10,
    ]);

    $rawResponse = curl_exec($ch);
    $curlErrno = curl_errno($ch);
    $curlError = curl_error($ch);
    $httpCode = (int) curl_getinfo($ch, CURLINFO_HTTP_CODE);
    curl_close($ch);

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
                    file_original_name, file_stored_path, file_mime, file_size_bytes, extracted_text,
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
            $row['file_size_bytes'] = $row['file_size_bytes'] !== null ? (int) $row['file_size_bytes'] : null;
            $row['risk_score'] = (int) $row['risk_score'];
            $decoded = json_decode((string) $row['indicators_json'], true);
            $row['indicators'] = is_array($decoded) ? $decoded : [];
            $row['attachment'] = $row['file_stored_path'] !== null ? [
                'original_name' => $row['file_original_name'],
                'stored_path' => $row['file_stored_path'],
                'mime' => $row['file_mime'],
                'size_bytes' => $row['file_size_bytes'],
            ] : null;
        }
        unset($row);

        return ['ok' => true, 'data' => $rows];
    }

    if ($method !== 'POST') {
        kirim(['ok' => false, 'message' => 'Metode tidak diizinkan.'], 405);
    }

    $contentType = (string) ($_SERVER['CONTENT_TYPE'] ?? '');
    $isMultipart = stripos($contentType, 'multipart/form-data') !== false || !empty($_FILES);

    if ($isMultipart) {
        $body = $_POST;
        $uploadMeta = prosesUploadBerkasRiskCheck(['berkas', 'file']);
    } else {
        $raw = file_get_contents('php://input') ?: '';
        $decodedBody = json_decode($raw, true);
        $body = is_array($decodedBody) ? $decodedBody : $_POST;
        $uploadMeta = [
            'uploaded' => false,
            'original_name' => null,
            'stored_path' => null,
            'absolute_path' => null,
            'mime' => null,
            'size_bytes' => null,
            'ext' => null,
            'extracted_text' => null,
        ];
    }

    $judul = trim((string) ($body['judul'] ?? ''));
    $deskripsi = trim((string) ($body['deskripsi'] ?? ''));

    if ($judul === '' && $uploadMeta['uploaded']) {
        $judul = 'Analisis Berkas: ' . (string) $uploadMeta['original_name'];
    }
    if ($deskripsi === '' && $uploadMeta['uploaded']) {
        $deskripsi = !empty($uploadMeta['extracted_text'])
            ? potensialTeks((string) $uploadMeta['extracted_text'], 500)
            : 'Analisis berkas lampiran: ' . (string) $uploadMeta['original_name'];
    }

    if ($judul === '' || $deskripsi === '') {
        hapusBerkasJikaAda($uploadMeta['absolute_path']);
        kirim(['ok' => false, 'message' => 'judul dan deskripsi wajib diisi (atau lampirkan berkas analisis).'], 400);
    }

    $penyelenggara = trim((string) ($body['penyelenggara'] ?? ''));
    $url = trim((string) ($body['url'] ?? ''));
    $biayaText = trim((string) ($body['biaya_teks'] ?? ($body['biaya'] ?? '0')));
    $biayaDigits = preg_replace('/[^\d]/', '', $biayaText) ?? '0';
    $biaya = $biayaDigits !== '' ? max(0, (int) $biayaDigits) : 0;

    $analysis = analisisGemini($judul, $penyelenggara, $url, $biayaText, $biaya, $deskripsi, $uploadMeta);
    if ($analysis === null) {
        $analysis = analisisHeuristik(
            $judul,
            $penyelenggara,
            $url,
            $biayaText,
            $biaya,
            $deskripsi,
            $uploadMeta['extracted_text'],
            $uploadMeta['original_name']
        );
    }

    if (
        $uploadMeta['uploaded']
        && $uploadMeta['extracted_text'] === null
        && $analysis['source'] === 'gemini'
    ) {
        $ringkasan = '[Gemini] ' . $analysis['recommendation'];
        if (!empty($analysis['indicators'])) {
            $ringkasan .= ' | Indikator: ' . implode('; ', $analysis['indicators']);
        }
        $uploadMeta['extracted_text'] = potensialTeks($ringkasan, 8000);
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

    try {
        $stmt = $pdo->prepare(
            'INSERT INTO risk_checks
                (judul, penyelenggara, url, biaya, deskripsi,
                 file_original_name, file_stored_path, file_mime, file_size_bytes, extracted_text,
                 risk_score, risk_level, indicators_json, recommendation, source)
             VALUES
                (:judul, :penyelenggara, :url, :biaya, :deskripsi,
                 :file_original_name, :file_stored_path, :file_mime, :file_size_bytes, :extracted_text,
                 :risk_score, :risk_level, :indicators_json, :recommendation, :source)'
        );
        $stmt->execute([
            ':judul' => $judul,
            ':penyelenggara' => $penyelenggara !== '' ? $penyelenggara : null,
            ':url' => $url !== '' ? $url : null,
            ':biaya' => $biaya,
            ':deskripsi' => $deskripsi,
            ':file_original_name' => $uploadMeta['original_name'],
            ':file_stored_path' => $uploadMeta['stored_path'],
            ':file_mime' => $uploadMeta['mime'],
            ':file_size_bytes' => $uploadMeta['size_bytes'],
            ':extracted_text' => $uploadMeta['extracted_text'],
            ':risk_score' => $riskScore,
            ':risk_level' => $riskLevel,
            ':indicators_json' => $indicatorsJson,
            ':recommendation' => $recommendation,
            ':source' => $source,
        ]);
    } catch (Throwable $e) {
        hapusBerkasJikaAda($uploadMeta['absolute_path']);
        error_log('risk_check.php DB insert error: ' . $e->getMessage());
        kirim(['ok' => false, 'message' => 'Gagal menyimpan hasil analisis ke database.'], 500);
    }

    $idCheck = (int) $pdo->lastInsertId();
    $attachment = $uploadMeta['uploaded'] ? [
        'original_name' => $uploadMeta['original_name'],
        'stored_path' => $uploadMeta['stored_path'],
        'mime' => $uploadMeta['mime'],
        'size_bytes' => $uploadMeta['size_bytes'],
    ] : null;

    kirim([
        'ok' => true,
        'data' => [
            'id_check' => $idCheck,
            'judul' => $judul,
            'penyelenggara' => $penyelenggara !== '' ? $penyelenggara : null,
            'url' => $url !== '' ? $url : null,
            'biaya' => $biaya,
            'deskripsi' => $deskripsi,
            'file_original_name' => $uploadMeta['original_name'],
            'file_stored_path' => $uploadMeta['stored_path'],
            'file_mime' => $uploadMeta['mime'],
            'file_size_bytes' => $uploadMeta['size_bytes'],
            'extracted_text' => $uploadMeta['extracted_text'],
            'attachment' => $attachment,
            'risk_score' => $riskScore,
            'risk_level' => $riskLevel,
            'indicators' => $indicators,
            'recommendation' => $recommendation,
            'source' => $source,
        ],
    ], 201);
});