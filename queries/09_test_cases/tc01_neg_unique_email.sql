-- TC-01 [NEGATIF - BR-1]: Duplikasi Email pada PENGGUNA (ORA-00001)
SET SERVEROUTPUT ON;
BEGIN
    INSERT INTO pengguna (id_pengguna, nama_lengkap, email, kata_sandi, peran)
    VALUES ('USR-T01', 'Duplikat Email', 'luthfi.asefi@student.upj.ac.id', 'hash123', 'Anggota');
    DBMS_OUTPUT.PUT_LINE('[TC-01] FAIL');
    ROLLBACK;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        DBMS_OUTPUT.PUT_LINE('[TC-01] PASS - Ditolak (BR-1): ' || SQLERRM);
END;
/
