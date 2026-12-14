-- ============================================================================
-- D03 [06/08]: DDL Tabel DENDA
-- Aturan Bisnis: BR-17..BR-20 (Relasi 1:1 ke PEMINJAMAN, Status & Tgl Bayar)
-- ============================================================================
CREATE TABLE denda (
    id_denda      VARCHAR2(20)  CONSTRAINT pk_denda PRIMARY KEY,
    id_peminjaman VARCHAR2(20)  CONSTRAINT nn_denda_peminjaman NOT NULL
                                CONSTRAINT uq_denda_peminjaman UNIQUE
                                CONSTRAINT fk_denda_peminjaman REFERENCES peminjaman(id_peminjaman),
    jumlah_denda  NUMBER(10,2)  CONSTRAINT nn_denda_jumlah NOT NULL
                                CONSTRAINT chk_denda_jumlah CHECK (jumlah_denda >= 0),
    status_bayar  VARCHAR2(20)  DEFAULT 'Belum Lunas'
                                CONSTRAINT nn_denda_status NOT NULL
                                CONSTRAINT chk_denda_status CHECK (status_bayar IN ('Belum Lunas', 'Lunas')),
    tanggal_bayar DATE,
    CONSTRAINT chk_denda_tgl_bayar CHECK (
        (status_bayar = 'Belum Lunas' AND tanggal_bayar IS NULL)
        OR
        (status_bayar = 'Lunas' AND tanggal_bayar IS NOT NULL)
    )
);
