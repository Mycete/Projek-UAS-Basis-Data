-- ============================================================================
-- D07 [PLSQL-02]: Compound Trigger Validasi Media Fisik, Kuota & Stok (BR-15, BR-23)
-- ============================================================================
CREATE OR REPLACE TRIGGER trg_detail_peminjaman_stok
FOR INSERT ON detail_peminjaman
COMPOUND TRIGGER

    TYPE t_pjm_list IS TABLE OF VARCHAR2(20) INDEX BY PLS_INTEGER;
    g_pjm_ids t_pjm_list;
    g_idx     PLS_INTEGER := 0;

    BEFORE EACH ROW IS
        v_jenis koleksi.jenis_koleksi%TYPE;
        v_stok  koleksi.stok_fisik%TYPE;
    BEGIN
        SELECT jenis_koleksi, stok_fisik
        INTO v_jenis, v_stok
        FROM koleksi
        WHERE id_koleksi = :NEW.id_koleksi
        FOR UPDATE;

        IF v_jenis <> 'Fisik' THEN
            RAISE_APPLICATION_ERROR(-20005, 'Validasi Gagal (BR-23): Koleksi Digital tidak memerlukan transaksi peminjaman fisik.');
        END IF;

        IF NVL(v_stok, 0) <= 0 THEN
            RAISE_APPLICATION_ERROR(-20006, 'Validasi Gagal (BR-9): Stok eksemplar fisik habis untuk koleksi ' || :NEW.id_koleksi);
        END IF;

        UPDATE koleksi
        SET stok_fisik = stok_fisik - 1
        WHERE id_koleksi = :NEW.id_koleksi;

        g_idx := g_idx + 1;
        g_pjm_ids(g_idx) := :NEW.id_peminjaman;
    END BEFORE EACH ROW;

    AFTER STATEMENT IS
        v_anggota     peminjaman.id_pengguna_anggota%TYPE;
        v_aktif_count NUMBER;
    BEGIN
        FOR i IN 1 .. g_idx LOOP
            SELECT id_pengguna_anggota
            INTO v_anggota
            FROM peminjaman
            WHERE id_peminjaman = g_pjm_ids(i);

            SELECT COUNT(*)
            INTO v_aktif_count
            FROM detail_peminjaman dp
            JOIN peminjaman p ON dp.id_peminjaman = p.id_peminjaman
            WHERE p.id_pengguna_anggota = v_anggota
              AND p.status_peminjaman = 'Dipinjam';

            IF v_aktif_count > 3 THEN
                RAISE_APPLICATION_ERROR(-20007, 'Validasi Gagal (BR-15): Anggota melampaui batas maksimum 3 buku fisik aktif.');
            END IF;
        END LOOP;
    END AFTER STATEMENT;

END trg_detail_peminjaman_stok;
/
