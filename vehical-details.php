<?php 
session_start();
include('includes/config.php');
include('includes/format_rupiah.php');
error_reporting(0);
?>

<!DOCTYPE HTML>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Mulia RentCar</title>

  <!-- CSS -->
  <link rel="stylesheet" href="assets/css/bootstrap.min.css">
  <link rel="stylesheet" href="assets/css/style.css">
  <link rel="stylesheet" href="assets/css/owl.carousel.css">
  <link rel="stylesheet" href="assets/css/owl.transitions.css">
  <link rel="stylesheet" href="assets/css/font-awesome.min.css">

  <!-- Styling slider -->
  <style>
    .slider-img {
      width: 100%;
      height: 400px;
      object-fit: contain;
      border-radius: 10px;
      display: block;
      margin: 0 auto;
    }

    .owl-nav {
      position: absolute;
      top: 45%;
      width: 100%;
      display: flex;
      justify-content: space-between;
      pointer-events: none;
      z-index: 10;
    }

    .owl-nav button {
      background: rgba(0, 0, 0, 0.5);
      color: white;
      font-size: 20px;
      padding: 10px 16px;
      border: none;
      border-radius: 5px;
      pointer-events: all;
      transition: background 0.3s ease;
    }

    .owl-nav button:hover {
      background: rgba(0, 0, 0, 0.7);
    }
  </style>
</head>
<body>


<?php include('includes/header.php'); ?>

