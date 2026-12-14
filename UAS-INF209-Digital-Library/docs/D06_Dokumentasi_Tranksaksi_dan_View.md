# D06 — Dokumentasi Kontrol Transaksi & Implementasi VIEW

**Lokasi Skrip Satuan:**

- Kontrol Transaksi: `queries/05_transactions/`
- Implementasi View: `queries/06_views/`

---

## 1. Kontrol Transaksi (`COMMIT`, `SAVEPOINT`, `ROLLBACK`)

- **Skrip:** `queries/05_transactions/01_tx_savepoint_rollback_commit.sql` & `02_tx_verifikasi_sebelum_sesudah.sql`
- **Skenario Pengujian:**
  1. **State Awal:** Stok koleksi `KOL-001` = `4` dan `KOL-006` = `3` (setelah update DML).
  2. **Tahap 1:** Pustakawan mencatat header peminjaman baru (`PJM-005`) untuk anggota `USR-007` beserta buku pertama (`KOL-001`), mengurangi stok `KOL-001` menjadi `3`, lalu menetapkan titik simpan `SAVEPOINT sp_buku_pertama_ok;`.
  3. **Tahap 2:** Pustakawan mencoba menambahkan buku kedua (`KOL-006`) ke transaksi yang sama dan mengurangi stoknya menjadi `2`.
  4. **Tahap 3 (Pembatalan Parsial):** Karena buku kedua merupakan eksemplar display yang tidak boleh dipinjam keluar, dijalankan perintah `ROLLBACK TO sp_buku_pertama_ok;` diikuti `COMMIT;`.
  5. **State Akhir:** Transaksi `PJM-005` dan detail buku pertama (`DTL-007` / `KOL-001`) tersimpan permanen di basis data, sedangkan penambahan buku kedua (`DTL-008`) beserta pengurangan stok `KOL-006` dibatalkan sepenuhnya.

---

## 2. Implementasi & Pengujian Kelayakan `VIEW`

| Nama View                         | File Skrip Satuan                            | Jenis View              | Klausa Keamanan / Integritas                    | Tujuan & Kelayakan Teknis                                                                                                                                                                                                                                                |
| :-------------------------------- | :------------------------------------------- | :---------------------- | :---------------------------------------------- | :----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `v_katalog_fisik_tersedia`        | `01_view_katalog_fisik_check_option.sql`     | Simple / Updatable View | `WITH CHECK OPTION` (`chk_v_katalog_fisik`)     | Menampilkan buku bertipe `'Fisik'` dengan `stok_fisik > 0`. Mendukung `UPDATE` stok langsung melalui view, namun memblokir perubahan yang melanggar klausa `WHERE` (misal mengubah `jenis_koleksi` menjadi `'Digital'`, memicu `ORA-01402`).                             |
| `v_ringkasan_sirkulasi_anggota`   | `02_view_ringkasan_sirkulasi_join.sql`       | Join View               | -                                               | Menggabungkan tabel `PENGGUNA`, `PEMINJAMAN`, dan `DENDA` (`LEFT JOIN`) untuk menyajikan histori peminjaman dan tunggakan denda setiap anggota dalam satu tampilan terpadu.                                                                                              |
| `v_statistik_popularitas_koleksi` | `03_view_statistik_popularitas_readonly.sql` | Aggregate View          | `WITH READ ONLY` (`ro_v_statistik_popularitas`) | Menyajikan ringkasan statistik jumlah judul, total stok, frekuensi peminjaman, akses digital, dan rata-rata rating per kategori. Bersifat _non-updatable_ secara inheren (mengandung `GROUP BY` & agregasi) dan dikunci eksplisit dengan `WITH READ ONLY` (`ORA-42399`). |
| `v_temp_audit_koleksi`            | `04_view_temp_dan_drop_view.sql`             | Simple View (Sementara) | Siklus `CREATE` → `DROP VIEW`                   | Mendemonstrasikan pembuatan view sementara untuk keperluan audit cepat katalog lalu menghapusnya kembali menggunakan `DROP VIEW`.                                                                                                                                        |
