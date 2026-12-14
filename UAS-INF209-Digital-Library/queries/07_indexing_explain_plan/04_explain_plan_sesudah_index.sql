-- ============================================================================
-- D07 [OPT-04]: Execution Plan SESUDAH Pembuatan Secondary Index
-- ============================================================================
EXPLAIN PLAN SET STATEMENT_ID = 'PLAN_SESUDAH_IDX_1' FOR
SELECT id_koleksi, judul, penulis, stok_fisik
FROM koleksi
WHERE id_kategori = 'KAT-01'
  AND jenis_koleksi = 'Fisik';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY(NULL, 'PLAN_SESUDAH_IDX_1', 'BASIC +COST +ROWS +PREDICATE'));

EXPLAIN PLAN SET STATEMENT_ID = 'PLAN_SESUDAH_IDX_2' FOR
SELECT p.id_peminjaman, p.tanggal_pinjam, p.tanggal_tenggat, p.status_peminjaman
FROM peminjaman p
WHERE p.id_pengguna_anggota = 'USR-004'
  AND p.status_peminjaman = 'Dipinjam';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY(NULL, 'PLAN_SESUDAH_IDX_2', 'BASIC +COST +ROWS +PREDICATE'));
