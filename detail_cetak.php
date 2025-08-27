<?php
include('includes/config.php');
include('includes/format_rupiah.php');
include('includes/library.php');

$kode = $_GET['kode'];

// Query untuk mendapatkan data booking
$sql1 = "SELECT booking.*, mobil.*, merek.*, users.*, 
                IFNULL(sopir.nama_sopir, 'Tidak Tersedia') AS nama_sopir 
         FROM booking 
         LEFT JOIN mobil ON booking.id_mobil = mobil.id_mobil
         LEFT JOIN merek ON mobil.id_merek = merek.id_merek
         LEFT JOIN sopir ON booking.nama_sopir = sopir.nama_sopir
         LEFT JOIN users ON booking.email = users.email
         WHERE booking.kode_booking = '$kode'";

$query1 = mysqli_query($koneksidb, $sql1);
$result = mysqli_fetch_array($query1);

// Jika tidak ada sopir, pilih yang tersedia secara acak
if (empty($result['nama_sopir']) || $result['nama_sopir'] == "Tidak Tersedia") {
    $sqlDriver = "SELECT nama_sopir FROM sopir WHERE status_sopir = 'Tersedia' ORDER BY RAND() LIMIT 1";
    $queryDriver = mysqli_query($koneksidb, $sqlDriver);
    $randomDriver = "Tidak Ada Sopir Tersedia";

    if ($queryDriver && mysqli_num_rows($queryDriver) > 0) {
        $driverData = mysqli_fetch_array($queryDriver);
        $randomDriver = $driverData['nama_sopir'];

        // Update status sopir menjadi "Sedang Bertugas"
        $updateDriverStatus = "UPDATE sopir SET status_sopir = 'Sedang Bertugas' WHERE nama_sopir = '$randomDriver'";
        mysqli_query($koneksidb, $updateDriverStatus);

        // Simpan sopir ke dalam booking
        $sqlInsertBooking = "UPDATE booking SET nama_sopir = '$randomDriver' WHERE kode_booking = '$kode'";
        mysqli_query($koneksidb, $sqlInsertBooking);

        // Perbarui nama sopir dalam tampilan
        $result['nama_sopir'] = $randomDriver;
    }
}

$nama_sopir = htmlspecialchars($result['nama_sopir']);

// Perhitungan biaya
$harga = $result['harga'];
$durasi = $result['durasi'];
$totalmobil = $durasi * $harga;
$drivercharges = $result['driver'];
$totalsewa = $totalmobil + $drivercharges;

// Format tanggal
$tglmulai = strtotime($result['tgl_mulai']);
$jmlhari = 86400 * 1;
$tgl = $tglmulai - $jmlhari;
$tglhasil = date("Y-m-d", $tgl);
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <title>Cetak Detail Sewa</title>
    <link href="assets/new/bootstrap.min.css" rel="stylesheet">
    <link href="assets/new/custom-report.css" rel="stylesheet">
	<link href="assets/images/logo12.png" rel="icon" type="images/x-icon">
		<!-- Bootstrap Core CSS -->
		<link href="assets/new/bootstrap.min.css" rel="stylesheet">

<!-- Custom CSS -->
<link href="assets/new/offline-font.css" rel="stylesheet">
<link href="assets/new/custom-report.css" rel="stylesheet">

<!-- Custom Fonts -->
<link href="assets/new/font-awesome.min.css" rel="stylesheet" type="text/css">

<!-- jQuery -->
<script src="assets/new/jquery.min.js"></script>

<!-- HTML5 Shim and Respond.js IE8 support of HTML5 elements and media queries -->
<!-- WARNING: Respond.js doesn't work if you view the page via file:// -->
<!--[if lt IE 9]>
<script src="https://oss.maxcdn.com/libs/html5shiv/3.7.0/html5shiv.js"></script>
	<script src="https://oss.maxcdn.com/libs/respond.js/1.4.2/respond.min.js"></script>
<![endif]-->
</head>

<body>
    <section id="header-kop">
        <div class="container-fluid">
            <table class="table table-borderless">
                <tr>
                    <td rowspan="3" width="16%" class="text-center">
                        <img src="assets/images/logo13.png" alt="logo" width="80">
                    </td>
                    <td class="text-center"><h3>Mulia RentCar</h3></td>
                </tr>
                <tr>
                    <td class="text-center">Jln. Dr. Cipto Mangunkusumo, KotaTegal, Central Java</td>
                </tr>
            </table>
            <hr class="line-top">
        </div>
    </section>

    <section id="body-of-report">
        <div class="container-fluid">
            <h4 class="text-center">Detail Sewa</h4>
            <br>
            <table class="table table-borderless">
                <tr><td>No. Sewa</td><td>:</td><td><?php echo $result['kode_booking']; ?></td></tr>
                <tr><td>Penyewa</td><td>:</td><td><?php echo $result['nama_user']; ?></td></tr>
                <tr><td>Mobil</td><td>:</td><td><?php echo $result['nama_merek'] . ", " . $result['nama_mobil']; ?></td></tr>
                <tr><td>Tanggal Mulai</td><td>:</td><td><?php echo IndonesiaTgl($result['tgl_mulai']); ?></td></tr>
                <tr><td>Tanggal Selesai</td><td>:</td><td><?php echo IndonesiaTgl($result['tgl_selesai']); ?></td></tr>
                <tr><td>Durasi</td><td>:</td><td><?php echo $result['durasi']; ?> Hari</td></tr>
                <tr><td>Biaya Mobil</td><td>:</td><td><?php echo format_rupiah($totalmobil); ?></td></tr>
                <tr><td>Biaya Driver</td><td>:</td><td><?php echo format_rupiah($drivercharges); ?></td></tr>
                <tr><td>Nama Driver</td><td>:</td><td><?php echo $nama_sopir; ?></td></tr>
                <tr><td>Total Biaya Sewa</td><td>:</td><td><?php echo format_rupiah($totalsewa); ?></td></tr>
                <tr><td>Status</td><td>:</td><td><?php echo $result['status']; ?></td></tr>

                <?php
                if ($result['status'] == "Menunggu Pembayaran") {
                    $sqlrek = "SELECT * FROM tblpages WHERE id='5'";
                    $queryrek = mysqli_query($koneksidb, $sqlrek);
                    $resultrek = mysqli_fetch_array($queryrek);
                    echo "<tr>
                            <td colspan='3'><b>*Silahkan transfer ke " . $resultrek['detail'] . " maksimal tanggal " . IndonesiaTgl($tglhasil) . ".</b></td>
                          </tr>";
                }
                ?>
            </table>
        </div>
    </section>

    <script>
        window.print();

		</script>

<!-- Bootstrap Core JavaScript -->
<script src="assets/new/bootstrap.min.js"></script>
<!-- jTebilang JavaScript -->
<script src="assets/new/jTerbilang.js"></script>
</body>
</html>
