# D07 — Dokumentasi Optimasi Indexing, Otomasi PL/SQL & Keamanan

**Lokasi Skrip Satuan:**

- Indexing & Execution Plan: `queries/07_indexing_explain_plan/`
- PL/SQL Triggers, Cursor, Exception & Privilege: `queries/08_plsql_triggers_security/`

---

## 1. Design Review & Analisis `EXPLAIN PLAN` / `DBMS_XPLAN`

1. **Kondisi Baseline (`01_explain_plan_sebelum_index.sql`):**
   - Query pencarian katalog berdasarkan filter kombinasi `WHERE id_kategori = 'KAT-01' AND jenis_koleksi = 'Fisik'` serta query pencarian transaksi aktif anggota `WHERE id_pengguna_anggota = 'USR-004' AND status_peminjaman = 'Dipinjam'` sebelumnya tidak memiliki indeks pada kolom _Foreign Key_ maupun kolom filter status, sehingga _Cost-Based Optimizer_ (CBO) melakukan **`TABLE ACCESS FULL`** pada tabel `KOLEKSI` dan `PEMINJAMAN`.
2. **Pembuatan Secondary Indexes (`02_create_secondary_indexes.sql` & `03_gather_schema_stats.sql`):**
   - Dibangun 4 _secondary index_ sesuai pola akses query bisnis dan relasi _Foreign Key_:
     - `idx_koleksi_kat_jenis` pada `KOLEKSI (id_kategori, jenis_koleksi)`
     - `idx_peminjaman_anggota_status` pada `PEMINJAMAN (id_pengguna_anggota, status_peminjaman)`
     - `idx_detail_peminjaman_koleksi` pada `DETAIL_PEMINJAMAN (id_koleksi)`
     - `idx_akses_digital_koleksi_waktu` pada `AKSES_DIGITAL (id_koleksi, waktu_akses)`
   - Statistik skema diperbarui melalui `DBMS_STATS.GATHER_SCHEMA_STATS(ownname => USER)` agar estimasi kardinalitas CBO akurat.
3. **Hasil Sesudah Optimasi (`04_explain_plan_sesudah_index.sql`):**
   - Pada skala data besar, rencana eksekusi beralih dari `TABLE ACCESS FULL` menjadi **`INDEX RANGE SCAN`** diikuti **`TABLE ACCESS BY INDEX ROWID BATCHED`**, menurunkan jumlah blok data yang dipindai. _(Catatan: pada dataset uji berukuran sangat kecil < 15 baris, CBO Oracle dapat tetap memilih Full Table Scan karena biaya 1 blok lebih rendah daripada pembacaan indeks + tabel)._

---

## 2. Otomasi Bisnis dengan PL/SQL (Triggers, Cursor & Exception Handling)

### A. Solusi Arsitektur: _Compound Trigger_ untuk Mencegah `ORA-04091`

Pada Oracle Database, _row-level trigger_ (`FOR EACH ROW`) tidak diperbolehkan membaca atau melakukan `SELECT` pada tabel yang sedang dimodifikasi karena akan memicu galat **`ORA-04091: table is mutating, trigger/function may not see it`**. Untuk menegakkan aturan bisnis lintas baris secara aman, digunakan **Oracle Compound Trigger**:

1. **`trg_validasi_peminjaman` (`01_trg_validasi_peminjaman.sql`):**
   - _Timing `BEFORE EACH ROW`:_ Memvalidasi bahwa peminjam memiliki `peran = 'Anggota'` (`ORA-20001`), `status_akun = 'Aktif'` (`ORA-20002`, menegakkan `BR-11`), dan petugas pemroses memiliki peran `'Pustakawan'` atau `'Admin'` (`ORA-20003`, menegakkan `BR-13`).
   - _Timing `AFTER STATEMENT`:_ Mengecek tabel `DENDA` bergabung dengan `PEMINJAMAN` untuk memblokir transaksi baru apabila anggota masih memiliki tunggakan denda berstatus `'Belum Lunas'` (`ORA-20004`, menegakkan `BR-21`).
