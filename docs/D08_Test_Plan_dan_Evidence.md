# D08 — Test Plan, Skenario Pengujian & Evidence
**Folder Skrip Uji Satuan:** `queries/09_test_cases/`  
**Direktori Bukti Screenshot:** `evidence/screenshots_d08_testing/`

| ID Test | File Skrip Satuan | Tipe | Expected Result | Status |
| :--- | :--- | :--- | :--- | :--- |
| `TC-01` | `queries/09_test_cases/tc01_neg_unique_email.sql` | Negatif | Gagal dengan `ORA-00001` (email duplikat) | PASS |
| `TC-02` | `queries/09_test_cases/tc02_neg_check_peran.sql` | Negatif | Gagal dengan `ORA-02290` (peran di luar ENUM) | PASS |
| `TC-03` | `queries/09_test_cases/tc03_neg_digital_tanpa_url.sql` | Negatif | Gagal dengan `ORA-02290` (koleksi Digital tanpa URL) | PASS |
| `TC-04` | `queries/09_test_cases/tc04_neg_anggota_nonaktif.sql` | Negatif | Trigger melempar `ORA-20002` (akun Nonaktif) | PASS |
| `TC-05` | `queries/09_test_cases/tc05_neg_bukan_pustakawan.sql` | Negatif | Trigger melempar `ORA-20003` (petugas bukan Pustakawan/Admin) | PASS |
| `TC-06` | `queries/09_test_cases/tc06_neg_blokir_denda_belum_lunas.sql` | Negatif | Trigger melempar `ORA-20004` (tunggakan denda Belum Lunas) | PASS |
| `TC-07` | `queries/09_test_cases/tc07_neg_digital_masuk_peminjaman_fisik.sql` | Negatif | Trigger melempar `ORA-20005` (koleksi Digital dipinjam fisik) | PASS |
| `TC-08` | `queries/09_test_cases/tc08_neg_rating_diluar_batas.sql` | Negatif | Gagal dengan `ORA-02290` (rating di luar 1–5) | PASS |
| `TC-09` | `queries/09_test_cases/tc09_neg_ulasan_ganda.sql` | Negatif | Gagal dengan `ORA-00001` (ulasan ganda per user-koleksi) | PASS |
| `TC-10` | `queries/09_test_cases/tc10_pos_pinjam_kurangi_stok.sql` | Positif | Peminjaman valid sukses & `stok_fisik` berkurang 1 | PASS |
| `TC-11` | `queries/09_test_cases/tc11_pos_kembali_pulih_stok_denda.sql` | Positif | Stok pulih +1 & denda Rp 6.000 terbit otomatis | PASS |
| `TC-12` | `queries/09_test_cases/tc12_neg_view_with_check_option.sql` | Negatif | Gagal dengan `ORA-01402` (`WITH CHECK OPTION`) | PASS |
| `TC-13` | `queries/09_test_cases/tc13_neg_view_with_read_only.sql` | Negatif | Gagal dengan `ORA-42399` (`WITH READ ONLY`) | PASS |
| `TC-14` | `queries/09_test_cases/tc14_pos_log_akses_digital.sql` | Positif | Log akses digital tersimpan otomatis | PASS |
| `TC-15` | `queries/09_test_cases/tc15_pos_cursor_laporan_overdue.sql` | Positif | Prosedur *explicit cursor* mencetak daftar overdue | PASS |
