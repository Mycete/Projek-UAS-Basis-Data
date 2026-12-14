-- TC-05 [NEGATIF - BR-13]: Peminjaman diproses oleh sesama Anggota (USR-005)
SET SERVEROUTPUT ON;
BEGIN
    INSERT INTO peminjaman (id_peminjaman, id_pengguna_anggota, id_pengguna_pustakawan, tanggal_pinjam, tanggal_tenggat)
    VALUES ('PJM-T05', 'USR-004', 'USR-005', DATE '2026-11-10', DATE '2026-11-17');
    DBMS_OUTPUT.PUT_LINE('[TC-05] FAIL');
    ROLLBACK;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('[TC-05] PASS - Ditolak (BR-13): ' || SQLERRM);
END;
/
