<?php
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");

require "db.php";

// daftar tabel yang diizinkan
$allowed_tables = [
    "users",
    "jadwal",
    "kategori_jadwal"
];

// ambil parameter
$table = $_GET['table'] ?? null;
$id = $_GET['id'] ?? null;
$user_id = $_GET['id_user'] ?? null;

// jika tabel tidak diisi
if(!$table){
    echo json_encode([
        "status" => "error",
        "message" => "Parameter 'table' wajib diisi"
    ]);
    exit;
}

// jika tabel tidak diizinkan
if(!in_array($table, $allowed_tables)){
    echo json_encode([
        "status" => "error",
        "message" => "Table tidak diizinkan"
    ]);
    exit;
}

try {

    // ambil berdasarkan ID primary key
    if($id){
        $stmt = $pdo->prepare("SELECT * FROM $table WHERE id = ?");
        $stmt->execute([$id]);
        $data = $stmt->fetch(PDO::FETCH_ASSOC);

    // ambil berdasarkan user_id
    } elseif($user_id){
        $stmt = $pdo->prepare("SELECT * FROM $table WHERE user_id = ?");
        $stmt->execute([$user_id]);
        $data = $stmt->fetchAll(PDO::FETCH_ASSOC);

    // ambil semua data
    } else {
        $stmt = $pdo->query("SELECT * FROM $table");
        $data = $stmt->fetchAll(PDO::FETCH_ASSOC);
    }

    echo json_encode([
        "status" => "success",
        "table" => $table,
        "data" => $data
    ]);

} catch(Exception $e){
    echo json_encode([
        "status" => "error",
        "message" => $e->getMessage()
    ]);
}
?>
