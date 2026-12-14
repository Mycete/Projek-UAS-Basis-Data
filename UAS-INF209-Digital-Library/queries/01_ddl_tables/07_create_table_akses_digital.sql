-- ============================================================================
-- D03 [07/08]: DDL Tabel AKSES_DIGITAL
-- Aturan Bisnis: BR-22..BR-24 (Log Baca Online & Unduh Koleksi Digital)
-- ============================================================================
CREATE TABLE akses_digital (
    id_akses        VARCHAR2(20) CONSTRAINT pk_akses_digital PRIMARY KEY,
    id_pengguna     VARCHAR2(20) CONSTRAINT nn_akses_pengguna NOT NULL
                                 CONSTRAINT fk_akses_pengguna REFERENCES pengguna(id_pengguna),
    id_koleksi      VARCHAR2(20) CONSTRAINT nn_akses_koleksi NOT NULL
                                 CONSTRAINT fk_akses_koleksi REFERENCES koleksi(id_koleksi),
    waktu_akses     TIMESTAMP    DEFAULT SYSTIMESTAMP
                                 CONSTRAINT nn_akses_waktu NOT NULL,
    jenis_aktivitas VARCHAR2(20) CONSTRAINT nn_akses_aktivitas NOT NULL
                                 CONSTRAINT chk_akses_aktivitas CHECK (jenis_aktivitas IN ('Baca Online', 'Unduh'))
);
