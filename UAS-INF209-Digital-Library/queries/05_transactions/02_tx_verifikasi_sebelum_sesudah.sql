-- ============================================================================
-- D06 [TX-02]: Bukti Hasil Akhir Setelah ROLLBACK TO SAVEPOINT & COMMIT
-- ============================================================================
SELECT id_peminjaman, id_pengguna_anggota, tanggal_pinjam, tanggal_tenggat, status_peminjaman
FROM peminjaman
WHERE id_peminjaman = 'PJM-005';

SELECT id_detail_peminjaman, id_peminjaman, id_koleksi
FROM detail_peminjaman
WHERE id_peminjaman = 'PJM-005';

SELECT id_koleksi, judul, stok_fisik
FROM koleksi
WHERE id_koleksi IN ('KOL-001', 'KOL-006');
