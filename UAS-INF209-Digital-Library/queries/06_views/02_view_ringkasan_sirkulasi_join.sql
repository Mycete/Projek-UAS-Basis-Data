-- ============================================================================
-- D06 [VIEW-02]: Join VIEW (Ringkasan Sirkulasi & Status Denda per Anggota)
-- ============================================================================
CREATE OR REPLACE VIEW v_ringkasan_sirkulasi_anggota AS
SELECT
    u.id_pengguna,
    u.nama_lengkap,
    u.email,
    u.status_akun,
    p.id_peminjaman,
    p.tanggal_pinjam,
    p.tanggal_tenggat,
    p.tanggal_kembali,
    p.status_peminjaman,
    NVL(d.jumlah_denda, 0)           AS jumlah_denda,
    NVL(d.status_bayar, 'Tidak Ada') AS status_denda
FROM pengguna u
LEFT JOIN peminjaman p ON u.id_pengguna = p.id_pengguna_anggota
LEFT JOIN denda d      ON p.id_peminjaman = d.id_peminjaman
WHERE u.peran = 'Anggota';

SELECT * FROM v_ringkasan_sirkulasi_anggota;
