import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie_model.dart';

/// TMDB (The Movie Database) API v3 ile iletişim kuran servis sınıfı.
/// Film listelerini çekmek, arama yapmak ve detayları getirmek için kullanılır.
class ApiService {
  /// TMDB API temel URL'i
  static const String _baseUrl = 'https://api.themoviedb.org/3';
  
  /// TMDB API anahtarı
  static const String _apiKey = '926880e5c4ae4a29ebb13076671f21b0';
  
  /// Türkçe dil desteği parametresi
  static const String _language = 'tr-TR';

  /// Haftanın trend olan filmlerini listeler.
  Future<List<MovieModel>> getTrendingMovies() async {
    final url = Uri.parse('$_baseUrl/trending/movie/week?api_key=$_apiKey&language=$_language');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> results = data['results'];
        return results.map((json) => MovieModel.fromJson(json)).toList();
      } else {
        throw Exception('Trend filmler yüklenirken hata oluştu. HTTP Kodu: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Trend filmler getirilemedi: $e');
    }
  }

  /// En popüler filmleri sayfa sayfa (pagination) getirir.
  Future<List<MovieModel>> getPopularMovies({int page = 1}) async {
    final url = Uri.parse('$_baseUrl/movie/popular?api_key=$_apiKey&language=$_language&page=$page');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> results = data['results'];
        return results.map((json) => MovieModel.fromJson(json)).toList();
      } else {
        throw Exception('Popüler filmler yüklenirken hata oluştu. HTTP Kodu: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Popüler filmler getirilemedi: $e');
    }
  }

  /// Girilen arama sorgusuna göre film araması yapar.
  Future<List<MovieModel>> searchMovies(String query) async {
    final url = Uri.parse(
        '$_baseUrl/search/movie?api_key=$_apiKey&language=$_language&query=${Uri.encodeComponent(query)}');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> results = data['results'];
        return results.map((json) => MovieModel.fromJson(json)).toList();
      } else {
        throw Exception('Film araması yapılırken hata oluştu. HTTP Kodu: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Film araması başarısız: $e');
    }
  }

  /// Belirli bir filmin detaylı bilgilerini ID ile getirir.
  Future<MovieModel> getMovieDetail(int movieId) async {
    final url = Uri.parse('$_baseUrl/movie/$movieId?api_key=$_apiKey&language=$_language');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return MovieModel.fromJson(data);
      } else {
        throw Exception('Film detayı yüklenirken hata oluştu. HTTP Kodu: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Film detayı getirilemedi: $e');
    }
  }
}
