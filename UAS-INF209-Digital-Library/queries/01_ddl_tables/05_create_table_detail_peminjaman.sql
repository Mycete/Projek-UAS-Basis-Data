-- ============================================================================
-- D03 [05/08]: DDL Tabel DETAIL_PEMINJAMAN
-- Aturan Bisnis: BR-12 (Satu transaksi dapat mencakup >1 judul koleksi fisik)
-- ============================================================================
CREATE TABLE detail_peminjaman (
    id_detail_peminjaman VARCHAR2(20) CONSTRAINT pk_detail_peminjaman PRIMARY KEY,
    id_peminjaman        VARCHAR2(20) CONSTRAINT nn_detail_peminjaman NOT NULL
                                      CONSTRAINT fk_detail_peminjaman REFERENCES peminjaman(id_peminjaman) ON DELETE CASCADE,
    id_koleksi           VARCHAR2(20) CONSTRAINT nn_detail_koleksi NOT NULL
                                      CONSTRAINT fk_detail_koleksi REFERENCES koleksi(id_koleksi),
    CONSTRAINT uq_detail_pinjam_koleksi UNIQUE (id_peminjaman, id_koleksi)
);
