import '../models/album.dart';
import '../models/foto.dart';
import '../models/usuario.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  static Future<List<Usuario>> getUsuarios() async {
    final response = await http.get(Uri.parse('$baseUrl/users'));
    if (response.statusCode == 200) {
      List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((json) => Usuario.fromJson(json)).toList();
    }
    throw Exception('Erro ao carregar usuários');
  }

  static Future<List<Album>> getAlbunsPorUsuario(int userId) async {
    final response = await http.get(Uri.parse('$baseUrl/albums?userId=$userId'));
    if (response.statusCode == 200) {
      List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((json) => Album.fromJson(json)).toList();
    }
    throw Exception('Erro ao carregar álbuns');
  }

  static Future<List<Foto>> getFotosPorAlbum(int albumId) async {
    final response = await http.get(Uri.parse('$baseUrl/photos?albumId=$albumId'));
    if (response.statusCode == 200) {
      List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((json) => Foto.fromJson(json)).toList();
    }
    throw Exception('Erro ao carregar fotos');
  }

  static Future<List<Album>> getTodosAlbuns() async {
    final response = await http.get(Uri.parse('$baseUrl/albums'));
    if (response.statusCode == 200) {
      List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((json) => Album.fromJson(json)).toList();
    }
    throw Exception('Erro ao carregar álbuns');
  }

  static Future<List<Foto>> getTodasFotos() async {
    final response = await http.get(Uri.parse('$baseUrl/photos?_limit=100'));
    if (response.statusCode == 200) {
      List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((json) => Foto.fromJson(json)).toList();
    }
    throw Exception('Erro ao carregar fotos');
  }
}