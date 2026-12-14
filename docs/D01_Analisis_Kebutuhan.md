# D01 — Dokumen Analisis Kebutuhan Basis Data

**Proyek:** Sistem Manajemen Perpustakaan Digital (_Digital Library_)  
**Mata Kuliah:** INF209 - Basis Data (Semester Genap TA 2025/2026)  
**DBMS Target:** Oracle Database 26ai  
**Kelompok:**

- Luthfi Asefi (`2025071011`)
- Muhammad Amriza Fathah (`2025071018`)
- Muhammad Reza Pahlevi (`2025071020`)

---

## 1. Problem Statement

Pengelolaan perpustakaan konvensional yang memisahkan pencatatan sirkulasi buku fisik secara manual dengan distribusi dokumen digital menimbulkan duplikasi data katalog, ketidakakuratan jumlah stok eksemplar tersedia, keterlambatan perhitungan denda, serta ketiadaan rekam jejak pemanfaatan koleksi digital. Sistem Manajemen Perpustakaan Digital (_Digital Library_) berbasis **Oracle Database 26ai** dirancang sebagai repositori data terpusat untuk mengintegrasikan sirkulasi peminjaman buku fisik (_offline_) dan layanan akses e-book/jurnal (_online_) secara akurat, konsisten, dan terotomasi.

## 2. Identifikasi Pengguna (Actors)

1. **Admin:** Mengelola akun pengguna, penetapan peran hak akses, dan pemeliharaan master data sistem.
2. **Pustakawan:** Mengelola katalog koleksi fisik dan digital, memverifikasi transaksi peminjaman dan pengembalian buku fisik, serta memvalidasi pelunasan denda.
3. **Anggota:** Mencari katalog koleksi, meminjam buku fisik melalui verifikasi pustakawan, membaca/mengunduh koleksi digital secara langsung, serta memberikan ulasan dan _rating_.

## 3. Ruang Lingkup & Proses Bisnis Utama

1. **Manajemen Pengguna & Hak Akses:** Registrasi akun unik berbasis email, penyimpanan kata sandi terenkripsi (_hash_), dan pemisahan wewenang berdasarkan peran (`Admin`, `Pustakawan`, `Anggota`).
2. **Pengelolaan Katalog & Stok:** Pengelompokan koleksi ke dalam kategori spesifik serta klasifikasi media (`Fisik` dengan pelacakan `stok_fisik`, atau `Digital` dengan tautan `file_digital_url`).
3. **Sirkulasi Peminjaman Fisik:** Peminjaman multi-judul dalam satu transaksi yang diverifikasi pustakawan, penetapan tanggal tenggat, pengurangan/pemulihan stok otomatis, serta pemblokiran peminjaman bagi anggota nonaktif atau penunggak denda.
4. **Denda & Sanksi Keterlambatan:** Penerbitan catatan denda otomatis (`durasi hari keterlambatan × Rp 2.000`) saat pengembalian melewati `tanggal_tenggat` dan pencatatan status pelunasan.
5. **Layanan Akses Digital:** Akses langsung (`Baca Online` / `Unduh`) tanpa persetujuan petugas dan tanpa batasan stok/tenggat, dengan pencatatan otomatis ke log `AKSES_DIGITAL`.
6. **Ulasan & Evaluasi:** Pemberian _rating_ (skala 1–5) dan komentar tertulis oleh anggota (maksimal satu ulasan per anggota per judul koleksi).

## 4. Batasan Sistem (System Boundaries)

- Sistem berfokus pada lapisan perancangan, integritas, dan otomasi basis data transaksional di **Oracle Database 26ai** (tidak mencakup antarmuka web/mobile _front-end_ maupun _payment gateway_ otomatis).
- Tarif denda keterlambatan ditetapkan tetap sebesar **Rp 2.000 per hari per transaksi peminjaman** dan batas maksimum buku fisik yang dipinjam aktif per anggota adalah **3 eksemplar**.
- Berkas e-book/dokumen digital disimpan sebagai referensi tautan/path berkas (`file_digital_url`), bukan sebagai objek biner (`BLOB`) langsung di dalam tabel relasional.

