<?php
session_start();
error_reporting(0);
include('includes/config.php');

// Cek apakah user sudah login
if(strlen($_SESSION['alogin'])==0){	
    header('location:index.php');
} else {
    // Cek apakah parameter ID sudah ada
    if(isset($_GET['id'])){
        $id = $_GET['id'];
        $mySql = "DELETE FROM mobil WHERE id_mobil='$id'";
        $myQry = mysqli_query($koneksidb, $mySql);

        // Cek hasil query dan tampilkan SweetAlert2
        ?>
        <!DOCTYPE html>
        <html lang="en">
        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Hapus Data Mobil</title>
            <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">
            <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
        </head>
        <body>
        <script>
            <?php if ($myQry) { ?>
                // Jika berhasil dihapus
                Swal.fire({
                    icon: 'success',
                    title: 'Berhasil!',
                    text: 'Data mobil berhasil dihapus.',
                    confirmButtonText: 'OK'
                }).then((result) => {
                    if (result.isConfirmed) {
                        window.location.href = 'mobil.php';
                    } else {
                        window.location.href = 'mobil.php';
                    }
                });
            <?php } else { ?>
                // Jika terjadi kesalahan saat menghapus data
                Swal.fire({
                    icon: 'error',
                    title: 'Gagal!',
                    text: 'Terjadi kesalahan saat menghapus data. Silakan coba lagi.',
                    confirmButtonText: 'OK'
                }).then((result) => {
                    if (result.isConfirmed) {
                        window.location.href = 'mobil.php';
                    } else {
                        window.location.href = 'mobil.php';
                    }
                });
            <?php } ?>
        </script>
        </body>
        </html>
        <?php
    } else {
        // Jika parameter ID tidak ada
        echo "<script>
                Swal.fire({
                    icon: 'warning',
                    title: 'Kesalahan!',
                    text: 'ID tidak ditemukan. Silakan coba lagi.',
                    confirmButtonText: 'OK'
                }).then((result) => {
                    if (result.isConfirmed) {
                        window.location.href = 'mobil.php';
                    } else {
                        window.location.href = 'mobil.php';
                    }
                });
              </script>";
    }
}
?>
