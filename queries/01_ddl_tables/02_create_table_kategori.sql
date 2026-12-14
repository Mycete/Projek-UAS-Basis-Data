-- ============================================================================
-- D03 [02/08]: DDL Tabel KATEGORI
-- Aturan Bisnis: BR-5 & BR-6 (Pengelompokan Koleksi 1:N)
-- ============================================================================
CREATE TABLE kategori (
    id_kategori    VARCHAR2(20)  CONSTRAINT pk_kategori PRIMARY KEY,
    nama_kategori  VARCHAR2(100) CONSTRAINT nn_kategori_nama NOT NULL
                                 CONSTRAINT uq_kategori_nama UNIQUE,
    deskripsi      VARCHAR2(255)
);
