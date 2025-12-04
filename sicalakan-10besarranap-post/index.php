<?php
# seting koneksi database #
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "sicalakanpost";

# seting koneksi webservices #
$xrsid = "1234567";  # ID Rumah Sakit #
$xpass = md5("12345"); # Password #
$bulan = 1;
$tahun = 2025;
$strURLSicalakan = "localhost/sicalakanapi/api/10besarranap";



$conn = mysqli_connect($servername, $username, $password, $dbname);
if (!$conn) {
	die("Connection failed: " . mysqli_connect_error());
}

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

	$curl = curl_init(); 
	curl_setopt($curl, CURLOPT_URL, $strURLSicalakan);  
	curl_setopt($curl, CURLOPT_HTTPHEADER, Array(
		"X-Rs-Id: $xrsid",
		"X-Pass:$xpass",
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