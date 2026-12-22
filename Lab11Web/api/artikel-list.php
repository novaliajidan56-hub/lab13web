<?php
require_once __DIR__ . '/../config.php';
header('Content-Type: application/json; charset=utf-8');

try {
    // Opsional: aktifkan pemeriksaan sesi jika endpoint wajib login.
    // session_start();
    // if (empty($_SESSION['user_id'])) {
    //     http_response_code(401);
    //     echo json_encode(['success' => false, 'message' => 'Unauthorized']);
    //     exit;
    // }

    $conn = $db->conn;

    // 1. Validasi parameter input di sisi server.
    $keyword = trim($_GET['q'] ?? '');
    $page = filter_input(INPUT_GET, 'page', FILTER_VALIDATE_INT);
    $page = ($page && $page > 0) ? $page : 1;

    // Whitelist jumlah data per halaman (5, 10, atau 20).
    $allowedPerPage = [5, 10, 20];
    $reqPerPage = filter_input(INPUT_GET, 'per_page', FILTER_VALIDATE_INT);
    $perPage = in_array($reqPerPage, $allowedPerPage, true) ? $reqPerPage : 10;

    // Whitelist kolom pengurutan untuk mencegah SQL Injection.
    $sortMap = [
        'terbaru' => 'id DESC',
        'terlama' => 'id ASC'
    ];
    $sortKey = $_GET['sort'] ?? 'terbaru';
    $orderBy = $sortMap[$sortKey] ?? 'id DESC';

    $offset = ($page - 1) * $perPage;
    $like = '%' . $keyword . '%';

    // 2. Hitung total data yang cocok (pencarian judul dan isi).
    $countSql = "SELECT COUNT(*) AS total
                 FROM artikel
                 WHERE judul LIKE ? OR isi LIKE ?";
    $countStmt = $conn->prepare($countSql);
    $countStmt->bind_param("ss", $like, $like);
    $countStmt->execute();
    $total = (int) $countStmt->get_result()->fetch_assoc()['total'];
    $countStmt->close();

    // 3. Ambil data sesuai halaman yang diminta.
    $dataSql = "SELECT id, judul, isi
                FROM artikel
                WHERE judul LIKE ? OR isi LIKE ?
                ORDER BY {$orderBy}
                LIMIT ? OFFSET ?";
    $dataStmt = $conn->prepare($dataSql);
    $dataStmt->bind_param("ssii", $like, $like, $perPage, $offset);
    $dataStmt->execute();
    $result = $dataStmt->get_result();

    $items = [];
    while ($row = $result->fetch_assoc()) {
        $items[] = $row;
    }
    $dataStmt->close();

    $totalPages = (int) ceil($total / $perPage);

    echo json_encode([
        'success' => true,
        'data' => $items,
        'pagination' => [
            'current_page' => $page,
            'per_page' => $perPage,
            'sort' => array_key_exists($sortKey, $sortMap) ? $sortKey : 'terbaru',
            'total' => $total,
            'total_pages' => $totalPages
        ]
    ], JSON_UNESCAPED_UNICODE);

} catch (Throwable $e) {
    http_response_code(500);
    error_log($e->getMessage());
    echo json_encode([
        'success' => false,
        'message' => 'Terjadi kesalahan saat mengambil data.'
    ]);
}
