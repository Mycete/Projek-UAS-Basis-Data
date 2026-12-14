-- TC-06 [NEGATIF - BR-21]: Anggota punya denda 'Belum Lunas' (USR-006) pinjam baru
SET SERVEROUTPUT ON;
BEGIN
    INSERT INTO peminjaman (id_peminjaman, id_pengguna_anggota, id_pengguna_pustakawan, tanggal_pinjam, tanggal_tenggat)
    VALUES ('PJM-T06', 'USR-006', 'USR-002', DATE '2026-11-10', DATE '2026-11-17');
    DBMS_OUTPUT.PUT_LINE('[TC-06] FAIL');
    ROLLBACK;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('[TC-06] PASS - Diblokir (BR-21): ' || SQLERRM);
END;
/
