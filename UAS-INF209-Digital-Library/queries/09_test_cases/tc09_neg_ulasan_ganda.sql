-- TC-09 [NEGATIF - BR-27]: Anggota memberi ulasan kedua pada koleksi yang sama
SET SERVEROUTPUT ON;
BEGIN
    INSERT INTO ulasan (id_ulasan, id_pengguna, id_koleksi, rating, komentar)
    VALUES ('ULS-T09', 'USR-004', 'KOL-001', 4, 'Ulasan ganda');
    DBMS_OUTPUT.PUT_LINE('[TC-09] FAIL');
    ROLLBACK;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        DBMS_OUTPUT.PUT_LINE('[TC-09] PASS - Ditolak (BR-27): ' || SQLERRM);
END;
/
