-- ============================================================================
-- D05 [BQ-02]: JOIN + GROUP BY + HAVING
-- Pertanyaan Bisnis: Anggota mana saja yang memiliki total denda keterlambatan
-- berstatus 'Belum Lunas' lebih dari Rp 5.000 (terkena blokir BR-21)?
-- ============================================================================
SELECT
    u.id_pengguna,
    u.nama_lengkap,
    u.email,
    COUNT(d.id_denda)      AS jumlah_kasus_denda,
    SUM(d.jumlah_denda)    AS total_tunggakan_rp
FROM pengguna u
JOIN peminjaman p ON u.id_pengguna = p.id_pengguna_anggota
JOIN denda d      ON p.id_peminjaman = d.id_peminjaman
WHERE d.status_bayar = 'Belum Lunas'
GROUP BY u.id_pengguna, u.nama_lengkap, u.email
HAVING SUM(d.jumlah_denda) > 5000
ORDER BY total_tunggakan_rp DESC;
