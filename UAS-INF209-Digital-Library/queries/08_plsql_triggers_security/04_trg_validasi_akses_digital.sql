-- ============================================================================
-- D07 [PLSQL-04]: Trigger Validasi Log Akses Digital (BR-22, BR-24)
-- ============================================================================
CREATE OR REPLACE TRIGGER trg_validasi_akses_digital
BEFORE INSERT ON akses_digital
FOR EACH ROW
DECLARE
    v_jenis koleksi.jenis_koleksi%TYPE;
BEGIN
    SELECT jenis_koleksi
    INTO v_jenis
    FROM koleksi
    WHERE id_koleksi = :NEW.id_koleksi;

    IF v_jenis <> 'Digital' THEN
        RAISE_APPLICATION_ERROR(-20008, 'Validasi Gagal (BR-24): Log akses digital hanya berlaku untuk koleksi bertipe Digital.');
    END IF;
END trg_validasi_akses_digital;
/
