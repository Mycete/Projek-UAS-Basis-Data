-- ============================================================================
-- D05 [DML-03]: Operasi DELETE (Pembersihan Data Pengujian DML)
-- ============================================================================
DELETE FROM akses_digital WHERE id_akses = 'AKS-007';
DELETE FROM pengguna WHERE id_pengguna = 'USR-009';

COMMIT;

SELECT COUNT(*) AS sisa_data_uji FROM pengguna WHERE id_pengguna = 'USR-009';
