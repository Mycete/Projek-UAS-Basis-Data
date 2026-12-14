-- ============================================================================
-- D06 [VIEW-01]: Simple & Updatable VIEW dengan WITH CHECK OPTION
-- ============================================================================
CREATE OR REPLACE VIEW v_katalog_fisik_tersedia AS
SELECT
    id_koleksi,
    id_kategori,
    judul,
    penulis,
    penerbit,
    tahun_terbit,
    isbn,
    jenis_koleksi,
    stok_fisik
FROM koleksi
WHERE jenis_koleksi = 'Fisik'
  AND stok_fisik > 0
WITH CHECK OPTION CONSTRAINT chk_v_katalog_fisik;

-- Uji UPDATE valid melalui Updatable View
UPDATE v_katalog_fisik_tersedia
SET stok_fisik = 3
WHERE id_koleksi = 'KOL-004';
COMMIT;

SELECT * FROM v_katalog_fisik_tersedia;
