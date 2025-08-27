<?php
include('includes/config.php');
error_reporting(0);

// Ambil data dari form
$norangka = mysqli_real_escape_string($koneksidb, $_POST['norangka']);
$nomesin = mysqli_real_escape_string($koneksidb, $_POST['nomesin']);
$warna = mysqli_real_escape_string($koneksidb, $_POST['warna']);
$vehicletitle = mysqli_real_escape_string($koneksidb, $_POST['vehicletitle']);
$brand = mysqli_real_escape_string($koneksidb, $_POST['brandname']);
$nopol = mysqli_real_escape_string($koneksidb, $_POST['nopol']);
$vehicleoverview = mysqli_real_escape_string($koneksidb, $_POST['vehicalorcview']);
$priceperday = mysqli_real_escape_string($koneksidb, $_POST['priceperday']);
$fueltype = mysqli_real_escape_string($koneksidb, $_POST['fueltype']);
$modelyear = mysqli_real_escape_string($koneksidb, $_POST['modelyear']);
$seatingcapacity = mysqli_real_escape_string($koneksidb, $_POST['seatingcapacity']);
$airconditioner = isset($_POST['airconditioner']) ? 1 : 0;
$powerdoorlocks = isset($_POST['powerdoorlocks']) ? 1 : 0;
$antilockbrakingsys = isset($_POST['antilockbrakingsys']) ? 1 : 0;
$brakeassist = isset($_POST['brakeassist']) ? 1 : 0;
$powersteering = isset($_POST['powersteering']) ? 1 : 0;
$driverairbag = isset($_POST['driverairbag']) ? 1 : 0;
$passengerairbag = isset($_POST['passengerairbag']) ? 1 : 0;
$powerwindow = isset($_POST['powerwindow']) ? 1 : 0;
$cdplayer = isset($_POST['cdplayer']) ? 1 : 0;
$centrallocking = isset($_POST['centrallocking']) ? 1 : 0;
$crashcensor = isset($_POST['crashcensor']) ? 1 : 0;
$leatherseats = isset($_POST['leatherseats']) ? 1 : 0;

// Upload gambar
$vimage1 = $_FILES["img1"]["name"];
$vimage2 = $_FILES["img2"]["name"];
$vimage3 = $_FILES["img3"]["name"];
$vimage4 = $_FILES["img4"]["name"];
$vimage5 = $_FILES["img5"]["name"];

move_uploaded_file($_FILES["img1"]["tmp_name"], "img/vehicleimages/" . $vimage1);
move_uploaded_file($_FILES["img2"]["tmp_name"], "img/vehicleimages/" . $vimage2);
move_uploaded_file($_FILES["img3"]["tmp_name"], "img/vehicleimages/" . $vimage3);
move_uploaded_file($_FILES["img4"]["tmp_name"], "img/vehicleimages/" . $vimage4);
move_uploaded_file($_FILES["img5"]["tmp_name"], "img/vehicleimages/" . $vimage5);

// Query untuk menyimpan data
$sql = "INSERT INTO mobil (nama_mobil, id_merek, nopol, deskripsi, harga, bb, tahun, nomesin, norangka, warna, seating, image1, image2, image3, image4, image5,
        AirConditioner, PowerDoorLocks, AntiLockBrakingSystem, BrakeAssist, PowerSteering, DriverAirbag, PassengerAirbag,
        PowerWindows, CDPlayer, CentralLocking, CrashSensor, LeatherSeats)
        VALUES ('$vehicletitle', '$brand', '$nopol', '$vehicleoverview', '$priceperday', '$fueltype', '$modelyear', '$nomesin', '$norangka', '$warna', '$seatingcapacity',
        '$vimage1', '$vimage2', '$vimage3', '$vimage4', '$vimage5', '$airconditioner', '$powerdoorlocks', '$antilockbrakingsys',
        '$brakeassist', '$powersteering', '$driverairbag', '$passengerairbag', '$powerwindow', '$cdplayer', '$centrallocking',
        '$crashcensor', '$leatherseats')";

$query = mysqli_query($koneksidb, $sql);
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
    <?php if ($query): ?>
        Swal.fire({
            icon: 'success',
            title: 'Sukses!',
            text: 'Berhasil tambah data.',
            confirmButtonText: 'OK',
        }).then(() => {
            window.location.href = 'mobil.php';  // Redirect setelah sukses
        });
    <?php else: ?>
        Swal.fire({
            icon: 'error',
            title: 'Gagal!',
            text: 'Terjadi kesalahan, silahkan coba lagi.',
            footer: '<?php echo mysqli_error($koneksidb); ?>',
            confirmButtonText: 'OK',
        }).then(() => {
            window.location.href = 'tambahmobil.php';  // Redirect setelah error
        });
    <?php endif; ?>
</script>

</body>
</html>
