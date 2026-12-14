# D02 — Paket Desain ERD, Data Dictionary & Normalisasi (1NF–3NF)

**Proyek:** Sistem Manajemen Perpustakaan Digital (_Digital Library_)  
**DBMS Target:** Oracle Database 26ai

---

## 1. Kardinalitas & Hubungan Antar-Entitas (ERD Konseptual & Logikal)

_(Catatan: Diagram visual tersedia pada folder `docs/diagrams/`)._

1. **`KATEGORI` (1) —— Memiliki —— (N) `KOLEKSI`:** Satu kategori dapat menaungi banyak koleksi; setiap koleksi wajib masuk ke tepat satu kategori (`BR-5`, `BR-6`).
2. **`PENGGUNA [Anggota]` (1) —— Melakukan —— (N) `PEMINJAMAN`:** Satu anggota dapat melakukan banyak transaksi peminjaman buku fisik.
3. **`PENGGUNA [Pustakawan]` (1) —— Memproses —— (N) `PEMINJAMAN`:** Satu pustakawan atau admin dapat memverifikasi dan memproses banyak transaksi peminjaman (`BR-13`).
4. **`PEMINJAMAN` (1) —— Memiliki —— (N) `DETAIL_PEMINJAMAN`:** Satu transaksi peminjaman dapat memuat lebih dari satu judul koleksi fisik (`BR-12`).
5. **`KOLEKSI` (1) —— Masuk dalam —— (N) `DETAIL_PEMINJAMAN`:** Satu judul buku fisik dapat dipinjam pada banyak transaksi berbeda.
6. **`PEMINJAMAN` (1) —— Menghasilkan —— (1) `DENDA`:** Relasi **1:1** yang dijamin secara struktural dengan `UNIQUE (id_peminjaman)` pada tabel `DENDA` (`BR-19`).
7. **`PENGGUNA` (1) —— Mengakses —— (N) `AKSES_DIGITAL` & `KOLEKSI` (1) —— Diakses via —— (N) `AKSES_DIGITAL`:** Entitas asosiatif pencatat aktivitas baca online maupun unduh koleksi digital (`BR-24`).
8. **`PENGGUNA` (1) —— Memberi —— (N) `ULASAN` & `KOLEKSI` (1) —— Menerima —— (N) `ULASAN`:** Dibatasi `UNIQUE (id_pengguna, id_koleksi)` agar satu anggota maksimal memberikan satu ulasan per judul koleksi (`BR-27`).

---

## 2. Evaluasi & Bukti Normalisasi (1NF hingga 3NF)

### A. First Normal Form (1NF)

- **Aturan:** Setiap atribut harus bernilai atomik (_indivisible_), tidak boleh ada _multivalued attribute_, dan tidak boleh terdapat _repeating group_.
- **Analisis & Keputusan Desain:** Berdasarkan aturan `BR-12`, satu transaksi peminjaman dapat mencakup lebih dari satu judul koleksi fisik. Jika daftar ID koleksi disimpan dalam satu kolom pada tabel `PEMINJAMAN` (misalnya `daftar_koleksi = 'KOL-001, KOL-003'`), tabel tersebut melanggar 1NF. Oleh karena itu, atribut detail item dipecah ke dalam entitas asosiatif **`DETAIL_PEMINJAMAN`** sehingga seluruh kolom pada 8 tabel bersifat atomik.

### B. Second Normal Form (2NF)

- **Aturan:** Sudah memenuhi 1NF dan tidak ada _partial dependency_ (atribut non-key bergantung hanya pada sebagian _composite primary key_).
- **Analisis & Keputusan Desain:** Seluruh 8 tabel dirancang menggunakan _Surrogate/Single-Column Primary Key_ (`id_pengguna`, `id_kategori`, `id_koleksi`, `id_peminjaman`, `id_detail_peminjaman`, `id_denda`, `id_akses`, `id_ulasan`). Pada tabel penghubung seperti `DETAIL_PEMINJAMAN` dan `ULASAN`, kombinasi bisnis `(id_peminjaman, id_koleksi)` dan `(id_pengguna, id_koleksi)` dijaga menggunakan _Unique Constraint_, dan seluruh atribut non-key (seperti `rating` dan `komentar` pada `ULASAN`) bergantung penuh pada keseluruhan kombinasi tersebut.

### C. Third Normal Form (3NF)

