-- TC-07 [NEGATIF - BR-23]: Koleksi Digital dimasukkan ke DETAIL_PEMINJAMAN fisik
SET SERVEROUTPUT ON;
BEGIN
    INSERT INTO detail_peminjaman (id_detail_peminjaman, id_peminjaman, id_koleksi)
    VALUES ('DTL-T07', 'PJM-004', 'KOL-007');
    DBMS_OUTPUT.PUT_LINE('[TC-07] FAIL');
    ROLLBACK;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('[TC-07] PASS - Ditolak (BR-23): ' || SQLERRM);
END;
/
