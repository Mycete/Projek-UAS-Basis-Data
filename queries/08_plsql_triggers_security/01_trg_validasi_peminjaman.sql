-- ============================================================================
-- D07 [PLSQL-01]: Compound Trigger Validasi Peminjaman (BR-11, BR-13, BR-21)
-- ============================================================================
CREATE OR REPLACE TRIGGER trg_validasi_peminjaman
FOR INSERT ON peminjaman
COMPOUND TRIGGER

    TYPE t_anggota_list IS TABLE OF VARCHAR2(20) INDEX BY PLS_INTEGER;
    g_anggota_ids t_anggota_list;
    g_idx         PLS_INTEGER := 0;

    BEFORE EACH ROW IS
        v_peran_agt  pengguna.peran%TYPE;
        v_status_agt pengguna.status_akun%TYPE;
        v_peran_ptg  pengguna.peran%TYPE;
    BEGIN
        SELECT peran, status_akun
        INTO v_peran_agt, v_status_agt
        FROM pengguna
        WHERE id_pengguna = :NEW.id_pengguna_anggota;

        IF v_peran_agt <> 'Anggota' THEN
            RAISE_APPLICATION_ERROR(-20001, 'Validasi Gagal (BR-11): ID Peminjam harus memiliki peran Anggota.');
        END IF;

        IF v_status_agt <> 'Aktif' THEN
            RAISE_APPLICATION_ERROR(-20002, 'Validasi Gagal (BR-11): Akun anggota berstatus Nonaktif dan tidak dapat meminjam.');
        END IF;

        SELECT peran
        INTO v_peran_ptg
        FROM pengguna
        WHERE id_pengguna = :NEW.id_pengguna_pustakawan;

        IF v_peran_ptg NOT IN ('Pustakawan', 'Admin') THEN
            RAISE_APPLICATION_ERROR(-20003, 'Validasi Gagal (BR-13): Transaksi harus diproses oleh Pustakawan atau Admin.');
        END IF;

        g_idx := g_idx + 1;
        g_anggota_ids(g_idx) := :NEW.id_pengguna_anggota;
    END BEFORE EACH ROW;

    AFTER STATEMENT IS
        v_tunggakan NUMBER;
    BEGIN
        FOR i IN 1 .. g_idx LOOP
            SELECT COUNT(*)
            INTO v_tunggakan
            FROM denda d
            JOIN peminjaman p ON d.id_peminjaman = p.id_peminjaman
            WHERE p.id_pengguna_anggota = g_anggota_ids(i)
              AND d.status_bayar = 'Belum Lunas';

            IF v_tunggakan > 0 THEN
                RAISE_APPLICATION_ERROR(-20004, 'Validasi Gagal (BR-21): Anggota masih memiliki denda berstatus Belum Lunas.');
            END IF;
        END LOOP;
    END AFTER STATEMENT;

END trg_validasi_peminjaman;
/
