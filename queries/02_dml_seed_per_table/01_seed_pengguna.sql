-- ============================================================================
-- D04 [01/08]: Seed Data Tabel PENGGUNA (Admin, Pustakawan, Anggota Aktif/Nonaktif)
-- ============================================================================
INSERT INTO pengguna (id_pengguna, nama_lengkap, email, kata_sandi, no_telepon, peran, status_akun, tanggal_daftar)
VALUES ('USR-001', 'Rina Kartika', 'rina.admin@digilib.ac.id', 'SHA256$9f86d081884c7d659a2feaa0', '081210000001', 'Admin', 'Aktif', DATE '2025-08-01');

INSERT INTO pengguna (id_pengguna, nama_lengkap, email, kata_sandi, no_telepon, peran, status_akun, tanggal_daftar)
VALUES ('USR-002', 'Budi Santoso', 'budi.pustakawan@digilib.ac.id', 'SHA256$4b227777d4dd1fc61c6f884f', '081210000002', 'Pustakawan', 'Aktif', DATE '2025-08-05');

INSERT INTO pengguna (id_pengguna, nama_lengkap, email, kata_sandi, no_telepon, peran, status_akun, tanggal_daftar)
VALUES ('USR-003', 'Siti Aminah', 'siti.pustakawan@digilib.ac.id', 'SHA256$ef2d127de37b942baad06145', '081210000003', 'Pustakawan', 'Aktif', DATE '2025-08-10');

INSERT INTO pengguna (id_pengguna, nama_lengkap, email, kata_sandi, no_telepon, peran, status_akun, tanggal_daftar)
VALUES ('USR-004', 'Luthfi Asefi', 'luthfi.asefi@student.upj.ac.id', 'SHA256$e7f6c011776e8db7cd330b54', '081210000004', 'Anggota', 'Aktif', DATE '2025-09-01');

INSERT INTO pengguna (id_pengguna, nama_lengkap, email, kata_sandi, no_telepon, peran, status_akun, tanggal_daftar)
VALUES ('USR-005', 'Muhammad Amriza Fathah', 'amriza.fathah@student.upj.ac.id', 'SHA256$7902699be42c8a8e46fbbb45', '081210000005', 'Anggota', 'Aktif', DATE '2025-09-02');

INSERT INTO pengguna (id_pengguna, nama_lengkap, email, kata_sandi, no_telepon, peran, status_akun, tanggal_daftar)
VALUES ('USR-006', 'Muhammad Reza Pahlevi', 'reza.pahlevi@student.upj.ac.id', 'SHA256$2c624232cdd221771294dfbb', '081210000006', 'Anggota', 'Aktif', DATE '2025-09-03');

INSERT INTO pengguna (id_pengguna, nama_lengkap, email, kata_sandi, no_telepon, peran, status_akun, tanggal_daftar)
VALUES ('USR-007', 'Nadia Maharani', 'nadia.maharani@student.upj.ac.id', 'SHA256$19581e27de7ced00ff1ce50b', '081210000007', 'Anggota', 'Aktif', DATE '2025-09-10');

INSERT INTO pengguna (id_pengguna, nama_lengkap, email, kata_sandi, no_telepon, peran, status_akun, tanggal_daftar)
VALUES ('USR-008', 'Dimas Prakoso', 'dimas.prakoso@student.upj.ac.id', 'SHA256$4a44dc15364204a80fe80e90', '081210000008', 'Anggota', 'Nonaktif', DATE '2025-09-12');

COMMIT;

SELECT id_pengguna, nama_lengkap, email, peran, status_akun, tanggal_daftar FROM pengguna;
