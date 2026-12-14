-- ============================================================================
-- D06 [VIEW-03]: Aggregate VIEW dengan WITH READ ONLY
-- ============================================================================
CREATE OR REPLACE VIEW v_statistik_popularitas_koleksi AS
SELECT
    kat.nama_kategori,
    k.jenis_koleksi,
    COUNT(DISTINCT k.id_koleksi)            AS jumlah_judul,
    SUM(k.stok_fisik)                       AS total_stok_fisik,
    COUNT(DISTINCT dp.id_detail_peminjaman) AS total_peminjaman,
    COUNT(DISTINCT ad.id_akses)             AS total_akses_digital,
    ROUND(NVL(AVG(ul.rating), 0), 2)        AS rerata_rating
FROM kategori kat
LEFT JOIN koleksi k            ON kat.id_kategori = k.id_kategori
LEFT JOIN detail_peminjaman dp ON k.id_koleksi = dp.id_koleksi
LEFT JOIN akses_digital ad     ON k.id_koleksi = ad.id_koleksi
LEFT JOIN ulasan ul            ON k.id_koleksi = ul.id_koleksi
GROUP BY kat.nama_kategori, k.jenis_koleksi
WITH READ ONLY CONSTRAINT ro_v_statistik_popularitas;

SELECT * FROM v_statistik_popularitas_koleksi;
