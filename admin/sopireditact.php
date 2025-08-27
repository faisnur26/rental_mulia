<?php
include('includes/config.php');
session_start();
error_reporting(0);

// Ambil data dari form
$id_sopir = $_POST['id_sopir'];
$nama_sopir = mysqli_real_escape_string($koneksidb, $_POST['nama_sopir']);
$alamat = mysqli_real_escape_string($koneksidb, $_POST['alamat']);
$no_telepon = mysqli_real_escape_string($koneksidb, $_POST['no_telepon']);
$sim = mysqli_real_escape_string($koneksidb, $_POST['sim']);
$masa_berlaku_sim = date('Y-m-d', strtotime($_POST['masa_berlaku_sim']));
$status_sopir = mysqli_real_escape_string($koneksidb, $_POST['status_sopir']);

// Query update data sopir
$sql = "UPDATE sopir SET 
    nama_sopir = '$nama_sopir',
    alamat = '$alamat',
    no_telepon = '$no_telepon',
    sim = '$sim',
    masa_berlaku_sim = '$masa_berlaku_sim',
    status_sopir = '$status_sopir'
    WHERE id_sopir = '$id_sopir'";

$query = mysqli_query($koneksidb, $sql);

// Simpan pesan ke session
if ($query) {
    $_SESSION['message'] = [
        'type' => 'success',
        'text' => 'Data sopir berhasil diperbarui!'
    ];
} else {
    $_SESSION['message'] = [
        'type' => 'error',
        'text' => 'Terjadi kesalahan saat mengedit data: ' . mysqli_error($koneksidb)
    ];
}

// Redirect ke halaman sopir.php
header("Location: sopir.php");
exit();
