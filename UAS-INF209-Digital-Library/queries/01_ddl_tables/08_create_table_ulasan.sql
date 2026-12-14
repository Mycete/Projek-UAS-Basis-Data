-- ============================================================================
-- D03 [08/08]: DDL Tabel ULASAN
-- Aturan Bisnis: BR-25 (Rating 1-5), BR-26 (1 Koleksi), BR-27 (Maks 1x per user)
-- ============================================================================
CREATE TABLE ulasan (
    id_ulasan      VARCHAR2(20)  CONSTRAINT pk_ulasan PRIMARY KEY,
    id_pengguna    VARCHAR2(20)  CONSTRAINT nn_ulasan_pengguna NOT NULL
                                 CONSTRAINT fk_ulasan_pengguna REFERENCES pengguna(id_pengguna),
    id_koleksi     VARCHAR2(20)  CONSTRAINT nn_ulasan_koleksi NOT NULL
                                 CONSTRAINT fk_ulasan_koleksi REFERENCES koleksi(id_koleksi),
    rating         NUMBER(1,0)   CONSTRAINT nn_ulasan_rating NOT NULL
                                 CONSTRAINT chk_ulasan_rating CHECK (rating BETWEEN 1 AND 5),
    komentar       VARCHAR2(500),
    tanggal_ulasan DATE          DEFAULT SYSDATE
                                 CONSTRAINT nn_ulasan_tanggal NOT NULL,
    CONSTRAINT uq_ulasan_pengguna_koleksi UNIQUE (id_pengguna, id_koleksi)
);
