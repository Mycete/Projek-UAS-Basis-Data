-- ============================================================================
-- D04 [08/08]: Seed Data Tabel ULASAN
-- ============================================================================
INSERT INTO ulasan (id_ulasan, id_pengguna, id_koleksi, rating, komentar, tanggal_ulasan)
VALUES ('ULS-001', 'USR-004', 'KOL-001', 5, 'Penjelasan normalisasi dan transaksi sangat sistematis dan mudah dipahami.', DATE '2026-10-08');

INSERT INTO ulasan (id_ulasan, id_pengguna, id_koleksi, rating, komentar, tanggal_ulasan)
VALUES ('ULS-002', 'USR-004', 'KOL-007', 5, 'E-book sangat membantu untuk memahami pembacaan Execution Plan di Oracle 26ai.', DATE '2026-10-13');

INSERT INTO ulasan (id_ulasan, id_pengguna, id_koleksi, rating, komentar, tanggal_ulasan)
VALUES ('ULS-003', 'USR-005', 'KOL-002', 4, 'Contoh sintaks PL/SQL trigger dan cursor lengkap, sangat relevan untuk proyek.', DATE '2026-10-16');

INSERT INTO ulasan (id_ulasan, id_pengguna, id_koleksi, rating, komentar, tanggal_ulasan)
VALUES ('ULS-004', 'USR-007', 'KOL-007', 4, 'Ringkas, padat, dan langsung ke studi kasus tuning indeks.', DATE '2026-10-21');

COMMIT;

SELECT * FROM ulasan;
