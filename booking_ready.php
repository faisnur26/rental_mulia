<?php
ini_set('display_errors', 1);
error_reporting(E_ALL);
session_start();

include('includes/config.php');
include('includes/format_rupiah.php');
include('includes/library.php');

use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;

require 'vendor/autoload.php';

// Cek login
if (empty($_SESSION['ulogin'])) {
    echo "<script>alert('Anda harus login untuk menyewa mobil'); location.href='index.php';</script>";
    exit;
}

// Ambil parameter
$vid     = $_GET['vid'] ?? null;
$mulai   = $_GET['mulai'] ?? null;
$selesai = $_GET['selesai'] ?? null;
$driver  = $_GET['driver'] ?? '0';
$pickup  = $_GET['pickup'] ?? '-';

if (!$vid || !$mulai || !$selesai) {
    echo "<script>alert('Parameter tidak lengkap'); location.href='index.php';</script>";
    exit;
}

$start = new DateTime($mulai);
$end   = new DateTime($selesai);
$durasi = $start->diff($end)->days;
if ($durasi < 1) $durasi = 1;

$drivercharges = 0;
$id_sopir = 'NULL';
$sqldriver = "SELECT detail FROM tblpages WHERE id='0'";
$resdriver = mysqli_query($koneksidb, $sqldriver);
if ($d = mysqli_fetch_assoc($resdriver)) {
    $perhari = (int)$d['detail'];
    if ($driver == "1") {
        $drivercharges = $perhari * $durasi;
        $id_sopir = 1; // Sesuaikan dengan sopir aktif
    }
}

$sqlmobil = "SELECT mobil.*, merek.* FROM mobil JOIN merek ON merek.id_merek = mobil.id_merek WHERE id_mobil = '$vid'";
$resmobil = mysqli_query($koneksidb, $sqlmobil);
$mobil = mysqli_fetch_assoc($resmobil);
if (!$mobil) {
    echo "<script>alert('Mobil tidak ditemukan'); location.href='index.php';</script>";
    exit;
}

$harga = $mobil['harga'];
$totalmobil = $harga * $durasi;
$totalsewa = $totalmobil + $drivercharges;

if (isset($_POST['submit'])) {
    $email = $_SESSION['ulogin'];
    $kode = 'CRX' . str_pad(mt_rand(1, 99999), 5, '0', STR_PAD_LEFT);
    $tglbooking = date('Y-m-d');
    $status = "Menunggu Pembayaran";

    $insert = mysqli_query($koneksidb, "INSERT INTO booking (
        kode_booking, id_mobil, tgl_mulai, tgl_selesai, durasi, driver, status, email, pickup, tgl_booking, id_sopir, bukti_bayar
    ) VALUES (
        '$kode', '$vid', '$mulai', '$selesai', '$durasi', '$drivercharges', '$status', '$email', '$pickup', '$tglbooking', $id_sopir, NULL
    )");

    if ($insert) {
        for ($i = 0; $i < $durasi; $i++) {
            $tglbook = date('Y-m-d', strtotime($mulai . " +$i days"));
            mysqli_query($koneksidb, "INSERT INTO cek_booking (kode_booking, id_mobil, tgl_booking, status)
            VALUES ('$kode', '$vid', '$tglbook', '$status')");
        }

        try {
            $mail = new PHPMailer(true);
            $mail->isSMTP();
            $mail->Host       = 'smtp.gmail.com';
            $mail->SMTPAuth   = true;
            $mail->Username   = 'paisnur03@gmail.com';
            $mail->Password   = 'lhca tuim tbnt wiac';
            $mail->SMTPSecure = PHPMailer::ENCRYPTION_SMTPS;
            $mail->Port       = 465;

            $mail->setFrom('paisnur03@gmail.com', 'Mulia RentCar');
            $mail->addAddress($email);
            $mail->isHTML(true);
            $mail->Subject = 'Konfirmasi Booking - Mulia RentCar';
            $mail->Body    = "
                <h3>Terima kasih telah melakukan booking!</h3>
                <ul>
                    <li><strong>Kode Booking:</strong> $kode</li>
                    <li><strong>Tanggal:</strong> $mulai s.d. $selesai ($durasi hari)</li>
                    <li><strong>Total:</strong> " . format_rupiah($totalsewa) . "</li>
                </ul>
                <p>Silakan selesaikan pembayaran sesuai instruksi kami.</p>";
            $mail->send();
        } catch (Exception $e) {
            echo "<script>alert('Email gagal dikirim: {$mail->ErrorInfo}');</script>";
        }

        echo "<script>alert('Berhasil disewa!'); location.href='booking_detail.php?kode=$kode';</script>";
        exit;
    } else {
        echo "<script>alert('Gagal menyimpan booking: " . mysqli_error($koneksidb) . "');</script>";
    }
}
?>

<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8">
  <title>Mulia RentCar - Konfirmasi</title>
  <link rel="stylesheet" href="assets/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-5">
  <h3>Konfirmasi Penyewaan</h3>
  <div class="row">
    <div class="col-md-6">
      <img src="admin/img/vehicleimages/<?= $mobil['image1']; ?>" class="img-fluid mb-3">
      <h4><?= $mobil['nama_merek'] ?> - <?= $mobil['nama_mobil'] ?></h4>
      <ul>
        <li><strong>Tahun:</strong> <?= $mobil['tahun'] ?></li>
        <li><strong>Seats:</strong> <?= $mobil['seating'] ?></li>
        <li><strong>Bahan Bakar:</strong> <?= $mobil['bb'] ?></li>
        <li><strong>Harga / Hari:</strong> <?= format_rupiah($harga) ?></li>
      </ul>
    </div>
    <div class="col-md-6">
      <form method="post">
        <div class="form-group">
          <label>Tanggal Mulai</label>
          <input type="text" class="form-control" value="<?= $mulai ?>" readonly>
        </div>
        <div class="form-group">
          <label>Tanggal Selesai</label>
          <input type="text" class="form-control" value="<?= $selesai ?>" readonly>
        </div>
        <div class="form-group">
          <label>Durasi</label>
          <input type="text" class="form-control" value="<?= $durasi ?> hari" readonly>
        </div>
        <div class="form-group">
          <label>Metode Pickup</label>
          <input type="text" class="form-control" value="<?= $pickup ?>" readonly>
        </div>
        <div class="form-group">
          <label>Biaya Mobil</label>
          <input type="text" class="form-control" value="<?= format_rupiah($totalmobil) ?>" readonly>
        </div>
        <div class="form-group">
          <label>Biaya Driver</label>
          <input type="text" class="form-control" value="<?= format_rupiah($drivercharges) ?>" readonly>
        </div>
        <div class="form-group">
          <label>Total Sewa</label>
          <input type="text" class="form-control" value="<?= format_rupiah($totalsewa) ?>" readonly>
        </div>
        <button type="submit" name="submit" class="btn btn-success btn-block">Sewa Sekarang</button>
      </form>
    </div>
  </div>
</div>
</body>
</html>
