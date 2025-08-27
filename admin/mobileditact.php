<?php
include('includes/config.php');
error_reporting(0);


$norangka = mysqli_real_escape_string($koneksidb, $_POST['norangka']);
$nomesin = mysqli_real_escape_string($koneksidb, $_POST['nomesin']);
$warna = mysqli_real_escape_string($koneksidb, $_POST['warna']);


$vehicletitle = $_POST['vehicletitle'];
$brand = $_POST['brandname'];
$nopol = $_POST['nopol'];
$vehicleoverview = $_POST['vehicalorcview'];
$priceperday = $_POST['priceperday'];
$fueltype = $_POST['fueltype'];
$modelyear = $_POST['modelyear'];
$seatingcapacity = $_POST['seatingcapacity'];
$airconditioner = $_POST['airconditioner'];
$powerdoorlocks = $_POST['powerdoorlocks'];
$antilockbrakingsys = $_POST['antilockbrakingsys'];
$brakeassist = $_POST['brakeassist'];
$powersteering = $_POST['powersteering'];
$driverairbag = $_POST['driverairbag'];
$passengerairbag = $_POST['passengerairbag'];
$powerwindow = $_POST['powerwindow'];
$cdplayer = $_POST['cdplayer'];
$centrallocking = $_POST['centrallocking'];
$crashcensor = $_POST['crashcensor'];
$leatherseats = $_POST['leatherseats'];
$id = $_POST['id'];

$sql = "UPDATE mobil SET 



    nama_mobil='$vehicletitle',
    nopol='$nopol',
    id_merek='$brand',
    deskripsi='$vehicleoverview',
    harga='$priceperday',
    bb='$fueltype',
    tahun='$modelyear',
    norangka='$norangka',
    nomesin='$nomesin',
    warna='$warna',


    seating='$seatingcapacity',
    AirConditioner='$airconditioner',
    PowerDoorLocks='$powerdoorlocks',
    AntiLockBrakingSystem='$antilockbrakingsys',
    BrakeAssist='$brakeassist',
    PowerSteering='$powersteering',
    DriverAirbag='$driverairbag',
    PassengerAirbag='$passengerairbag',
    PowerWindows='$powerwindow',
    CDPlayer='$cdplayer',
    CentralLocking='$centrallocking',
    CrashSensor='$crashcensor',
    LeatherSeats='$leatherseats'
    WHERE id_mobil='$id'";

$query = mysqli_query($koneksidb, $sql);

// Tampilkan HTML dengan SweetAlert2
?>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Proses Edit Mobil</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>
<body>
<script>
<?php
if ($query) {
    // Jika query berhasil
    echo "
        Swal.fire({
            icon: 'success',
            title: 'Berhasil!',
            text: 'Data mobil berhasil diperbarui.',
            confirmButtonText: 'OK'
        }).then((result) => {
            if (result.isConfirmed) {
                window.location.href = 'mobil.php';
            } else {
                window.location.href = 'mobil.php';
            }
        });
    ";
} else {
    // Jika query gagal
    $errorMessage = "Pesan Error: " . mysqli_error($koneksidb);
    echo "
        Swal.fire({
            icon: 'error',
            title: 'Gagal!',
            text: 'Terjadi kesalahan saat mengedit data. Silakan coba lagi.',
            footer: '$errorMessage',
            confirmButtonText: 'OK'
        }).then((result) => {
            if (result.isConfirmed) {
                window.location.href = 'mobiledit.php?id=$id';
            } else {
                window.location.href = 'mobiledit.php?id=$id';
            }
        });
    ";
}
?>
</script>
</body>
</html>
