-- ============================================================================
-- D03 [03/08]: DDL Tabel KOLEKSI
-- Aturan Bisnis: BR-5 (1 Kategori), BR-7 (ISBN Unik), BR-8 (Fisik/Digital),
--                BR-9 (Stok Fisik), BR-10 (File Digital URL)
-- ============================================================================
CREATE TABLE koleksi (
    id_koleksi       VARCHAR2(20)  CONSTRAINT pk_koleksi PRIMARY KEY,
    id_kategori      VARCHAR2(20)  CONSTRAINT nn_koleksi_kategori NOT NULL
                                   CONSTRAINT fk_koleksi_kategori REFERENCES kategori(id_kategori),
    judul            VARCHAR2(150) CONSTRAINT nn_koleksi_judul NOT NULL,
    penulis          VARCHAR2(100) CONSTRAINT nn_koleksi_penulis NOT NULL,
    penerbit         VARCHAR2(100) CONSTRAINT nn_koleksi_penerbit NOT NULL,
    tahun_terbit     NUMBER(4,0)   CONSTRAINT nn_koleksi_tahun NOT NULL
                                   CONSTRAINT chk_koleksi_tahun CHECK (tahun_terbit BETWEEN 1900 AND 2100),
    isbn             VARCHAR2(20)  CONSTRAINT uq_koleksi_isbn UNIQUE,
    jenis_koleksi    VARCHAR2(20)  CONSTRAINT nn_koleksi_jenis NOT NULL
                                   CONSTRAINT chk_koleksi_jenis CHECK (jenis_koleksi IN ('Fisik', 'Digital')),
    stok_fisik       NUMBER(5,0)   DEFAULT 0
                                   CONSTRAINT chk_koleksi_stok CHECK (stok_fisik >= 0),
    file_digital_url VARCHAR2(255),
    CONSTRAINT chk_koleksi_media_valid CHECK (
        (jenis_koleksi = 'Fisik' AND stok_fisik IS NOT NULL AND stok_fisik >= 0)
        OR
        (jenis_koleksi = 'Digital' AND file_digital_url IS NOT NULL)
    )
);