## 5. Daftar Lengkap 27 Business Rules (Aturan Bisnis)

### A. Pengelolaan Pengguna & Hak Akses

- **BR-1:** Setiap pengguna (anggota maupun pustakawan) wajib terdaftar di dalam sistem dengan alamat email yang unik.
- **BR-2:** Pengguna harus memiliki kata sandi yang tersimpan secara aman untuk melakukan otentikasi login.
- **BR-3:** Hak akses dan wewenang pengguna dalam sistem ditentukan berdasarkan peran yang dimiliki (`Anggota`, `Pustakawan`, atau `Admin`).
- **BR-4:** Setiap profil anggota wajib mencatat tanggal awal pendaftaran di sistem (`tanggal_daftar`).

### B. Pengelolaan Katalog & Koleksi

- **BR-5:** Setiap koleksi (buku, e-book, jurnal) wajib dikategorikan ke dalam tepat satu kategori spesifik.
- **BR-6:** Satu kategori dapat menampung banyak koleksi buku yang relevan.
- **BR-7:** Setiap judul koleksi wajib memiliki nomor standar unik seperti ISBN (untuk buku/e-book) jika ada.
- **BR-8:** Koleksi diklasifikasikan berdasarkan tipe medianya, yaitu koleksi fisik (`Fisik`) atau koleksi digital (`Digital`).
- **BR-9:** Koleksi fisik wajib mencantumkan jumlah stok eksemplar yang tersedia untuk dipinjam secara langsung (`stok_fisik >= 0`).
- **BR-10:** Koleksi digital wajib menyimpan tautan/lokasi berkas (`file_digital_url`) agar dapat diakses secara daring.

### C. Operasional Peminjaman Buku Fisik

- **BR-11:** Peminjaman koleksi fisik hanya dapat dilakukan oleh anggota yang status akunnya aktif (`status_akun = 'Aktif'`).
- **BR-12:** Satu transaksi peminjaman dapat mencakup lebih dari satu judul koleksi fisik sekaligus.
- **BR-13:** Setiap peminjaman buku fisik harus diverifikasi dan diproses oleh seorang pustakawan/petugas (`Pustakawan` atau `Admin`).
- **BR-14:** Setiap transaksi peminjaman wajib mencatat tanggal pinjam (`tanggal_pinjam`) dan batas waktu pengembalian (`tanggal_tenggat`).
- **BR-15:** Anggota tidak diperbolehkan meminjam buku fisik melampaui batas maksimum jumlah buku yang diizinkan sistem (maksimal 3 buku aktif).
- **BR-16:** Saat buku dikembalikan, sistem wajib mencatat tanggal pengembalian aktual (`tanggal_kembali`) dan memperbarui stok buku fisik secara otomatis.

### D. Denda & Sanksi Keterlambatan

- **BR-17:** Denda hanya akan terbit otomatis jika tanggal pengembalian buku fisik melewati tanggal tenggat yang ditentukan.
- **BR-18:** Besaran jumlah denda dihitung berdasarkan durasi hari keterlambatan dikalikan dengan tarif denda harian (`Rp 2.000`).
- **BR-19:** Setiap catatan denda terhubung secara spesifik (`1:1`) ke satu transaksi peminjaman yang mengalami keterlambatan.
- **BR-20:** Transaksi denda wajib memiliki status pembayaran (`Belum Lunas` atau `Lunas`) beserta tanggal pelunasannya (`tanggal_bayar`).
- **BR-21:** Anggota yang masih memiliki denda berstatus `Belum Lunas` dilarang melakukan transaksi peminjaman fisik baru.

### E. Akses & Layanan Koleksi Digital

