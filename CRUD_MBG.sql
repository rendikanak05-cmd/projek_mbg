-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 08 Des 2026 pada 00.10
-- Versi server: 10.4.6-MariaDB
-- Versi PHP: 8.3.8

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `CRUD_MBG`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_mbg`
--

CREATE TABLE `tb_mbg` (
  `id_mbg` int(11) NOT NULL,
  `id_siswa` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `status_terima` enum('diterima','tidak_diterima') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `tb_mbg`
--

INSERT INTO `tb_mbg` (`id_mbg`, `id_siswa`, `tanggal`, `status_terima`) VALUES
(6, 123907, '2026-10-19', 'tidak_diterima'),
(7, 123911, '2026-10-20', 'diterima'),
(8, 123910, '2026-10-20', 'diterima'),
(9, 123897, '2026-10-20', 'diterima');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_menu_mbg`
--

CREATE TABLE `tb_menu_mbg` (
  `id_menu` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `nama_menu` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_siswa`
--

CREATE TABLE `tb_siswa` (
  `id_siswa` int(11) NOT NULL,
  `nis` varchar(20) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `kelas` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `tb_siswa`
--

INSERT INTO `tb_siswa` (`id_siswa`, `nis`, `nama`, `kelas`) VALUES
(13459, '3217061110090011', 'Rendi Kurniawan ', 'XI RPL 1 '),
(123897, '93937393', 'FAUZAN ', 'XI RPL 2 '),
(123902, '219653827299', 'Rayhan', 'XI RPL 2 '),
(123903, '93937393826337', 'Raihan', 'XI RPL 2 '),
(123906, '8336282929', 'Fariz', 'XI RPL 2 '),
(123907, '3293792028927', 'Nofan', 'XI RPL 2 '),
(123908, '321937396383', 'Tristan', 'XI RPL 2 '),
(123910, '8336383492', 'Genta', 'XI RPL 2 '),
(123911, '826392918363', 'Evan', 'XI RPL 2 ');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `tb_mbg`
--
ALTER TABLE `tb_mbg`
  ADD PRIMARY KEY (`id_mbg`),
  ADD KEY `id_siswa` (`id_siswa`);

--
-- Indeks untuk tabel `tb_menu_mbg`
--
ALTER TABLE `tb_menu_mbg`
  ADD PRIMARY KEY (`id_menu`);

--
-- Indeks untuk tabel `tb_siswa`
--
ALTER TABLE `tb_siswa`
  ADD PRIMARY KEY (`id_siswa`),
  ADD UNIQUE KEY `nis` (`nis`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `tb_mbg`
--
ALTER TABLE `tb_mbg`
  MODIFY `id_mbg` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT untuk tabel `tb_menu_mbg`
--
ALTER TABLE `tb_menu_mbg`
  MODIFY `id_menu` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `tb_siswa`
--
ALTER TABLE `tb_siswa`
  MODIFY `id_siswa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=123912;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `tb_mbg`
--
ALTER TABLE `tb_mbg`
  ADD CONSTRAINT `tb_mbg_ibfk_1` FOREIGN KEY (`id_siswa`) REFERENCES `tb_siswa` (`id_siswa`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
