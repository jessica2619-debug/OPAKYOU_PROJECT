CREATE DATABASE IF NOT EXISTS opakyou_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE opakyou_db;

CREATE TABLE IF NOT EXISTS proyek (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama_proyek VARCHAR(150) NOT NULL,
    nama_produk VARCHAR(100) NOT NULL,
    tanggal_mulai DATE,
    target_penyelesaian DATE,
    deskripsi TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS aktivitas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    kode VARCHAR(5) NOT NULL UNIQUE,
    nama_aktivitas VARCHAR(255) NOT NULL,
    pendahulu VARCHAR(100),
    durasi INT NOT NULL,
    a INT NOT NULL,
    m INT NOT NULL,
    b INT NOT NULL
);

INSERT INTO aktivitas
(kode, nama_aktivitas, pendahulu, durasi, a, m, b)
VALUES
('A', 'Identifikasi kebutuhan produk', '-', 2, 1, 2, 3),
('B', 'Riset pasar dan konsumen', 'A', 3, 2, 3, 4),
('C', 'Penentuan empat varian rasa', 'B', 2, 1, 2, 3),
('D', 'Seleksi pemasok bahan baku', 'A', 3, 2, 3, 4),
('E', 'Pengembangan formulasi empat varian rasa', 'C,D', 4, 3, 4, 5),
('F', 'Uji coba produksi empat varian', 'E', 4, 3, 4, 7),
('G', 'Evaluasi rasa dan revisi resep', 'F', 3, 2, 3, 4),
('H', 'Desain identitas merek Opakyou', 'C', 3, 2, 3, 4),
('I', 'Desain kemasan dan label', 'G,H', 4, 3, 4, 6),
('J', 'Pemeriksaan persyaratan label dan izin', 'I', 2, 1, 2, 3),
('K', 'Pengadaan bahan baku dan kemasan', 'D,G,I', 3, 2, 3, 5),
('L', 'Persiapan alat dan proses produksi', 'G', 2, 1, 2, 3),
('M', 'Produksi batch percobaan', 'J,K,L', 3, 2, 3, 5),
('N', 'Pengujian kualitas produk', 'M', 4, 2, 4, 6),
('O', 'Persiapan pemasaran dan foto produk', 'G,I', 2, 1, 2, 3),
('P', 'Evaluasi akhir, peluncuran, dan awal penjualan', 'N,O', 2, 1, 2, 3)
ON DUPLICATE KEY UPDATE
nama_aktivitas = VALUES(nama_aktivitas),
pendahulu = VALUES(pendahulu),
durasi = VALUES(durasi),
a = VALUES(a),
m = VALUES(m),
b = VALUES(b);