2. **`trg_detail_peminjaman_stok` (`02_trg_detail_peminjaman_stok.sql`):**
   - _Timing `BEFORE EACH ROW`:_ Memastikan item yang dimasukkan ke `DETAIL_PEMINJAMAN` bertipe `'Fisik'` (`ORA-20005`, `BR-23`), memverifikasi ketersediaan `stok_fisik > 0` (`ORA-20006`, `BR-9`), dan mengurangi `stok_fisik` sebanyak `1` secara otomatis.
   - _Timing `AFTER STATEMENT`:_ Menghitung total buku fisik yang sedang berstatus `'Dipinjam'` oleh anggota tersebut dan menolak transaksi apabila melampaui kuota **3 buku aktif** (`ORA-20007`, menegakkan `BR-15`).

### B. Trigger Pengembalian, Denda Otomatis & Validasi Akses Digital

3. **`trg_pengembalian_dan_denda` (`03_trg_pengembalian_dan_denda.sql`):**
   - Aktif `AFTER UPDATE OF status_peminjaman, tanggal_kembali ON peminjaman` ketika status berubah dari `'Dipinjam'` menjadi `'Dikembalikan'` atau `'Terlambat'`.
   - Otomatis menambahkan kembali `stok_fisik + 1` untuk seluruh item judul pada `DETAIL_PEMINJAMAN` (`BR-16`), serta menghitung selisih hari keterlambatan (`TRUNC(tanggal_kembali) - TRUNC(tanggal_tenggat)`). Jika terlambat (`> 0` hari), sistem otomatis menerbitkan baris baru di tabel `DENDA` sebesar `hari_terlambat × Rp 2.000` (`BR-17`, `BR-18`).
4. **`trg_validasi_akses_digital` (`04_trg_validasi_akses_digital.sql`):**
   - Memastikan hanya koleksi dengan `jenis_koleksi = 'Digital'` yang dapat dicatat ke dalam log `AKSES_DIGITAL` (`ORA-20008`, menegakkan `BR-24`).

### C. Stored Procedure dengan _Explicit Cursor_ & _Custom Exception Handling_

5. **`sp_proses_pengembalian` (`05_sp_proses_pengembalian.sql`):**
   - Menggunakan _Explicit Cursor_ `c_peminjaman ... FOR UPDATE` beserta klausa `WHERE CURRENT OF c_peminjaman` untuk mengunci dan memperbarui status pengembalian buku secara atomik.
   - Menangani kasus anomali menggunakan _user-defined exceptions_ (`e_transaksi_tidak_ditemukan` dan `e_sudah_dikembalikan`) yang melakukan `ROLLBACK` terkendali dan mencetak pesan diagnostik terstruktur.
6. **`sp_laporan_overdue_berjalan` (`06_sp_laporan_overdue_berjalan.sql`):**
   - Menggunakan _Cursor FOR Loop_ (`c_overdue`) untuk memindai seluruh transaksi aktif yang telah melewati `tanggal_tenggat` dan menampilkan estimasi denda berjalan per anggota.

---

## 3. Keamanan & Pembagian Hak Akses (`07_security_grants_privileges.sql`)

- Sesuai aturan bisnis `BR-3`, hak akses dibedakan berdasarkan peran:
  - **Admin:** Memiliki hak penuh (`DDL` & `DML`) atas seluruh tabel master dan transaksi.
  - **Pustakawan:** Memiliki hak `SELECT`, `INSERT`, dan `UPDATE` pada katalog `KOLEKSI`, `PEMINJAMAN`, `DETAIL_PEMINJAMAN`, dan pelunasan `DENDA`.
  - **Anggota / Publik:** Diberikan hak `SELECT` terbatas melalui _view_ aman (`GRANT SELECT ON v_katalog_fisik_tersedia TO PUBLIC` dan `GRANT SELECT ON v_statistik_popularitas_koleksi TO PUBLIC`) serta hak `INSERT` terbatas pada log `AKSES_DIGITAL` dan `ULASAN` tanpa akses langsung mengubah tabel master stok maupun denda.
