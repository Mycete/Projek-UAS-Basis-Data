-- ============================================================================
-- D06 [VIEW-04]: Demonstrasi CREATE VIEW Sementara & DROP VIEW
-- ============================================================================
CREATE OR REPLACE VIEW v_temp_audit_koleksi AS
SELECT id_koleksi, judul, jenis_koleksi FROM koleksi;

SELECT * FROM v_temp_audit_koleksi;

DROP VIEW v_temp_audit_koleksi;
