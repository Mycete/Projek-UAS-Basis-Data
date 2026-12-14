-- ============================================================================
-- D06 [TX-01]: Demonstrasi SAVEPOINT, ROLLBACK TO, dan COMMIT
-- Skenario: Pustakawan mencatat peminjaman PJM-005 untuk USR-007 dengan 2 judul,
--           kemudian buku ke-2 dibatalkan via ROLLBACK TO SAVEPOINT.
-- ============================================================================

-- 1. Kondisi SEBELUM transaksi
SELECT id_koleksi, judul, stok_fisik
FROM koleksi
WHERE id_koleksi IN ('KOL-001', 'KOL-006');

-- 2. Catat header peminjaman & buku pertama (KOL-001)
INSERT INTO peminjaman (id_peminjaman, id_pengguna_anggota, id_pengguna_pustakawan, tanggal_pinjam, tanggal_tenggat, status_peminjaman)
VALUES ('PJM-005', 'USR-007', 'USR-002', DATE '2026-11-05', DATE '2026-11-12', 'Dipinjam');

INSERT INTO detail_peminjaman (id_detail_peminjaman, id_peminjaman, id_koleksi)
VALUES ('DTL-007', 'PJM-005', 'KOL-001');

UPDATE koleksi SET stok_fisik = stok_fisik - 1 WHERE id_koleksi = 'KOL-001';

SAVEPOINT sp_buku_pertama_ok;

-- 3. Tambahkan buku kedua (KOL-006)
INSERT INTO detail_peminjaman (id_detail_peminjaman, id_peminjaman, id_koleksi)
VALUES ('DTL-008', 'PJM-005', 'KOL-006');

UPDATE koleksi SET stok_fisik = stok_fisik - 1 WHERE id_koleksi = 'KOL-006';

-- Kondisi TENGAH (sebelum rollback parsial)
SELECT id_peminjaman, id_koleksi FROM detail_peminjaman WHERE id_peminjaman = 'PJM-005';
SELECT id_koleksi, judul, stok_fisik FROM koleksi WHERE id_koleksi IN ('KOL-001', 'KOL-006');

-- 4. Batalkan hanya penambahan buku kedua
ROLLBACK TO sp_buku_pertama_ok;

-- 5. Simpan permanen transaksi dengan 1 buku pertama
COMMIT;
