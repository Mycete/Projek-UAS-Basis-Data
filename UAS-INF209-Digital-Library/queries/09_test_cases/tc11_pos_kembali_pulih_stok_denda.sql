-- TC-11 [POSITIF - BR-16..18]: Pengembalian telat 3 hari memulihkan stok & denda Rp 6.000
SET SERVEROUTPUT ON;
DECLARE
    v_stok_akhir NUMBER;
    v_denda_val  NUMBER;
BEGIN
    sp_proses_pengembalian('PJM-T10', DATE '2026-11-20');

    SELECT stok_fisik INTO v_stok_akhir FROM koleksi WHERE id_koleksi = 'KOL-003';
    SELECT jumlah_denda INTO v_denda_val FROM denda WHERE id_peminjaman = 'PJM-T10';

    IF v_stok_akhir = 5 AND v_denda_val = 6000 THEN
        DBMS_OUTPUT.PUT_LINE('[TC-11] PASS - Stok pulih (' || v_stok_akhir || ') & denda otomatis terbit: Rp ' || v_denda_val);
    ELSE
        DBMS_OUTPUT.PUT_LINE('[TC-11] FAIL');
    END IF;

    DELETE FROM denda WHERE id_peminjaman = 'PJM-T10';
    DELETE FROM detail_peminjaman WHERE id_peminjaman = 'PJM-T10';
    DELETE FROM peminjaman WHERE id_peminjaman = 'PJM-T10';
    COMMIT;
END;
/
