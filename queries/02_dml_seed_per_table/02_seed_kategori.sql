-- ============================================================================
-- D04 [02/08]: Seed Data Tabel KATEGORI
-- ============================================================================
INSERT INTO kategori (id_kategori, nama_kategori, deskripsi)
VALUES ('KAT-01', 'Basis Data & Sistem Informasi', 'Buku teks dan referensi perancangan basis data, SQL, dan sistem informasi.');

INSERT INTO kategori (id_kategori, nama_kategori, deskripsi)
VALUES ('KAT-02', 'Algoritma & Pemrograman', 'Struktur data, desain analisis algoritma, dan rekayasa perangkat lunak.');

INSERT INTO kategori (id_kategori, nama_kategori, deskripsi)
VALUES ('KAT-03', 'Jaringan Komputer & Keamanan', 'Infrastruktur jaringan, transmisi data, dan keamanan siber.');

INSERT INTO kategori (id_kategori, nama_kategori, deskripsi)
VALUES ('KAT-04', 'Kecerdasan Buatan & Sains Data', 'Machine learning, data mining, dan komputasi numerik.');

INSERT INTO kategori (id_kategori, nama_kategori, deskripsi)
VALUES ('KAT-05', 'Jurnal & Prosiding Ilmiah', 'Publikasi penelitian terakreditasi dan prosiding konferensi.');

COMMIT;

SELECT * FROM kategori;
