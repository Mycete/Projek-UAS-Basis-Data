-- TC-13 [NEGATIF - VIEW WITH READ ONLY]: INSERT ke view agregat read-only
SET SERVEROUTPUT ON;
BEGIN
    INSERT INTO v_statistik_popularitas_koleksi (nama_kategori, jenis_koleksi, jumlah_judul)
    VALUES ('Kategori Palsu', 'Fisik', 10);
    DBMS_OUTPUT.PUT_LINE('[TC-13] FAIL');
    ROLLBACK;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('[TC-13] PASS - Ditolak WITH READ ONLY: ' || SQLERRM);
END;
/
