<?php
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, PUT");

require "db.php";

$data = json_decode(file_get_contents("php://input"), true);

if(!$data || !isset($data['id']) || !isset($data['id_user'])){
    echo json_encode(["status"=>"error","message"=>"ID dan ID User wajib dikirim"]);
    exit;
}

try{
    $stmt = $pdo->prepare("
        UPDATE jadwal SET
            judul_jadwal = ?,
            id_kategori = ?,
            catatan = ?,
            tanggal_mulai = ?,
            tanggal_akhir = ?
        WHERE id = ? AND id_user = ?
    ");

    $stmt->execute([
        $data['judul_jadwal'],
        $data['id_kategori'],
        $data['catatan'],
        $data['tanggal_mulai'],
        $data['tanggal_akhir'],
        $data['id'],
        $data['id_user']
    ]);

    echo json_encode([
        "status"=>"success",
        "message"=>"Data berhasil diupdate"
    ]);

}catch(Exception $e){
    echo json_encode(["status"=>"error","message"=>$e->getMessage()]);
}
?>