- **Aturan:** Sudah memenuhi 2NF dan tidak ada _transitive dependency_ (atribut non-key bergantung pada atribut non-key lainnya).
- **Analisis & Keputusan Desain:**
  1. **Pemisahan `KATEGORI` dari `KOLEKSI`:** Atribut `nama_kategori` dan `deskripsi` bergantung pada `id_kategori`, bukan langsung pada `id_koleksi`. Memisahkannya ke tabel `KATEGORI` mencegah anomali _update/delete_ nama kategori.
  2. **Pemisahan `DENDA` dari `PEMINJAMAN`:** Atribut `jumlah_denda`, `status_bayar`, dan `tanggal_bayar` hanya muncul ketika terjadi keterlambatan pengembalian. Jika digabung ke `PEMINJAMAN`, akan terjadi ketergantungan transitif melalui status keterlambatan dan penumpukan nilai `NULL` pada transaksi yang dikembalikan tepat waktu.
  3. **Referensi Tunggal `PENGGUNA`:** Identitas anggota maupun pustakawan (`nama_lengkap`, `email`, `no_telepon`) tidak diduplikasi di tabel `PEMINJAMAN`, `AKSES_DIGITAL`, atau `ULASAN`, melainkan direferensikan melalui _Foreign Key_.

---

## 3. Data Dictionary (8 Tabel Oracle Database 26ai)

### 1. Tabel `PENGGUNA`

| Nama Kolom       | Tipe Data Oracle | Nullable | Default   | Constraint & Keterangan                               |
| :--------------- | :--------------- | :------- | :-------- | :---------------------------------------------------- |
| `id_pengguna`    | `VARCHAR2(20)`   | NO       | -         | `PRIMARY KEY` (`pk_pengguna`)                         |
| `nama_lengkap`   | `VARCHAR2(100)`  | NO       | -         | `NOT NULL`                                            |
| `email`          | `VARCHAR2(100)`  | NO       | -         | `UNIQUE` (`uq_pengguna_email`), `NOT NULL`            |
| `kata_sandi`     | `VARCHAR2(100)`  | NO       | -         | `NOT NULL` (menyimpan hash password)                  |
| `no_telepon`     | `VARCHAR2(20)`   | YES      | -         | Nomor telepon kontak pengguna                         |
| `peran`          | `VARCHAR2(20)`   | NO       | -         | `CHECK (peran IN ('Anggota', 'Pustakawan', 'Admin'))` |
| `status_akun`    | `VARCHAR2(15)`   | NO       | `'Aktif'` | `CHECK (status_akun IN ('Aktif', 'Nonaktif'))`        |
| `tanggal_daftar` | `DATE`           | NO       | `SYSDATE` | Tanggal registrasi akun                               |

### 2. Tabel `KATEGORI`

| Nama Kolom      | Tipe Data Oracle | Nullable | Default | Constraint & Keterangan                   |
| :-------------- | :--------------- | :------- | :------ | :---------------------------------------- |
| `id_kategori`   | `VARCHAR2(20)`   | NO       | -       | `PRIMARY KEY` (`pk_kategori`)             |
| `nama_kategori` | `VARCHAR2(100)`  | NO       | -       | `UNIQUE` (`uq_kategori_nama`), `NOT NULL` |
| `deskripsi`     | `VARCHAR2(255)`  | YES      | -       | Penjelasan ruang lingkup kategori         |

### 3. Tabel `KOLEKSI`

| Nama Kolom         | Tipe Data Oracle | Nullable | Default | Constraint & Keterangan                                                   |
| :----------------- | :--------------- | :------- | :------ | :------------------------------------------------------------------------ |
| `id_koleksi`       | `VARCHAR2(20)`   | NO       | -       | `PRIMARY KEY` (`pk_koleksi`)                                              |
| `id_kategori`      | `VARCHAR2(20)`   | NO       | -       | `FOREIGN KEY` → `KATEGORI(id_kategori)`                                   |
| `judul`            | `VARCHAR2(150)`  | NO       | -       | `NOT NULL`                                                                |
| `penulis`          | `VARCHAR2(100)`  | NO       | -       | `NOT NULL`                                                                |
| `penerbit`         | `VARCHAR2(100)`  | NO       | -       | `NOT NULL`                                                                |
| `tahun_terbit`     | `NUMBER(4,0)`    | NO       | -       | `CHECK (tahun_terbit BETWEEN 1900 AND 2100)`                              |
| `isbn`             | `VARCHAR2(20)`   | YES      | -       | `UNIQUE` (`uq_koleksi_isbn`)                                              |
| `jenis_koleksi`    | `VARCHAR2(20)`   | NO       | -       | `CHECK (jenis_koleksi IN ('Fisik', 'Digital'))`                           |
| `stok_fisik`       | `NUMBER(5,0)`    | YES      | `0`     | `CHECK (stok_fisik >= 0)`                                                 |
| `file_digital_url` | `VARCHAR2(255)`  | YES      | -       | Wajib terisi jika `jenis_koleksi = 'Digital'` (`chk_koleksi_media_valid`) |

### 4. Tabel `PEMINJAMAN`

