-- TC-15 [POSITIF - CURSOR AUDIT]: Eksekusi prosedur cursor laporan overdue
SET SERVEROUTPUT ON;
BEGIN
    sp_laporan_overdue_berjalan(DATE '2026-11-15');
    DBMS_OUTPUT.PUT_LINE('[TC-15] PASS - Prosedur cursor overdue berjalan normal.');
END;
/
