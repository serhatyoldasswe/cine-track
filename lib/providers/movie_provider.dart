import 'package:flutter/material.dart';
import '../models/movie_model.dart';
import '../services/api_service.dart';

/// Film listelerinin ve arama sonuçlarının durumunu (state) yöneten Provider.
class MovieProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<MovieModel> _trendingMovies = [];
  List<MovieModel> _popularMovies = [];
  List<MovieModel> _searchResults = [];
  bool _isLoading = false;
  String? _errorMessage;
  bool _isSearching = false;

  List<MovieModel> get trendingMovies => _trendingMovies;
  List<MovieModel> get popularMovies => _popularMovies;
  List<MovieModel> get searchResults => _searchResults;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isSearching => _isSearching;

  /// Haftanın trend filmlerini API'den çeker ve dinleyen widget'ları günceller.
  Future<void> fetchTrendingMovies() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _trendingMovies = await _apiService.getTrendingMovies();
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Popüler filmleri sayfa numarasına göre API'den çeker.
  Future<void> fetchPopularMovies({int page = 1}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _popularMovies = await _apiService.getPopularMovies(page: page);
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Girilen arama kelimesine göre API'de film araması yapar.
  Future<void> searchMovies(String query) async {
    if (query.trim().isEmpty) {
      clearSearch();
      return;
    }

    _isSearching = true;
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _searchResults = await _apiService.searchMovies(query);
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Arama modunu sonlandırır ve arama sonuçlarını sıfırlar.
  void clearSearch() {
    _isSearching = false;
    _searchResults = [];
    _errorMessage = null;
    notifyListeners();
  }
}
