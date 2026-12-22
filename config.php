<?php
// Sesuaikan user/password database (default XAMPP: root tanpa password).
ini_set('display_errors', '0');
ini_set('log_errors', '1');
mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);
session_start();
function db(): mysqli {
    static $c;
    if (!$c) {
        $c = new mysqli(getenv('DB_HOST') ?: 'localhost', getenv('DB_USER') ?: 'root', getenv('DB_PASS') ?: '', 'lab10web');
        $c->set_charset('utf8mb4');
    }
    return $c;
}
