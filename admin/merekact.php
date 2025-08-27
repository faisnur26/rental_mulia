<?php
include('includes/config.php');

$brand = $_POST['brand'];
$sql = "INSERT INTO merek (nama_merek) VALUES ('$brand')";
$query = mysqli_query($koneksidb, $sql);
$message = $query ? "Berhasil tambah data." : "Terjadi kesalahan, silahkan coba lagi!";
$isSuccess = $query;
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Proses Tambah Data</title>
    <!-- SweetAlert2 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/sweetalert2@11.4.25/dist/sweetalert2.min.css" rel="stylesheet">
</head>
<body>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.4.25/dist/sweetalert2.all.min.js"></script>

<script>
    // Show SweetAlert based on the result of the query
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
            window.location.href = 'tambahmerek.php';  // Redirect after failure
        });
    <?php endif; ?>
</script>

</body>
</html>
