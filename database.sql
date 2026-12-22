CREATE DATABASE IF NOT EXISTS lab10web CHARACTER SET utf8mb4;
USE lab10web;
CREATE TABLE users(id INT AUTO_INCREMENT PRIMARY KEY, username VARCHAR(50) UNIQUE, password VARCHAR(255));
CREATE TABLE artikel(id INT AUTO_INCREMENT PRIMARY KEY, judul VARCHAR(200) NOT NULL, isi TEXT NOT NULL);
INSERT INTO users(username,password) VALUES('admin','$2y$10$bFQ.8IGgiDOA7fKM.he6Ie0UCEw.Z4496abXgPvznXlZd8luEQTx6');
INSERT INTO artikel(judul,isi) VALUES
('Artikel contoh 1',REPEAT('Isi artikel nomor 1 untuk data uji. ',20)),
('Artikel contoh 2',REPEAT('Isi artikel nomor 2 untuk data uji. ',20)),
('Artikel contoh 3',REPEAT('Isi artikel nomor 3 untuk data uji. ',20)),
('Artikel contoh 4',REPEAT('Isi artikel nomor 4 untuk data uji. ',20)),
('Artikel contoh 5',REPEAT('Isi artikel nomor 5 untuk data uji. ',20)),
('Artikel contoh 6',REPEAT('Isi artikel nomor 6 untuk data uji. ',20)),
('Artikel contoh 7',REPEAT('Isi artikel nomor 7 untuk data uji. ',20)),
('Artikel contoh 8',REPEAT('Isi artikel nomor 8 untuk data uji. ',20)),
('Artikel contoh 9',REPEAT('Isi artikel nomor 9 untuk data uji. ',20)),
('Artikel contoh 10',REPEAT('Isi artikel nomor 10 untuk data uji. ',20)),
('Artikel contoh 11',REPEAT('Isi artikel nomor 11 untuk data uji. ',20)),
('Artikel contoh 12',REPEAT('Isi artikel nomor 12 untuk data uji. ',20)),
('Artikel contoh 13',REPEAT('Isi artikel nomor 13 untuk data uji. ',20)),
('Artikel contoh 14',REPEAT('Isi artikel nomor 14 untuk data uji. ',20)),
('Artikel contoh 15',REPEAT('Isi artikel nomor 15 untuk data uji. ',20)),
('Artikel contoh 16',REPEAT('Isi artikel nomor 16 untuk data uji. ',20)),
('Artikel contoh 17',REPEAT('Isi artikel nomor 17 untuk data uji. ',20)),
('Artikel contoh 18',REPEAT('Isi artikel nomor 18 untuk data uji. ',20)),
('Artikel contoh 19',REPEAT('Isi artikel nomor 19 untuk data uji. ',20)),
('Artikel contoh 20',REPEAT('Isi artikel nomor 20 untuk data uji. ',20)),
('Artikel contoh 21',REPEAT('Isi artikel nomor 21 untuk data uji. ',20)),
('Artikel contoh 22',REPEAT('Isi artikel nomor 22 untuk data uji. ',20)),
('Artikel contoh 23',REPEAT('Isi artikel nomor 23 untuk data uji. ',20)),
('Artikel contoh 24',REPEAT('Isi artikel nomor 24 untuk data uji. ',20)),
('Artikel contoh 25',REPEAT('Isi artikel nomor 25 untuk data uji. ',20));
