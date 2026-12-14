-- TC-08 [NEGATIF - BR-25]: Rating Ulasan di luar skala 1-5 (rating = 6)
SET SERVEROUTPUT ON;
BEGIN
    INSERT INTO ulasan (id_ulasan, id_pengguna, id_koleksi, rating, komentar)
    VALUES ('ULS-T08', 'USR-006', 'KOL-001', 6, 'Rating invalid');
    DBMS_OUTPUT.PUT_LINE('[TC-08] FAIL');
    ROLLBACK;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('[TC-08] PASS - Ditolak (BR-25): ' || SQLERRM);
END;
/
