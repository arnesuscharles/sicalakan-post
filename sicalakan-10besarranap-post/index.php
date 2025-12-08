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
$strURLSicalakan = "https://sicalakan.gleor.id/api/10besarranap";


$conn = mysqli_connect($servername, $username, $password, $dbname);
if (!$conn) {
	die("Connection failed: " . mysqli_connect_error());
}

# ambil secret key dari database lokal
$sqlkey = "SELECT secretkey FROM user WHERE xrsid = '$xrsid'";
$reskey = mysqli_query($conn, $sqlkey);
$rowkey = mysqli_fetch_assoc($reskey);
$secretkey = $rowkey['secretkey'];

$sql = "SELECT a.* FROM `tbl10besarranapdetail` as a join `tbl10besarranapheader` as b on a.tbl10besarranapheaderid = b.id where b.bulan =".$bulan." and b.tahun=".$tahun;

$result = mysqli_query($conn, $sql);


if (mysqli_num_rows($result) > 0) {
	$xmlStr = "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<xml>\n";
	$xmlStr .= "<metadata>\n";
	$xmlStr .= "<bulan>".$bulan."</bulan>\n";
	$xmlStr .= "<tahun>".$tahun."</tahun>\n";
	$xmlStr .= "</metadata>\n";
	while($row = mysqli_fetch_assoc($result)) {
		$xmlStr .= "<data>\n";
		$xmlStr .= "<diagnosa>".$row['diagnosa']."</diagnosa>\n";
		$xmlStr .= "<hiduplk>".$row['hiduplk']."</hiduplk>\n";
		$xmlStr .= "<hiduppr>".$row['hiduppr']."</hiduppr>\n";
		$xmlStr .= "<matilk>".$row['matilk']."</matilk>\n";
		$xmlStr .= "<matipr>".$row['matipr']."</matipr>\n";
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
