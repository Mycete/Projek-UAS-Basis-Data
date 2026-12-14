-- TC-03 [NEGATIF - BR-10]: Koleksi Digital tanpa file_digital_url (ORA-02290)
SET SERVEROUTPUT ON;
BEGIN
    INSERT INTO koleksi (id_koleksi, id_kategori, judul, penulis, penerbit, tahun_terbit, jenis_koleksi, stok_fisik, file_digital_url)
    VALUES ('KOL-T03', 'KAT-01', 'E-Book Tanpa URL', 'Penulis Uji', 'Penerbit Uji', 2026, 'Digital', 0, NULL);
    DBMS_OUTPUT.PUT_LINE('[TC-03] FAIL');
    ROLLBACK;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('[TC-03] PASS - Ditolak (BR-10): ' || SQLERRM);
END;
/
