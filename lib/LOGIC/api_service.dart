import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api.dart';
import 'models.dart';

class ApiService {
  // LOGIN
  static Future<Map<String, dynamic>> login(String username, String password) async {
    try {
      final response = await http.post(
        Uri.parse(Api.login),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'username': username,
          'password': password,
        }),
      );

      final data = jsonDecode(response.body);
      return data;
    } catch (e) {
      return {
        'status': 'error',
        'message': 'Gagal terhubung ke server: $e'
      };
    }
  }

  // GET DATA JADWAL
  static Future<List<Jadwal>> getJadwal(int idUser) async {
    try {
      final response = await http.get(
        Uri.parse('${Api.getData}?table=jadwal&user_id=$idUser'),
      );

      final data = jsonDecode(response.body);
      
      if (data['status'] == 'success') {
        List<Jadwal> jadwalList = [];
        for (var item in data['data']) {
          jadwalList.add(Jadwal.fromJson(item));
        }
        return jadwalList;
      }
      return [];
    } catch (e) {
      print('Error get jadwal: $e');
      return [];
    }
  }

  // GET KATEGORI
  static Future<List<Kategori>> getKategori() async {
    try {
      final response = await http.get(
        Uri.parse('${Api.getData}?table=kategori_jadwal'),
      );

      final data = jsonDecode(response.body);
      
      if (data['status'] == 'success') {
        List<Kategori> kategoriList = [];
        for (var item in data['data']) {
          kategoriList.add(Kategori.fromJson(item));
        }
        return kategoriList;
      }
      return [];
    } catch (e) {
      print('Error get kategori: $e');
      return [];
    }
  }

  // INSERT JADWAL
  static Future<Map<String, dynamic>> insertJadwal(Jadwal jadwal) async {
    try {
      final response = await http.post(
        Uri.parse(Api.insert),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(jadwal.toJson()),
      );

      return jsonDecode(response.body);
    } catch (e) {
      return {
        'status': 'error',
        'message': 'Gagal menambah jadwal: $e'
      };
    }
  }

  // UPDATE JADWAL
  static Future<Map<String, dynamic>> updateJadwal(Jadwal jadwal) async {
    try {
      final response = await http.post(
        Uri.parse(Api.update),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(jadwal.toJson()),
      );

      return jsonDecode(response.body);
    } catch (e) {
      return {
        'status': 'error',
        'message': 'Gagal update jadwal: $e'
      };
    }
  }

  // DELETE JADWAL
  static Future<Map<String, dynamic>> deleteJadwal(int id, int idUser) async {
    try {
      final response = await http.post(
        Uri.parse(Api.delete),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'id': id,
          'id_user': idUser,
        }),
      );

      return jsonDecode(response.body);
    } catch (e) {
      return {
        'status': 'error',
        'message': 'Gagal hapus jadwal: $e'
      };
    }
  }
}