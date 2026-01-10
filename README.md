# 📅 JadwalKu - Aplikasi Manajemen Jadwal

Aplikasi mobile untuk mengelola jadwal harian Anda dengan mudah. Dibangun menggunakan Flutter dan PHP MySQL untuk backend.

## ✨ Fitur

- 🔐 **Autentikasi User** - Login dengan username/email dan password
- 📝 **CRUD Jadwal** - Tambah, lihat, edit, dan hapus jadwal
- 🏷️ **Kategori Jadwal** - Organisir jadwal berdasarkan kategori
- 📅 **Date Picker** - Pilih tanggal mulai dan akhir dengan mudah
- 💾 **Auto Login** - Menyimpan session pengguna
- 🔄 **Pull to Refresh** - Refresh data dengan gesture
- 📱 **Responsive UI** - Tampilan modern dan user-friendly

## 🎬 Demo Aplikasi

### Screenshot

### Login
![Login](screenshots/login.png) 

### Home
![Home](screenshots/home.png) 

### Tambah Jadwal 
![Tambah_Jadwal](screenshots/tambah1.png) 

### Edit Jadwal 
![Edit_Jadwal](screenshots/edit.png) 

### Hapus Jadwal 
![Edit_Jadwal](screenshots/hapus.png) 

### Video Demo
![Demo Video](screenshots/demo.mp4)

## 🛠️ Teknologi

### Frontend
- **Flutter** - Framework UI
- **Dart** - Bahasa pemrograman
- **HTTP Package** - REST API communication
- **SharedPreferences** - Local storage
- **Intl** - Date formatting

### Backend
- **PHP** - Server-side scripting
- **MySQL** - Database
- **PDO** - Database connection

## 📋 Prasyarat

Pastikan Anda sudah menginstall:

- [Flutter SDK](https://flutter.dev/docs/get-started/install) (>=3.0.0)
- [Dart SDK](https://dart.dev/get-dart)
- [Laragon](https://laragon.org/) Apache 2.4, Nginx, MySQL 9.4/8.4, PHP 8.4/8.3/8.2/8.1, Node.js 24/23/22, Python 3.13, Redis, Memcached, PostgreSQL 18/17/16/15, npm, git.
- VS Code
- Android Emulator / Physical Device

## 🚀 Instalasi

### 1. Clone Repository

```bash
git clone https://github.com/username/jadwalku-app.git
cd jadwalku-app
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Setup Database

Import Database
Gunakan file jadwalku.sql yang sudah disediakan:
bash# Via phpMyAdmin
1. Buka phpMyAdmin (http://localhost/phpmyadmin)
2. Buat database baru bernama 'jadwalku'
3. Import file jadwalku.sql

# Via Command Line
mysql -u root -p < jadwalku.sql
Database akan otomatis membuat 3 tabel dengan data contoh:

users - Tabel pengguna (sudah ada 1 user untuk testing)
kategori_jadwal - Tabel kategori (7 kategori default)
jadwal - Tabel jadwal

### 4. Setup Backend PHP

#### Copy file PHP ke folder Laragon

# Windows
copy folder dengan nama (KONEKSI_UNTUK_JADWALKU) ke (Laragon/www)




#### Edit file `db.php`
```php
<?php
$host = "localhost";
$dbname = "jadwalku_db";
$username = "root";
$password = ""; // sesuaikan dengan password MySQL Anda

try {
    $pdo = new PDO("mysql:host=$host;dbname=$dbname", $username, $password);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch(PDOException $e) {
    die("Connection failed: " . $e->getMessage());
}
?>
```

### 5. Konfigurasi API URL

#### Edit `lib/LOGIC/api.dart`

**Untuk HP Fisik (cek IP laptop dengan `ipconfig` / `ifconfig`):**
```dart
static const String baseUrl = "http://192.168.x.x/KONEKSI_UNTUK_JADWALKU";
```

### 6. Jalankan Aplikasi

```bash
# Jalankan di emulator/device
flutter run

# Atau build APK
flutter build apk --release
```

## 📁 Struktur Project

```
jadwalku-app/
├── lib/
│   ├── LOGIC/
│   │   ├── api.dart              # API endpoints
│   │   ├── api_service.dart      # API service functions
│   │   └── models.dart           # Data models
│   ├── pages/
│   │   ├── login_page.dart       # Halaman login
│   │   ├── home_page.dart        # Halaman beranda
│   │   └── form_jadwal_page.dart # Form tambah/edit jadwal
│   └── main.dart                 # Entry point
├── screenshots/                  # Folder untuk screenshot
├── pubspec.yaml
└── README.md

Laragon
├─www
| ├── KONEKSI_UNTUK_JADWALKU/
│   ├── db.php                    # Database connection
│   ├── login.php                 # Login endpoint
│   ├── get_data.php              # Get data endpoint
│   ├── insert.php                # Insert data endpoint
│   ├── update.php                # Update data endpoint
│   └── delete.php                # Delete data endpoint
```

## 🔧 Troubleshooting

### Jadwal tidak muncul?
1. Pastikan kolom di database `jadwal` menggunakan `id_user` bukan `user_id`
2. Cek log di terminal untuk melihat response API
3. Test API langsung di browser: `http://localhost/KONEKSI_UNTUK_JADWALKU/get_data.php?table=jadwal&user_id=1`

### Dropdown kategori kosong?
1. Pastikan tabel `kategori_jadwal` sudah ada dan terisi data
2. Cek response API: `http://localhost/KONEKSI_UNTUK_JADWALKU/get_data.php?table=kategori_jadwal`

### Tidak bisa connect ke server?
1. Pastikan Laragon sudah running (Apache & MySQL)
2. Periksa URL API di `lib/LOGIC/api.dart`
3. Untuk HP fisik, pastikan laptop dan HP dalam satu jaringan WiFi

## 📱 Testing

### Login Credentials (Default)
- **Username:** indi
- **Password:** 12345678

atau

- **Email:** indihomo88@example.com
- **Password:** 12345678

## 👨‍💻 Author

**Sulastian Setiadi**
- GitHub: [seyan88](https://github.com/seyan88)
- Email: sulastiansetiadi@example.com

## 🙏 Acknowledgments

- [Flutter](https://flutter.dev/)
- [Material Design](https://material.io/)
- [Laragon](https://laragon.org/)

---

⭐ Jangan lupa beri star jika project ini membantu !