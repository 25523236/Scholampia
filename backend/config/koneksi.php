<?php
// koneksi database (PDO). default-nya setelan MAMP di Mac:
//   MySQL port 3306, user root, password root.
// kalau pakai XAMPP/Laragon/MAMP port standar, biasanya port 3306, password kosong
// bisa juga lewat environment variable DB_HOST / DB_PORT / DB_USER / DB_PASS tanpa edit file ini.

function koneksi(): PDO
{
    static $pdo = null;
    if ($pdo !== null) {
        return $pdo;
    }
    $host = getenv('DB_HOST') ?: '127.0.0.1';
    $port = getenv('DB_PORT') ?: '3306';
    $user = getenv('DB_USER') ?: 'root';
    $pass = getenv('DB_PASS') !== false ? getenv('DB_PASS') : 'root';
    $nama = 'scholampia';

    $pdo = new PDO("mysql:host=$host;port=$port;dbname=$nama;charset=utf8mb4", $user, $pass, [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES => false,
    ]);
    return $pdo;
}
