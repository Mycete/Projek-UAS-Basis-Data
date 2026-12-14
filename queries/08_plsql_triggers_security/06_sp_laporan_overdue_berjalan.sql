-- ============================================================================
-- D07 [PLSQL-06]: Stored Procedure Cursor Loop Audit Keterlambatan Berjalan
-- ============================================================================
CREATE OR REPLACE PROCEDURE sp_laporan_overdue_berjalan (
    p_tanggal_referensi IN DATE DEFAULT SYSDATE
) AS
    CURSOR c_overdue IS
        SELECT
            p.id_peminjaman,
            u.nama_lengkap,
            p.tanggal_tenggat,
            (TRUNC(p_tanggal_referensi) - TRUNC(p.tanggal_tenggat)) AS hari_terlambat,
            (TRUNC(p_tanggal_referensi) - TRUNC(p.tanggal_tenggat)) * 2000 AS estimasi_denda
        FROM peminjaman p
        JOIN pengguna u ON p.id_pengguna_anggota = u.id_pengguna
        WHERE p.status_peminjaman = 'Dipinjam'
          AND TRUNC(p.tanggal_tenggat) < TRUNC(p_tanggal_referensi)
        ORDER BY hari_terlambat DESC;

    v_count PLS_INTEGER := 0;
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== DAFTAR PEMINJAMAN MELEWATI TENGGAT (PER ' || TO_CHAR(p_tanggal_referensi, 'YYYY-MM-DD') || ') ===');
    FOR rec IN c_overdue LOOP
        v_count := v_count + 1;
        DBMS_OUTPUT.PUT_LINE(
            v_count || '. ' || rec.id_peminjaman || ' | Anggota: ' || rec.nama_lengkap ||
            ' | Telat: ' || rec.hari_terlambat || ' hari | Estimasi Denda: Rp ' || rec.estimasi_denda
        );
    END LOOP;

    IF v_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Tidak ada peminjaman aktif yang melewati tenggat.');
    END IF;
END sp_laporan_overdue_berjalan;
/
