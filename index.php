<?php
require __DIR__ . '/config.php';
$_SESSION['csrf'] ??= bin2hex(random_bytes(16));
header('Cache-Control: no-store');
$error = '';
$post = $_SERVER['REQUEST_METHOD'] === 'POST';
if ($post && !hash_equals($_SESSION['csrf'], $_POST['csrf'] ?? '')) {
    http_response_code(403);
    exit('Permintaan ditolak.');
}
$aksi = $_POST['aksi'] ?? '';
if ($aksi === 'login') {
    $s = db()->prepare('SELECT id,password FROM users WHERE username=?');
    $u = trim($_POST['username'] ?? '');
    $s->bind_param('s', $u);
    $s->execute();
    $row = $s->get_result()->fetch_assoc();
    if ($row && password_verify($_POST['password'] ?? '', $row['password'])) {
        session_regenerate_id(true);
        $_SESSION['user'] = $row['id'];
        header('Location: index.php'); exit;
    }
    $error = 'Username atau password salah.';
}
if (isset($_SESSION['user']) && $post) {
    $id = (int) ($_POST['id'] ?? 0);
    if ($aksi === 'logout') {
        session_destroy();
        header('Location: index.php'); exit;
    }
    if ($aksi === 'hapus') {
        $s = db()->prepare('DELETE FROM artikel WHERE id=?');
        $s->bind_param('i', $id);
        $s->execute();
        header('Location: index.php'); exit;
    }
    if ($aksi === 'simpan') {
        $judul = trim($_POST['judul'] ?? '');
        $isi = trim($_POST['isi'] ?? '');
        if ($judul === '' || $isi === '') {
            $error = 'Judul dan isi wajib diisi.';
        } else {
            if ($id) {
                $s = db()->prepare('UPDATE artikel SET judul=?, isi=? WHERE id=?');
                $s->bind_param('ssi', $judul, $isi, $id);
            } else {
                $s = db()->prepare('INSERT INTO artikel(judul,isi) VALUES(?,?)');
                $s->bind_param('ss', $judul, $isi);
            }
            $s->execute();
            header('Location: index.php'); exit;
        }
    }
}
require __DIR__ . '/module/artikel/index.php';
