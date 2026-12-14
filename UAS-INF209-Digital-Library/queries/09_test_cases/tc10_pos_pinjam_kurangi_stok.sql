-- TC-10 [POSITIF - BR-12]: Peminjaman valid mengurangi stok_fisik otomatis (-1)
SET SERVEROUTPUT ON;
DECLARE
    v_stok_awal  NUMBER;
    v_stok_akhir NUMBER;
BEGIN
    SELECT stok_fisik INTO v_stok_awal FROM koleksi WHERE id_koleksi = 'KOL-003';

    INSERT INTO peminjaman (id_peminjaman, id_pengguna_anggota, id_pengguna_pustakawan, tanggal_pinjam, tanggal_tenggat)
    VALUES ('PJM-T10', 'USR-005', 'USR-002', DATE '2026-11-10', DATE '2026-11-17');

    INSERT INTO detail_peminjaman (id_detail_peminjaman, id_peminjaman, id_koleksi)
    VALUES ('DTL-T10', 'PJM-T10', 'KOL-003');

    SELECT stok_fisik INTO v_stok_akhir FROM koleksi WHERE id_koleksi = 'KOL-003';

    IF v_stok_akhir = v_stok_awal - 1 THEN
        DBMS_OUTPUT.PUT_LINE('[TC-10] PASS - Stok KOL-003 berkurang otomatis (' || v_stok_awal || ' -> ' || v_stok_akhir || ').');
    ELSE
        DBMS_OUTPUT.PUT_LINE('[TC-10] FAIL');
    END IF;
    COMMIT;
END;
/
