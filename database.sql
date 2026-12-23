-- Basis Data Perpustakaan Digital
-- Milikkasi Laia - Basis Data (UAS)

CREATE DATABASE IF NOT EXISTS perpustakaan;
USE perpustakaan;

-- Tabel users (untuk login)
CREATE TABLE users (
  id INT PRIMARY KEY AUTO_INCREMENT,
  username VARCHAR(50),
  password VARCHAR(100),
  role VARCHAR(20)
);

-- Tabel buku
CREATE TABLE buku (
  id_buku INT PRIMARY KEY AUTO_INCREMENT,
  judul VARCHAR(100),
  pengarang VARCHAR(100),
  tahun INT,
  stok INT
);

-- Tabel anggota
CREATE TABLE anggota (
  id INT PRIMARY KEY AUTO_INCREMENT,
  nama VARCHAR(100),
  nim VARCHAR(20),
  kelas VARCHAR(50)
);

-- Tabel peminjaman
CREATE TABLE peminjaman (
  id_pinjam INT PRIMARY KEY AUTO_INCREMENT,
  id_anggota INT,
  id_buku INT,
  tanggal_pinjam DATE,
  status VARCHAR(20),
  FOREIGN KEY (id_anggota) REFERENCES anggota(id),
  FOREIGN KEY (id_buku) REFERENCES buku(id_buku)
);

-- Data Users (untuk login)
INSERT INTO users (username, password, role) VALUES
('milikkasi', '12345', 'admin'),
('putri', '12345', 'anggota');

-- Data Buku (10)
INSERT INTO buku (judul, pengarang, tahun, stok) VALUES
('Data Dasar', 'Fathansyah', 2020, 10),
('Pemrograman Web', 'Bunafit', 2021, 10),
('Sistem Informasi Manajemen', 'Jogiyanto', 2019, 7),
('Algoritma dan Pemrograman', 'Rinaldi Munir', 2022, 7),
('Jaringan Komputer', 'Andrew Tanenbaum', 2021, 6),
('Struktur Data', 'Abdul Kadir', 2020, 9),
('Rekayasa Perangkat Lunak', 'Pressman', 2019, 5),
('Kecerdasan Buatan', 'Stuart Russell', 2022, 5),
('Statistika', 'Sudjana', 2018, 10),
('Bahasa Inggris', 'Betty Azar', 2020, 12);

-- Data Anggota (5)
INSERT INTO anggota (nama, nim, kelas) VALUES
('Putri Susanti', '001', 'TI - Semester 3'),
('Raden', '002', 'TI - Semester 3'),
('Jono', '003', 'TI - Semester 3'),
('Milik Kasi Laia', '004', 'TI - Semester 3'),
('Sari Dewi', '005', 'TI - Semester 3');

-- Data Peminjaman (4)
INSERT INTO peminjaman (id_anggota, id_buku, tanggal_pinjam, status) VALUES
(1, 1, '2026-12-20', 'Dipinjam'),
(2, 2, '2026-12-21', 'Dipinjam'),
(3, 3, '2026-12-22', 'Dipinjam'),
(4, 4, '2026-12-23', 'Dikembalikan');
