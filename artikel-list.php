<?php
require __DIR__ . '/../config.php';
header('Content-Type: application/json; charset=utf-8');
if (!isset($_SESSION['user'])) {
    http_response_code(401);
    echo json_encode(['success' => false, 'message' => 'Silakan login.']);
    exit;
}
try {
    $q = $_GET['q'] ?? '';
    $q = is_string($q) ? trim($q) : '';
    $page = max(1, (int) filter_input(INPUT_GET, 'page', FILTER_VALIDATE_INT));
    $per = 10;
    $offset = ($page - 1) * $per;
    $like = '%' . addcslashes($q, '%_\\') . '%';
    $s = db()->prepare('SELECT COUNT(*) total FROM artikel WHERE judul LIKE ?');
    $s->bind_param('s', $like);
    $s->execute();
    $total = (int) $s->get_result()->fetch_assoc()['total'];
    $s = db()->prepare('SELECT id, judul, LEFT(isi, 150) AS isi FROM artikel WHERE judul LIKE ? ORDER BY id DESC LIMIT ? OFFSET ?');
    $s->bind_param('sii', $like, $per, $offset);
    $s->execute();
    echo json_encode(['success' => true, 'data' => $s->get_result()->fetch_all(MYSQLI_ASSOC),
        'pagination' => ['current_page' => $page, 'per_page' => $per, 'total' => $total, 'total_pages' => (int) ceil($total / $per)]], JSON_UNESCAPED_UNICODE);
} catch (Throwable $e) {
    http_response_code(500);
    error_log($e->getMessage());
    echo json_encode(['success' => false, 'message' => 'Terjadi kesalahan saat mengambil data.']);
}
