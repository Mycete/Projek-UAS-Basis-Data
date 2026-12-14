-- ============================================================================
-- D04 [04/08]: Seed Data Tabel PEMINJAMAN
-- ============================================================================
INSERT INTO peminjaman (id_peminjaman, id_pengguna_anggota, id_pengguna_pustakawan, tanggal_pinjam, tanggal_tenggat, tanggal_kembali, status_peminjaman)
VALUES ('PJM-001', 'USR-004', 'USR-002', DATE '2026-10-01', DATE '2026-10-08', DATE '2026-10-07', 'Dikembalikan');

INSERT INTO peminjaman (id_peminjaman, id_pengguna_anggota, id_pengguna_pustakawan, tanggal_pinjam, tanggal_tenggat, tanggal_kembali, status_peminjaman)
VALUES ('PJM-002', 'USR-005', 'USR-002', DATE '2026-10-05', DATE '2026-10-12', DATE '2026-10-15', 'Terlambat');

INSERT INTO peminjaman (id_peminjaman, id_pengguna_anggota, id_pengguna_pustakawan, tanggal_pinjam, tanggal_tenggat, tanggal_kembali, status_peminjaman)
VALUES ('PJM-003', 'USR-006', 'USR-003', DATE '2026-10-10', DATE '2026-10-17', DATE '2026-10-21', 'Terlambat');

INSERT INTO peminjaman (id_peminjaman, id_pengguna_anggota, id_pengguna_pustakawan, tanggal_pinjam, tanggal_tenggat, tanggal_kembali, status_peminjaman)
VALUES ('PJM-004', 'USR-004', 'USR-003', DATE '2026-11-01', DATE '2026-11-08', NULL, 'Dipinjam');

COMMIT;

SELECT * FROM peminjaman;
