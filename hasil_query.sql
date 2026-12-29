-- ============================================================================
-- LAPORAN P11 PRAKTIKUM - PARTITIONING MYSQL (MARIADB / XAMPP)
-- Proyek       : Database Sistem Pembelajaran Bahasa Jepang
-- Database     : belajar_jepang_partisi
-- Nama         : Fajar Kurniawan
-- NIM          : 2602015
-- Kelas        : TI 1A
-- Program Studi: D3 Teknik Informatika - Politeknik Purbaya (2026/2027)
-- Dosen        : Muhamad Ainurohman, S.Kom
-- ============================================================================

-- 0. PASTIKAN KONEKSI MENGGUNAKAN UTF-8 (utf8mb4) UNTUK AKSARA JEPANG
SET NAMES utf8mb4;

-- 1. CEK DUKUNGAN PARTITIONING PADA SERVER
SHOW PLUGINS;

-- 2. MEMBUAT DAN MENGAKTIFKAN DATABASE BARU
DROP DATABASE IF EXISTS belajar_jepang_partisi;

CREATE DATABASE belajar_jepang_partisi
CHARACTER SET utf8mb4;

USE belajar_jepang_partisi;

-- 3. MEMBUAT 4 TABEL INTI TERPARTISI
-- Catatan:
-- - Tanpa FOREIGN KEY karena tabel InnoDB terpartisi tidak mendukung Foreign Key.
-- - Kolom partisi disertakan pada seluruh PRIMARY KEY dan UNIQUE KEY.
-- - Menggunakan utf8mb4 agar aksara Jepang (hiragana/katakana/kanji) tersimpan utuh.

