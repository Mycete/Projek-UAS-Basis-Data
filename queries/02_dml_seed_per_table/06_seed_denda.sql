-- ============================================================================
-- D04 [06/08]: Seed Data Tabel DENDA (Tarif Rp 2.000/hari keterlambatan)
-- ============================================================================
-- PJM-002 terlambat 3 hari (12 Okt -> 15 Okt) = Rp 6.000 (Sudah Lunas)
INSERT INTO denda (id_denda, id_peminjaman, jumlah_denda, status_bayar, tanggal_bayar)
VALUES ('DND-001', 'PJM-002', 6000.00, 'Lunas', DATE '2026-10-16');

-- PJM-003 terlambat 4 hari (17 Okt -> 21 Okt) = Rp 8.000 (Belum Lunas)
INSERT INTO denda (id_denda, id_peminjaman, jumlah_denda, status_bayar, tanggal_bayar)
VALUES ('DND-002', 'PJM-003', 8000.00, 'Belum Lunas', NULL);

COMMIT;

SELECT * FROM denda;
