<?php
session_start();
error_reporting(0);
include('includes/config.php');

$fname   = $_POST['fullname'];
$email   = $_POST['emailid']; 
$mobile  = $_POST['mobileno'];
$alamat  = $_POST['alamat']; 
$pass    = $_POST['pass'];
$conf    = $_POST['conf'];
$image1  = $_FILES["img1"]["name"];
$image2  = $_FILES["img2"]["name"];

// Cek konfirmasi password
if ($conf != $pass) {
    echo "<script>alert('Password tidak sama!');</script>";
    echo "<script type='text/javascript'> document.location = 'regist.php'; </script>";
    exit();
}

// Cek apakah email sudah terdaftar
$sqlcek = "SELECT email FROM users WHERE email='$email'";
$querycek = mysqli_query($koneksidb, $sqlcek);
if (mysqli_num_rows($querycek) > 0) {
    echo "<script>alert('Email sudah terdaftar, silahkan gunakan email lain!');</script>";
    echo "<script type='text/javascript'> document.location = 'regist.php'; </script>";
    exit();
}

// Hash password dengan aman
$password = password_hash($pass, PASSWORD_DEFAULT);

// Rename gambar agar unik
$timestamp = date('dmYHis');
$newimg1 = $timestamp . "_" . basename($image1);
$newimg2 = $timestamp . "_" . basename($image2);

// Simpan file ke folder
$uploadDir = "image/id/";
move_uploaded_file($_FILES["img1"]["tmp_name"], $uploadDir . $newimg1);
move_uploaded_file($_FILES["img2"]["tmp_name"], $uploadDir . $newimg2);

// Simpan data ke database
$sql1 = "INSERT INTO users(nama_user, email, telp, password, alamat, ktp, kk) 
         VALUES('$fname', '$email', '$mobile', '$password', '$alamat', '$newimg1', '$newimg2')";
$insert = mysqli_query($koneksidb, $sql1);

if ($insert) {
    echo "<script>alert('Registrasi berhasil. Sekarang anda bisa login.');</script>";
    echo "<script type='text/javascript'> document.location = 'index.php'; </script>";
} else {
    echo "<script>alert('Ops, terjadi kesalahan. Silahkan coba lagi.');</script>";
    echo "<script type='text/javascript'> document.location = 'regist.php'; </script>";
}
?>
