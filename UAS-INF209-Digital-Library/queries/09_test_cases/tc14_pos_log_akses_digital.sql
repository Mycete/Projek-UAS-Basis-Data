-- TC-14 [POSITIF - BR-24]: Pencatatan log akses digital pada koleksi Digital
SET SERVEROUTPUT ON;
BEGIN
    INSERT INTO akses_digital (id_akses, id_pengguna, id_koleksi, jenis_aktivitas)
    VALUES ('AKS-T14', 'USR-005', 'KOL-010', 'Unduh');
    DELETE FROM akses_digital WHERE id_akses = 'AKS-T14';
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('[TC-14] PASS - Log akses digital berhasil dicatat.');
END;
/
