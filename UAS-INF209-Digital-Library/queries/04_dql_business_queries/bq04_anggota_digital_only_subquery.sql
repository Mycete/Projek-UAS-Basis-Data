-- ============================================================================
-- D05 [BQ-04]: Correlated Subquery (EXISTS & NOT EXISTS)
-- Pertanyaan Bisnis: Anggota aktif mana saja yang sudah membaca/mengunduh
-- koleksi digital, tetapi belum pernah meminjam buku fisik sama sekali?
-- ============================================================================
SELECT
    u.id_pengguna,
    u.nama_lengkap,
    u.email,
    u.tanggal_daftar
FROM pengguna u
WHERE u.peran = 'Anggota'
  AND u.status_akun = 'Aktif'
  AND EXISTS (
      SELECT 1
      FROM akses_digital ad
      WHERE ad.id_pengguna = u.id_pengguna
  )
  AND NOT EXISTS (
      SELECT 1
      FROM peminjaman p
      WHERE p.id_pengguna_anggota = u.id_pengguna
  )
ORDER BY u.nama_lengkap;
