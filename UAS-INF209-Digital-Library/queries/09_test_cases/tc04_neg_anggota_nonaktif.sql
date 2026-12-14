-- TC-04 [NEGATIF - BR-11]: Anggota status 'Nonaktif' (USR-008) meminjam buku
SET SERVEROUTPUT ON;
BEGIN
    INSERT INTO peminjaman (id_peminjaman, id_pengguna_anggota, id_pengguna_pustakawan, tanggal_pinjam, tanggal_tenggat)
    VALUES ('PJM-T04', 'USR-008', 'USR-002', DATE '2026-11-10', DATE '2026-11-17');
    DBMS_OUTPUT.PUT_LINE('[TC-04] FAIL');
    ROLLBACK;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('[TC-04] PASS - Diblokir (BR-11): ' || SQLERRM);
END;
/
