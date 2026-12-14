# D03 — Dokumentasi Implementasi Skema DDL (Oracle Database 26ai)

**Lokasi Skrip Satuan:** `queries/01_ddl_tables/`  
**Direktori Bukti Eksekusi:** `evidence/screenshots_d03_d07/`

---

## 1. Urutan Pembuatan Objek Skema (Dependensi Foreign Key)

Untuk memastikan skrip dapat dieksekusi dari skema kosong tanpa kendala dependensi referensial (_parent key not found_), objek tabel dibangun secara berurutan dari entitas independen ke entitas dependen:

1. `queries/01_ddl_tables/00_drop_existing_objects.sql` — Pembersihan view dan tabel lama (_idempotent reset_).
2. `queries/01_ddl_tables/01_create_table_pengguna.sql` — Tabel induk pengguna (`Admin`, `Pustakawan`, `Anggota`).
3. `queries/01_ddl_tables/02_create_table_kategori.sql` — Tabel induk klasifikasi kategori koleksi.
4. `queries/01_ddl_tables/03_create_table_koleksi.sql` — Tabel katalog buku fisik & digital (mereferensikan `KATEGORI`).
5. `queries/01_ddl_tables/04_create_table_peminjaman.sql` — Tabel transaksi peminjaman fisik (2x FK ke `PENGGUNA`).
6. `queries/01_ddl_tables/05_create_table_detail_peminjaman.sql` — Tabel detail item peminjaman (FK ke `PEMINJAMAN` & `KOLEKSI`).
7. `queries/01_ddl_tables/06_create_table_denda.sql` — Tabel denda keterlambatan 1:1 (FK + UNIQUE ke `PEMINJAMAN`).
8. `queries/01_ddl_tables/07_create_table_akses_digital.sql` — Tabel log akses e-book/jurnal (FK ke `PENGGUNA` & `KOLEKSI`).
9. `queries/01_ddl_tables/08_create_table_ulasan.sql` — Tabel rating & ulasan koleksi (FK ke `PENGGUNA` & `KOLEKSI`).

---

## 2. Daftar Constraint Integritas yang Diterapkan

- **Primary Key (8 Constraint):** `pk_pengguna`, `pk_kategori`, `pk_koleksi`, `pk_peminjaman`, `pk_detail_peminjaman`, `pk_denda`, `pk_akses_digital`, `pk_ulasan`.
- **Foreign Key (10 Constraint):** `fk_koleksi_kategori`, `fk_pinjam_anggota`, `fk_pinjam_pustakawan`, `fk_detail_peminjaman` (`ON DELETE CASCADE`), `fk_detail_koleksi`, `fk_denda_peminjaman`, `fk_akses_pengguna`, `fk_akses_koleksi`, `fk_ulasan_pengguna`, `fk_ulasan_koleksi`.
- **Unique Constraint (6 Constraint):**
  - `uq_pengguna_email` (menegakkan `BR-1`)
  - `uq_kategori_nama`
  - `uq_koleksi_isbn` (menegakkan `BR-7`)
  - `uq_detail_pinjam_koleksi` (mencegah duplikasi judul yang sama dalam satu transaksi peminjaman)
  - `uq_denda_peminjaman` (menegakkan kardinalitas `1:1` pada `BR-19`)
  - `uq_ulasan_pengguna_koleksi` (menegakkan maks. 1 ulasan per anggota per koleksi pada `BR-27`)
- **Check Constraint (11 Constraint):**
  - `chk_pengguna_peran` & `chk_pengguna_status` (`BR-3`, `BR-11`)
  - `chk_koleksi_tahun`, `chk_koleksi_jenis`, `chk_koleksi_stok`, dan `chk_koleksi_media_valid` (`BR-8`, `BR-9`, `BR-10`)
  - `chk_pinjam_status`, `chk_pinjam_tenggat`, dan `chk_pinjam_kembali` (`BR-14`, `BR-16`)
  - `chk_denda_jumlah`, `chk_denda_status`, dan `chk_denda_tgl_bayar` (`BR-18`, `BR-20`)
  - `chk_akses_aktivitas` (`BR-24`)
  - `chk_ulasan_rating` (`rating BETWEEN 1 AND 5`, menegakkan `BR-25`)

---

## 3. Verifikasi & Lampiran Bukti Eksekusi

Jalankan query verifikasi berikut setelah eksekusi seluruh skrip DDL:

```sql
SELECT table_name, status
FROM user_tables
WHERE table_name IN (
    'PENGGUNA', 'KATEGORI', 'KOLEKSI', 'PEMINJAMAN',
    'DETAIL_PEMINJAMAN', 'DENDA', 'AKSES_DIGITAL', 'ULASAN'
)
ORDER BY table_name;
```

- **Lampiran Screenshot:** Simpan tangkap layar hasil pembuatan 8 tabel dan daftar _constraints_ ke `evidence/screenshots_d03_d07/d03_ddl_tables.png`.
