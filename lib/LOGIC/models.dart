
class User {
  final int idUser;
  final String username;
  final String email;

  User({
    required this.idUser,
    required this.username,
    required this.email,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      idUser: int.parse(json['id_user'].toString()),
      username: json['username'],
      email: json['email'],
    );
  }
}

class Kategori {
  final int id;
  final String namaKategori;

  Kategori({
    required this.id,
    required this.namaKategori,
  });

  factory Kategori.fromJson(Map<String, dynamic> json) {
    return Kategori(
      id: int.parse(json['id'].toString()),
      namaKategori: json['kategori'],
    );
  }
}

class Jadwal {
  final int? id;
  final String judulJadwal;
  final int idKategori;
  final String catatan;
  final String tanggalMulai;
  final String tanggalAkhir;
  final int idUser;
  String? namaKategori;

  Jadwal({
    this.id,
    required this.judulJadwal,
    required this.idKategori,
    required this.catatan,
    required this.tanggalMulai,
    required this.tanggalAkhir,
    required this.idUser,
    this.namaKategori,
  });

  factory Jadwal.fromJson(Map<String, dynamic> json) {
    return Jadwal(
      id: json['id'] != null ? int.parse(json['id'].toString()) : null,
      judulJadwal: json['judul_jadwal'] ?? '',
      idKategori: int.parse(json['id_kategori'].toString()),
      catatan: json['catatan'] ?? '',
      tanggalMulai: json['tanggal_mulai'] ?? '',
      tanggalAkhir: json['tanggal_akhir'] ?? '',
      idUser: int.parse(json['id_user'].toString()),
      namaKategori: json['kategori'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'judul_jadwal': judulJadwal,
      'id_kategori': idKategori,
      'catatan': catatan,
      'tanggal_mulai': tanggalMulai,
      'tanggal_akhir': tanggalAkhir,
      'id_user': idUser,
    };
  }
}