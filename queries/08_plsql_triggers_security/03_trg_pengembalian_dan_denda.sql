-- ============================================================================
-- D07 [PLSQL-03]: Trigger Pemulihan Stok & Denda Otomatis (BR-16, BR-17, BR-18)
-- ============================================================================
CREATE OR REPLACE TRIGGER trg_pengembalian_dan_denda
AFTER UPDATE OF status_peminjaman, tanggal_kembali ON peminjaman
FOR EACH ROW
DECLARE
    c_tarif_harian CONSTANT NUMBER := 2000;
    v_tgl_kembali  DATE;
    v_hari_telat   NUMBER;
    v_total_denda  NUMBER(10,2);
    v_ada_denda    NUMBER;
BEGIN
    IF :OLD.status_peminjaman = 'Dipinjam'
       AND :NEW.status_peminjaman IN ('Dikembalikan', 'Terlambat') THEN

        FOR item_rec IN (
            SELECT id_koleksi
            FROM detail_peminjaman
            WHERE id_peminjaman = :NEW.id_peminjaman
        ) LOOP
            UPDATE koleksi
            SET stok_fisik = stok_fisik + 1
            WHERE id_koleksi = item_rec.id_koleksi;
        END LOOP;

        v_tgl_kembali := NVL(:NEW.tanggal_kembali, SYSDATE);
        v_hari_telat  := TRUNC(v_tgl_kembali) - TRUNC(:NEW.tanggal_tenggat);

        IF v_hari_telat > 0 THEN
            SELECT COUNT(*) INTO v_ada_denda
            FROM denda
            WHERE id_peminjaman = :NEW.id_peminjaman;

            IF v_ada_denda = 0 THEN
                v_total_denda := v_hari_telat * c_tarif_harian;
                INSERT INTO denda (id_denda, id_peminjaman, jumlah_denda, status_bayar, tanggal_bayar)
                VALUES (
                    'DND-' || SUBSTR(:NEW.id_peminjaman, 5),
                    :NEW.id_peminjaman,
                    v_total_denda,
                    'Belum Lunas',
                    NULL
                );
            END IF;
        END IF;
    END IF;
END trg_pengembalian_dan_denda;
/
