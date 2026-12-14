-- TC-12 [NEGATIF - VIEW WITH CHECK OPTION]: Update jenis_koleksi via view fisik
SET SERVEROUTPUT ON;
BEGIN
    UPDATE v_katalog_fisik_tersedia
    SET jenis_koleksi = 'Digital'
    WHERE id_koleksi = 'KOL-001';
    DBMS_OUTPUT.PUT_LINE('[TC-12] FAIL');
    ROLLBACK;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('[TC-12] PASS - Diblokir WITH CHECK OPTION: ' || SQLERRM);
END;
/