| Nama Kolom               | Tipe Data Oracle | Nullable | Default      | Constraint & Keterangan                                                  |
| :----------------------- | :--------------- | :------- | :----------- | :----------------------------------------------------------------------- |
| `id_peminjaman`          | `VARCHAR2(20)`   | NO       | -            | `PRIMARY KEY` (`pk_peminjaman`)                                          |
| `id_pengguna_anggota`    | `VARCHAR2(20)`   | NO       | -            | `FOREIGN KEY` → `PENGGUNA(id_pengguna)`                                  |
| `id_pengguna_pustakawan` | `VARCHAR2(20)`   | NO       | -            | `FOREIGN KEY` → `PENGGUNA(id_pengguna)`                                  |
| `tanggal_pinjam`         | `DATE`           | NO       | `SYSDATE`    | Tanggal mulai peminjaman                                                 |
| `tanggal_tenggat`        | `DATE`           | NO       | -            | `CHECK (tanggal_tenggat >= tanggal_pinjam)`                              |
| `tanggal_kembali`        | `DATE`           | YES      | -            | `CHECK (tanggal_kembali IS NULL OR tanggal_kembali >= tanggal_pinjam)`   |
| `status_peminjaman`      | `VARCHAR2(20)`   | NO       | `'Dipinjam'` | `CHECK (status_peminjaman IN ('Dipinjam', 'Dikembalikan', 'Terlambat'))` |

### 5. Tabel `DETAIL_PEMINJAMAN`

| Nama Kolom             | Tipe Data Oracle | Nullable | Default | Constraint & Keterangan                                           |
| :--------------------- | :--------------- | :------- | :------ | :---------------------------------------------------------------- |
| `id_detail_peminjaman` | `VARCHAR2(20)`   | NO       | -       | `PRIMARY KEY` (`pk_detail_peminjaman`)                            |
| `id_peminjaman`        | `VARCHAR2(20)`   | NO       | -       | `FOREIGN KEY` → `PEMINJAMAN(id_peminjaman)` (`ON DELETE CASCADE`) |
| `id_koleksi`           | `VARCHAR2(20)`   | NO       | -       | `FOREIGN KEY` → `KOLEKSI(id_koleksi)`                             |

### 6. Tabel `DENDA`

| Nama Kolom      | Tipe Data Oracle | Nullable | Default         | Constraint & Keterangan                                             |
| :-------------- | :--------------- | :------- | :-------------- | :------------------------------------------------------------------ |
| `id_denda`      | `VARCHAR2(20)`   | NO       | -               | `PRIMARY KEY` (`pk_denda`)                                          |
| `id_peminjaman` | `VARCHAR2(20)`   | NO       | -               | `FOREIGN KEY` → `PEMINJAMAN(id_peminjaman)` & `UNIQUE` (Relasi 1:1) |
| `jumlah_denda`  | `NUMBER(10,2)`   | NO       | -               | `CHECK (jumlah_denda >= 0)`                                         |
| `status_bayar`  | `VARCHAR2(20)`   | NO       | `'Belum Lunas'` | `CHECK (status_bayar IN ('Belum Lunas', 'Lunas'))`                  |
| `tanggal_bayar` | `DATE`           | YES      | -               | Wajib terisi jika `Lunas` dan `NULL` jika `Belum Lunas`             |

### 7. Tabel `AKSES_DIGITAL`

| Nama Kolom        | Tipe Data Oracle | Nullable | Default        | Constraint & Keterangan                               |
| :---------------- | :--------------- | :------- | :------------- | :---------------------------------------------------- |
| `id_akses`        | `VARCHAR2(20)`   | NO       | -              | `PRIMARY KEY` (`pk_akses_digital`)                    |
| `id_pengguna`     | `VARCHAR2(20)`   | NO       | -              | `FOREIGN KEY` → `PENGGUNA(id_pengguna)`               |
| `id_koleksi`      | `VARCHAR2(20)`   | NO       | -              | `FOREIGN KEY` → `KOLEKSI(id_koleksi)`                 |
| `waktu_akses`     | `TIMESTAMP`      | NO       | `SYSTIMESTAMP` | Stempel waktu akses digital                           |
| `jenis_aktivitas` | `VARCHAR2(20)`   | NO       | -              | `CHECK (jenis_aktivitas IN ('Baca Online', 'Unduh'))` |

### 8. Tabel `ULASAN`

| Nama Kolom       | Tipe Data Oracle | Nullable | Default   | Constraint & Keterangan                 |
| :--------------- | :--------------- | :------- | :-------- | :-------------------------------------- |
| `id_ulasan`      | `VARCHAR2(20)`   | NO       | -         | `PRIMARY KEY` (`pk_ulasan`)             |
| `id_pengguna`    | `VARCHAR2(20)`   | NO       | -         | `FOREIGN KEY` → `PENGGUNA(id_pengguna)` |
| `id_koleksi`     | `VARCHAR2(20)`   | NO       | -         | `FOREIGN KEY` → `KOLEKSI(id_koleksi)`   |
| `rating`         | `NUMBER(1,0)`    | NO       | -         | `CHECK (rating BETWEEN 1 AND 5)`        |
| `komentar`       | `VARCHAR2(500)`  | YES      | -         | Ulasan tekstual anggota                 |
| `tanggal_ulasan` | `DATE`           | NO       | `SYSDATE` | Tanggal pengiriman ulasan               |
