-- ============================================================================
-- D07 [PLSQL-05]: Stored Procedure Explicit Cursor & Custom Exception Handling
-- ============================================================================
CREATE OR REPLACE PROCEDURE sp_proses_pengembalian (
    p_id_peminjaman  IN VARCHAR2,
    p_tanggal_aktual IN DATE DEFAULT SYSDATE
) AS
    CURSOR c_peminjaman IS
        SELECT id_peminjaman, tanggal_tenggat, status_peminjaman
        FROM peminjaman
        WHERE id_peminjaman = p_id_peminjaman
        FOR UPDATE;

    v_rec          c_peminjaman%ROWTYPE;
    v_status_akhir peminjaman.status_peminjaman%TYPE;

    e_transaksi_tidak_ditemukan EXCEPTION;
    e_sudah_dikembalikan        EXCEPTION;
BEGIN
    OPEN c_peminjaman;
    FETCH c_peminjaman INTO v_rec;

    IF c_peminjaman%NOTFOUND THEN
        CLOSE c_peminjaman;
        RAISE e_transaksi_tidak_ditemukan;
    END IF;

    IF v_rec.status_peminjaman <> 'Dipinjam' THEN
        CLOSE c_peminjaman;
        RAISE e_sudah_dikembalikan;
    END IF;

    IF TRUNC(p_tanggal_aktual) > TRUNC(v_rec.tanggal_tenggat) THEN
        v_status_akhir := 'Terlambat';
    ELSE
        v_status_akhir := 'Dikembalikan';
    END IF;

    UPDATE peminjaman
    SET tanggal_kembali   = p_tanggal_aktual,
        status_peminjaman = v_status_akhir
    WHERE CURRENT OF c_peminjaman;

    CLOSE c_peminjaman;
    COMMIT;

    DBMS_OUTPUT.PUT_LINE('SUKSES: Peminjaman ' || p_id_peminjaman || ' diproses dengan status: ' || v_status_akhir);

EXCEPTION
    WHEN e_transaksi_tidak_ditemukan THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('ERROR [-20101]: ID Peminjaman ' || p_id_peminjaman || ' tidak ditemukan.');
    WHEN e_sudah_dikembalikan THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('ERROR [-20102]: Peminjaman ' || p_id_peminjaman || ' sudah berstatus selesai (' || v_rec.status_peminjaman || ').');
    WHEN OTHERS THEN
        IF c_peminjaman%ISOPEN THEN
            CLOSE c_peminjaman;
        END IF;
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('ERROR TAK TERDUGA: ' || SQLERRM);
END sp_proses_pengembalian;
/
