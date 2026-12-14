# Sistem Manajemen Perpustakaan Digital (*Digital Library*) — UAS INF209 Basis Data

![DBMS](https://img.shields.io/badge/DBMS-Oracle%20Database%2026ai-F80000?style=flat-square&logo=oracle&logoColor=white)
![Course](https://img.shields.io/badge/Mata%20Kuliah-INF209%20Basis%20Data-0052CC?style=flat-square)
![Normalisasi](https://img.shields.io/badge/Normalisasi-3NF%20(8%20Entitas)-2EA44F?style=flat-square)
![Business Rules](https://img.shields.io/badge/Business%20Rules-27%20Aturan%20Tervalidasi-6F42C1?style=flat-square)
![Test Cases](https://img.shields.io/badge/Test%20Cases-15%2F15%20PASS-success?style=flat-square)

Repositori proyek Ujian Akhir Semester (UAS) mata kuliah **INF209 - Basis Data** (Semester Genap TA 2025/2026), Program Studi Informatika, **Universitas Pembangunan Jaya**. Proyek ini merancang, mengimplementasikan, mengoptimasi, dan menguji arsitektur basis data relasional hibrida berbasis **Oracle Database 26ai** untuk mengelola sirkulasi peminjaman koleksi buku fisik (*offline*) sekaligus layanan akses koleksi digital (*online*) secara terintegrasi dan terotomasi.

---

## Daftar Isi
1. [Informasi Akademik & Tim Pengembang](#1-informasi-akademik--tim-pengembang)
2. [Latar Belakang & Ruang Lingkup Proyek](#2-latar-belakang--ruang-lingkup-proyek)
3. [Daftar Lengkap 27 Aturan Bisnis (*Business Rules*)](#3-daftar-lengkap-27-aturan-bisnis-business-rules)
4. [Arsitektur Data, ERD & Evaluasi Normalisasi (1NF–3NF)](#4-arsitektur-data-erd--evaluasi-normalisasi-1nf3nf)
5. [Data Dictionary (8 Tabel Oracle Database 26ai)](#5-data-dictionary-8-tabel-oracle-database-26ai)
6. [Seed Data (`D04`) & Portofolio Query Bisnis (`D05`)](#6-seed-data-d04--portofolio-query-bisnis-d05)
7. [Kontrol Transaksi & Keamanan Akses via `VIEW` (`D06`)](#7-kontrol-transaksi--keamanan-akses-via-view-d06)
8. [Optimasi Kinerja (`INDEX` & `DBMS_XPLAN`) & Otomasi PL/SQL (`D07`)](#8-optimasi-kinerja-index--dbms_xplan--otomasi-plsql-d07)
9. [Rencana & Hasil Pengujian Sistem (`D08` — 15 Test Cases)](#9-rencana--hasil-pengujian-sistem-d08--15-test-cases)
10. [Struktur Direktori Lengkap Repositori](#10-struktur-direktori-lengkap-repositori)
11. [Panduan Instalasi, Eksekusi & Skenario Live Demo](#11-panduan-instalasi-eksekusi--skenario-live-demo)
12. [Matriks Deliverables UAS (`D01` – `D12`)](#12-matriks-deliverables-uas-d01--d12)

---

## 1. Informasi Akademik & Tim Pengembang

- **Institusi:** Program Studi Informatika, Universitas Pembangunan Jaya (UPJ)
- **Mata Kuliah:** INF209 - Basis Data (Semester Genap TA 2025/2026)
- **Dosen Pengampu:** Riny Nurhajati, S.T., M.T.I.
- **Lingkungan DBMS:** Oracle Database 26ai (Oracle SQL Developer / SQLcl / Oracle FreeSQL)
- **Repositori GitHub:** [https://github.com/Mycete/Projek-UAS-Basis-Data](https://github.com/Mycete/Projek-UAS-Basis-Data)

| No | Nama Mahasiswa | NIM | Peran Utama & Fokus Teknis | Tanggung Jawab Deliverable & Live Demo |
| :-: | :--- | :--- | :--- | :--- |
| 1 | **Luthfi Asefi** | `2025071011` | **Database Architect & PL/SQL Engineer**<br>Perancangan skema DDL, *Compound Trigger*, *Stored Procedure*, & pengujian integritas | `D03`, `D07` (PL/SQL), `D08` (`TC-01`–`TC-15`), Demo Constraint & Uji Negatif Trigger |
| 2 | **Muhammad Amriza Fathah** | `2025071018` | **Business Analyst & SQL Developer**<br>Perumusan 27 *Business Rules*, *Seed Data*, *Business Queries*, & *Updatable/Read-Only Views* | `D01`, `D04`, `D05`, `D06` (Views), Demo Query Bisnis & Update pada View |
| 3 | **Muhammad Reza Pahlevi** | `2025071020` | **Data Modeler & Performance Engineer**<br>Pemodelan ERD, Normalisasi 1NF–3NF, *Secondary Indexing*, `DBMS_XPLAN`, & kontrol transaksi | `D02`, `D06` (Transaksi), `D07` (Indexing), `D09`–`D11`, Demo `SAVEPOINT`/`ROLLBACK` |

---

## 2. Latar Belakang & Ruang Lingkup Proyek

### Permasalahan (*Problem Statement*)
Pengelolaan perpustakaan perguruan tinggi yang masih memisahkan pencatatan sirkulasi peminjaman buku fisik (*offline*) dengan repositori e-book/jurnal digital (*online*) memicu empat permasalahan utama:
1. **Inkonsistensi Stok Eksemplar:** Peminjaman dan pengembalian buku fisik tidak memperbarui ketersediaan stok secara *real-time*, sehingga sering terjadi selisih antara katalog dan rak fisik.
2. **Perhitungan Denda Manual & Risiko Tunggakan:** Keterlambatan pengembalian dihitung secara manual oleh petugas dan tidak secara otomatis memblokir anggota yang masih menunggak denda untuk meminjam kembali.
3. **Duplikasi Metadata Koleksi:** Judul yang sama atau kategori yang berulang disimpan tanpa struktur relasional yang ternormalisasi.
4. **Ketiadaan Audit Pemanfaatan Koleksi Digital:** Aktivitas baca daring (*Baca Online*) dan pengunduhan (*Unduh*) e-book maupun jurnal ilmiah tidak tercatat untuk kebutuhan evaluasi pengadaan literatur.

### Solusi yang Dibangun
Sistem Manajemen Perpustakaan Digital (*Digital Library*) ini menyediakan fondasi basis data terpusat pada **Oracle Database 26ai** yang mencakup:
- **Katalog Hibrida Terpadu:** Mengelola koleksi `Fisik` (dengan kontrol stok eksemplar dan batas kuota pinjam) dan koleksi `Digital` (dengan validasi tautan berkas dan akses bebas stok) dalam satu arsitektur katalog.
- **Penegakan Aturan Bisnis di Level Database:** Seluruh **27 Business Rules (`BR-1` s.d. `BR-27`)** ditegakkan langsung pada lapisan basis data menggunakan kombinasi *declarative constraints* dan *PL/SQL Compound Triggers* sehingga integritas data tetap terjaga dari akses aplikasi maupun SQL langsung.
- **Otomasi Sirkulasi & Denda:** Pengurangan stok saat peminjaman, pemulihan stok saat pengembalian, serta penerbitan denda keterlambatan (Rp 2.000/hari) berjalan otomatis melalui *trigger* dan *stored procedure*.

---

## 3. Daftar Lengkap 27 Aturan Bisnis (*Business Rules*)

Seluruh kebutuhan operasional sistem diturunkan ke dalam **27 aturan bisnis** terukur across 6 modul fungsional:

### A. Pengelolaan Pengguna & Hak Akses (`BR-1` – `BR-4`)
- **BR-1:** Setiap pengguna wajib terdaftar menggunakan alamat `email` yang unik (`UNIQUE`).
- **BR-2:** Setiap akun pengguna wajib menyimpan kredensial `kata_sandi` (`NOT NULL`).
- **BR-3:** Hak akses sistem ditentukan berdasarkan `peran` pengguna (`Anggota`, `Pustakawan`, `Admin`).
- **BR-4:** Sistem wajib mencatat tanggal pendaftaran awal setiap pengguna (`tanggal_daftar`).

### B. Pengelolaan Katalog & Koleksi (`BR-5` – `BR-10`)
- **BR-5:** Setiap item koleksi wajib diklasifikasikan ke dalam tepat satu `KATEGORI` spesifik.
- **BR-6:** Satu `KATEGORI` dapat menampung banyak judul `KOLEKSI` (relasi `1:N`).
- **BR-7:** Nomor standar `isbn` bersifat unik apabila tersedia (`UNIQUE`).
- **BR-8:** Setiap koleksi dibedakan menurut tipe medianya (`Fisik` atau `Digital`).
- **BR-9:** Koleksi bertipe `Fisik` wajib memiliki nilai `stok_fisik >= 0`.
- **BR-10:** Koleksi bertipe `Digital` wajib mencantumkan tautan berkas (`file_digital_url IS NOT NULL`).

### C. Operasional Peminjaman Buku Fisik (`BR-11` – `BR-16`)
- **BR-11:** Peminjaman koleksi fisik hanya diperbolehkan bagi pengguna dengan `peran = 'Anggota'` dan `status_akun = 'Aktif'`.
- **BR-12:** Satu transaksi peminjaman (`PEMINJAMAN`) dapat mencakup lebih dari satu judul koleksi fisik melalui `DETAIL_PEMINJAMAN`.
- **BR-13:** Setiap transaksi peminjaman fisik wajib diverifikasi/diproses oleh petugas dengan peran `Pustakawan` atau `Admin`.
- **BR-14:** Setiap transaksi peminjaman wajib mencatat `tanggal_pinjam` dan `tanggal_tenggat` (`tanggal_tenggat >= tanggal_pinjam`).
- **BR-15:** Setiap anggota dibatasi maksimal meminjam **3 eksemplar buku fisik aktif** secara bersamaan.
- **BR-16:** Saat pengembalian diproses, sistem mencatat `tanggal_kembali` aktual dan mengembalikan nilai `stok_fisik` (`+1` per judul).

### D. Denda & Sanksi Keterlambatan (`BR-17` – `BR-21`)
- **BR-17:** Tagihan `DENDA` hanya diterbitkan secara otomatis apabila `tanggal_kembali > tanggal_tenggat`.
- **BR-18:** Nominal denda dihitung secara otomatis sebesar `selisih hari keterlambatan × Rp 2.000`.
- **BR-19:** Setiap catatan denda berelasi **1:1** secara eksklusif dengan satu transaksi `PEMINJAMAN` yang terlambat.
- **BR-20:** Catatan denda wajib memiliki `status_bayar` (`Belum Lunas` atau `Lunas`) serta `tanggal_bayar` (wajib terisi jika `Lunas` dan `NULL` jika `Belum Lunas`).
- **BR-21:** Anggota yang masih memiliki minimal satu catatan denda berstatus `Belum Lunas` **diblokir** dari melakukan transaksi peminjaman fisik baru.

### E. Akses & Layanan Koleksi Digital (`BR-22` – `BR-24`)
- **BR-22:** Anggota dapat mengakses koleksi bertipe `Digital` kapan saja secara mandiri tanpa persetujuan pustakawan.
- **BR-23:** Koleksi `Digital` tidak dapat dimasukkan ke dalam transaksi peminjaman fisik (`DETAIL_PEMINJAMAN`), tidak memiliki batas stok, dan tidak memiliki tanggal tenggat.
- **BR-24:** Setiap aktivitas akses digital (`Baca Online` atau `Unduh`) wajib tercatat pada log `AKSES_DIGITAL` beserta `waktu_akses`.

### F. Ulasan & Feedback Pengguna (`BR-25` – `BR-27`)
- **BR-25:** Anggota dapat memberikan umpan balik berupa `rating` bilangan bulat pada rentang `1` hingga `5` beserta `komentar`.
- **BR-26:** Setiap ulasan ditujukan spesifik untuk satu judul `KOLEKSI`.
- **BR-27:** Satu anggota hanya diperbolehkan memberikan maksimal **1 ulasan** untuk setiap judul koleksi yang sama (`UNIQUE (id_pengguna, id_koleksi)`).

---

## 4. Arsitektur Data, ERD & Evaluasi Normalisasi (1NF–3NF)

### Diagram Relasi Entitas (*Logical ERD*)

```mermaid
erDiagram
    KATEGORI ||--o{ KOLEKSI : "1:N mengelompokkan"
    PENGGUNA ||--o{ PEMINJAMAN : "1:N meminjam (anggota)"
    PENGGUNA ||--o{ PEMINJAMAN : "1:N memproses (pustakawan)"
    PEMINJAMAN ||--|{ DETAIL_PEMINJAMAN : "1:N memuat item"
    KOLEKSI ||--o{ DETAIL_PEMINJAMAN : "1:N dipinjam dalam"
    PEMINJAMAN ||--o| DENDA : "1:1 memicu sanksi"
    PENGGUNA ||--o{ AKSES_DIGITAL : "1:N melakukan akses"
    KOLEKSI ||--o{ AKSES_DIGITAL : "1:N diakses via"
    PENGGUNA ||--o{ ULASAN : "1:N menulis"
    KOLEKSI ||--o{ ULASAN : "1:N menerima"

    PENGGUNA {
        VARCHAR2 id_pengguna PK
        VARCHAR2 nama_lengkap
        VARCHAR2 email UK
        VARCHAR2 kata_sandi
        VARCHAR2 no_telepon
        VARCHAR2 peran
        VARCHAR2 status_akun
        DATE tanggal_daftar
    }
    KATEGORI {
        VARCHAR2 id_kategori PK
        VARCHAR2 nama_kategori UK
        VARCHAR2 deskripsi
    }
    KOLEKSI {
        VARCHAR2 id_koleksi PK
        VARCHAR2 id_kategori FK
        VARCHAR2 judul
        VARCHAR2 penulis
        VARCHAR2 penerbit
        NUMBER tahun_terbit
        VARCHAR2 isbn UK
        VARCHAR2 jenis_koleksi
        NUMBER stok_fisik
        VARCHAR2 file_digital_url
    }
    PEMINJAMAN {
        VARCHAR2 id_peminjaman PK
        VARCHAR2 id_pengguna_anggota FK
        VARCHAR2 id_pengguna_pustakawan FK
        DATE tanggal_pinjam
        DATE tanggal_tenggat
        DATE tanggal_kembali
        VARCHAR2 status_peminjaman
    }
    DETAIL_PEMINJAMAN {
        VARCHAR2 id_detail_peminjaman PK
        VARCHAR2 id_peminjaman FK
        VARCHAR2 id_koleksi FK
    }
    DENDA {
        VARCHAR2 id_denda PK
        VARCHAR2 id_peminjaman FK
        NUMBER jumlah_denda
        VARCHAR2 status_bayar
        DATE tanggal_bayar
    }
    AKSES_DIGITAL {
        VARCHAR2 id_akses PK
        VARCHAR2 id_pengguna FK
        VARCHAR2 id_koleksi FK
        TIMESTAMP waktu_akses
        VARCHAR2 jenis_aktivitas
    }
    ULASAN {
        VARCHAR2 id_ulasan PK
        VARCHAR2 id_pengguna FK
        VARCHAR2 id_koleksi FK
        NUMBER rating
        VARCHAR2 komentar
        DATE tanggal_ulasan
    }
```

### Evaluasi Normalisasi (1NF hingga 3NF)
1. **First Normal Form (1NF — *Atomicity & No Repeating Groups*):**
   - Seluruh kolom menyimpan nilai atomik tunggal. Kebutuhan satu transaksi meminjam banyak buku (`BR-12`) tidak disimpan sebagai daftar ID dipisahkan koma pada `PEMINJAMAN`, melainkan dipecah ke tabel asosiatif `DETAIL_PEMINJAMAN`.
2. **Second Normal Form (2NF — *No Partial Dependency*):**
   - Seluruh 8 tabel menggunakan *Single-Column Primary Key* (`id_pengguna`, `id_kategori`, `id_koleksi`, `id_peminjaman`, `id_detail_peminjaman`, `id_denda`, `id_akses`, `id_ulasan`), sehingga tidak ada atribut non-key yang bergantung secara parsial pada sebagian kunci kandidat.
3. **Third Normal Form (3NF — *No Transitive Dependency*):**
   - Atribut `nama_kategori` dan `deskripsi` dipisahkan ke tabel `KATEGORI` agar tidak bergantung transitif melalui `id_kategori` di dalam `KOLEKSI`.
   - Atribut `jumlah_denda`, `status_bayar`, dan `tanggal_bayar` dipisahkan ke tabel `DENDA` dengan hubungan `1:1` opsional ke `PEMINJAMAN`, mencegah anomali pembaruan serta menghindari kolom `NULL` berulang pada transaksi yang dikembalikan tepat waktu.
   - Atribut identitas anggota dan pustakawan tidak diduplikasi pada `PEMINJAMAN`, melainkan direferensikan melalui dua *Foreign Key* (`id_pengguna_anggota` dan `id_pengguna_pustakawan`) ke `PENGGUNA`.

---

## 5. Data Dictionary (8 Tabel Oracle Database 26ai)

Setiap tabel didefinisikan secara terpisah di dalam folder `queries/01_ddl_tables/`:

| No | Nama Tabel | File Skrip DDL | Primary Key | Foreign Key & Constraint Integritas Utama |
| :-: | :--- | :--- | :--- | :--- |
| 1 | `PENGGUNA` | `01_create_table_pengguna.sql` | `id_pengguna` | `UQ(email)`, `CHECK(peran IN ('Anggota','Pustakawan','Admin'))`, `CHECK(status_akun IN ('Aktif','Nonaktif'))` |
| 2 | `KATEGORI` | `02_create_table_kategori.sql` | `id_kategori` | `UQ(nama_kategori)` |
| 3 | `KOLEKSI` | `03_create_table_koleksi.sql` | `id_koleksi` | `FK(id_kategori)`, `UQ(isbn)`, `CHECK(stok_fisik >= 0)`, `CHECK` validasi media Fisik vs Digital (`BR-9`, `BR-10`) |
| 4 | `PEMINJAMAN` | `04_create_table_peminjaman.sql` | `id_peminjaman` | `2x FK` ke `PENGGUNA`, `CHECK(tanggal_tenggat >= tanggal_pinjam)`, `CHECK(status_peminjaman)` |
| 5 | `DETAIL_PEMINJAMAN` | `05_create_table_detail_peminjaman.sql` | `id_detail_peminjaman` | `FK(id_peminjaman) ON DELETE CASCADE`, `FK(id_koleksi)`, `UQ(id_peminjaman, id_koleksi)` |
| 6 | `DENDA` | `06_create_table_denda.sql` | `id_denda` | `FK & UQ(id_peminjaman)` [1:1], `CHECK(jumlah_denda >= 0)`, `CHECK` konsistensi `status_bayar` & `tanggal_bayar` |
| 7 | `AKSES_DIGITAL` | `07_create_table_akses_digital.sql` | `id_akses` | `FK(id_pengguna)`, `FK(id_koleksi)`, `CHECK(jenis_aktivitas IN ('Baca Online','Unduh'))` |
| 8 | `ULASAN` | `08_create_table_ulasan.sql` | `id_ulasan` | `FK(id_pengguna)`, `FK(id_koleksi)`, `CHECK(rating BETWEEN 1 AND 5)`, `UQ(id_pengguna, id_koleksi)` |

---

## 6. Seed Data (`D04`) & Portofolio Query Bisnis (`D05`)

### Ringkasan Seed Data (`queries/02_dml_seed_per_table/`)
Data awal dipisahkan ke dalam **8 file `.sql` (1 file per tabel)** untuk merepresentasikan seluruh skenario operasional perpustakaan:
- **`PENGGUNA` (8 baris):** 1 Admin (`USR-001`), 2 Pustakawan (`USR-002`–`USR-003`), 4 Anggota Aktif (`USR-004`–`USR-007`), dan 1 Anggota Nonaktif (`USR-008`).
- **`KATEGORI` (5 baris):** Basis Data & Sistem Informasi, Algoritma & Pemrograman, Jaringan Komputer & Keamanan, Kecerdasan Buatan & Sains Data, serta Jurnal & Prosiding Ilmiah.
- **`KOLEKSI` (10 baris):** 6 koleksi buku cetak (`KOL-001`–`KOL-006`) dan 4 koleksi digital PDF (`KOL-007`–`KOL-010`).
- **`PEMINJAMAN` & `DETAIL_PEMINJAMAN` (4 transaksi / 6 item):** Mencakup status `Dikembalikan` tepat waktu (`PJM-001`), `Terlambat` lunas (`PJM-002`), `Terlambat` menunggak (`PJM-003`), dan `Dipinjam` aktif (`PJM-004`).
- **`DENDA` (2 baris):** `DND-001` (Rp 6.000 — `Lunas`) dan `DND-002` (Rp 8.000 — `Belum Lunas`).
- **`AKSES_DIGITAL` (6 baris) & `ULASAN` (4 baris):** Rekam jejak baca daring/unduh e-book dan ulasan berbintang (4–5).

### Portofolio 6 Business Questions (`queries/04_dql_business_queries/`)

| Kode | File Skrip | Teknik SQL Utama | Pertanyaan Bisnis yang Dijawab |
| :--- | :--- | :--- | :--- |
| **BQ-01** | `bq01_peminjaman_aktif_join.sql` | Multi-Table `JOIN` (5 Tabel) | Daftar anggota yang sedang meminjam buku fisik aktif beserta judul buku, pustakawan pemroses, dan tanggal tenggat. |
| **BQ-02** | `bq02_tunggakan_denda_having.sql` | `JOIN` + `GROUP BY` + `HAVING` | Identifikasi anggota dengan total denda berstatus `Belum Lunas` di atas Rp 5.000 yang terkena sanksi pemblokiran (`BR-21`). |
| **BQ-03** | `bq03_popularitas_rating_koleksi.sql` | `LEFT JOIN` + Agregasi Multi-Metrik (`COUNT`, `AVG`, `NVL`) | Pemeringkatan seluruh koleksi (Fisik & Digital) berdasarkan total interaksi peminjaman/akses dan rata-rata rating ulasan. |
| **BQ-04** | `bq04_anggota_digital_only_subquery.sql` | *Correlated Subquery* (`EXISTS` & `NOT EXISTS`) | Daftar anggota aktif yang memanfaatkan layanan koleksi digital tetapi belum pernah meminjam buku fisik sama sekali. |
| **BQ-05** | `bq05_koleksi_fisik_diatas_rerata.sql` | *Scalar Subquery* & Perbandingan Agregat | Daftar koleksi fisik dengan frekuensi peminjaman di atas rata-rata seluruh koleksi fisik sebagai kandidat penambahan eksemplar. |
| **BQ-06** | `bq06_performa_pustakawan_keterlambatan.sql` | *Conditional Aggregation* (`CASE WHEN` + `GROUP BY`) | Evaluasi beban kerja transaksi tiap pustakawan beserta rasio persentase transaksi yang berakhir terlambat. |

---

## 7. Kontrol Transaksi & Keamanan Akses via `VIEW` (`D06`)

### Kontrol Transaksi (`queries/05_transactions/`)
- **`01_tx_savepoint_rollback_commit.sql`:** Mendemonstrasikan atomisitas transaksi (*ACID*) saat pustakawan mencatat peminjaman `PJM-005` berisi 2 buku (`KOL-001` dan `KOL-006`). Setelah buku pertama disimpan dan ditandai dengan `SAVEPOINT sp_buku_pertama_ok`, buku kedua dibatalkan oleh anggota sehingga `ROLLBACK TO sp_buku_pertama_ok` mengembalikan stok `KOL-006` tanpa membatalkan buku pertama, lalu disimpan permanen dengan `COMMIT`.

### Abstraksi & Keamanan melalui `VIEW` (`queries/06_views/`)
1. **`v_katalog_fisik_tersedia` (`01_view_katalog_fisik_check_option.sql`):** *Simple & Updatable View* yang hanya menampilkan koleksi fisik berstok `> 0`, dilindungi klausa `WITH CHECK OPTION` agar pembaruan data melalui *view* tidak dapat mengubah media menjadi `Digital` atau menurunkan stok hingga `0`.
2. **`v_ringkasan_sirkulasi_anggota` (`02_view_ringkasan_sirkulasi_join.sql`):** *Join View* (3 tabel: `PENGGUNA`, `PEMINJAMAN`, `DENDA`) untuk pemantauan status sirkulasi dan tunggakan denda seluruh anggota dalam satu tampilan terpadu.
3. **`v_statistik_popularitas_koleksi` (`03_view_statistik_popularitas_readonly.sql`):** *Aggregate View* analitik per kategori dan jenis media yang dikunci menggunakan `WITH READ ONLY` untuk mencegah operasi `INSERT`/`UPDATE`/`DELETE` langsung pada laporan.
4. **`v_temp_audit_koleksi` (`04_view_temp_dan_drop_view.sql`):** Demonstrasi siklus pembuatan dan penghapusan objek view (`DROP VIEW`).

---

## 8. Optimasi Kinerja (`INDEX` & `DBMS_XPLAN`) & Otomasi PL/SQL (`D07`)

### Strategi Indexing & Analisis Execution Plan (`queries/07_indexing_explain_plan/`)
Empat *Composite & Foreign Key Secondary Indexes* dirancang untuk mengeliminasi *Full Table Scan* pada *query* pencarian katalog dan validasi status peminjaman:
- `idx_koleksi_kat_jenis` pada `KOLEKSI (id_kategori, jenis_koleksi)`
- `idx_peminjaman_anggota_status` pada `PEMINJAMAN (id_pengguna_anggota, status_peminjaman)`
- `idx_detail_peminjaman_koleksi` pada `DETAIL_PEMINJAMAN (id_koleksi)`
- `idx_akses_digital_koleksi_waktu` pada `AKSES_DIGITAL (id_koleksi, waktu_akses)`

Perbandingan rencana eksekusi menggunakan `EXPLAIN PLAN` dan `DBMS_XPLAN.DISPLAY` menunjukkan perubahan akses dari `TABLE ACCESS FULL` menjadi `INDEX RANGE SCAN` dengan penurunan biaya I/O setelah statistik skema diperbarui melalui `DBMS_STATS.GATHER_SCHEMA_STATS`.

### Otomasi PL/SQL: Trigger, Stored Procedure & Cursor (`queries/08_plsql_triggers_security/`)

| Objek PL/SQL | Tipe Objek | File Skrip | Fungsi & Aturan Bisnis yang Ditegakkan |
| :--- | :--- | :--- | :--- |
| `trg_validasi_peminjaman` | `COMPOUND TRIGGER` (`BEFORE EACH ROW` & `AFTER STATEMENT`) | `01_trg_validasi_peminjaman.sql` | Memvalidasi peran & status `Aktif` anggota (`BR-11`), peran pustakawan (`BR-13`), dan memblokir pinjaman jika ada denda `Belum Lunas` (`BR-21` -> `ORA-20004`). |
| `trg_detail_peminjaman_stok` | `COMPOUND TRIGGER` (`BEFORE EACH ROW` & `AFTER STATEMENT`) | `02_trg_detail_peminjaman_stok.sql` | Menolak koleksi `Digital` (`BR-23` -> `ORA-20005`), mengecek ketersediaan stok (`ORA-20006`), mengurangi `stok_fisik - 1`, dan membatasi kuota maksimal 3 buku aktif (`BR-15` -> `ORA-20007`). |
| `trg_pengembalian_dan_denda` | `AFTER UPDATE TRIGGER` | `03_trg_pengembalian_dan_denda.sql` | Memulihkan `stok_fisik + 1` untuk setiap item buku saat status berubah menjadi `Dikembalikan`/`Terlambat` (`BR-16`), serta menerbitkan tagihan denda Rp 2.000/hari secara otomatis (`BR-17`, `BR-18`). |
| `trg_validasi_akses_digital` | `BEFORE INSERT TRIGGER` | `04_trg_validasi_akses_digital.sql` | Memastikan pencatatan log pada `AKSES_DIGITAL` hanya diterima untuk koleksi bertipe `Digital` (`BR-24` -> `ORA-20008`). |
| `sp_proses_pengembalian` | `STORED PROCEDURE` (`EXPLICIT CURSOR` + `FOR UPDATE`) | `05_sp_proses_pengembalian.sql` | Mengunci baris transaksi via `CURSOR ... FOR UPDATE`, menentukan status akhir (`Dikembalikan` vs `Terlambat`), dan menangani pengecualian transaksi tidak ditemukan / sudah selesai. |
| `sp_laporan_overdue_berjalan` | `STORED PROCEDURE` (`CURSOR FOR LOOP`) | `06_sp_laporan_overdue_berjalan.sql` | Melakukan iterasi seluruh peminjaman aktif yang melewati tenggat dan mencetak estimasi denda berjalan per
