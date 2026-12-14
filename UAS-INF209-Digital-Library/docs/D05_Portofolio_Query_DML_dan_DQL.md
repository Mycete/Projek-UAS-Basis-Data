# D05 — Portofolio Query DML & Business Questions (DQL)

**Lokasi Skrip Satuan:**

- DML Operations: `queries/03_dml_operations/`
- DQL Business Queries: `queries/04_dql_business_queries/`

---

## 1. Demonstrasi Operasi DML (`INSERT`, `UPDATE`, `DELETE`)

1. **`01_dml_insert_anggota_akses.sql` (`INSERT`):** Registrasi anggota baru (`USR-009` — Alya Rahmawati) dan pencatatan aktivitas membaca e-book (`AKS-007`).
2. **`02_dml_update_stok_koleksi.sql` (`UPDATE`):** Penambahan stok fisik sebanyak `+2` eksemplar pada koleksi `KOL-006` (_Hands-On Machine Learning_) setelah proses pengadaan buku baru.
3. **`03_dml_delete_data_uji.sql` (`DELETE`):** Penghapusan baris uji sementara (`AKS-007` dan `USR-009`) secara berurutan (tabel anak terlebih dahulu sebelum tabel induk) agar integritas referensial tetap terjaga.

---

## 2. Portofolio 6 Pertanyaan Bisnis (Business Questions)

### BQ-01 — Daftar Peminjaman Buku Fisik yang Sedang Aktif (`Multi-Table JOIN`)

- **File Skrip:** `queries/04_dql_business_queries/bq01_peminjaman_aktif_join.sql`
- **Pertanyaan Bisnis:** _Siapa saja anggota yang sedang meminjam buku fisik saat ini, judul koleksi apa saja yang dipinjam, siapa pustakawan yang memproses, dan kapan batas tenggat pengembaliannya?_
- **Konsep SQL:** `INNER JOIN` melibatkan 5 tabel (`PEMINJAMAN`, 2x alias `PENGGUNA` untuk anggota dan pustakawan, `DETAIL_PEMINJAMAN`, serta `KOLEKSI`) dengan filter `WHERE p.status_peminjaman = 'Dipinjam'`.

### BQ-02 — Rekapitulasi Tunggakan Denda Anggota (`JOIN` + `GROUP BY` + `HAVING`)

- **File Skrip:** `queries/04_dql_business_queries/bq02_tunggakan_denda_having.sql`
- **Pertanyaan Bisnis:** _Anggota mana saja yang memiliki total denda keterlambatan berstatus `'Belum Lunas'` lebih dari Rp 5.000 sehingga terkena sanksi pemblokiran peminjaman fisik baru (`BR-21`)?_
- **Konsep SQL:** Penggabungan tabel `PENGGUNA`, `PEMINJAMAN`, dan `DENDA`, diikuti agregasi `COUNT(d.id_denda)` dan `SUM(d.jumlah_denda)` menggunakan klausa `HAVING SUM(d.jumlah_denda) > 5000`.

### BQ-03 — Peringkat Popularitas & Rating Seluruh Koleksi (`LEFT JOIN` + Agregasi Multi-Metrik)

- **File Skrip:** `queries/04_dql_business_queries/bq03_popularitas_rating_koleksi.sql`
- **Pertanyaan Bisnis:** _Bagaimana peringkat popularitas dan rata-rata rating seluruh koleksi (Fisik maupun Digital) berdasarkan gabungan frekuensi peminjaman fisik dan akses digital?_
- **Konsep SQL:** `LEFT JOIN` dari `KOLEKSI` ke `DETAIL_PEMINJAMAN`, `AKSES_DIGITAL`, dan `ULASAN` dengan `COUNT(DISTINCT ...)` untuk mencegah perkalian silang (_fan-out_) antar-agregat serta `ROUND(NVL(AVG(ul.rating), 0), 2)`.

### BQ-04 — Identifikasi Anggota Khusus Layanan Digital (`EXISTS` & `NOT EXISTS` Subquery)

- **File Skrip:** `queries/04_dql_business_queries/bq04_anggota_digital_only_subquery.sql`
- **Pertanyaan Bisnis:** _Anggota aktif mana saja yang sudah memanfaatkan layanan baca/unduh koleksi digital, tetapi belum pernah sekalipun melakukan transaksi peminjaman buku fisik?_
- **Konsep SQL:** _Correlated Subquery_ menggunakan kombinasi `EXISTS` pada `AKSES_DIGITAL` dan `NOT EXISTS` pada `PEMINJAMAN`.

### BQ-05 — Kandidat Pengadaan Ulang Koleksi Fisik (`Scalar Subquery` & `HAVING`)

- **File Skrip:** `queries/04_dql_business_queries/bq05_koleksi_fisik_diatas_rerata.sql`
- **Pertanyaan Bisnis:** _Koleksi fisik mana saja yang frekuensi peminjamannya berada di atas atau sama dengan rata-rata peminjaman seluruh koleksi fisik?_
- **Konsep SQL:** Pembandingan agregat `COUNT` per judul koleksi terhadap _nested scalar subquery_ yang menghitung rata-rata frekuensi pinjam seluruh koleksi bertipe `'Fisik'`.

### BQ-06 — Evaluasi Beban Layanan & Rasio Keterlambatan per Pustakawan (`Conditional Aggregation`)

- **File Skrip:** `queries/04_dql_business_queries/bq06_performa_pustakawan_keterlambatan.sql`
- **Pertanyaan Bisnis:** _Berapa total transaksi peminjaman fisik yang diproses oleh masing-masing pustakawan dan berapa persentase transaksi yang berakhir terlambat?_
- **Konsep SQL:** Agregasi bersyarat `SUM(CASE WHEN p.status_peminjaman = 'Terlambat' THEN 1 ELSE 0 END)` dan perhitungan persentase keterlambatan per petugas.
