-- ============================================================================
-- MASTER SCRIPT: queries/00_run_all.sql
-- Deskripsi : Menjalankan seluruh skrip satuan (DDL, Seed, DML, DQL, TX, VIEW,
--             Indexing, PL/SQL, & Test Cases) secara berurutan dari skema kosong.
-- ============================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED;
SET ECHO ON;

PROMPT === [1/9] 01_ddl_tables (D03) ===
@@01_ddl_tables/00_drop_existing_objects.sql
@@01_ddl_tables/01_create_table_pengguna.sql
@@01_ddl_tables/02_create_table_kategori.sql
@@01_ddl_tables/03_create_table_koleksi.sql
@@01_ddl_tables/04_create_table_peminjaman.sql
@@01_ddl_tables/05_create_table_detail_peminjaman.sql
@@01_ddl_tables/06_create_table_denda.sql
@@01_ddl_tables/07_create_table_akses_digital.sql
@@01_ddl_tables/08_create_table_ulasan.sql

PROMPT === [2/9] 02_dml_seed_per_table (D04) ===
@@02_dml_seed_per_table/01_seed_pengguna.sql
@@02_dml_seed_per_table/02_seed_kategori.sql
@@02_dml_seed_per_table/03_seed_koleksi.sql
@@02_dml_seed_per_table/04_seed_peminjaman.sql
@@02_dml_seed_per_table/05_seed_detail_peminjaman.sql
@@02_dml_seed_per_table/06_seed_denda.sql
@@02_dml_seed_per_table/07_seed_akses_digital.sql
@@02_dml_seed_per_table/08_seed_ulasan.sql

PROMPT === [3/9] 03_dml_operations (D05) ===
@@03_dml_operations/01_dml_insert_anggota_akses.sql
@@03_dml_operations/02_dml_update_stok_koleksi.sql
@@03_dml_operations/03_dml_delete_data_uji.sql

PROMPT === [4/9] 04_dql_business_queries (D05) ===
@@04_dql_business_queries/bq01_peminjaman_aktif_join.sql
@@04_dql_business_queries/bq02_tunggakan_denda_having.sql
@@04_dql_business_queries/bq03_popularitas_rating_koleksi.sql
@@04_dql_business_queries/bq04_anggota_digital_only_subquery.sql
@@04_dql_business_queries/bq05_koleksi_fisik_diatas_rerata.sql
@@04_dql_business_queries/bq06_performa_pustakawan_keterlambatan.sql

PROMPT === [5/9] 05_transactions (D06) ===
@@05_transactions/01_tx_savepoint_rollback_commit.sql
@@05_transactions/02_tx_verifikasi_sebelum_sesudah.sql

PROMPT === [6/9] 06_views (D06) ===
@@06_views/01_view_katalog_fisik_check_option.sql
@@06_views/02_view_ringkasan_sirkulasi_join.sql
@@06_views/03_view_statistik_popularitas_readonly.sql
@@06_views/04_view_temp_dan_drop_view.sql

PROMPT === [7/9] 07_indexing_explain_plan (D07) ===
@@07_indexing_explain_plan/01_explain_plan_sebelum_index.sql
@@07_indexing_explain_plan/02_create_secondary_indexes.sql
@@07_indexing_explain_plan/03_gather_schema_stats.sql
@@07_indexing_explain_plan/04_explain_plan_sesudah_index.sql

PROMPT === [8/9] 08_plsql_triggers_security (D07) ===
@@08_plsql_triggers_security/01_trg_validasi_peminjaman.sql
@@08_plsql_triggers_security/02_trg_detail_peminjaman_stok.sql
@@08_plsql_triggers_security/03_trg_pengembalian_dan_denda.sql
@@08_plsql_triggers_security/04_trg_validasi_akses_digital.sql
@@08_plsql_triggers_security/05_sp_proses_pengembalian.sql
@@08_plsql_triggers_security/06_sp_laporan_overdue_berjalan.sql
@@08_plsql_triggers_security/07_security_grants_privileges.sql

PROMPT === [9/9] 09_test_cases (D08) ===
@@09_test_cases/tc01_neg_unique_email.sql
@@09_test_cases/tc02_neg_check_peran.sql
@@09_test_cases/tc03_neg_digital_tanpa_url.sql
@@09_test_cases/tc04_neg_anggota_nonaktif.sql
@@09_test_cases/tc05_neg_bukan_pustakawan.sql
@@09_test_cases/tc06_neg_blokir_denda_belum_lunas.sql
@@09_test_cases/tc07_neg_digital_masuk_peminjaman_fisik.sql
@@09_test_cases/tc08_neg_rating_diluar_batas.sql
@@09_test_cases/tc09_neg_ulasan_ganda.sql
@@09_test_cases/tc10_pos_pinjam_kurangi_stok.sql
@@09_test_cases/tc11_pos_kembali_pulih_stok_denda.sql
@@09_test_cases/tc12_neg_view_with_check_option.sql
@@09_test_cases/tc13_neg_view_with_read_only.sql
@@09_test_cases/tc14_pos_log_akses_digital.sql
@@09_test_cases/tc15_pos_cursor_laporan_overdue.sql

PROMPT === SELESAI: Seluruh skrip satuan berhasil dieksekusi ===