-- 3a. Tabel pelajar - RANGE Partitioning berdasarkan tahun pendaftaran
CREATE TABLE pelajar (
    id_pelajar INT(11) NOT NULL AUTO_INCREMENT,
    nama_pelajar VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    no_hp VARCHAR(15),
    level_saat_ini ENUM('N5', 'N4', 'N3', 'N2', 'N1') DEFAULT 'N5',
    tanggal_daftar DATE NOT NULL,
    PRIMARY KEY (id_pelajar, tanggal_daftar)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
PARTITION BY RANGE (YEAR(tanggal_daftar)) (
    PARTITION p2024 VALUES LESS THAN (2025),
    PARTITION p2025 VALUES LESS THAN (2026),
    PARTITION p2026 VALUES LESS THAN (2027),
    PARTITION p_max VALUES LESS THAN MAXVALUE
);

-- 3b. Tabel kelas - LIST COLUMNS Partitioning berdasarkan level_kelas
-- Tipe level_kelas menggunakan VARCHAR(5) karena ENUM tidak didukung LIST COLUMNS.
CREATE TABLE kelas (
    id_kelas INT(11) NOT NULL AUTO_INCREMENT,
    nama_kelas VARCHAR(100) NOT NULL,
    level_kelas VARCHAR(5) NOT NULL,
    nama_pengajar VARCHAR(100) NOT NULL,
    hari VARCHAR(20),
    jam_mulai TIME,
    jam_selesai TIME,
    PRIMARY KEY (id_kelas, level_kelas)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
PARTITION BY LIST COLUMNS (level_kelas) (
    PARTITION p_pemula VALUES IN ('N5', 'N4'),
    PARTITION p_menengah VALUES IN ('N3', 'N2'),
    PARTITION p_mahir VALUES IN ('N1')
);

-- 3c. Tabel nilai - HASH Partitioning berdasarkan id_pelajar (4 partisi awal)
CREATE TABLE nilai (
    id_nilai INT(11) NOT NULL AUTO_INCREMENT,
    id_pelajar INT(11) NOT NULL,
    id_tes INT(11) NOT NULL,
    skor DECIMAL(5,2) NOT NULL,
    tanggal_input DATE NOT NULL,
    PRIMARY KEY (id_nilai, id_pelajar),
    UNIQUE KEY uq_pelajar_tes (id_pelajar, id_tes)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
PARTITION BY HASH (id_pelajar)
PARTITIONS 4;

-- 3d. Tabel kosakata - KEY Partitioning berdasarkan kata_jepang (4 partisi)
CREATE TABLE kosakata (
    id_kosakata INT(11) NOT NULL AUTO_INCREMENT,
    id_materi INT(11) NOT NULL,
    kata_jepang VARCHAR(100) NOT NULL,
    romaji VARCHAR(100) NOT NULL,
    arti VARCHAR(150) NOT NULL,
    contoh_kalimat TEXT,
    PRIMARY KEY (id_kosakata, kata_jepang)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
PARTITION BY KEY (kata_jepang)
PARTITIONS 4;

-- Verifikasi daftar tabel
SHOW TABLES;

-- 4. INSERT DATA UJI
INSERT INTO pelajar (nama_pelajar, email, no_hp, level_saat_ini, tanggal_daftar) VALUES
('Andi Pratama', 'andi@mail.com', '081234567801', 'N4', '2024-03-10'),
('Budi Santoso', 'budi@mail.com', '081234567802', 'N3', '2024-11-22'),
('Citra Lestari', 'citra@mail.com', '081234567803', 'N5', '2025-02-14'),
('Dina Rahma', 'dina@mail.com', '081234567804', 'N4', '2025-09-05'),
('Eko Wijaya', 'eko@mail.com', '081234567805', 'N5', '2026-01-18'),
('Fajar Kurniawan', 'fajar@mail.com', '081234567806', 'N3', '2026-06-20'),
('Gita Permata', 'gita@mail.com', '081234567807', 'N2', '2026-10-12'),
('Hadi Saputra', 'hadi@mail.com', '081234567808', 'N1', '2027-01-08');

INSERT INTO kelas (nama_kelas, level_kelas, nama_pengajar, hari, jam_mulai, jam_selesai) VALUES
('Bahasa Jepang Dasar A', 'N5', 'Tanaka Sensei', 'Senin', '08:00:00', '10:00:00'),
('Bahasa Jepang Dasar B', 'N5', 'Tanaka Sensei', 'Rabu', '08:00:00', '10:00:00'),
('Percakapan Dasar', 'N4', 'Sato Sensei', 'Selasa', '10:00:00', '12:00:00'),
('Tata Bahasa Menengah', 'N3', 'Yamada Sensei', 'Kamis', '13:00:00', '15:00:00'),
('Persiapan JLPT N2', 'N2', 'Suzuki Sensei', 'Jumat', '13:00:00', '15:00:00'),
('Bahasa Jepang Lanjutan', 'N1', 'Takahashi Sensei', 'Sabtu', '09:00:00', '11:00:00');

INSERT INTO nilai (id_pelajar, id_tes, skor, tanggal_input) VALUES
(1, 1, 88.50, '2026-12-01'),
(2, 1, 91.00, '2026-12-01'),
(3, 1, 76.25, '2026-12-01'),
(4, 1, 84.00, '2026-12-01'),
(5, 2, 90.50, '2026-12-10'),
(6, 2, 95.00, '2026-12-10'),
(7, 2, 82.75, '2026-12-10'),
(8, 2, 87.50, '2026-12-10');

INSERT INTO kosakata (id_materi, kata_jepang, romaji, arti, contoh_kalimat) VALUES
(1, 'こんにちは', 'konnichiwa', 'halo / selamat siang', 'Konnichiwa, genki desu ka.'),
(1, 'ありがとう', 'arigatou', 'terima kasih', 'Tetsudatte kurete arigatou.'),
(2, 'たべる', 'taberu', 'makan', 'Ramen o taberu.'),
(2, 'みず', 'mizu', 'air', 'Mizu o nomimasu.'),
(3, 'がっこう', 'gakkou', 'sekolah', 'Gakkou e ikimasu.'),
(3, 'ともだち', 'tomodachi', 'teman', 'Tomodachi to benkyou shimasu.'),
(4, 'せんせい', 'sensei', 'guru / dosen', 'Sensei ni shitsumon shimasu.'),
(4, 'ほん', 'hon', 'buku', 'Nihongo no hon o yomimasu.');

-- 5. ANALISIS DAN PENGECEKAN DISTRIBUSI BARIS TIAP PARTISI (AWAL)
ANALYZE TABLE pelajar, kelas, nilai, kosakata;

SELECT TABLE_NAME, PARTITION_NAME, TABLE_ROWS
FROM INFORMATION_SCHEMA.PARTITIONS
WHERE TABLE_SCHEMA = 'belajar_jepang_partisi'
ORDER BY TABLE_NAME, PARTITION_ORDINAL_POSITION;

-- 6. PEMILIHAN PARTISI EKSPLISIT, PARTITION PRUNING, DAN CEK UTF-8 HEX
-- Catatan: EXPLAIN PARTITIONS didukung MariaDB & MySQL 5.7. Pada MySQL 8.0+, gunakan EXPLAIN biasa.
SELECT * FROM pelajar PARTITION (p2026);

EXPLAIN PARTITIONS SELECT * FROM pelajar WHERE tanggal_daftar BETWEEN '2026-01-01' AND '2026-12-31';

EXPLAIN PARTITIONS SELECT * FROM kelas WHERE level_kelas = 'N5';

EXPLAIN PARTITIONS SELECT * FROM nilai WHERE id_pelajar = 6;

SELECT id_kosakata, romaji, HEX(kata_jepang) FROM kosakata;

-- 7. MANAJEMEN PARTISI (REORGANIZE PARTITION & ADD PARTITION)
-- Memecah partisi p_max pada tabel pelajar menjadi p2027 dan p_max tanpa kehilangan data
ALTER TABLE pelajar REORGANIZE PARTITION p_max INTO (
    PARTITION p2027 VALUES LESS THAN (2028),
    PARTITION p_max VALUES LESS THAN MAXVALUE
);

-- Menambah 2 partisi pada tabel nilai (dari 4 partisi menjadi 6 partisi)
ALTER TABLE nilai ADD PARTITION PARTITIONS 2;

-- Analisis ulang dan verifikasi distribusi baris terbaru
ANALYZE TABLE pelajar, nilai;

SELECT TABLE_NAME, PARTITION_NAME, TABLE_ROWS
FROM INFORMATION_SCHEMA.PARTITIONS
WHERE TABLE_SCHEMA = 'belajar_jepang_partisi'
  AND TABLE_NAME IN ('pelajar', 'nilai')
ORDER BY TABLE_NAME, PARTITION_ORDINAL_POSITION;
