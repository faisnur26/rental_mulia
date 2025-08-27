<?php
include('includes/config.php');
error_reporting(0);

// Ambil data dari form
$nama_sopir = $_POST['nama_sopir'];
$alamat = $_POST['alamat'];
$no_telepon = $_POST['no_telepon'];
$sim = $_POST['sim'];
$masa_berlaku_sim = date('Y-m-d', strtotime($_POST['masa_berlaku_sim']));
$status_sopir = $_POST['status_sopir'];



// Masukkan data ke tabel sopir
$sql = "INSERT INTO sopir (nama_sopir, alamat, no_telepon, sim, masa_berlaku_sim, status_sopir) 
        VALUES ('$nama_sopir','$alamat','$no_telepon','$sim','$masa_berlaku_sim','$status_sopir')";

$query = mysqli_query($koneksidb, $sql);
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Proses Tambah Data Sopir</title>
    <!-- SweetAlert2 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/sweetalert2@11.4.25/dist/sweetalert2.min.css" rel="stylesheet">
</head>
<body>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.4.25/dist/sweetalert2.all.min.js"></script>

<script>
    <?php if ($query): ?>
        Swal.fire({
            icon: 'success',
            title: 'Sukses!',
            text: 'Berhasil menambahkan data sopir.',
            confirmButtonText: 'OK',
        }).then(() => {
            window.location.href = 'sopir.php';  // Redirect setelah sukses
        });
    <?php else: ?>
        Swal.fire({
            icon: 'error',
            title: 'Gagal!',
            text: 'Terjadi kesalahan, silakan coba lagi.',
            confirmButtonText: 'OK',
        }).then(() => {
            window.location.href = 'tambahsopir.php';  // Redirect setelah gagal
        });
    <?php endif; ?>
</script>

</body>
</html>
