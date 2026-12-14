-- ============================================================================
-- D03 [00]: Pembersihan Objek Lama (Idempotent Reset dari Skema Kosong)
-- ============================================================================
BEGIN
    FOR v_rec IN (
        SELECT view_name FROM user_views
        WHERE view_name IN (
            'V_KATALOG_FISIK_TERSEDIA',
            'V_RINGKASAN_SIRKULASI_ANGGOTA',
            'V_STATISTIK_POPULARITAS_KOLEKSI',
            'V_TEMP_AUDIT_KOLEKSI'
        )
    ) LOOP
        EXECUTE IMMEDIATE 'DROP VIEW ' || v_rec.view_name;
    END LOOP;

    FOR t_rec IN (
        SELECT table_name FROM user_tables
        WHERE table_name IN (
            'ULASAN', 'AKSES_DIGITAL', 'DENDA', 'DETAIL_PEMINJAMAN',
            'PEMINJAMAN', 'KOLEKSI', 'KATEGORI', 'PENGGUNA'
        )
    ) LOOP
        EXECUTE IMMEDIATE 'DROP TABLE ' || t_rec.table_name || ' CASCADE CONSTRAINTS PURGE';
    END LOOP;
END;
/
