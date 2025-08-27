<?php
include('includes/config.php');
$id = $_POST['id'];
$brand = $_POST['brand'];
$sql = "UPDATE merek SET nama_merek='$brand' WHERE id_merek='$id'";
$query = mysqli_query($koneksidb, $sql);
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Status</title>
    <!-- SweetAlert2 CSS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">
</head>
<body>

<!-- SweetAlert2 JS -->
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<script>
    // Tampilkan pesan berdasarkan hasil query
    <?php if ($query) { ?>
        Swal.fire({
            icon: 'success',
            title: 'Berhasil!',
            text: 'Data merek berhasil diperbarui.',
            showConfirmButton: true,
            confirmButtonText: 'OK'
        }).then((result) => {
            if (result.isConfirmed) {
                window.location.href = 'merek.php';
            }
        });
    <?php } else { ?>
        Swal.fire({
            icon: 'error',
            title: 'Gagal!',
            text: 'Terjadi kesalahan, silahkan coba lagi.',
            showConfirmButton: true,
            confirmButtonText: 'Kembali'
        }).then((result) => {
            if (result.isConfirmed) {
                window.location.href = 'merekedit.php?id=<?php echo $id; ?>';
            }
        });
    <?php } ?>
</script>

</body>
</html>
