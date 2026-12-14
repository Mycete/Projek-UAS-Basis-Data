-- ============================================================================
-- D05 [BQ-05]: Scalar Subquery & Perbandingan Agregat
-- Pertanyaan Bisnis: Koleksi fisik mana saja yang frekuensi peminjamannya di atas
-- rata-rata peminjaman seluruh koleksi fisik (kandidat pengadaan eksemplar)?
-- ============================================================================
SELECT
    k.id_koleksi,
    k.judul,
    k.stok_fisik AS stok_saat_ini,
    COUNT(dp.id_detail_peminjaman) AS frekuensi_pinjam
FROM koleksi k
JOIN detail_peminjaman dp ON k.id_koleksi = dp.id_koleksi
WHERE k.jenis_koleksi = 'Fisik'
GROUP BY k.id_koleksi, k.judul, k.stok_fisik
HAVING COUNT(dp.id_detail_peminjaman) >= (
    SELECT AVG(cnt_pinjam)
    FROM (
        SELECT COUNT(dp2.id_detail_peminjaman) AS cnt_pinjam
        FROM koleksi k2
        LEFT JOIN detail_peminjaman dp2 ON k2.id_koleksi = dp2.id_koleksi
        WHERE k2.jenis_koleksi = 'Fisik'
        GROUP BY k2.id_koleksi
    )
)
ORDER BY frekuensi_pinjam DESC;
