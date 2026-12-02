-- LABTRACK standalone schema + jobsheet routines for db_peminjaman_alat2
CREATE DATABASE IF NOT EXISTS db_peminjaman_alat2 CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE db_peminjaman_alat2;

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
DROP TABLE IF EXISTS `alat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `alat` (
  `id_alat` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `id_kategori` bigint(20) unsigned NOT NULL,
  `kode_alat` varchar(255) NOT NULL,
  `barcode_model` varchar(255) DEFAULT NULL,
  `nama_alat` varchar(255) NOT NULL,
  `stok` int(10) unsigned NOT NULL DEFAULT 0,
  `kondisi` enum('baik','rusak_ringan','rusak_berat') NOT NULL DEFAULT 'baik',
  `keterangan` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_alat`),
  UNIQUE KEY `alat_kode_alat_unique` (`kode_alat`),
  KEY `alat_id_kategori_foreign` (`id_kategori`),
  KEY `alat_barcode_model_index` (`barcode_model`),
  CONSTRAINT `alat_id_kategori_foreign` FOREIGN KEY (`id_kategori`) REFERENCES `kategori` (`id_kategori`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) unsigned NOT NULL,
  `reserved_at` int(10) unsigned DEFAULT NULL,
  `available_at` int(10) unsigned NOT NULL,
  `created_at` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `kategori`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `kategori` (
  `id_kategori` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `nama_kategori` varchar(255) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_kategori`),
  UNIQUE KEY `kategori_nama_kategori_unique` (`nama_kategori`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `log_aktivitas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `log_aktivitas` (
  `id_log` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `id_user` bigint(20) unsigned DEFAULT NULL,
  `aktivitas` varchar(255) NOT NULL,
  `keterangan` text DEFAULT NULL,
  `waktu` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_log`),
  KEY `log_aktivitas_id_user_foreign` (`id_user`),
  KEY `log_aktivitas_waktu_index` (`waktu`),
  CONSTRAINT `log_aktivitas_id_user_foreign` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `opname_scan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `opname_scan` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `opname_sesi_id` bigint(20) unsigned NOT NULL,
  `id_unit` bigint(20) unsigned NOT NULL,
  `ditemukan_pada` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `opname_scan_opname_sesi_id_id_unit_unique` (`opname_sesi_id`,`id_unit`),
  KEY `opname_scan_id_unit_foreign` (`id_unit`),
  CONSTRAINT `opname_scan_id_unit_foreign` FOREIGN KEY (`id_unit`) REFERENCES `unit_alat` (`id_unit`) ON DELETE CASCADE,
  CONSTRAINT `opname_scan_opname_sesi_id_foreign` FOREIGN KEY (`opname_sesi_id`) REFERENCES `opname_sesi` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `opname_sesi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `opname_sesi` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `id_petugas` bigint(20) unsigned NOT NULL,
  `nama` varchar(255) NOT NULL,
  `status` enum('berjalan','verifikasi','selesai') NOT NULL DEFAULT 'berjalan',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `opname_sesi_id_petugas_foreign` (`id_petugas`),
  CONSTRAINT `opname_sesi_id_petugas_foreign` FOREIGN KEY (`id_petugas`) REFERENCES `users` (`id_user`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `peminjaman`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `peminjaman` (
  `id_peminjaman` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `id_user` bigint(20) unsigned NOT NULL,
  `id_alat` bigint(20) unsigned NOT NULL,
  `id_petugas` bigint(20) unsigned DEFAULT NULL,
  `jumlah` int(10) unsigned NOT NULL,
  `tgl_pengajuan` date NOT NULL,
  `tgl_pinjam` date DEFAULT NULL,
  `tgl_kembali_rencana` date NOT NULL,
  `status` enum('menunggu','disetujui','ditolak','dikembalikan') NOT NULL DEFAULT 'menunggu',
  `catatan` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_peminjaman`),
  KEY `peminjaman_id_alat_foreign` (`id_alat`),
  KEY `peminjaman_id_petugas_foreign` (`id_petugas`),
  KEY `peminjaman_id_user_status_index` (`id_user`,`status`),
  KEY `peminjaman_status_index` (`status`),
  CONSTRAINT `peminjaman_id_alat_foreign` FOREIGN KEY (`id_alat`) REFERENCES `alat` (`id_alat`),
  CONSTRAINT `peminjaman_id_petugas_foreign` FOREIGN KEY (`id_petugas`) REFERENCES `users` (`id_user`) ON DELETE SET NULL,
  CONSTRAINT `peminjaman_id_user_foreign` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `peminjaman_unit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `peminjaman_unit` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `id_peminjaman` bigint(20) unsigned NOT NULL,
  `id_unit` bigint(20) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `peminjaman_unit_id_peminjaman_id_unit_unique` (`id_peminjaman`,`id_unit`),
  KEY `peminjaman_unit_id_unit_foreign` (`id_unit`),
  CONSTRAINT `peminjaman_unit_id_peminjaman_foreign` FOREIGN KEY (`id_peminjaman`) REFERENCES `peminjaman` (`id_peminjaman`) ON DELETE CASCADE,
  CONSTRAINT `peminjaman_unit_id_unit_foreign` FOREIGN KEY (`id_unit`) REFERENCES `unit_alat` (`id_unit`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `pengembalian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pengembalian` (
  `id_pengembalian` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `id_peminjaman` bigint(20) unsigned NOT NULL,
  `id_petugas` bigint(20) unsigned NOT NULL,
  `tgl_kembali` date NOT NULL,
  `kondisi_kembali` enum('baik','rusak_ringan','rusak_berat') NOT NULL DEFAULT 'baik',
  `hari_terlambat` int(10) unsigned NOT NULL DEFAULT 0,
  `denda` bigint(20) unsigned NOT NULL DEFAULT 0,
  `catatan` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_pengembalian`),
  UNIQUE KEY `pengembalian_id_peminjaman_unique` (`id_peminjaman`),
  KEY `pengembalian_id_petugas_foreign` (`id_petugas`),
  CONSTRAINT `pengembalian_id_peminjaman_foreign` FOREIGN KEY (`id_peminjaman`) REFERENCES `peminjaman` (`id_peminjaman`),
  CONSTRAINT `pengembalian_id_petugas_foreign` FOREIGN KEY (`id_petugas`) REFERENCES `users` (`id_user`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `unit_alat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `unit_alat` (
  `id_unit` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `id_alat` bigint(20) unsigned NOT NULL,
  `kode_aset` varchar(255) NOT NULL,
  `nomor_seri` varchar(255) DEFAULT NULL,
  `lokasi` varchar(255) DEFAULT NULL,
  `kode_meja` varchar(255) DEFAULT NULL,
  `tahun_perolehan` smallint(5) unsigned DEFAULT NULL,
  `kondisi` enum('baik','rusak_ringan','rusak_berat') NOT NULL DEFAULT 'baik',
  `status_unit` enum('tersedia','dipinjam','rusak') NOT NULL DEFAULT 'tersedia',
  `foto` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_unit`),
  UNIQUE KEY `unit_alat_kode_aset_unique` (`kode_aset`),
  UNIQUE KEY `unit_alat_nomor_seri_unique` (`nomor_seri`),
  KEY `unit_alat_id_alat_foreign` (`id_alat`),
  KEY `unit_alat_status_unit_index` (`status_unit`),
  CONSTRAINT `unit_alat_id_alat_foreign` FOREIGN KEY (`id_alat`) REFERENCES `alat` (`id_alat`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id_user` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `nama_lengkap` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','petugas','peminjam') NOT NULL DEFAULT 'peminjam',
  `no_telp` varchar(30) DEFAULT NULL,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_user`),
  UNIQUE KEY `users_username_unique` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

