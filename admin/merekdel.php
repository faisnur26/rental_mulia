<?php
session_start();
error_reporting(0);
include('includes/config.php');
if(strlen($_SESSION['alogin'])==0){  
    header('location:index.php');
} else {
    if(isset($_GET['id'])){
        $id = $_GET['id'];
        $mySql = "DELETE FROM merek WHERE id_merek='$id'";
        $myQry = mysqli_query($koneksidb, $mySql);
        $message = $myQry ? "Data berhasil dihapus." : "Terjadi kesalahan, silahkan coba lagi!";
        $isSuccess = $myQry;
    } else {
        $message = "Terjadi kesalahan, silahkan coba lagi!";
        $isSuccess = false;
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hapus Data</title>
    <!-- SweetAlert2 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/sweetalert2@11.4.25/dist/sweetalert2.min.css" rel="stylesheet">
</head>
<body>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.4.25/dist/sweetalert2.all.min.js"></script>

<script>
    // Display SweetAlert based on query result
    <?php if ($isSuccess): ?>
        Swal.fire({
            icon: 'success',
            title: 'Sukses!',
            text: '<?php echo $message; ?>',
            confirmButtonText: 'OK',
        }).then(() => {
            window.location.href = 'merek.php';  // Redirect after success
        });
    <?php else: ?>
        Swal.fire({
            icon: 'error',
            title: 'Gagal!',
            text: '<?php echo $message; ?>',
            confirmButtonText: 'OK',
        }).then(() => {
            window.location.href = 'merek.php';  // Redirect after error
        });
    <?php endif; ?>
</script>

</body>
</html>
