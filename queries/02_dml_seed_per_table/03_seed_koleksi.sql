-- ============================================================================
-- D04 [03/08]: Seed Data Tabel KOLEKSI (6 Koleksi Fisik & 4 Koleksi Digital)
-- ============================================================================
INSERT INTO koleksi (id_koleksi, id_kategori, judul, penulis, penerbit, tahun_terbit, isbn, jenis_koleksi, stok_fisik, file_digital_url)
VALUES ('KOL-001', 'KAT-01', 'Database System Concepts (7th Edition)', 'Abraham Silberschatz', 'McGraw-Hill', 2020, '978-0078022159', 'Fisik', 4, NULL);

INSERT INTO koleksi (id_koleksi, id_kategori, judul, penulis, penerbit, tahun_terbit, isbn, jenis_koleksi, stok_fisik, file_digital_url)
VALUES ('KOL-002', 'KAT-01', 'Oracle Database 26ai SQL & PL/SQL Handbook', 'Thomas Kyte', 'Oracle Press', 2026, '978-1260474811', 'Fisik', 3, NULL);

INSERT INTO koleksi (id_koleksi, id_kategori, judul, penulis, penerbit, tahun_terbit, isbn, jenis_koleksi, stok_fisik, file_digital_url)
VALUES ('KOL-003', 'KAT-02', 'Introduction to Algorithms (4th Edition)', 'Thomas H. Cormen', 'MIT Press', 2022, '978-0262046305', 'Fisik', 5, NULL);

INSERT INTO koleksi (id_koleksi, id_kategori, judul, penulis, penerbit, tahun_terbit, isbn, jenis_koleksi, stok_fisik, file_digital_url)
VALUES ('KOL-004', 'KAT-02', 'Clean Code: A Handbook of Agile Software Craftsmanship', 'Robert C. Martin', 'Prentice Hall', 2008, '978-0132350884', 'Fisik', 2, NULL);

INSERT INTO koleksi (id_koleksi, id_kategori, judul, penulis, penerbit, tahun_terbit, isbn, jenis_koleksi, stok_fisik, file_digital_url)
VALUES ('KOL-005', 'KAT-03', 'Computer Networking: A Top-Down Approach', 'James F. Kurose', 'Pearson', 2021, '978-0136681557', 'Fisik', 3, NULL);

INSERT INTO koleksi (id_koleksi, id_kategori, judul, penulis, penerbit, tahun_terbit, isbn, jenis_koleksi, stok_fisik, file_digital_url)
VALUES ('KOL-006', 'KAT-04', 'Hands-On Machine Learning with Scikit-Learn & TensorFlow', 'Aurelien Geron', 'O''Reilly Media', 2023, '978-1098125974', 'Fisik', 1, NULL);

INSERT INTO koleksi (id_koleksi, id_kategori, judul, penulis, penerbit, tahun_terbit, isbn, jenis_koleksi, stok_fisik, file_digital_url)
VALUES ('KOL-007', 'KAT-01', 'Panduan Praktis Optimasi Query Oracle 26ai (E-Book)', 'Riny Nurhajati', 'UPJ Press', 2026, '978-6230001101', 'Digital', 0, 'https://digilib.upj.ac.id/files/optimasi-oracle-26ai.pdf');

INSERT INTO koleksi (id_koleksi, id_kategori, judul, penulis, penerbit, tahun_terbit, isbn, jenis_koleksi, stok_fisik, file_digital_url)
VALUES ('KOL-008', 'KAT-04', 'Deep Learning Foundations and Vector Search (E-Book)', 'Ian Goodfellow', 'MIT Digital', 2025, '978-0262035613', 'Digital', 0, 'https://digilib.upj.ac.id/files/dl-vector-search.pdf');

INSERT INTO koleksi (id_koleksi, id_kategori, judul, penulis, penerbit, tahun_terbit, isbn, jenis_koleksi, stok_fisik, file_digital_url)
VALUES ('KOL-009', 'KAT-05', 'Jurnal Teknologi Informasi dan Sistem (JITUS) Vol. 12', 'Tim Redaksi JITUS', 'UPJ Research', 2026, NULL, 'Digital', 0, 'https://digilib.upj.ac.id/files/jitus-vol12-2026.pdf');

INSERT INTO koleksi (id_koleksi, id_kategori, judul, penulis, penerbit, tahun_terbit, isbn, jenis_koleksi, stok_fisik, file_digital_url)
VALUES ('KOL-010', 'KAT-03', 'Arsitektur Transmisi Serat Optik & OTDR Modern (E-Book)', 'Luthfi Asefi', 'Telkom Edu', 2025, '978-6230002202', 'Digital', 0, 'https://digilib.upj.ac.id/files/transmisi-optik-otdr.pdf');

COMMIT;

SELECT id_koleksi, id_kategori, judul, jenis_koleksi, stok_fisik FROM koleksi;