DELIMITER $$
DROP FUNCTION IF EXISTS fn_hitung_denda$$
CREATE FUNCTION fn_hitung_denda(p_hari INT,p_jumlah INT) RETURNS BIGINT DETERMINISTIC RETURN GREATEST(p_hari,0)*GREATEST(p_jumlah,0)*2000$$
DROP FUNCTION IF EXISTS fn_pinjam_aktif$$
CREATE FUNCTION fn_pinjam_aktif(p_user BIGINT) RETURNS INT READS SQL DATA RETURN (SELECT COUNT(*) FROM peminjaman WHERE id_user=p_user AND status IN ('menunggu','disetujui'))$$
DROP PROCEDURE IF EXISTS sp_ajukan_peminjaman$$
CREATE PROCEDURE sp_ajukan_peminjaman(IN p_user BIGINT,IN p_alat BIGINT,IN p_jumlah INT,IN p_tgl_pinjam DATE,IN p_tgl_kembali DATE,IN p_catatan TEXT)
BEGIN DECLARE v_stok INT; DECLARE v_reserved INT; START TRANSACTION; SELECT stok INTO v_stok FROM alat WHERE id_alat=p_alat FOR UPDATE; SELECT COALESCE(SUM(jumlah),0) INTO v_reserved FROM peminjaman WHERE id_alat=p_alat AND status IN ('menunggu','disetujui'); IF p_jumlah<1 OR fn_pinjam_aktif(p_user)>=3 OR v_stok-v_reserved<p_jumlah OR p_tgl_kembali<p_tgl_pinjam THEN ROLLBACK; SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Pengajuan tidak memenuhi ketentuan'; END IF; INSERT INTO peminjaman(id_user,id_alat,jumlah,tgl_pengajuan,tgl_pinjam,tgl_kembali_rencana,status,catatan,created_at,updated_at) VALUES(p_user,p_alat,p_jumlah,CURDATE(),p_tgl_pinjam,p_tgl_kembali,'menunggu',p_catatan,NOW(),NOW()); COMMIT; END$$
DROP PROCEDURE IF EXISTS sp_setujui_peminjaman$$
CREATE PROCEDURE sp_setujui_peminjaman(IN p_id BIGINT,IN p_petugas BIGINT)
BEGIN DECLARE v_alat BIGINT; DECLARE v_jumlah INT; DECLARE v_stok INT; START TRANSACTION; SELECT id_alat,jumlah INTO v_alat,v_jumlah FROM peminjaman WHERE id_peminjaman=p_id AND status='menunggu' FOR UPDATE; SELECT stok INTO v_stok FROM alat WHERE id_alat=v_alat FOR UPDATE; IF v_stok<v_jumlah THEN ROLLBACK; SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Stok tidak mencukupi'; END IF; UPDATE peminjaman SET status='disetujui',id_petugas=p_petugas,updated_at=NOW() WHERE id_peminjaman=p_id; UPDATE alat SET stok=stok-v_jumlah WHERE id_alat=v_alat; COMMIT; END$$
DROP PROCEDURE IF EXISTS sp_tolak_peminjaman$$
CREATE PROCEDURE sp_tolak_peminjaman(IN p_id BIGINT,IN p_petugas BIGINT)
BEGIN UPDATE peminjaman SET status='ditolak',id_petugas=p_petugas,updated_at=NOW() WHERE id_peminjaman=p_id AND status='menunggu'; END$$
DROP PROCEDURE IF EXISTS sp_proses_pengembalian$$
CREATE PROCEDURE sp_proses_pengembalian(IN p_id BIGINT,IN p_petugas BIGINT,IN p_tgl DATE,IN p_kondisi VARCHAR(30),IN p_catatan TEXT)
BEGIN DECLARE v_due DATE; DECLARE v_jumlah INT; DECLARE v_alat BIGINT; DECLARE v_days INT; START TRANSACTION; SELECT tgl_kembali_rencana,jumlah,id_alat INTO v_due,v_jumlah,v_alat FROM peminjaman WHERE id_peminjaman=p_id AND status='disetujui' FOR UPDATE; SET v_days=GREATEST(DATEDIFF(p_tgl,v_due),0); INSERT INTO pengembalian(id_peminjaman,id_petugas,tgl_kembali,kondisi_kembali,hari_terlambat,denda,catatan,created_at,updated_at) VALUES(p_id,p_petugas,p_tgl,p_kondisi,v_days,fn_hitung_denda(v_days,v_jumlah),p_catatan,NOW(),NOW()); UPDATE alat SET stok=stok+IF(p_kondisi='baik',v_jumlah,0),kondisi=IF(p_kondisi='baik',kondisi,p_kondisi) WHERE id_alat=v_alat; UPDATE peminjaman SET status='dikembalikan',updated_at=NOW() WHERE id_peminjaman=p_id; COMMIT; END$$
DROP TRIGGER IF EXISTS trg_alat_bu_cek_stok$$
CREATE TRIGGER trg_alat_bu_cek_stok BEFORE UPDATE ON alat FOR EACH ROW BEGIN IF NEW.stok<0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Stok tidak boleh negatif'; END IF; END$$
DROP TRIGGER IF EXISTS trg_peminjaman_ai_log$$
CREATE TRIGGER trg_peminjaman_ai_log AFTER INSERT ON peminjaman FOR EACH ROW INSERT INTO log_aktivitas(id_user,aktivitas,keterangan,waktu,created_at,updated_at) VALUES(NEW.id_user,'pengajuan',CONCAT('Peminjaman #',NEW.id_peminjaman),NOW(),NOW(),NOW())$$
DROP TRIGGER IF EXISTS trg_peminjaman_au_log$$
CREATE TRIGGER trg_peminjaman_au_log AFTER UPDATE ON peminjaman FOR EACH ROW IF OLD.status<>NEW.status THEN INSERT INTO log_aktivitas(id_user,aktivitas,keterangan,waktu,created_at,updated_at) VALUES(NEW.id_petugas,NEW.status,CONCAT('Peminjaman #',NEW.id_peminjaman),NOW(),NOW(),NOW()); END IF$$
DROP TRIGGER IF EXISTS trg_pengembalian_ai$$
CREATE TRIGGER trg_pengembalian_ai AFTER INSERT ON pengembalian FOR EACH ROW INSERT INTO log_aktivitas(id_user,aktivitas,keterangan,waktu,created_at,updated_at) VALUES(NEW.id_petugas,'pengembalian',CONCAT('Peminjaman #',NEW.id_peminjaman,'; denda ',NEW.denda),NOW(),NOW(),NOW())$$
DROP TRIGGER IF EXISTS trg_alat_bi_barcode$$
CREATE TRIGGER trg_alat_bi_barcode BEFORE INSERT ON alat FOR EACH ROW BEGIN IF NEW.barcode_model='' THEN SET NEW.barcode_model=NULL; END IF; END$$
DROP VIEW IF EXISTS v_laporan_peminjaman$$
CREATE VIEW v_laporan_peminjaman AS SELECT p.id_peminjaman,u.nama_lengkap AS peminjam,a.kode_alat,a.nama_alat,p.jumlah,p.tgl_pengajuan,p.tgl_pinjam,p.tgl_kembali_rencana,p.status,g.tgl_kembali,g.hari_terlambat,g.denda FROM peminjaman p JOIN users u ON u.id_user=p.id_user JOIN alat a ON a.id_alat=p.id_alat LEFT JOIN pengembalian g ON g.id_peminjaman=p.id_peminjaman$$
DROP VIEW IF EXISTS v_inventaris_alat$$
CREATE VIEW v_inventaris_alat AS SELECT a.id_alat,a.kode_alat,a.nama_alat,k.nama_kategori,a.stok,a.kondisi,COUNT(u.id_unit) AS total_unit,SUM(u.status_unit='tersedia') AS unit_tersedia FROM alat a JOIN kategori k ON k.id_kategori=a.id_kategori LEFT JOIN unit_alat u ON u.id_alat=a.id_alat GROUP BY a.id_alat,a.kode_alat,a.nama_alat,k.nama_kategori,a.stok,a.kondisi$$
DELIMITER ;
