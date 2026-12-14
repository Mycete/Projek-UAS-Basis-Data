-- ============================================================================
-- D05 [BQ-01]: Multi-Table JOIN (5 Tabel)
-- Pertanyaan Bisnis: Siapa saja anggota yang sedang meminjam buku fisik saat ini,
-- judul apa saja yang dipinjam, siapa pustakawan pemroses, dan kapan tenggatnya?
-- ============================================================================
SELECT
    p.id_peminjaman,
    agt.nama_lengkap   AS nama_anggota,
    ptg.nama_lengkap   AS pustakawan_pemroses,
    k.judul            AS judul_koleksi,
    p.tanggal_pinjam,
    p.tanggal_tenggat,
    p.status_peminjaman
FROM peminjaman p
JOIN pengguna agt          ON p.id_pengguna_anggota = agt.id_pengguna
JOIN pengguna ptg          ON p.id_pengguna_pustakawan = ptg.id_pengguna
JOIN detail_peminjaman dp  ON p.id_peminjaman = dp.id_peminjaman
JOIN koleksi k             ON dp.id_koleksi = k.id_koleksi
WHERE p.status_peminjaman = 'Dipinjam'
ORDER BY p.tanggal_tenggat ASC;
