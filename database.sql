-- =================================================
-- PERPUSTAKAAN DIGITAL - MILIKKASI LAIA
-- Mata Kuliah : Basis Data (UAS)
-- Database : perpustakaan_digital
-- =================================================

CREATE DATABASE IF NOT EXISTS perpustakaan_digital;
USE perpustakaan_digital;

-- TABEL ADMIN (LOGIN)
CREATE TABLE admin (
  id_admin INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) NOT NULL UNIQUE,
  password VARCHAR(100) NOT NULL,
  nama_lengkap VARCHAR(100)
);

INSERT INTO admin (username, password, nama_lengkap) VALUES
('milikkasi', 'milikkasi123', 'Milikkasi Laia');

-- TABEL BUKU
CREATE TABLE buku (
  id_buku INT AUTO_INCREMENT PRIMARY KEY,
  judul VARCHAR(150) NOT NULL,
  pengarang VARCHAR(100),
  tahun_terbit INT,
  stok INT DEFAULT 0
);

INSERT INTO buku (judul, pengarang, tahun_terbit, stok) VALUES
('Basis Data', 'Fathansyah', 2020, 10),
('Pemrograman Web', 'Bunafit', 2021, 8),
('Sistem Informasi Manajemen', 'Jogiyanto', 2019, 5);

-- TABEL ANGGOTA
CREATE TABLE anggota (
  id_anggota INT AUTO_INCREMENT PRIMARY KEY,
  nama VARCHAR(100) NOT NULL,
  nim VARCHAR(20) UNIQUE,
  kelas VARCHAR(50)
);

INSERT INTO anggota (nama, nim, kelas) VALUES
('Putri Susanti', '001', 'TI - Semester 3'),
('Raden', '002', 'TI - Semester 3'),
('Jono', '003', 'TI - Semester 3');

-- TABEL PEMINJAMAN
CREATE TABLE peminjaman (
  id_pinjam INT AUTO_INCREMENT PRIMARY KEY,
  id_buku INT,
  id_anggota INT,
  tanggal_pinjam DATE,
  status VARCHAR(20) DEFAULT 'Dipinjam',
  FOREIGN KEY (id_buku) REFERENCES buku(id_buku),
  FOREIGN KEY (id_anggota) REFERENCES anggota(id_anggota)
);

-- CONTOH QUERY LAPORAN
-- SELECT * FROM buku;
-- SELECT * FROM anggota;
-- SELECT peminjaman.id_pinjam, buku.judul, anggota.nama, peminjaman.tanggal_pinjam
-- FROM peminjaman
-- JOIN buku ON peminjaman.id_buku = buku.id_buku
-- JOIN anggota ON peminjaman.id_anggota = anggota.id_anggota;
