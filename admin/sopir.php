<?php
session_start();
error_reporting(0);
include('includes/config.php');
include('includes/format_rupiah.php');
include('includes/library.php');
if(strlen($_SESSION['alogin'])==0){	
	header('location:index.php');
} else{ ?>
<!doctype html>
<html lang="en" class="no-js">
<head>
	<meta charset="UTF-8">
	<meta http-equiv="X-UA-Compatible" content="IE=edge">
	<meta name="viewport" content="width=device-width, initial-scale=1, minimum-scale=1, maximum-scale=1">
	<meta name="description" content="">
	<meta name="author" content="">
	<meta name="theme-color" content="#3e454c">
	
	<title>Rental Mobil | Admin Kelola Mobil</title>

	<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

	<!-- Font awesome -->
	<link rel="stylesheet" href="css/font-awesome.min.css">
	<!-- Sandstone Bootstrap CSS -->
	<link rel="stylesheet" href="css/bootstrap.min.css">
	<!-- Bootstrap Datatables -->
	<link rel="stylesheet" href="css/dataTables.bootstrap.min.css">
	<!-- Bootstrap social button library -->
	<link rel="stylesheet" href="css/bootstrap-social.css">
	<!-- Bootstrap select -->
	<link rel="stylesheet" href="css/bootstrap-select.css">
	<!-- Bootstrap file input -->
	<link rel="stylesheet" href="css/fileinput.min.css">
	<!-- Awesome Bootstrap checkbox -->
	<link rel="stylesheet" href="css/awesome-bootstrap-checkbox.css">
	<!-- Admin Stye -->
	<link rel="stylesheet" href="css/style.css">
<style>
.errorWrap {
    padding: 10px;
    margin: 0 0 20px 0;
    background: #fff;
    border-left: 4px solid #dd3d36;
    -webkit-box-shadow: 0 1px 1px 0 rgba(0,0,0,.1);
    box-shadow: 0 1px 1px 0 rgba(0,0,0,.1);
}
.succWrap{
    padding: 10px;
    margin: 0 0 20px 0;
    background: #fff;
    border-left: 4px solid #5cb85c;
    -webkit-box-shadow: 0 1px 1px 0 rgba(0,0,0,.1);
    box-shadow: 0 1px 1px 0 rgba(0,0,0,.1);
}
</style>
</head>
<body>
	<?php include('includes/header.php');?>

	<div class="ts-main-content">
		<?php include('includes/leftbar.php');?>
		<div class="content-wrapper">
			<div class="container-fluid">
				<div class="row">
					<div class="col-md-12">
						<h2 class="page-title">Kelola Sopir</h2>
						<!-- Zero Configuration Table -->
						<div class="panel panel-default">
							<div class="panel-heading">Daftar Sopir</div>
							<div class="panel-body">
							<?php if($error){?><div class="errorWrap"><strong>ERROR</strong>:<?php echo htmlentities($error); ?> </div><?php } 
				else if($msg){?><div class="succWrap"><strong>SUCCESS</strong>:<?php echo htmlentities($msg); ?> </div><?php }?>
								<table id="zctb" class="display table table-striped table-bordered table-hover" cellspacing="0" width="100%">
									<thead>
										<tr>
                                        <th>No</th>
                                            <th>Nama Sopir</th>
                                            <th>Alamat</th>
                                            <th>No. Telepon</th>
                                            <th>SIM</th>
                                            <th>Masa Berlaku SIM</th>
                                            <th>Status</th>
                                           
											<th><a href="tambahsopir.php" class="btn-add-car"><span class="fa fa-plus-circle"></span>Tambah Sopir</a></th>

										</tr>
									</thead>
									<tbody>
									<?php
// Query untuk mengambil semua data dari tabel sopir
$sqlsopir = "SELECT * FROM sopir ORDER BY id_sopir ASC";
$querysopir = mysqli_query($koneksidb, $sqlsopir);
$nomor = 0;

while ($result = mysqli_fetch_array($querysopir)) {
    $nomor++;
?>
<tr>
    <td><?php echo htmlentities($nomor); ?></td>
    <td><?php echo htmlentities($result['nama_sopir']); ?></td>
    <td><?php echo htmlentities($result['alamat']); ?></td>
    <td><?php echo htmlentities($result['no_telepon']); ?></td>
    <td><?php echo htmlentities($result['sim']); ?></td>
    <td><?php echo htmlentities($result['masa_berlaku_sim']); ?></td>
    <td><?php echo htmlentities($result['status_sopir']); ?></td>
    <td class="text-center">
        <a href="sopiredit.php?id=<?php echo $result['id_sopir']; ?>"><i class="fa fa-edit"></i></a>&nbsp;&nbsp;
        <a href="javascript:void(0);" onclick="confirmDelete('<?php echo $result['id_sopir']; ?>', '<?php echo $result['nama_sopir']; ?>')"><i class="fa fa-close"></i></a>
    </td>
</tr>
<?php } ?>


<!-- Include SweetAlert2 -->
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script>
    <?php
    if (isset($_SESSION['message'])) {
        // Ambil pesan dari session
        $message = $_SESSION['message'];
        $type = $message['type']; // "success" atau "error"
        $text = $message['text'];

        // Tampilkan pop-up SweetAlert2
        echo "
            Swal.fire({
                icon: '$type',
                title: '".($type === 'success' ? 'Berhasil!' : 'Gagal!')."',
                text: '$text',
                confirmButtonText: 'OK'
            });
        ";

        // Hapus pesan dari session setelah ditampilkan
        unset($_SESSION['message']);
    }
    ?>
    
function confirmDelete(id, namaSopir) {
    Swal.fire({
        title: 'Apakah Anda yakin?',
        text: "Anda akan menghapus sopir: " + namaSopir,
        icon: 'warning',
        showCancelButton: true,
        confirmButtonColor: '#3085d6',
        cancelButtonColor: '#d33',
        confirmButtonText: 'Ya, Hapus!',
        cancelButtonText: 'Batal'
    }).then((result) => {
        if (result.isConfirmed) {
            // Redirect ke halaman penghapusan dengan ID mobil
            window.location.href = 'sopirdel.php?id=' + id;
        }
    });
}

</script>

									</tbody>
								</table>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>

	<!-- Loading Scripts -->
	<script src="js/jquery.min.js"></script>
	<script src="js/bootstrap-select.min.js"></script>
	<script src="js/bootstrap.min.js"></script>
	<script src="js/jquery.dataTables.min.js"></script>
	<script src="js/dataTables.bootstrap.min.js"></script>
	<script src="js/Chart.min.js"></script>
	<script src="js/fileinput.js"></script>
	<script src="js/chartData.js"></script>
	<script src="js/main.js"></script>
</body>
</html>
<?php } ?>