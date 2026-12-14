-- ============================================================================
-- D05 [DML-01]: Operasi INSERT (Registrasi Anggota Baru & Log Akses Digital)
-- ============================================================================
INSERT INTO pengguna (id_pengguna, nama_lengkap, email, kata_sandi, no_telepon, peran, status_akun, tanggal_daftar)
VALUES ('USR-009', 'Alya Rahmawati', 'alya.rahmawati@student.upj.ac.id', 'SHA256$6b86b273ff34fce19d6b804e', '081210000009', 'Anggota', 'Aktif', DATE '2026-11-02');

INSERT INTO akses_digital (id_akses, id_pengguna, id_koleksi, waktu_akses, jenis_aktivitas)
VALUES ('AKS-007', 'USR-009', 'KOL-007', TIMESTAMP '2026-11-02 10:15:00', 'Baca Online');

COMMIT;

SELECT * FROM pengguna WHERE id_pengguna = 'USR-009';
SELECT * FROM akses_digital WHERE id_akses = 'AKS-007';
