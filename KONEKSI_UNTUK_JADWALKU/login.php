<?php
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST");
header("Access-Control-Allow-Headers: Content-Type, Authorization");

require "db.php";

$data = json_decode(file_get_contents("php://input"), true);

if(!$data || !isset($data['username']) || !isset($data['password'])){
    echo json_encode(["status"=>"error","message"=>"Username dan password wajib dikirim"]);
    exit;
}

$username = $data['username'];
$password = $data['password'];

try{
    // cek user berdasarkan email atau username
    $stmt = $pdo->prepare("SELECT * FROM users WHERE username = ? OR email = ? LIMIT 1");
    $stmt->execute([$username, $username]);
    $user = $stmt->fetch(PDO::FETCH_ASSOC);

    if(!$user){
        echo json_encode(["status"=>"error","message"=>"User tidak ditemukan"]);
        exit;
    }

    // TANPA HASH — langsung bandingkan
    if($password != $user['password']){
        echo json_encode(["status"=>"error","message"=>"Password salah"]);
        exit;
    }

    echo json_encode([
        "status" => "success",
        "message" => "Login berhasil",
        "data" => [
            "id_user" => $user["id"],
            "username" => $user["username"],
            "email" => $user["email"]
        ]
    ]);

} catch(Exception $e){
    echo json_encode(["status"=>"error","message"=>$e->getMessage()]);
}
?>
