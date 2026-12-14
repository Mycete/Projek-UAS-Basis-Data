-- ============================================================================
-- D03 [01/08]: DDL Tabel PENGGUNA
-- Aturan Bisnis: BR-1 (Email Unik), BR-2 (Kata Sandi), BR-3 (Peran),
--                BR-4 (Tanggal Daftar), BR-11 (Status Akun Aktif/Nonaktif)
-- ============================================================================
CREATE TABLE pengguna (
    id_pengguna    VARCHAR2(20)  CONSTRAINT pk_pengguna PRIMARY KEY,
    nama_lengkap   VARCHAR2(100) CONSTRAINT nn_pengguna_nama NOT NULL,
    email          VARCHAR2(100) CONSTRAINT nn_pengguna_email NOT NULL
                                 CONSTRAINT uq_pengguna_email UNIQUE,
    kata_sandi     VARCHAR2(100) CONSTRAINT nn_pengguna_sandi NOT NULL,
    no_telepon     VARCHAR2(20),
    peran          VARCHAR2(20)  CONSTRAINT nn_pengguna_peran NOT NULL
                                 CONSTRAINT chk_pengguna_peran CHECK (peran IN ('Anggota', 'Pustakawan', 'Admin')),
    status_akun    VARCHAR2(15)  DEFAULT 'Aktif'
                                 CONSTRAINT nn_pengguna_status NOT NULL
                                 CONSTRAINT chk_pengguna_status CHECK (status_akun IN ('Aktif', 'Nonaktif')),
    tanggal_daftar DATE          DEFAULT SYSDATE
                                 CONSTRAINT nn_pengguna_tgldaftar NOT NULL
);
