-- ============================================================================
-- D05 [DML-02]: Operasi UPDATE (Penambahan Stok Eksemplar Fisik Koleksi)
-- ============================================================================
SELECT id_koleksi, judul, stok_fisik AS stok_sebelum
FROM koleksi
WHERE id_koleksi = 'KOL-006';

UPDATE koleksi
SET stok_fisik = stok_fisik + 2
WHERE id_koleksi = 'KOL-006';

COMMIT;

SELECT id_koleksi, judul, stok_fisik AS stok_sesudah
FROM koleksi
WHERE id_koleksi = 'KOL-006';
