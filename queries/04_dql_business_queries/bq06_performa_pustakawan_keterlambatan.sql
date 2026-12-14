-- ============================================================================
-- D05 [BQ-06]: Conditional Aggregation (CASE WHEN + GROUP BY)
-- Pertanyaan Bisnis: Berapa total transaksi peminjaman fisik yang diproses tiap
-- pustakawan dan berapa persentase transaksi yang berakhir terlambat?
-- ============================================================================
SELECT
    ptg.id_pengguna AS id_pustakawan,
    ptg.nama_lengkap AS nama_pustakawan,
    COUNT(p.id_peminjaman) AS total_transaksi_diproses,
    SUM(CASE WHEN p.status_peminjaman = 'Terlambat' THEN 1 ELSE 0 END) AS jumlah_terlambat,
    ROUND(
        (SUM(CASE WHEN p.status_peminjaman = 'Terlambat' THEN 1 ELSE 0 END) / COUNT(p.id_peminjaman)) * 100,
        2
    ) AS persentase_terlambat
FROM pengguna ptg
JOIN peminjaman p ON ptg.id_pengguna = p.id_pengguna_pustakawan
WHERE ptg.peran IN ('Pustakawan', 'Admin')
GROUP BY ptg.id_pengguna, ptg.nama_lengkap
ORDER BY total_transaksi_diproses DESC;
