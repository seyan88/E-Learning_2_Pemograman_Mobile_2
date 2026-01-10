<?php
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST");
header("Access-Control-Allow-Headers: Content-Type, Authorization");


require "db.php";

$data = json_decode(file_get_contents("php://input"), true);

if(!$data || !isset($data['id_user'])){
    echo json_encode(["status"=>"error","message"=>"ID User wajib dikirim"]);
    exit;
}

try{
    $stmt = $pdo->prepare("
        INSERT INTO jadwal 
        (judul_jadwal, id_kategori, catatan, tanggal_mulai, tanggal_akhir, id_user)
        VALUES (?,?,?,?,?,?)
    ");

    $stmt->execute([
        $data['judul_jadwal'],
        $data['id_kategori'],
        $data['catatan'],
        $data['tanggal_mulai'],
        $data['tanggal_akhir'],
        $data['id_user']
    ]);

    echo json_encode([
        "status"=>"success",
        "message"=>"Data berhasil ditambahkan",
        "insert_id"=>$pdo->lastInsertId()
    ]);

}catch(Exception $e){
    echo json_encode(["status"=>"error","message"=>$e->getMessage()]);
}
?>
