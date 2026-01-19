-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 31 Jan 2025 pada 05.39
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sistem_pengaduan`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `log_pengaduan`
--

CREATE TABLE `log_pengaduan` (
  `id` int(11) NOT NULL,
  `pengaduan_id` varchar(20) NOT NULL,
  `petugas_id` varchar(20) NOT NULL,
  `status_lama` enum('Tunggu','Diproses','Disetujui','Ditolak','Selesai') DEFAULT NULL,
  `status_baru` enum('Tunggu','Diproses','Disetujui','Ditolak','Selesai') DEFAULT NULL,
  `catatan` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `log_pengaduan`
--

INSERT INTO `log_pengaduan` (`id`, `pengaduan_id`, `petugas_id`, `status_lama`, `status_baru`, `catatan`, `created_at`) VALUES
(7, 'LPR-001', '2', '', 'Diproses', 'silahkan datang ke kantor disdukcapil', '2025-01-29 09:27:45'),
(8, 'LPR-001', '2', 'Diproses', '', 'zXBx', '2025-01-31 04:30:13'),
(9, 'LPR-002', '2', '', 'Selesai', 'bcsuahuoda', '2025-01-31 04:37:41'),
(10, 'LPR-002', '2', 'Selesai', 'Tunggu', 'hkbkhxa', '2025-01-31 04:37:51'),
(11, 'LPR-001', '2', '', 'Diproses', 'x jl', '2025-01-31 04:38:00'),
(12, 'LPR-001', '2', 'Diproses', 'Tunggu', 'nX &lt;ajsjjlasnl', '2025-01-31 04:38:08');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengaduan`
--

CREATE TABLE `pengaduan` (
  `id` varchar(20) NOT NULL,
  `user_id` varchar(20) NOT NULL,
  `jenis_pengaduan` varchar(200) NOT NULL,
  `deskripsi` text NOT NULL,
  `dokumen` varchar(255) DEFAULT NULL,
  `status` enum('Tunggu','Diproses','Disetujui','Ditolak','Selesai') DEFAULT 'Diproses',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pengaduan`
--

INSERT INTO `pengaduan` (`id`, `user_id`, `jenis_pengaduan`, `deskripsi`, `dokumen`, `status`, `created_at`, `updated_at`) VALUES
('LPR-001', '1111111111111111', 'KTP Hilang', 'ktp saya hilang di jalan, apakah saya bisa mendapatkan yang baru', '1738142825_Pernyaatn dan tidak pindah E meterai.pdf', 'Tunggu', '2025-01-29 09:27:05', '2025-01-31 04:38:08'),
('LPR-002', '1111111111111111', 'KK Hilang', 'adbsahkcbljvcas', '1738297865_CHP-9990602 - [NAMA KABUPATEN] - Specimen 5.pdf', 'Tunggu', '2025-01-31 04:31:05', '2025-01-31 04:37:51');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` varchar(20) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','petugas','user') NOT NULL DEFAULT 'user',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `role`, `created_at`) VALUES
('1', 'admin', 'admin@example.com', '0192023a7bbd73250516f069df18b500', 'admin', '2025-01-24 14:47:25'),
('1111111111111111', 'user', 'user@example.com', '6ad14ba9986e3615423dfca256d04e3f', 'user', '2025-01-29 09:26:24'),
('2', 'petugas1', 'petugas1@example.com', '570c396b3fc856eceb8aa7357f32af1a', 'petugas', '2025-01-24 14:47:25');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `log_pengaduan`
--
ALTER TABLE `log_pengaduan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pengaduan_id` (`pengaduan_id`),
  ADD KEY `petugas_id` (`petugas_id`);

--
-- Indeks untuk tabel `pengaduan`
--
ALTER TABLE `pengaduan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `log_pengaduan`
--
ALTER TABLE `log_pengaduan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `log_pengaduan`
--
ALTER TABLE `log_pengaduan`
  ADD CONSTRAINT `log_pengaduan_ibfk_1` FOREIGN KEY (`pengaduan_id`) REFERENCES `pengaduan` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `log_pengaduan_ibfk_2` FOREIGN KEY (`petugas_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `pengaduan`
--
ALTER TABLE `pengaduan`
  ADD CONSTRAINT `pengaduan_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
