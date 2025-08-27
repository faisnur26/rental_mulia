<?php
session_start();
error_reporting(0);
include('includes/config.php');

// Cek apakah pengguna sudah login
if (strlen($_SESSION['alogin']) == 0) {
    header('location:index.php');
} else {
?>
<!doctype html>
<html lang="en" class="no-js">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1, minimum-scale=1, maximum-scale=1">
    <title>Mutiara Motor Car Rental Portal | Admin Edit Data Sopir</title>

    <!-- Stylesheets -->
    <link rel="stylesheet" href="css/font-awesome.min.css">
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="css/dataTables.bootstrap.min.css">
    <link rel="stylesheet" href="css/bootstrap-social.css">
    <link rel="stylesheet" href="css/bootstrap-select.css">
    <link rel="stylesheet" href="css/fileinput.min.css">
    <link rel="stylesheet" href="css/awesome-bootstrap-checkbox.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <?php include('includes/header.php'); ?>
    <div class="ts-main-content">
        <?php include('includes/leftbar.php'); ?>
        <div class="content-wrapper">
            <div class="container-fluid">

                <div class="row">
                    <div class="col-md-12">
                        <h2 class="page-title">Edit Data Sopir</h2>
                        <div class="panel panel-default">
                            <div class="panel-heading">Form Edit Sopir</div>
                            <div class="panel-body">
                                <?php
                                // Ambil ID sopir dari URL
                                $id_sopir = intval($_GET['id']);

                                // Query untuk mendapatkan data berdasarkan ID sopir
                                $sql = "SELECT * FROM sopir WHERE id_sopir = '$id_sopir'";
                                $query = mysqli_query($koneksidb, $sql);

                                // Cek apakah data ditemukan
                                if ($query && mysqli_num_rows($query) > 0) {
                                    $result = mysqli_fetch_array($query);
                                } else {
                                    echo "<div class='alert alert-danger'>Data sopir tidak ditemukan.</div>";
                                    exit();
                                }
                                ?>
                                <form method="post" class="form-horizontal" action="sopireditact.php">
                                    <div class="form-group">
                                        <label class="col-sm-2 control-label">Nama Sopir<span style="color:red">*</span></label>
                                        <div class="col-sm-4">
                                            <!-- Input hidden untuk mengirim ID sopir -->
                                            <input type="hidden" name="id_sopir" class="form-control" value="<?php echo $result['id_sopir']; ?>" required>
                                            <input type="text" name="nama_sopir" class="form-control" value="<?php echo htmlentities($result['nama_sopir']); ?>" required>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label class="col-sm-2 control-label">Alamat<span style="color:red">*</span></label>
                                        <div class="col-sm-4">
                                            <textarea name="alamat" class="form-control" rows="5" required><?php echo htmlentities($result['alamat']); ?></textarea>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label class="col-sm-2 control-label">Nomor Telepon<span style="color:red">*</span></label>
                                        <div class="col-sm-4">
                                            <input type="text" name="no_telepon" class="form-control" value="<?php echo htmlentities($result['no_telepon']); ?>" required>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label class="col-sm-2 control-label">Nomor SIM<span style="color:red">*</span></label>
                                        <div class="col-sm-4">
                                            <input type="text" name="sim" class="form-control" value="<?php echo htmlentities($result['sim']); ?>" required>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label class="col-sm-2 control-label">Masa Berlaku SIM<span style="color:red">*</span></label>
                                        <div class="col-sm-4">
                                            <input type="date" name="masa_berlaku_sim" class="form-control" value="<?php echo htmlentities($result['masa_berlaku_sim']); ?>" required>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label class="col-sm-2 control-label">Status<span style="color:red">*</span></label>
                                        <div class="col-sm-4">
                                            <select name="status_sopir" class="form-control" required>
                                                <option value="Tersedia" <?php if ($result['status'] == 'Tersedia') echo 'selected'; ?>>Tersedia</option>
                                                <option value="Sedang Bertugas" <?php if ($result['status'] == 'Sedang Bertugas') echo 'selected'; ?>>Sedang Bertugas</option>
                                                <option value="Tidak Aktif" <?php if ($result['status'] == 'Tidak Aktif') echo 'selected'; ?>>Tidak Aktif</option>
                                            </select>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <div class="col-sm-8 col-sm-offset-2">
                                            <button class="btn btn-primary" type="submit">Save Changes</button>
                                        </div>
                                    </div>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </div>

    <!-- Scripts -->
    <script src="js/jquery.min.js"></script>
    <script src="js/bootstrap-select.min.js"></script>
    <script src="js/bootstrap.min.js"></script>
    <script src="js/jquery.dataTables.min.js"></script>
    <script src="js/dataTables.bootstrap.min.js"></script>
    <script src="js/main.js"></script>
</body>
</html>
<?php } ?>
