<?php
// Koneksi database MySQLi untuk proyek Lab10Web
// Sesuaikan host, username, password, dan nama database dengan server lokal Anda.

$dbHost = 'localhost';
$dbUser = 'root';
$dbPass = '';
$dbName = 'lab10web';

$conn = new mysqli($dbHost, $dbUser, $dbPass, $dbName);
if ($conn->connect_error) {
    error_log('Koneksi database gagal: ' . $conn->connect_error);
    http_response_code(500);
    header('Content-Type: application/json; charset=utf-8');
    echo json_encode([
        'success' => false,
        'message' => 'Koneksi database gagal.'
    ]);
    exit;
}
$conn->set_charset('utf8mb4');

// Objek pembungkus sederhana agar sesuai pola $db->conn pada modul
$db = (object) ['conn' => $conn];
