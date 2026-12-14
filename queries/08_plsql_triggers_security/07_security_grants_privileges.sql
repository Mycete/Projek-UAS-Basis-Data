-- ============================================================================
-- D07 [PLSQL-07]: Keamanan & Pengaturan Hak Akses (BR-3)
-- ============================================================================
BEGIN
    EXECUTE IMMEDIATE 'GRANT SELECT ON v_katalog_fisik_tersedia TO PUBLIC';
    EXECUTE IMMEDIATE 'GRANT SELECT ON v_statistik_popularitas_koleksi TO PUBLIC';
    DBMS_OUTPUT.PUT_LINE('Privilege SELECT pada katalog publik berhasil diterapkan.');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Info Privilege (lingkungan terbatas): ' || SQLERRM);
END;
/
