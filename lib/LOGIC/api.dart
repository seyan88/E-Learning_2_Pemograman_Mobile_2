class Api {
  // Ganti jika pakai HP fisik → IP WiFi laptop
  static const String baseUrl = "http://192.168.100.29/KONEKSI_UNTUK_JADWALKU";

  // AUTH
  static const String login = "$baseUrl/login.php";

  // CRUD JADWAL
  static const String getData = "$baseUrl/get_data.php";
  static const String insert = "$baseUrl/insert.php";
  static const String update = "$baseUrl/update.php";
  static const String delete = "$baseUrl/delete.php";
}
