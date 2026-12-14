-- ============================================================================
-- D03 [04/08]: DDL Tabel PEMINJAMAN
-- Aturan Bisnis: BR-11 (Anggota), BR-13 (Pustakawan), BR-14 (Tgl Pinjam & Tenggat),
--                BR-16 (Tgl Kembali & Status)
-- ============================================================================
CREATE TABLE peminjaman (
    id_peminjaman          VARCHAR2(20) CONSTRAINT pk_peminjaman PRIMARY KEY,
    id_pengguna_anggota    VARCHAR2(20) CONSTRAINT nn_pinjam_anggota NOT NULL
                                        CONSTRAINT fk_pinjam_anggota REFERENCES pengguna(id_pengguna),
    id_pengguna_pustakawan VARCHAR2(20) CONSTRAINT nn_pinjam_pustakawan NOT NULL
                                        CONSTRAINT fk_pinjam_pustakawan REFERENCES pengguna(id_pengguna),
    tanggal_pinjam         DATE         DEFAULT SYSDATE
                                        CONSTRAINT nn_pinjam_tglpinjam NOT NULL,
    tanggal_tenggat        DATE         CONSTRAINT nn_pinjam_tgltenggat NOT NULL,
    tanggal_kembali        DATE,
    status_peminjaman      VARCHAR2(20) DEFAULT 'Dipinjam'
                                        CONSTRAINT nn_pinjam_status NOT NULL
                                        CONSTRAINT chk_pinjam_status CHECK (status_peminjaman IN ('Dipinjam', 'Dikembalikan', 'Terlambat')),
    CONSTRAINT chk_pinjam_tenggat CHECK (tanggal_tenggat >= tanggal_pinjam),
    CONSTRAINT chk_pinjam_kembali CHECK (tanggal_kembali IS NULL OR tanggal_kembali >= tanggal_pinjam)
);
