-- ============================================================================
-- D04 [05/08]: Seed Data Tabel DETAIL_PEMINJAMAN
-- ============================================================================
INSERT INTO detail_peminjaman (id_detail_peminjaman, id_peminjaman, id_koleksi)
VALUES ('DTL-001', 'PJM-001', 'KOL-001');

INSERT INTO detail_peminjaman (id_detail_peminjaman, id_peminjaman, id_koleksi)
VALUES ('DTL-002', 'PJM-001', 'KOL-003');

INSERT INTO detail_peminjaman (id_detail_peminjaman, id_peminjaman, id_koleksi)
VALUES ('DTL-003', 'PJM-002', 'KOL-002');

INSERT INTO detail_peminjaman (id_detail_peminjaman, id_peminjaman, id_koleksi)
VALUES ('DTL-004', 'PJM-003', 'KOL-004');

INSERT INTO detail_peminjaman (id_detail_peminjaman, id_peminjaman, id_koleksi)
VALUES ('DTL-005', 'PJM-003', 'KOL-005');

INSERT INTO detail_peminjaman (id_detail_peminjaman, id_peminjaman, id_koleksi)
VALUES ('DTL-006', 'PJM-004', 'KOL-002');

COMMIT;

SELECT * FROM detail_peminjaman;
