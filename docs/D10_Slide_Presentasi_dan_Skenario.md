# D10 — Rencana Presentasi, Pembagian Peran & Skenario Live Demo

## 1. Pembagian Peran
- **Luthfi Asefi (`2025071011`):** Arsitektur DDL (`01_ddl_tables`), PL/SQL Compound Trigger (`08_plsql_triggers_security`), & Live Demo Constraint + Uji Negatif Trigger.
- **Muhammad Amriza Fathah (`2025071018`):** 27 Business Rules, Query Bisnis (`04_dql_business_queries`), & Live Demo Query Bisnis + Update View (`06_views`).
- **Muhammad Reza Pahlevi (`2025071020`):** Pemodelan ERD, Normalisasi 1NF–3NF, Indexing (`07_indexing_explain_plan`), & Live Demo Transaksi (`05_transactions`).

## 2. Daftar 5 Skenario Live Demo
1. **Query Bisnis:** `queries/04_dql_business_queries/bq02_tunggakan_denda_having.sql` & `bq03_popularitas_rating_koleksi.sql`.
2. **Uji Constraint:** `queries/09_test_cases/tc01_neg_unique_email.sql` & `tc03_neg_digital_tanpa_url.sql`.
3. **Kontrol Transaksi (`ROLLBACK`):** `queries/05_transactions/01_tx_savepoint_rollback_commit.sql`.
4. **Perubahan Data pada `VIEW`:** `queries/06_views/01_view_katalog_fisik_check_option.sql` & `queries/09_test_cases/tc12_neg_view_with_check_option.sql`.
5. **Uji Negatif Trigger & Otomasi:** `queries/09_test_cases/tc06_neg_blokir_denda_belum_lunas.sql` & `tc11_pos_kembali_pulih_stok_denda.sql`.
