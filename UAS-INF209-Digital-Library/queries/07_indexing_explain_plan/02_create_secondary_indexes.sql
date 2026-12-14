-- ============================================================================
-- D07 [OPT-02]: Pembuatan Composite & Foreign Key Secondary Indexes
-- ============================================================================
CREATE INDEX idx_koleksi_kat_jenis
    ON koleksi (id_kategori, jenis_koleksi);

CREATE INDEX idx_peminjaman_anggota_status
    ON peminjaman (id_pengguna_anggota, status_peminjaman);

CREATE INDEX idx_detail_peminjaman_koleksi
    ON detail_peminjaman (id_koleksi);

CREATE INDEX idx_akses_digital_koleksi_waktu
    ON akses_digital (id_koleksi, waktu_akses);