<?php 
$vhid = intval($_GET['vhid']);
$sql = "SELECT mobil.*, merek.* FROM mobil, merek WHERE merek.id_merek = mobil.id_merek AND mobil.id_mobil = '$vhid'";
$query = mysqli_query($koneksidb, $sql);
if(mysqli_num_rows($query) > 0) {
while($result = mysqli_fetch_array($query)) {
$_SESSION['brndid'] = $result['id_merek'];
?>

<!-- SLIDER GAMBAR -->
<section id="listing_img_slider" style="margin-bottom: 40px;">
  <div id="image_slider" class="owl-carousel owl-theme">
    <div><img src="admin/img/vehicleimages/<?php echo htmlentities($result['image1']); ?>" class="slider-img" alt=""></div>
    <div><img src="admin/img/vehicleimages/<?php echo htmlentities($result['image2']); ?>" class="slider-img" alt=""></div>
    <div><img src="admin/img/vehicleimages/<?php echo htmlentities($result['image3']); ?>" class="slider-img" alt=""></div>
    <div><img src="admin/img/vehicleimages/<?php echo htmlentities($result['image4']); ?>" class="slider-img" alt=""></div>
    <?php if(!empty($result['image5'])) { ?>
    <div><img src="admin/img/vehicleimages/<?php echo htmlentities($result['image5']); ?>" class="slider-img" alt=""></div>
    <?php } ?>
  </div>
</section>

<!-- DETAIL MOBIL -->
<section class="listing-detail">
  <div class="container">
    <div class="listing_detail_head row">
      <div class="col-md-9">
        <h2><?php echo htmlentities($result['nama_merek']); ?>, <?php echo htmlentities($result['nama_mobil']); ?></h2>
      </div>
      <div class="col-md-3">
        <div class="price_info">
          <p><?php echo htmlentities(format_rupiah($result['harga'])); ?></p>/ Hari
        </div>
      </div>
    </div>

    <div class="row">
      <div class="col-md-9">
        <div class="main_features">
          <ul>
            <li><i class="fa fa-calendar"></i><h5><?php echo htmlentities($result['tahun']); ?></h5><p>Tahun</p></li>
            <li><i class="fa fa-cogs"></i><h5><?php echo htmlentities($result['bb']); ?></h5><p>Bahan Bakar</p></li>
            <li><i class="fa fa-user-plus"></i><h5><?php echo htmlentities($result['seating']); ?></h5><p>Seats</p></li>
          </ul>
        </div>

        <div class="listing_more_info">
          <ul class="nav nav-tabs gray-bg" role="tablist">
            <li class="active"><a href="#vehicle-overview" data-toggle="tab">Deskripsi Kendaraan</a></li>
            <li><a href="#accessories" data-toggle="tab">Accessories</a></li>
          </ul>

          <div class="tab-content">
            <div class="tab-pane active" id="vehicle-overview">
              <p><?php echo htmlentities($result['deskripsi']); ?></p>
            </div>

            <div class="tab-pane" id="accessories">
              <table class="table">
                <thead><tr><th>Fitur</th><th>Status</th></tr></thead>
                <tbody>
                <?php
                $features = [
                  'AirConditioner' => 'Air Conditioner',
                  'AntiLockBrakingSystem' => 'Anti-Lock Braking System',
                  'PowerSteering' => 'Power Steering',
                  'PowerWindows' => 'Power Windows',
                  'CDPlayer' => 'CD Player',
                  'LeatherSeats' => 'Leather Seats',
                  'CentralLocking' => 'Central Locking',
                  'PowerDoorLocks' => 'Power Door Locks',
                  'BrakeAssist' => 'Brake Assist',
                  'DriverAirbag' => 'Driver Airbag',
                  'PassengerAirbag' => 'Passenger Airbag',
                  'CrashSensor' => 'Crash Sensor'
                ];
                foreach($features as $key => $label) {
                  echo "<tr><td>{$label}</td>";
                  echo ($result[$key] == 1)
                    ? "<td><i class='fa fa-check text-success'></i></td>"
                    : "<td><i class='fa fa-close text-danger'></i></td>";
                  echo "</tr>";
                }
                ?>
                </tbody>
              </table>
            </div>
          </div>
        </div>
<?php }} ?>

      </div>

      <!-- SIDEBAR -->
      <aside class="col-md-3">
        <div class="sidebar_widget">
          <div class="widget_heading"><h5><i class="fa fa-envelope"></i> Sewa Sekarang</h5></div>
          <form method="get" action="booking.php">
            <input type="hidden" name="vid" value="<?php echo $vhid; ?>">
            <?php if($_SESSION['ulogin']) { ?>
              <div class="form-group" align="center">
                <button class="btn btn-primary">Sewa Sekarang</button>
              </div>
            <?php } else { ?>
              <a href="#loginform" class="btn btn-xs uppercase" data-toggle="modal" data-dismiss="modal">Login Untuk Menyewa</a>
            <?php } ?>
          </form>
        </div>
      </aside>
    </div>

    <!-- MOBIL SEJENIS -->
    <div class="similar_cars">
      <h3>Mobil Sejenis</h3>
      <div class="row">
        <?php 
        $bid = $_SESSION['brndid'];
        $sql1 = "SELECT mobil.*, merek.* FROM mobil, merek WHERE merek.id_merek = mobil.id_merek AND mobil.id_merek = '$bid'";
        $query1 = mysqli_query($koneksidb, $sql1);
        while($result = mysqli_fetch_array($query1)) {
        ?>
        <div class="col-md-3 grid_listing">
          <div class="product-listing-m gray-bg">
            <div class="product-listing-img">
              <a href="vehical-details.php?vhid=<?php echo htmlentities($result['id_mobil']); ?>">
                <img src="admin/img/vehicleimages/<?php echo htmlentities($result['image1']); ?>" class="img-responsive" alt="image" />
              </a>
            </div>
            <div class="product-listing-content">
              <h5><a href="vehical-details.php?vhid=<?php echo htmlentities($result['id_mobil']); ?>"><?php echo htmlentities($result['nama_merek']); ?> , <?php echo htmlentities($result['nama_mobil']); ?></a></h5>
              <p class="list-price"><?php echo htmlentities(format_rupiah($result['harga'])); ?></p>
              <ul class="features_list">
                <li><i class="fa fa-user"></i><?php echo htmlentities($result['seating']); ?> seats</li>
                <li><i class="fa fa-calendar"></i><?php echo htmlentities($result['tahun']); ?> model</li>
                <li><i class="fa fa-car"></i><?php echo htmlentities($result['bb']); ?></li>
              </ul>
            </div>
          </div>
        </div>
        <?php } ?>
      </div>
    </div>
  </div>
</section>

<!-- FOOTER -->
<?php include('includes/footer.php'); ?>
<?php include('includes/login.php'); ?>
<?php include('includes/registration.php'); ?>
<?php include('includes/forgotpassword.php'); ?>

<!-- SCRIPTS -->
<script src="https://code.jquery.com/jquery-3.3.1.min.js"></script>
<script src="assets/js/bootstrap.min.js"></script>
<script src="assets/js/owl.carousel.min.js"></script>
<script>
  $(document).ready(function(){
    $("#image_slider").owlCarousel({
      items: 1,
      loop: true,
      autoplay: true,
      autoplayTimeout: 4000,
      nav: true,
      dots: true,
      navText: [
        "<i class='fa fa-chevron-left'></i>",
        "<i class='fa fa-chevron-right'></i>"
      ]
    });

    if(window.location.hash){
      $('.nav-tabs a[href="' + window.location.hash + '"]').tab('show');
    }
  });
</script>
</body>
</html>
