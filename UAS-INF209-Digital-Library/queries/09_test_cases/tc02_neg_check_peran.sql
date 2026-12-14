-- TC-02 [NEGATIF - BR-3]: Nilai Peran di luar ENUM ('SuperAdmin') (ORA-02290)
SET SERVEROUTPUT ON;
BEGIN
    INSERT INTO pengguna (id_pengguna, nama_lengkap, email, kata_sandi, peran)
    VALUES ('USR-T02', 'Invalid Role', 'invalid.role@upj.ac.id', 'hash123', 'SuperAdmin');
    DBMS_OUTPUT.PUT_LINE('[TC-02] FAIL');
    ROLLBACK;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('[TC-02] PASS - Ditolak (BR-3): ' || SQLERRM);
END;
/
