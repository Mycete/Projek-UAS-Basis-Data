-- ============================================================================
-- D05 [BQ-03]: LEFT JOIN + Agregasi Multi-Metrik
-- Pertanyaan Bisnis: Bagaimana peringkat popularitas dan rata-rata rating seluruh
-- koleksi (Fisik & Digital) berdasarkan total interaksi peminjaman dan akses?
-- ============================================================================
SELECT
    k.id_koleksi,
    k.judul,
    kat.nama_kategori,
    k.jenis_koleksi,
    COUNT(DISTINCT dp.id_detail_peminjaman) AS total_dipinjam_fisik,
    COUNT(DISTINCT ad.id_akses)             AS total_akses_digital,
    (COUNT(DISTINCT dp.id_detail_peminjaman) + COUNT(DISTINCT ad.id_akses)) AS total_interaksi,
    ROUND(NVL(AVG(ul.rating), 0), 2)        AS rata_rata_rating,
    COUNT(DISTINCT ul.id_ulasan)            AS jumlah_ulasan
FROM koleksi k
JOIN kategori kat              ON k.id_kategori = kat.id_kategori
LEFT JOIN detail_peminjaman dp ON k.id_koleksi = dp.id_koleksi
LEFT JOIN akses_digital ad     ON k.id_koleksi = ad.id_koleksi
LEFT JOIN ulasan ul            ON k.id_koleksi = ul.id_koleksi
GROUP BY k.id_koleksi, k.judul, kat.nama_kategori, k.jenis_koleksi
ORDER BY total_interaksi DESC, rata_rata_rating DESC;
