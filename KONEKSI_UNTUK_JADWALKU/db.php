<?php
header("Access-Control-Allow-Origin: *");

$servername = "localhost";
$username = "root";
$password = "";
$dbname = "jadwalku";
$database_port = 3306;

try{
    $pdo = new PDO(
        "mysql:host=$servername;port=$database_port;dbname=$dbname;charset=utf8",
        $username,
        $password
    );

    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

} catch (PDOException $e){
    echo "Koneksi Gagal: " . $e->getMessage();
}
?>
