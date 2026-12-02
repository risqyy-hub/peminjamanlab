# LABTRACK — SMK PGRI 2 Ponorogo

Aplikasi inventaris dan peminjaman berbasis Laravel 12, PHP 8.2+, Blade, Bootstrap 5, dan MariaDB. Database aplikasi bernama **db_peminjaman_alat2**.

## Instalasi lokal (Windows / XAMPP)

1. Nyalakan Apache dan MySQL/MariaDB dari XAMPP.
2. Buat database `db_peminjaman_alat2` dengan charset `utf8mb4` dan collation `utf8mb4_unicode_ci` (atau import perintah pembuatannya pada `database/sql/db_peminjaman_alat2.sql`).
3. Atur `.env` sesuai nilai lokal: `DB_CONNECTION=mysql`, host `127.0.0.1`, port `3306`, database `db_peminjaman_alat2`, username `root`, password kosong. Untuk kemudahan fresh install, session disimpan di file; untuk menggunakan `SESSION_DRIVER=database`, aktifkan juga migration tabel sessions bawaan. Jalankan `php artisan config:clear` setelah mengubahnya.
4. Jalankan `composer install`, `php artisan key:generate`, `php artisan migrate --seed`, lalu `php artisan serve`.
5. Masuk di `http://127.0.0.1:8000/login`. Seeder ini tidak membuat akun pengguna; siapkan akun administrator secara terpisah sebelum masuk.


## SQL Jobsheet

Migration Laravel membuat tabel utama, unit, peminjaman unit, dan opname. `database/sql/db_peminjaman_alat2.sql` adalah dump skema lengkap plus function/procedure/trigger/view untuk impor langsung ke database kosong melalui phpMyAdmin. Jangan impor dump lengkap di atas database aplikasi yang sudah berisi data, karena dump menghapus tabel yang sama sebelum membuat ulang. Untuk database yang sudah dimigrasi, impor hanya bagian mulai `DELIMITER $$` paling bawah (routine jobsheet). Jangan menjalankan prosedur persetujuan/pengembalian SQL sekaligus dengan controller untuk transaksi yang sama: kedua cara tersebut masing-masing mengelola stok.

## Status modul

Tersedia login berbasis username, role middleware, dashboard dan grafik, CRUD kategori/pengguna, inventaris dan unit fisik, alur pengajuan/persetujuan/pengembalian/denda, log, QR via kamera/entry manual, cetak label per unit/cetak banyak, sesi opname dengan verifikasi, laporan berfilter, CSV, dan print. Pembatasan stok menggunakan transaksi, row lock, dan keterkaitan unit. CSV dapat dibuka dengan Excel; ekspor PDF/XLSX native belum disertakan. Ganti kredensial demo sebelum penggunaan nyata dan aktifkan HTTPS di deployment.
