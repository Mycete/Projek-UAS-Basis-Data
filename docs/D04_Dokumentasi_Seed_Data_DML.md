# D04 — Dokumentasi Seed Data Awal (Data Sintetis)

**Lokasi Skrip Satuan:** `queries/02_dml_seed_per_table/`  
**Direktori Bukti Eksekusi:** `evidence/screenshots_d03_d07/`

---

## 1. Tujuan & Prinsip Data Uji

Seluruh data pada tahap _seeding_ menggunakan **data sintetis** (tanpa kredensial asli maupun data pribadi sensitif) yang dirancang untuk merepresentasikan seluruh skenario operasional dan kondisi batas (_edge cases_) pada 27 aturan bisnis.

## 2. Rincian Skrip Seed per Tabel

| Urutan | File Skrip Satuan               | Tabel Target        | Jumlah Baris | Skenario Data yang Dicakup                                                                                                                                                                |
| :----: | :------------------------------ | :------------------ | :----------: | :---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
|   1    | `01_seed_pengguna.sql`          | `PENGGUNA`          |   8 baris    | 1 Admin (`USR-001`), 2 Pustakawan (`USR-002..003`), 4 Anggota Aktif (`USR-004..007`), dan 1 Anggota Nonaktif (`USR-008`) untuk uji `BR-11`.                                               |
|   2    | `02_seed_kategori.sql`          | `KATEGORI`          |   5 baris    | `KAT-01` s.d. `KAT-05` (Basis Data, Algoritma, Jaringan, AI/Sains Data, Jurnal Ilmiah).                                                                                                   |
|   3    | `03_seed_koleksi.sql`           | `KOLEKSI`           |   10 baris   | 6 koleksi `Fisik` (`KOL-001..006`) dengan variasi stok 1–5 eksemplar, serta 4 koleksi `Digital` (`KOL-007..010`) termasuk 1 jurnal tanpa ISBN (`KOL-009`) untuk menguji `BR-7` & `BR-10`. |
|   4    | `04_seed_peminjaman.sql`        | `PEMINJAMAN`        |   4 baris    | `PJM-001` (`Dikembalikan` tepat waktu), `PJM-002` (`Terlambat` 3 hari), `PJM-003` (`Terlambat` 4 hari), dan `PJM-004` (`Dipinjam` aktif).                                                 |
|   5    | `05_seed_detail_peminjaman.sql` | `DETAIL_PEMINJAMAN` |   6 baris    | `PJM-001` dan `PJM-003` masing-masing memuat **2 judul koleksi fisik** dalam 1 transaksi untuk membuktikan `BR-12`.                                                                       |
|   6    | `06_seed_denda.sql`             | `DENDA`             |   2 baris    | `DND-001` (`PJM-002`, Rp 6.000, status `Lunas`) dan `DND-002` (`PJM-003`, Rp 8.000, status `Belum Lunas` milik `USR-006` untuk menguji blokir `BR-21`).                                   |
|   7    | `07_seed_akses_digital.sql`     | `AKSES_DIGITAL`     |   6 baris    | Catatan aktivitas `Baca Online` dan `Unduh` oleh beberapa anggota termasuk `USR-007` (anggota yang hanya mengakses koleksi digital).                                                      |
|   8    | `08_seed_ulasan.sql`            | `ULASAN`            |   4 baris    | Ulasan dengan rating 4 dan 5 pada koleksi fisik maupun digital.                                                                                                                           |

---

## 3. Query Verifikasi Populasi Data Awal

```sql
SELECT 'PENGGUNA' AS tabel, COUNT(*) AS jumlah_baris FROM pengguna UNION ALL
SELECT 'KATEGORI', COUNT(*) FROM kategori UNION ALL
SELECT 'KOLEKSI', COUNT(*) FROM koleksi UNION ALL
SELECT 'PEMINJAMAN', COUNT(*) FROM peminjaman UNION ALL
SELECT 'DETAIL_PEMINJAMAN', COUNT(*) FROM detail_peminjaman UNION ALL
SELECT 'DENDA', COUNT(*) FROM denda UNION ALL
SELECT 'AKSES_DIGITAL', COUNT(*) FROM akses_digital UNION ALL
SELECT 'ULASAN', COUNT(*) FROM ulasan;
```

- **Lampiran Screenshot:** Simpan tangkap layar hasil eksekusi ke `evidence/screenshots_d03_d07/d04_seed_counts.png`.
