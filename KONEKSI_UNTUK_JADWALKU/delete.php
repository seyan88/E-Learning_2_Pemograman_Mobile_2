<?php
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: DELETE, POST");

require "db.php";

$data = json_decode(file_get_contents("php://input"), true);

if(!$data || !isset($data['id']) || !isset($data['id_user'])){
    echo json_encode(["status"=>"error","message"=>"ID dan ID User wajib dikirim"]);
    exit;
}

try{
    $stmt = $pdo->prepare("DELETE FROM jadwal WHERE id = ? AND id_user = ?");
    $stmt->execute([$data['id'], $data['id_user']]);

    echo json_encode([
        "status"=>"success",
        "message"=>"Data berhasil dihapus"
    ]);

}catch(Exception $e){
    echo json_encode(["status"=>"error","message"=>$e->getMessage()]);
}
?>
