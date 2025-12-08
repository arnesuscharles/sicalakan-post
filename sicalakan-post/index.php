<?php
# setting koneksi database lokal #
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "sicalakanpost";

# setting koneksi webservices #
$xrsid = "";  # ID / Username Rumah Sakit #
$bulan = 12;
$tahun = 2025;
$strURLSicalakan = "https://sicalakan.gleor.id/api/insert";

$conn = mysqli_connect($servername, $username, $password, $dbname);
if (!$conn) {
	die("Connection failed: " . mysqli_connect_error());
}

# ambil secret key dari database lokal
$sqlkey = "SELECT secretkey FROM user WHERE xrsid = '$xrsid'";
$reskey = mysqli_query($conn, $sqlkey);
$rowkey = mysqli_fetch_assoc($reskey);
$secretkey = $rowkey['secretkey'];

$sql = "SELECT a.* FROM `tblkecelakaandetail` as a join `tblkecelakaanheader` as b on a.tblkecelakaanheaderid = b.id where b.bulan =".$bulan." and b.tahun=".$tahun;

$result = mysqli_query($conn, $sql);

if (mysqli_num_rows($result) > 0) {
	$xmlStr = "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<xml>\n";
	$xmlStr .= "<metadata>\n";
	$xmlStr .= "<bulan>".$bulan."</bulan>\n";
	$xmlStr .= "<tahun>".$tahun."</tahun>\n";
	$xmlStr .= "</metadata>\n";
	while($row = mysqli_fetch_assoc($result)) {
		$xmlStr .= "<data>\n";
		$xmlStr .= "<statuspasien>".$row['statuspasien']."</statuspasien>\n";
		$xmlStr .= "<mr>".$row['mr']."</mr>\n";
		$xmlStr .= "<nik>".$row['nik']."</nik>\n";
		$xmlStr .= "<nama>".$row['nama']."</nama>\n";
		$xmlStr .= "<umur>".$row['umur']."</umur>\n";
		$xmlStr .= "<jk>".$row['jk']."</jk>\n";
		$xmlStr .= "<alamat>".$row['alamat']."</alamat>\n";
		$xmlStr .= "<tglmsk>".$row['tglmsk']."</tglmsk>\n";
		$xmlStr .= "<tglklr>".$row['tglklr']."</tglklr>\n";
		$xmlStr .= "<los>".$row['los']."</los>\n";
		$xmlStr .= "<disposisi>".$row['disposisi']."</disposisi>\n";
		$xmlStr .= "<lokasikecelakaan>".$row['lokasikecelakaan']."</lokasikecelakaan>\n";
		$xmlStr .= "<lokasikecelakaandetail>".$row['lokasikecelakaandetail']."</lokasikecelakaandetail>\n";
		$xmlStr .= "<diagutama>".$row['diagutama']."</diagutama>\n";
		$xmlStr .= "<diagskndr1>".$row['diagskndr1']."</diagskndr1>\n";
		$xmlStr .= "<diagskndr2>".$row['diagskndr2']."</diagskndr2>\n";
		$xmlStr .= "<diagskndr3>".$row['diagskndr3']."</diagskndr3>\n";
		$xmlStr .= "<sbbluar>".$row['sbbluar']."</sbbluar>\n";
		$xmlStr .= "<statusrawat>".$row['statusrawat']."</statusrawat>\n";
		$xmlStr .= "</data>\n";
	}
	$xmlStr .="</xml>\n";

	# generate signature HMAC
	$signature = hash_hmac('sha256', $xmlStr, $secretkey);

	$curl = curl_init(); 
	curl_setopt($curl, CURLOPT_URL, $strURLSicalakan);  
	curl_setopt($curl, CURLOPT_HTTPHEADER, Array(
		"X-Rs-Id: $xrsid",
		"X-Signature: $signature",
		"Content-Type:application/xml; charset=ISO-8859-1")
	); 
	curl_setopt($curl, CURLOPT_NOBODY, false);
	curl_setopt($curl, CURLOPT_FOLLOWLOCATION, true);
	curl_setopt($curl, CURLOPT_RETURNTRANSFER, true); 
	curl_setopt($curl, CURLOPT_POST, 1);
	curl_setopt($curl, CURLOPT_POSTFIELDS,$xmlStr); 
	$str = curl_exec($curl);  
	curl_close($curl);
	echo $str;
}else{
	echo "0 results";
}

mysqli_close($conn); 
?>
