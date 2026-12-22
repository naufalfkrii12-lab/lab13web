# Lab10Web — Praktikum 13
Naufal Fikri (312510350), S1 Teknik Informatika, Universitas Pelita Bangsa

## Fitur
Login/logout, CRUD artikel, API JSON berproteksi sesi, pagination (10 per halaman), pencarian judul dengan debounce 350 ms, token CSRF, prepared statement.

## Kebutuhan
PHP 8.0+ dengan ekstensi mysqli, MySQL/MariaDB (XAMPP cukup), browser modern.

## Instalasi (XAMPP)
1. Ekstrak zip, salin folder `Lab10Web` ke `C:\xampp\htdocs\`.
2. Jalankan Apache dan MySQL dari XAMPP Control Panel.
3. Buka http://localhost/phpmyadmin, pilih Import, pilih `database.sql`, klik Go. Impor cukup sekali.
4. Buka http://localhost/Lab10Web/
5. Login: `admin` / `admin123` (akun uji).

## Struktur
| File | Fungsi |
|---|---|
| `config.php` | Koneksi database dan sesi |
| `index.php` | Login, logout, simpan, hapus |
| `module/artikel/index.php` | Tampilan |
| `api/artikel-list.php` | API daftar artikel |
| `assets/` | CSS dan JavaScript |
| `database.sql` | Tabel, akun uji, 25 artikel |
| `laporan/` | Laporan, screenshot, skrip uji |

## API
`GET api/artikel-list.php?q=kata&page=1` mengembalikan `success`, `data`, `pagination`. Status: 200 berhasil, 401 belum login, 500 kesalahan server. `isi` dipotong 150 karakter.

## Pemecahan masalah
| Gejala | Solusi |
|---|---|
| Access denied | Sesuaikan user/password di `config.php` |
| Unknown database `lab10web` | Impor `database.sql` |
| Table already exists | Database sudah pernah diimpor; hapus `lab10web` bila ingin mengulang |
| Halaman error 500 | Cek `C:\xampp\apache\logs\error.log` |
| Port Apache bentrok | Ganti port, buka `http://localhost:8080/Lab10Web/` |

## Catatan
Untuk pengujian lokal. Belum ada pembatasan percobaan login. `laporan/uji_otomatis.sh` memakai Linux (bash, curl, python3) dan server `127.0.0.1:8000`.
