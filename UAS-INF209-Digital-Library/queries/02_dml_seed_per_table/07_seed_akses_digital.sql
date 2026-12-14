-- ============================================================================
-- D04 [07/08]: Seed Data Tabel AKSES_DIGITAL
-- ============================================================================
INSERT INTO akses_digital (id_akses, id_pengguna, id_koleksi, waktu_akses, jenis_aktivitas)
VALUES ('AKS-001', 'USR-004', 'KOL-007', TIMESTAMP '2026-10-12 09:15:00', 'Baca Online');

INSERT INTO akses_digital (id_akses, id_pengguna, id_koleksi, waktu_akses, jenis_aktivitas)
VALUES ('AKS-002', 'USR-004', 'KOL-007', TIMESTAMP '2026-10-12 09:40:00', 'Unduh');

INSERT INTO akses_digital (id_akses, id_pengguna, id_koleksi, waktu_akses, jenis_aktivitas)
VALUES ('AKS-003', 'USR-005', 'KOL-008', TIMESTAMP '2026-10-18 14:20:00', 'Unduh');

INSERT INTO akses_digital (id_akses, id_pengguna, id_koleksi, waktu_akses, jenis_aktivitas)
VALUES ('AKS-004', 'USR-007', 'KOL-007', TIMESTAMP '2026-10-20 19:05:00', 'Baca Online');

INSERT INTO akses_digital (id_akses, id_pengguna, id_koleksi, waktu_akses, jenis_aktivitas)
VALUES ('AKS-005', 'USR-007', 'KOL-009', TIMESTAMP '2026-10-22 20:10:00', 'Unduh');

INSERT INTO akses_digital (id_akses, id_pengguna, id_koleksi, waktu_akses, jenis_aktivitas)
VALUES ('AKS-006', 'USR-006', 'KOL-010', TIMESTAMP '2026-10-25 11:30:00', 'Baca Online');

COMMIT;

SELECT * FROM akses_digital;
