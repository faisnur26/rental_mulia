<?php
if(isset($_POST['emailsubscibe']))
{
$subscriberemail=$_POST['subscriberemail'];
$sql ="SELECT * FROM subscribers WHERE email_sub='$subscriberemail'";
$query = mysqli_query($koneksidb,$sql);
if(mysqli_num_rows($query)>0)
{
echo "<script>alert('Already Subscribed.');</script>";
}
else{
$sql1="INSERT INTO subscribers(email_sub) VALUES('$subscriberemail')";
$lastInsertId=mysqli_query($koneksidb, $sql1);
if($lastInsertId)
{
echo "<script>alert('Subscribed successfully.');</script>";
}
else 
{
echo "<script>alert('Something went wrong. Please try again');</script>";
}
}
}
?>

<footer>
  <div class="footer-top">
    <div class="container">
      <div class="row">
      
        <div class="col-md-4">
          <h6>Tentang Kami</h6>
          <ul>
            <li><a href="page.php?type=aboutus">Tentang Kami</a></li>
            <li><a href="page.php?type=faqs">FAQs</a></li>
            <li><a href="page.php?type=privacy">Privacy</a></li>
            <li><a href="page.php?type=terms">Terms of use</a></li>
            <li><a href="admin/">Admin Login</a></li>
          </ul>
        </div>

        <div class="col-md-4">
          <h6>Info Kontak</h6>
          <ul>
            <li><i class="fa fa-map-marker"></i>Jln. Dr. Cipto Mangunkusumo, KotaTegal, Central Java</li>
            <li><i class="fa fa-phone"></i> +62 812-3456-7890</li>
            <li><i class="fa fa-envelope"></i> info@rentalmulia.com</li>
          </ul>
        </div>

        <div class="footer_widget">
  <h6>Connect with Us</h6>
  <ul>
  <li><a href="https://www.facebook.com/wildan.adam.54?mibextid=ZbWKwL"><i class="fa fa-facebook-square" aria-hidden="true"></i></a></li>
                <li><a href="#"><i class="fa fa-twitter-square" aria-hidden="true"></i></a></li>
                <li><a href="#"><i class="fa fa-linkedin-square" aria-hidden="true"></i></a></li>
                <li><a href="#"><i class="fa fa-google-plus-square" aria-hidden="true"></i></a></li>
                <li><a href="https://www.instagram.com/muliarentcartegal?igsh=dnB6Y2F1MGQxcGx3"><i class="fa fa-instagram" aria-hidden="true"></i></a></li>
  </ul>
</div>

        </div>

      </div>
    </div>
  </div>

  <div class="footer-bottom">
    <div class="container">
      <div class="row">
        <div class="col-md-6 col-md-push-6 text-right">
          <p>&#169; <script type='text/javascript'>var creditsyear = new Date();document.write(creditsyear.getFullYear());</script> Mulia RentCar. All rights reserved.</p>
        </div>
        <div class="col-md-6 col-md-pull-6">
          <font color="white">Developed by MuliaRentCar</font>
        </div>
      </div>
    </div>
  </div>
</footer>
