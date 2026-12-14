# Sistem Manajemen Perpustakaan Digital (Digital Library) — UAS INF209 Basis Data

Proyek Ujian Akhir Semester (UAS) Mata Kuliah **INF209 - Basis Data** (Semester Genap TA 2025/2026), Program Studi Informatika, Universitas Pembangunan Jaya.

## Informasi Akademik & Tim Pengembang
- **Mata Kuliah:** INF209 - Basis Data
- **Dosen Pengampu:** Riny Nurhajati, S.T., M.T.I.
- **DBMS Target:** Oracle Database 26ai (Oracle SQL Developer / Oracle FreeSQL)
- **Kelompok:**
  1. **Luthfi Asefi** (`2025071011`) — Perancangan Skema DDL, Implementasi Trigger & PL/SQL, Pengujian Integritas
  2. **Muhammad Amriza Fathah** (`2025071018`) — Analisis Kebutuhan (27 Business Rules), Seed Data DML, Query Bisnis & View
  3. **Muhammad Reza Pahlevi** (`2025071020`) — Pemodelan ERD, Normalisasi 1NF–3NF, Indexing & Execution Plan, Dokumentasi Teknis

---

## Struktur Direktori Proyek (Granular per Tabel & Query)

Seluruh skrip SQL & PL/SQL ditempatkan di dalam folder **`queries/`** dan dipisahkan per tabel, per query bisnis, per view, per trigger/procedure, serta per skenario pengujian agar mudah dieksekusi satuan maupun berurutan:

```text
UAS-INF209-Digital-Library/
├── README.md
├── docs/
│   ├── D01_Analisis_Kebutuhan.md
│   ├── D02_Paket_Desain_ERD_Normalisasi.md
│   ├── D08_Test_Plan_dan_Evidence.md
│   ├── D09_Laporan_Teknis_Template.md
│   ├── D10_Slide_Presentasi_dan_Skenario.md
│   ├── D11_Artikel_dan_Bukti_Publikasi.md
│   └── diagrams/
│       └── README_DIAGRAMS.md
├── queries/
│   ├── 00_run_all.sql                         # Master script menjalankan semua file berurutan dari skema kosong
│   ├── 01_ddl_tables/                         # D03: 1 file CREATE TABLE per tabel (+ cleanup)
│   │   ├── 00_drop_existing_objects.sql
│   │   ├── 01_create_table_pengguna.sql
│   │   ├── 02_create_table_kategori.sql
│   │   ├── 03_create_table_koleksi.sql
│   │   ├── 04_create_table_peminjaman.sql
│   │   ├── 05_create_table_detail_peminjaman.sql
│   │   ├── 06_create_table_denda.sql
│   │   ├── 07_create_table_akses_digital.sql
│   │   └── 08_create_table_ulasan.sql
│   ├── 02_dml_seed_per_table/                 # D04: 1 file INSERT data awal per tabel
│   │   ├── 01_seed_pengguna.sql
│   │   ├── 02_seed_kategori.sql
│   │   ├── 03_seed_koleksi.sql
│   │   ├── 04_seed_peminjaman.sql
│   │   ├── 05_seed_detail_peminjaman.sql
│   │   ├── 06_seed_denda.sql
│   │   ├── 07_seed_akses_digital.sql
│   │   └── 08_seed_ulasan.sql
│   ├── 03_dml_operations/                     # D05: 1 file per operasi DML (INSERT, UPDATE, DELETE)
│   │   ├── 01_dml_insert_anggota_akses.sql
│   │   ├── 02_dml_update_stok_koleksi.sql
│   │   └── 03_dml_delete_data_uji.sql
│   ├── 04_dql_business_queries/               # D05: 1 file per Business Question (BQ-01 s.d. BQ-06)
│   │   ├── bq01_peminjaman_aktif_join.sql
│   │   ├── bq02_tunggakan_denda_having.sql
│   │   ├── bq03_popularitas_rating_koleksi.sql
│   │   ├── bq04_anggota_digital_only_subquery.sql
│   │   ├── bq05_koleksi_fisik_diatas_rerata.sql
│   │   └── bq06_performa_pustakawan_keterlambatan.sql
│   ├── 05_transactions/                       # D06: Kontrol transaksi COMMIT, SAVEPOINT, ROLLBACK
│   │   ├── 01_tx_savepoint_rollback_commit.sql
│   │   └── 02_tx_verifikasi_sebelum_sesudah.sql
│   ├── 06_views/                              # D06: 1 file per VIEW & siklus DROP VIEW
│   │   ├── 01_view_katalog_fisik_check_option.sql
│   │   ├── 02_view_ringkasan_sirkulasi_join.sql
│   │   ├── 03_view_statistik_popularitas_readonly.sql
│   │   └── 04_view_temp_dan_drop_view.sql
│   ├── 07_indexing_explain_plan/              # D07: Indexing & perbandingan DBMS_XPLAN
│   │   ├── 01_explain_plan_sebelum_index.sql
│   │   ├── 02_create_secondary_indexes.sql
│   │   ├── 03_gather_schema_stats.sql
│   │   └── 04_explain_plan_sesudah_index.sql
│   ├── 08_plsql_triggers_security/            # D07: 1 file per Trigger, Procedure, & Privilege
│   │   ├── 01_trg_validasi_peminjaman.sql
│   │   ├── 02_trg_detail_peminjaman_stok.sql
│   │   ├── 03_trg_pengembalian_dan_denda.sql
│   │   ├── 04_trg_validasi_akses_digital.sql
│   │   ├── 05_sp_proses_pengembalian.sql
│   │   ├── 06_sp_laporan_overdue_berjalan.sql
│   │   └── 07_security_grants_privileges.sql
│   └── 09_test_cases/                         # D08: 1 file per Test Case (TC-01 s.d. TC-15)
│       ├── tc01_neg_unique_email.sql
│       ├── tc02_neg_check_peran.sql
│       ├── tc03_neg_digital_tanpa_url.sql
│       ├── tc04_neg_anggota_nonaktif.sql
│       ├── tc05_neg_bukan_pustakawan.sql
│       ├── tc06_neg_blokir_denda_belum_lunas.sql
│       ├── tc07_neg_digital_masuk_peminjaman_fisik.sql
│       ├── tc08_neg_rating_diluar_batas.sql
│       ├── tc09_neg_ulasan_ganda.sql
│       ├── tc10_pos_pinjam_kurangi_stok.sql
│       ├── tc11_pos_kembali_pulih_stok_denda.sql
│       ├── tc12_neg_view_with_check_option.sql
│       ├── tc13_neg_view_with_read_only.sql
│       ├── tc14_pos_log_akses_digital.sql
│       └── tc15_pos_cursor_laporan_overdue.sql
└── evidence/
    ├── screenshots_d03_d07/
    ├── screenshots_d08_testing/
    └── screenshots_d11_publikasi/
```

---

## Cara Setup & Menjalankan Ulang

1. **Eksekusi Otomatis Seluruh Skrip (Dari Skema Kosong):**
   - Buka **Oracle SQL Developer** / **SQLcl**, arahkan direktori kerja ke `queries/`, aktifkan `SET SERVEROUTPUT ON SIZE UNLIMITED;`, lalu jalankan `@00_run_all.sql`.
2. **Eksekusi Satuan (Per Tabel / Per Query):**
   - Buka file `.sql` yang diinginkan di dalam subfolder `queries/01_ddl_tables/` hingga `queries/09_test_cases/` dan jalankan satu per satu sesuai kebutuhan dokumentasi atau *live demo*.
