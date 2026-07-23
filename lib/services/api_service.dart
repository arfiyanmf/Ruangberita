import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news.dart';

class ApiService {
  static const String baseUrl = 'https://pwmhs.web.id/arfiyan/berita/api/';

  // Ambil berita dari NewsAPI (dengan pagination)
  Future<List<News>> fetchNews({int page = 1, int pageSize = 10}) async {
    try {
      final response = await http.get(
        Uri.parse('${baseUrl}news.php?page=$page&pageSize=$pageSize'),
      );
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['status'] == 'error') {
          throw Exception(data['message'] ?? 'Error dari API');
        }
        List<News> newsList = [];
        if (data['articles'] != null) {
          for (var item in data['articles']) {
            newsList.add(News.fromJson(item));
          }
        }
        return newsList;
      } else {
        throw Exception('HTTP Error ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Gagal memuat berita: $e');
    }
  }

  // Ambil berita tersimpan
  Future<List<News>> fetchSavedNews() async {
    final response = await http.get(Uri.parse('${baseUrl}saved.php'));
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((item) => News.fromJson(item)).toList();
    } else {
      throw Exception('Gagal memuat berita tersimpan');
    }
  }

  // Simpan berita
  Future<void> saveNews(News news) async {
    final response = await http.post(
      Uri.parse('${baseUrl}save.php'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(news.toApiJson()),
    );
    if (response.statusCode != 200) {
      throw Exception('Gagal menyimpan berita');
    }
    final result = json.decode(response.body);
    if (result['status'] == 'error') {
      throw Exception(result['message']);
    }
  }

  // Update berita
  Future<void> updateNews(News news) async {
    final response = await http.put(
      Uri.parse('${baseUrl}update.php'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(news.toJson()),
    );
    if (response.statusCode != 200) {
      throw Exception('Gagal update berita');
    }
    final result = json.decode(response.body);
    if (result['status'] == 'error') {
      throw Exception(result['message']);
    }
  }

  // Hapus berita
  Future<void> deleteNews(int id) async {
    final response = await http.delete(
      Uri.parse('${baseUrl}delete.php'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'id': id}),
    );
    if (response.statusCode != 200) {
      throw Exception('Gagal hapus berita');
    }
    final result = json.decode(response.body);
    if (result['status'] == 'error') {
      throw Exception(result['message']);
    }
  }
}