- **BR-22:** Anggota dapat membaca atau mengunduh koleksi digital kapan saja tanpa membutuhkan persetujuan fisik dari pustakawan.
- **BR-23:** Koleksi digital tidak memiliki batasan stok fisik maupun tanggal tenggat pengembalian.
- **BR-24:** Setiap kali anggota mengakses atau mengunduh koleksi digital, sistem wajib mencatat aktivitas tersebut ke dalam log akses (mencakup waktu dan jenis aktivitas).

### F. Ulasan & Feedback Pengguna

- **BR-25:** Anggota berhak memberikan ulasan berupa nilai rating (skala 1–5) dan komentar tertulis pada koleksi yang ada di katalog.
- **BR-26:** Satu ulasan hanya ditujukan khusus untuk satu judul koleksi tertentu.
- **BR-27:** Anggota dapat memberikan ulasan pada banyak koleksi yang berbeda, tetapi hanya boleh memberikan satu ulasan per judul koleksi.

## 6. Matriks Keterlacakan (Traceability Matrix)

| Kode Aturan                       | Kebutuhan Informasi / Bisnis               | Entitas / Tabel Terkait          | Mekanisme Implementasi Oracle 26ai                                   | Skrip Query / Pengujian                             |
| :-------------------------------- | :----------------------------------------- | :------------------------------- | :------------------------------------------------------------------- | :-------------------------------------------------- |
| BR-1, BR-2, BR-3, BR-4            | Unik email, sandi, peran, tanggal daftar   | `PENGGUNA`                       | `UNIQUE (email)`, `CHECK (peran)`, `DEFAULT SYSDATE`                 | `01_create_table_pengguna.sql`, `tc01`, `tc02`      |
| BR-5, BR-6, BR-7                  | Kategori 1:N & ISBN unik opsional          | `KATEGORI`, `KOLEKSI`            | `FK id_kategori NOT NULL`, `UNIQUE (isbn)`                           | `02_create_table_kategori.sql`, `bq03`              |
| BR-8, BR-9, BR-10                 | Klasifikasi media Fisik vs Digital         | `KOLEKSI`                        | `CHECK (jenis_koleksi)`, `chk_koleksi_media_valid`                   | `03_create_table_koleksi.sql`, `tc03`               |
| BR-11, BR-13, BR-14               | Validasi anggota aktif, petugas, & tanggal | `PEMINJAMAN`, `PENGGUNA`         | `trg_validasi_peminjaman`, `chk_pinjam_tenggat`                      | `01_trg_validasi_peminjaman.sql`, `tc04`, `tc05`    |
| BR-12, BR-15                      | Multi-judul & batas maks 3 buku aktif      | `DETAIL_PEMINJAMAN`              | `UNIQUE (id_peminjaman, id_koleksi)`, `trg_detail_peminjaman_stok`   | `05_create_table_detail_peminjaman.sql`, `tc10`     |
| BR-16, BR-17, BR-18, BR-19, BR-20 | Pemulihan stok & denda otomatis 1:1        | `PEMINJAMAN`, `DENDA`, `KOLEKSI` | `UNIQUE (id_peminjaman)` pada `DENDA`, `trg_pengembalian_dan_denda`  | `03_trg_pengembalian_dan_denda.sql`, `tc11`, `bq02` |
| BR-21                             | Blokir pinjam jika punya denda Belum Lunas | `PEMINJAMAN`, `DENDA`            | `trg_validasi_peminjaman` (`AFTER STATEMENT`)                        | `01_trg_validasi_peminjaman.sql`, `tc06`            |
| BR-22, BR-23, BR-24               | Akses e-book langsung & logging aktivitas  | `AKSES_DIGITAL`, `KOLEKSI`       | `trg_validasi_akses_digital`, `DEFAULT SYSTIMESTAMP`                 | `04_trg_validasi_akses_digital.sql`, `tc07`, `tc14` |
| BR-25, BR-26, BR-27               | Rating 1–5 & 1 ulasan per user per buku    | `ULASAN`                         | `CHECK (rating BETWEEN 1 AND 5)`, `UNIQUE (id_pengguna, id_koleksi)` | `08_create_table_ulasan.sql`, `tc08`, `tc09`        |
